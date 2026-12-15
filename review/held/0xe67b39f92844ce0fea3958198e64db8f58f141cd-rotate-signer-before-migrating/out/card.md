[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Billionaire Bears: set a signer and replace it before it takes real code

Contract: BEAR 0xe67b39f92844ce0fea3958198e64db8f58f141cd
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe67b39f92844ce0fea3958198e64db8f58f141cd#code)

Why this severity: Nothing breaks unless the signer moves to real code; the owner can set or replace the key first.

What happens: In the whitelist phase the mint accepts only a pass signed by one stored key, which the owner replaces. At this block the sale is off, no bear was ever minted and the signer is unset; the owner can set both. A signer whose account takes real code is refused, so whitelist mints fail until replaced.

What the team can do: Set a whitelist signer whose account has no real code, and replace it with changeSigner before it takes real code.

Evidence:
- [mintBEAR](https://repo.sourcify.dev/contracts/full_match/1/0xe67b39f92844ce0fea3958198e64db8f58f141cd/) recovers the pass with ecrecover and accepts only the stored signer.
- [changeSigner](https://repo.sourcify.dev/contracts/full_match/1/0xe67b39f92844ce0fea3958198e64db8f58f141cd/) replaces that key; the owner that calls it is an account with no code.
- The [contract](https://etherscan.io/address/0xe67b39f92844ce0fea3958198e64db8f58f141cd#readContract) reports the sale off and a total supply of zero at this block.
