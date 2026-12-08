#include "lower/lowerer.h"

#include "dsc/abi.h"

namespace dsc
{

void Lowerer::emitInstruction(LLVMValueRef inst, LLVMBasicBlockRef bb)
{
    LLVMOpcode op = LLVMGetInstructionOpcode(inst);

    switch (op)
    {
    case LLVMPHI:
        return;
    case LLVMAlloca:
    {
        auto it = allocaOff_.find(inst);
        if (it == allocaOff_.end())
            fail("alloca sans emplacement");
        int d = resultReg(inst, REG_SCRATCH0);
        emitAddrOfFrame(d, it->second);
        storeResult(inst, d);
        return;
    }
    case LLVMLoad:
    {
        LLVMTypeRef rt = LLVMTypeOf(inst);
        LLVMValueRef ptr = LLVMGetOperand(inst, 0);
        IndexedGep ig;
        if (analyzeIndexedGep(ptr, ig) && allUsesAreIndexedLoads(ptr))
        {
            emitIndexedLoad(inst, ig, isFloat(rt));
            return;
        }
        int p = loadOperand(ptr, REG_SCRATCH0);
        if (isFloat(rt))
        {
            int fr = floatRegFor(inst);
            int d = fr >= 0 ? fr : abi::kFloatScratch0;
            Insn l;
            l.op = Op::Fld;
            l.size = 2;
            l.ra = d;
            l.rb = REG_ZERO;
            l.rc = p;
            prog_.emit(l);
            storeFloatResult(inst, d);
            return;
        }
        int d = resultReg(inst, REG_SCRATCH0 + 1);
        Insn l;
        l.op = Op::Ldu;
        l.size = memSizeCode(rt);
        l.ra = d;
        l.rb = REG_ZERO;
        l.rc = p;
        prog_.emit(l);
        if (isInt(rt) && intBits(rt) < 32)
            emitMask(d, d, intBits(rt));
        storeResult(inst, d);
        return;
    }
    case LLVMStore:
    {
        LLVMValueRef val = LLVMGetOperand(inst, 0);
        LLVMValueRef ptr = LLVMGetOperand(inst, 1);
        if (isFloat(LLVMTypeOf(val)))
        {
            // Charger la valeur d'abord : une constante float passe par
            // REG_TMP0 (r20), il ne faut donc pas y garder le pointeur.
            loadFloatOperand(val, abi::kFloatScratch0);
            int p = loadOperand(ptr, REG_SCRATCH0 + 1);
            Insn s;
            s.op = Op::Fst;
            s.size = 2;
            s.rb = abi::kFloatScratch0;
            s.rc = p;
            prog_.emit(s);
            return;
        }
        int v = loadOperand(val, REG_SCRATCH0);
        int p = loadOperand(ptr, REG_SCRATCH0 + 1);
        Insn s;
        s.op = Op::St;
        s.size = memSizeCode(LLVMTypeOf(val));
        s.rb = v;
        s.rc = p;
        prog_.emit(s);
        return;
    }
    case LLVMGetElementPtr:
    {
        // Si tous les usages sont des loads, chacun emet directement la
        // forme indexee (base + index<<imm3 + disp) : inutile de
        // materialiser l'adresse complete.
        IndexedGep ig;
        if (analyzeIndexedGep(inst, ig) && allUsesAreIndexedLoads(inst))
            return;
        int d = resultReg(inst, REG_SCRATCH0 + 2);
        emitGEP(inst, d);
        storeResult(inst, d);
        return;
    }
    case LLVMBr:
    {
        unsigned ns = LLVMGetNumSuccessors(inst);
        if (ns == 1)
        {
            LLVMBasicBlockRef s = LLVMGetSuccessor(inst, 0);
            emitPhiCopies(bb, s);
            Insn b;
            b.op = Op::Bra;
            b.label = bbLabel_[s];
            prog_.emit(b);
        }
        else
        {
            emitCondBr(inst, bb, LLVMGetSuccessor(inst, 0),
                       LLVMGetSuccessor(inst, 1));
        }
        return;
    }
    case LLVMSwitch:
        emitSwitch(inst, bb);
        return;
    case LLVMRet:
    {
        if (LLVMGetNumOperands(inst) > 0)
        {
            LLVMValueRef rv = LLVMGetOperand(inst, 0);
            if (isFloat(LLVMTypeOf(rv)))
                loadFloatOperand(rv, 0);
            else
                loadValue(rv, abi::kReturnReg);
        }
        Insn b;
        b.op = Op::Bra;
        b.label = epilogue_;
        prog_.emit(b);
        return;
    }
    case LLVMUnreachable:
    {
        Insn h;
        h.op = Op::Halt;
        prog_.emit(h);
        return;
    }
    case LLVMCall:
        emitCall(inst, inst);
        return;
    case LLVMSelect:
    {
        LLVMValueRef cval = LLVMGetOperand(inst, 0);
        LLVMValueRef tval = LLVMGetOperand(inst, 1);
        LLVMValueRef fval = LLVMGetOperand(inst, 2);
        if (isFloat(LLVMTypeOf(inst)))
        {
            // d = fval ; si (float)cval != 0 alors d = tval.
            // Les operandes float d'abord : une constante passe par r20.
            loadFloatOperand(fval, abi::kFloatScratch0);
            loadFloatOperand(tval, abi::kFloatScratch1);
            int c = loadOperand(cval, REG_SCRATCH0);
            Insn it;
            it.op = Op::FItoF;
            it.ra = abi::kFloatScratch2;
            it.rb = c;
            prog_.emit(it);
            Insn cm;
            cm.op = Op::FCMove;
            cm.ra = abi::kFloatScratch0;
            cm.rb = abi::kFloatScratch1;
            cm.rc = abi::kFloatScratch2;
            prog_.emit(cm);
            storeFloatResult(inst, abi::kFloatScratch0);
            return;
        }
        int c = loadOperand(cval, REG_SCRATCH0);
        int a = loadOperand(tval, REG_SCRATCH0 + 1);
        int b = loadOperand(fval, REG_SCRATCH0 + 2);
        int d = resultReg(inst, REG_SCRATCH0 + 3);
        ax_.move(d, b, isWide(LLVMTypeOf(inst)));
        Insn cm;
        cm.op = Op::CmoveNe;
        cm.size = isWide(LLVMTypeOf(inst)) ? 3 : 2;
        cm.ra = d;
        cm.rb = c;
        cm.rc = a;
        prog_.emit(cm);
        storeResult(inst, d);
        return;
    }
    case LLVMICmp:
    {
        // Si l'icmp n'est utilise que comme condition de branchement,
        // la branche compare deja directement ses operandes : inutile de
        // materialiser le booleen (se/slts/sltu) dans un registre mort.
        if (icmpOnlyFeedsBranches(inst))
            return;
        int a = loadOperand(LLVMGetOperand(inst, 0), REG_SCRATCH0);
        int b = loadOperand(LLVMGetOperand(inst, 1), REG_SCRATCH0 + 1);
        int d = resultReg(inst, REG_SCRATCH0 + 2);
        emitICmp(LLVMGetICmpPredicate(inst), d, a, b,
                 isWide(LLVMTypeOf(LLVMGetOperand(inst, 0))));
        storeResult(inst, d);
        return;
    }
    case LLVMFAdd:
    case LLVMFSub:
    case LLVMFMul:
    {
        if (!isFloat(LLVMTypeOf(inst)))
            fail("operation float attendue");
        loadFloatOperand(LLVMGetOperand(inst, 0), 0);
        loadFloatOperand(LLVMGetOperand(inst, 1), 1);
        Insn i;
        i.op = (op == LLVMFAdd) ? Op::FAdd
                                : (op == LLVMFSub ? Op::FSub : Op::FMul);
        i.ra = 0;
        i.rb = 0;
        i.rc = 1;
        prog_.emit(i);
        storeFloatResult(inst, 0);
        return;
    }
    case LLVMFDiv:
    {
        loadFloatOperand(LLVMGetOperand(inst, 0), 0);
        loadFloatOperand(LLVMGetOperand(inst, 1), 1);
        Insn d;
        d.op = Op::FDiv;
        d.rb = 0;
        d.rc = 1;
        prog_.emit(d);
        Insn s;
        s.op = Op::FSetef;
        s.ra = 0;
        prog_.emit(s);
        storeFloatResult(inst, 0);
        return;
    }
    case LLVMFNeg:
    {
        loadFloatOperand(LLVMGetOperand(inst, 0), 0);
        Insn i;
        i.op = Op::FNeg;
        i.ra = 1;
        i.rb = 0;
        prog_.emit(i);
        storeFloatResult(inst, 1);
        return;
    }
    case LLVMSIToFP:
    case LLVMUIToFP:
    {
        LLVMValueRef src = LLVMGetOperand(inst, 0);
        if (!isInt(LLVMTypeOf(src)) || intBits(LLVMTypeOf(src)) != 32)
            fail("conversion int -> float : seul i32 est supporte");
        int r = loadOperand(src, REG_SCRATCH0);
        Insn i;
        i.op = (op == LLVMSIToFP) ? Op::FItoF : Op::FUtF;
        i.ra = 0;
        i.rb = r;
        prog_.emit(i);
        storeFloatResult(inst, 0);
        return;
    }
    case LLVMFPToSI:
    case LLVMFPToUI:
    {
        if (intBits(LLVMTypeOf(inst)) != 32)
            fail("conversion float -> int : seul i32 est supporte");
        loadFloatOperand(LLVMGetOperand(inst, 0), 0);
        int d = resultReg(inst, REG_SCRATCH0);
        Insn i;
        i.op = (op == LLVMFPToSI) ? Op::FToI : Op::FToU;
        i.ra = d;
        i.rb = 0;
        prog_.emit(i);
        storeResult(inst, d);
        return;
    }
    case LLVMFCmp:
        emitFloatCmp(inst);
        return;
    case LLVMFPExt:
    case LLVMFPTrunc:
        fail("double non supporte");
    case LLVMFRem:
        fail("frem non supporte");
    case LLVMAdd:
    case LLVMSub:
    case LLVMAnd:
    case LLVMOr:
    case LLVMXor:
    case LLVMShl:
    case LLVMLShr:
    case LLVMAShr:
    case LLVMMul:
    case LLVMUDiv:
    case LLVMSDiv:
    case LLVMURem:
    case LLVMSRem:
    {
        LLVMTypeRef rt = LLVMTypeOf(inst);
        bool wide = isWide(rt);

        // add/sub avec un petit immediat : add.l d, src, imm
        if ((op == LLVMAdd || op == LLVMSub) && isInt(rt) &&
            intBits(rt) == 32)
        {
            auto getConst = [](LLVMValueRef v, int64_t &out) {
                if (LLVMGetValueKind(v) != LLVMConstantIntValueKind)
                    return false;
                LLVMTypeRef t = LLVMTypeOf(v);
                if (!isInt(t) || intBits(t) > 32)
                    return false;
                out = (int64_t)LLVMConstIntGetSExtValue(v);
                return true;
            };
            LLVMValueRef o0 = LLVMGetOperand(inst, 0);
            LLVMValueRef o1 = LLVMGetOperand(inst, 1);
            LLVMValueRef other = nullptr;
            int64_t c = 0, imm = 0;
            bool have = false;
            if (op == LLVMAdd)
            {
                if (getConst(o1, c)) { other = o0; imm = c; have = true; }
                else if (getConst(o0, c)) { other = o1; imm = c; have = true; }
            }
            else if (getConst(o1, c))
            {
                other = o0; imm = -c; have = true;
            }
            if (have && imm >= -(1LL << 31) && imm <= (1LL << 31) - 1)
            {
                int src = loadOperand(other, REG_SCRATCH0);
                int d = resultReg(inst, REG_SCRATCH0 + 2);
                Insn ii;
                ii.op = Op::AddI;
                ii.size = 2;
                ii.ra = d;
                ii.rb = src;
                ii.imm = imm;
                prog_.emit(ii);
                storeResult(inst, d);
                return;
            }
        }

        // and/or/xor avec un petit immediat : l'ISA accepte un eimm
        // 10 bits signe pour les operations a trois registres.
        if ((op == LLVMAnd || op == LLVMOr || op == LLVMXor) &&
            isInt(rt) && intBits(rt) == 32)
        {
            auto getConst = [](LLVMValueRef v, int64_t &out) {
                if (LLVMGetValueKind(v) != LLVMConstantIntValueKind)
                    return false;
                LLVMTypeRef t = LLVMTypeOf(v);
                if (!isInt(t) || intBits(t) > 32)
                    return false;
                out = (int64_t)LLVMConstIntGetSExtValue(v);
                return true;
            };
            LLVMValueRef o0 = LLVMGetOperand(inst, 0);
            LLVMValueRef o1 = LLVMGetOperand(inst, 1);
            LLVMValueRef other = nullptr;
            int64_t c = 0;
            bool have = false;
            if (getConst(o1, c))
            {
                other = o0;
                have = true;
            }
            else if (getConst(o0, c))
            {
                other = o1;
                have = true;
            }
            // and : imm signe 10 bits ; or/xor : imm positif pour ne pas
            // polluer les bits hauts d'une valeur 32 bits.
            bool inRange = (op == LLVMAnd) ? (c >= -512 && c <= 511)
                                           : (c >= 0 && c <= 511);
            if (have && inRange)
            {
                int src = loadOperand(other, REG_SCRATCH0);
                int d = resultReg(inst, REG_SCRATCH0 + 2);
                Insn ii;
                ii.op = (op == LLVMAnd) ? Op::And
                                        : (op == LLVMOr ? Op::Or : Op::Xor);
                ii.size = 2;
                ii.ra = d;
                ii.rb = src;
                ii.rc = -1; // immediat eimm
                ii.imm = c;
                prog_.emit(ii);
                storeResult(inst, d);
                return;
            }
        }

        // Decalage par un immediat : l'ISA accepte eimm pour lsl/lsr/asr,
        // ce qui evite de materialiser le compteur dans un registre.
        if ((op == LLVMShl || op == LLVMLShr || op == LLVMAShr) &&
            isInt(rt))
        {
            auto getShiftConst = [](LLVMValueRef v, int64_t &out) {
                if (LLVMGetValueKind(v) != LLVMConstantIntValueKind)
                    return false;
                LLVMTypeRef t = LLVMTypeOf(v);
                if (!isInt(t) || intBits(t) > 64)
                    return false;
                uint64_t u = LLVMConstIntGetZExtValue(v);
                if (u > 63)
                    return false;
                out = (int64_t)u;
                return true;
            };
            int64_t c = 0;
            if (getShiftConst(LLVMGetOperand(inst, 1), c))
            {
                // ashr i32 : pas de asr 32 bits dans la VM, on garde la
                // sequence lsr + remplissage de signe, mais avec des
                // decalages immediats quand c'est possible.
                if (op == LLVMAShr && intBits(rt) == 32)
                {
                    if (c >= 0 && c < 32)
                    {
                        int src = loadOperand(LLVMGetOperand(inst, 0),
                                              REG_SCRATCH0);
                        int d = resultReg(inst, REG_SCRATCH0 + 2);
                        if (c == 0)
                        {
                            Insn tr;
                            tr.op = Op::Adds;
                            tr.size = 2;
                            tr.ra = d;
                            tr.rb = src;
                            tr.rc = REG_ZERO;
                            prog_.emit(tr);
                        }
                        else
                        {
                            int s3 = REG_SCRATCH0 + 3;
                            Insn sg;
                            sg.op = Op::Slts;
                            sg.size = 2;
                            sg.ra = s3;
                            sg.rb = src;
                            sg.rc = REG_ZERO;
                            prog_.emit(sg);

                            Insn ng;
                            ng.op = Op::Subs;
                            ng.size = 2;
                            ng.ra = s3;
                            ng.rb = REG_ZERO;
                            ng.rc = s3;
                            prog_.emit(ng);

                            Insn l;
                            l.op = Op::Lsr;
                            l.size = 2;
                            l.ra = d;
                            l.rb = src;
                            l.rc = -1;
                            l.imm = (int)c;
                            prog_.emit(l);

                            Insn sh;
                            sh.op = Op::Lsl;
                            sh.size = 2;
                            sh.ra = s3;
                            sh.rb = s3;
                            sh.rc = -1;
                            sh.imm = 32 - (int)c;
                            prog_.emit(sh);

                            Insn tr;
                            tr.op = Op::Adds;
                            tr.size = 2;
                            tr.ra = s3;
                            tr.rb = s3;
                            tr.rc = REG_ZERO;
                            prog_.emit(tr);

                            Insn o;
                            o.op = Op::Or;
                            o.size = 2;
                            o.ra = d;
                            o.rb = d;
                            o.rc = s3;
                            prog_.emit(o);
                        }
                        storeResult(inst, d);
                        return;
                    }
                }
                else
                {
                    int src = loadOperand(LLVMGetOperand(inst, 0),
                                          REG_SCRATCH0);
                    int d = resultReg(inst, REG_SCRATCH0 + 2);
                    Insn ii;
                    ii.op = (op == LLVMShl) ? Op::Lsl
                                            : (op == LLVMLShr ? Op::Lsr
                                                              : Op::Asr);
                    ii.size = wide ? 3 : 2;
                    ii.ra = d;
                    ii.rb = src;
                    ii.rc = -1; // immediat eimm
                    ii.imm = (int)c;
                    prog_.emit(ii);
                    if (op == LLVMShl && !wide)
                    {
                        Insn tr;
                        tr.op = Op::Adds;
                        tr.size = 2;
                        tr.ra = d;
                        tr.rb = d;
                        tr.rc = REG_ZERO;
                        prog_.emit(tr);
                    }
                    storeResult(inst, d);
                    return;
                }
            }
        }

        int a = loadOperand(LLVMGetOperand(inst, 0), REG_SCRATCH0);
        int b = loadOperand(LLVMGetOperand(inst, 1), REG_SCRATCH0 + 1);
        int d = resultReg(inst, REG_SCRATCH0 + 2);

        switch (op)
        {
        case LLVMAdd:
        {
            Insn i;
            i.op = wide ? Op::Add : Op::Adds;
            i.size = wide ? 3 : 2;
            i.ra = d;
            i.rb = a;
            i.rc = b;
            prog_.emit(i);
            break;
        }
        case LLVMSub:
        {
            Insn i;
            i.op = wide ? Op::Sub : Op::Subs;
            i.size = wide ? 3 : 2;
            i.ra = d;
            i.rb = a;
            i.rc = b;
            prog_.emit(i);
            break;
        }
        case LLVMAnd:
        case LLVMOr:
        case LLVMXor:
        {
            Insn i;
            i.op = (op == LLVMAnd) ? Op::And
                                   : (op == LLVMOr ? Op::Or : Op::Xor);
            i.size = wide ? 3 : 2;
            i.ra = d;
            i.rb = a;
            i.rc = b;
            prog_.emit(i);
            break;
        }
        case LLVMShl:
        {
            if (wide)
            {
                emitShift64(d, a, b, true);
                break;
            }
            Insn i;
            i.op = Op::Lsl;
            i.size = 2;
            i.ra = d;
            i.rb = a;
            i.rc = b;
            prog_.emit(i);
            Insn tr;
            tr.op = Op::Adds;
            tr.size = 2;
            tr.ra = d;
            tr.rb = d;
            tr.rc = REG_ZERO;
            prog_.emit(tr);
            break;
        }
        case LLVMLShr:
        {
            if (wide)
            {
                emitShift64(d, a, b, false);
                break;
            }
            Insn i;
            i.op = Op::Lsr;
            i.size = 2;
            i.ra = d;
            i.rb = a;
            i.rc = b;
            prog_.emit(i);
            break;
        }
        case LLVMAShr:
            if (wide)
            {
                Insn i;
                i.op = Op::Asr;
                i.size = 3;
                i.ra = d;
                i.rb = a;
                i.rc = b;
                prog_.emit(i);
                break;
            }
            emitAShr(d, a, b);
            break;
        case LLVMMul:
        {
            Insn i;
            i.op = Op::Mul;
            i.size = wide ? 3 : 2;
            i.rb = a;
            i.rc = b;
            prog_.emit(i);
            Insn g;
            g.op = Op::GetmdP;
            g.ra = d;
            prog_.emit(g);
            break;
        }
        case LLVMUDiv:
        {
            Insn i;
            i.op = Op::Divu;
            i.size = wide ? 3 : 2;
            i.rb = a;
            i.rc = b;
            prog_.emit(i);
            Insn g;
            g.op = Op::GetmdQ;
            g.ra = d;
            prog_.emit(g);
            break;
        }
        case LLVMSDiv:
        {
            Insn i;
            i.op = Op::Div;
            i.size = wide ? 3 : 2;
            i.rb = a;
            i.rc = b;
            prog_.emit(i);
            Insn g;
            g.op = Op::GetmdQ;
            g.ra = d;
            prog_.emit(g);
            break;
        }
        case LLVMURem:
        case LLVMSRem:
        {
            Insn i;
            i.op = (op == LLVMURem) ? Op::Divu : Op::Div;
            i.size = wide ? 3 : 2;
            i.rb = a;
            i.rc = b;
            prog_.emit(i);
            int q = REG_SCRATCH0 + 3;
            while (q == a || q == b || q == d)
                ++q;
            Insn g;
            g.op = Op::GetmdQ;
            g.ra = q;
            prog_.emit(g);

            Insn m;
            m.op = Op::Mul;
            m.size = wide ? 3 : 2;
            m.rb = q;
            m.rc = b;
            prog_.emit(m);
            Insn gp;
            gp.op = Op::GetmdP;
            gp.ra = q;
            prog_.emit(gp);
            Insn s;
            s.op = wide ? Op::Sub : Op::Subs;
            s.size = wide ? 3 : 2;
            s.ra = d;
            s.rb = a;
            s.rc = q;
            prog_.emit(s);
            break;
        }
        default:
            break;
        }

        if (isInt(rt) && intBits(rt) < 32)
            emitMask(d, d, intBits(rt));
        storeResult(inst, d);
        return;
    }
    case LLVMTrunc:
    {
        LLVMTypeRef rt = LLVMTypeOf(inst);
        int a = loadOperand(LLVMGetOperand(inst, 0), REG_SCRATCH0);
        int d = resultReg(inst, REG_SCRATCH0 + 2);
        emitMask(d, a, isInt(rt) ? intBits(rt) : 32);
        storeResult(inst, d);
        return;
    }
    case LLVMZExt:
    {
        LLVMTypeRef st = LLVMTypeOf(LLVMGetOperand(inst, 0));
        LLVMTypeRef rt = LLVMTypeOf(inst);
        int a = loadOperand(LLVMGetOperand(inst, 0), REG_SCRATCH0);
        int d = resultReg(inst, REG_SCRATCH0 + 2);
        if (d != a)
            ax_.move(d, a, isWide(rt));
        if (isInt(st) && intBits(st) < 32)
            emitMask(d, d, intBits(st));
        if (isInt(rt) && intBits(rt) < 32)
            emitMask(d, d, intBits(rt));
        storeResult(inst, d);
        return;
    }
    case LLVMSExt:
    {
        LLVMTypeRef st = LLVMTypeOf(LLVMGetOperand(inst, 0));
        int a = loadOperand(LLVMGetOperand(inst, 0), REG_SCRATCH0);
        int d = resultReg(inst, REG_SCRATCH0 + 2);
        if (d != a)
            ax_.move(d, a);
        if (isInt(st))
        {
            unsigned w = intBits(st);
            if (w == 1)
            {
                Insn s;
                s.op = Op::Subs;
                s.size = 2;
                s.ra = d;
                s.rb = REG_ZERO;
                s.rc = d;
                prog_.emit(s);
            }
            else if (w == 8 || w == 16 || w == 32)
            {
                Insn s;
                s.op = Op::Adds;
                s.size = (w == 8) ? 0 : (w == 16 ? 1 : 2);
                s.ra = d;
                s.rb = d;
                s.rc = REG_ZERO;
                prog_.emit(s);
            }
            else
            {
                fail("sext depuis une largeur non supportee");
            }
        }
        if (isWide(LLVMTypeOf(inst)))
            emitSExt32To64(d, d);
        storeResult(inst, d);
        return;
    }
    case LLVMBitCast:
    case LLVMPtrToInt:
    case LLVMIntToPtr:
    case LLVMAddrSpaceCast:
    case LLVMFreeze:
    {
        LLVMValueRef src = LLVMGetOperand(inst, 0);
        LLVMTypeRef rt = LLVMTypeOf(inst);
        bool sf = isFloat(LLVMTypeOf(src));
        bool rf = isFloat(rt);
        if (sf || rf)
        {
            if (sf && rf)
            {
                loadFloatOperand(src, abi::kFloatScratch0);
                storeFloatResult(inst, abi::kFloatScratch0);
            }
            else if (sf)
            {
                // float -> bits entiers via le slot temporaire.
                loadFloatOperand(src, abi::kFloatScratch0);
                Insn st;
                st.op = Op::Fst;
                st.size = 2;
                st.rb = abi::kFloatScratch0;
                st.rc = REG_SP;
                st.imm = (int64_t)constTmpOff_;
                st.frameOff = (int)constTmpOff_;
                prog_.emit(st);

                int d = resultReg(inst, REG_SCRATCH0 + 2);
                Insn ld;
                ld.op = Op::Ldu;
                ld.size = 2;
                ld.ra = d;
                ld.rb = REG_ZERO;
                ld.rc = REG_SP;
                ld.imm = (int64_t)constTmpOff_;
                ld.frameOff = (int)constTmpOff_;
                prog_.emit(ld);
                storeResult(inst, d);
            }
            else
            {
                // bits entiers -> float.
                int a = loadOperand(src, REG_SCRATCH0);
                Insn st;
                st.op = Op::St;
                st.size = 2;
                st.rb = a;
                st.rc = REG_SP;
                st.imm = (int64_t)constTmpOff_;
                st.frameOff = (int)constTmpOff_;
                prog_.emit(st);

                int fr = floatRegFor(inst);
                int d = fr >= 0 ? fr : abi::kFloatScratch0;
                Insn ld;
                ld.op = Op::Fld;
                ld.size = 2;
                ld.ra = d;
                ld.rb = REG_ZERO;
                ld.rc = REG_SP;
                ld.imm = (int64_t)constTmpOff_;
                ld.frameOff = (int)constTmpOff_;
                prog_.emit(ld);
                storeFloatResult(inst, d);
            }
            return;
        }
        int a = loadOperand(src, REG_SCRATCH0);
        int d = resultReg(inst, REG_SCRATCH0 + 2);
        if (d != a)
            ax_.move(d, a, isWide(rt));
        storeResult(inst, d);
        return;
    }
    case LLVMExtractValue:
    case LLVMInsertValue:
        fail("extractvalue/insertvalue non supporte (structs par valeur)");
    default:
        fail("instruction LLVM non supportee (opcode " +
             std::to_string((int)op) + ") dans " + valueName(inst));
    }
}

} // namespace dsc
