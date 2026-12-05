
#include <stdlib.h>
#include <cstdio>

void* loadFile(const char* filename,int &sz)
{
	int fileSize;
	FILE* file = fopen(filename, "rb");
	if (file == NULL)
	{
		fprintf(stderr, "Impossible to open the file : %s\n", filename);
		return NULL;
	}

	fseek(file, 0, SEEK_END);
	fileSize = ftell(file);
	fseek(file, 0, SEEK_SET);

	if (fileSize <= 0)
	{
		fprintf(stderr, "Empty file: %s\n", filename);
		fclose(file);
		return NULL;
	}

	char* buffer = (char*)malloc(fileSize);
	if (buffer == NULL)
	{
		fprintf(stderr, "Memory allocation error :%s /%d\n",filename,fileSize);
		fclose(file);
		return NULL;
	}

	int bytesRead = fread(buffer, 1, fileSize, file);
	if(bytesRead != fileSize)
	{
		fprintf(stderr, "Error reading file : %s\n", filename);
		fclose(file);
		free(buffer);
		return NULL;
	}

	fclose(file);

	sz = fileSize;

	return buffer;
}
