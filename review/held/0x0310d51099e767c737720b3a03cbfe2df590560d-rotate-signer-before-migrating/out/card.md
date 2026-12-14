[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
CUBEING's mint signer must be replaced before that account takes real code

Contract: CUBEING 0x0310d51099e767c737720b3a03cbfe2df590560d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 4 transactions in 90 days
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x0310d51099e767c737720b3a03cbfe2df590560d#code)

Why this severity: The mint's signer is one stored key; if its account takes real code, signed mints fail until the owner replaces it.

What happens: CUBEING mints NFTs in timed phases; a phase can demand a signature. That signature must recover the stored signer, which the owner can replace. A signer that takes real code stops recovering, so signed mints fail until a new key is set. No phase is open now; the owner can reopen the last window.

What the team can do: Replace the stored signer with setSigner before the signer's account takes real code.

Evidence:
- The stored signer is 0x8860293eda844b03123e640e3f9711afccec6acf, an account with no code; setSigner, owner-only, replaces it. [Code](https://etherscan.io/address/0x792e72c78c006f72be6551d72ef2bbb637042118#code)
- With a phase open and its signature flag set, a valid signature by another key reverts INVALID SIGNER; with the flag clear the same call skips the check. [Calls](https://etherscan.io/address/0x0310d51099e767c737720b3a03cbfe2df590560d#readContract)
- mint reverts with No valid phase now: every phase window has closed, and the owner can move the last one into the future. [Phases](https://etherscan.io/address/0x0310d51099e767c737720b3a03cbfe2df590560d#readContract)
