#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include "AX.h"

#define IO_CORE_CTRL    0x000000UL
#define IO_GPU          0x010000UL
#define IO_SOUND        0x020000UL
#define IO_CSR          0x030000UL
#define IO_CONSOLE      0x0F0000UL    /* console de test, libre apres les CSR */
#define IO_CONSOLE_SIZE 0x00010000UL  /* 64 Ko */
#define IO_BASE         0x40000000UL

#define CSR_SIZE        0x00010000UL    /* 64 Ko */
#define CSR_BANK_SIZE   0x800UL
#define CSR_BANK(n)     (CSR_BASE + (n) * CSR_BANK_SIZE)

/* --- Système / identification --- */
#define CSR_CTRL_BASE        CSR_BANK(0)    /* reset, scratch, bus_errors */
#define CSR_IDENT_BASE       CSR_BANK(1)    /* identifier_mem (chaîne d'ID SoC) */
#define CSR_GIT_BASE         CSR_BANK(2)    /* hash du commit / version */
#define CSR_DNA_BASE         CSR_BANK(3)    /* ID unique du FPGA */
#define CSR_ICAP_BASE        CSR_BANK(4)    /* reconfiguration FPGA */
#define CSR_XADC_BASE        CSR_BANK(5)    /* température, tensions */

/* --- Console, timers, interruptions --- */
#define CSR_UART_BASE        CSR_BANK(6)
#define CSR_UART_PHY_BASE    CSR_BANK(7)    /* tuning_word (baudrate) */
#define CSR_TIMER0_BASE      CSR_BANK(8)
#define CSR_TIMER1_BASE      CSR_BANK(9)
#define CSR_WDT_BASE         CSR_BANK(10)   /* watchdog */
#define CSR_RTC_BASE         CSR_BANK(11)

/* --- GPIO, bus série --- */
#define CSR_LEDS_BASE        CSR_BANK(12)
#define CSR_SWITCHES_BASE    CSR_BANK(13)
#define CSR_GPIO_BASE        CSR_BANK(14)
#define CSR_I2C_BASE         CSR_BANK(15)
#define CSR_SPI_MASTER_BASE  CSR_BANK(16)
#define CSR_SPIFLASH_BASE    CSR_BANK(17)   /* flash SPI (config + XIP) */
#define CSR_PWM_BASE         CSR_BANK(18)

/* --- Mémoire DDR --- */
#define CSR_SDRAM_BASE       CSR_BANK(19)   /* dfii : init/calibration */
#define CSR_DDRPHY_BASE      CSR_BANK(20)

/* --- Stockage --- */
#define CSR_SDCARD_CORE_BASE CSR_BANK(21)
#define CSR_SDCARD_PHY_BASE  CSR_BANK(22)
#define CSR_SDBLOCK2MEM_BASE CSR_BANK(23)   /* DMA SD -> RAM */
#define CSR_SDMEM2BLOCK_BASE CSR_BANK(24)   /* DMA RAM -> SD */

/* --- Réseau --- */
#define CSR_ETHPHY_BASE      CSR_BANK(25)   /* MDIO, reset PHY */
#define CSR_ETHMAC_BASE      CSR_BANK(26)

/* --- Vidéo / son --- */
#define CSR_VIDEO_VTG_BASE   CSR_BANK(27)   /* timings (hres, vres, sync) */
#define CSR_VIDEO_FB_BASE    CSR_BANK(28)   /* adresse framebuffer, DMA */
#define CSR_I2S_BASE         CSR_BANK(29)   /* audio */

/* --- Réserve --- */
#define CSR_EXT0_BASE        CSR_BANK(30)
#define CSR_EXT1_BASE        CSR_BANK(31)

static uint32_t io_mem[0x100000];

void ax_io(int rw, uint32_t addr,uint32_t data)
{
    if (addr < IO_BASE)
        return;

    uint32_t off = addr - IO_BASE;

    // Conserve une copie des ecritures IO (lecture/ecriture memoire simulee).
    if (off < sizeof(io_mem))
    {
        if (rw == 2)
            io_mem[off >> 2] = data;
    }

    // Console de test : chaque ecriture affiche "slot valeur".
    // Les slots sont des mots de 32 bits a partir de IO_CONSOLE.
    if (off >= IO_CONSOLE && off < IO_CONSOLE + IO_CONSOLE_SIZE)
    {
        if (rw == 2)
        {
            uint32_t slot = (off - IO_CONSOLE) >> 2;

            printf("%u %d\n", slot, (int32_t)data);
            fflush(stdout);
        }
    }
}