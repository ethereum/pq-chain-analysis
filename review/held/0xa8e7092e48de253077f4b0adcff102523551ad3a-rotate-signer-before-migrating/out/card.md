[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Deadly Ducks mint signers must rotate their keys before taking real code

Contract: ERC721RandomizedCollectionV2 0xa8e7092e48de253077f4b0adcff102523551ad3a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489#code)

Why this severity: Works until a signing account takes real code; the owner can replace the mint signer, but not the upgrade's key.

What happens: Deadly Ducks mints against an ECDSA signature from its owner or a stored alternate signer the owner can replace; 19 of 3,333 minted, none revealed. A signer with real code is refused; an EIP-7702 delegation keeps working. That key also signs the proxy's upgrades, its address fixed in code.

What the team can do: Replace the alternate signer before it takes real code, and keep that key code-free: the proxy's upgrade needs its signature.

Evidence:
- [mint and mintAllow](https://etherscan.io/address/0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489#code) recover the signer with ECDSA and accept only the owner or the stored alternate signer.
- [setAltSigner](https://etherscan.io/address/0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489#code) replaces the alternate signer; only the owner, an account without code that has sent transactions, can call it.
- The alternate signer at the block is [0x1BAA…6c52](https://etherscan.io/address/0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52), an account without code, and the proxy's upgrade needs its signature.
