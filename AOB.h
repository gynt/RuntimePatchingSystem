#pragma once

namespace AOB {
	DWORD Scan(char* content, char* mask, DWORD min, DWORD max);

	//Consider: https://github.com/CvX/hadesmem
	DWORD FindPattern(DWORD dwAddress, DWORD dwLen, BYTE* bMask, char* szMask);
	DWORD Find(std::string ucp_aob);
	// The first two matches in the executable sections of the main module (0 if none).
	// Returns false when the headers or an executable section of the main module cannot be read.
	bool FindInMainModule(std::string ucp_aob_spec, DWORD& first, DWORD& second);
	DWORD FindInRange(std::string ucp_aob_spec, DWORD min, DWORD max);
}