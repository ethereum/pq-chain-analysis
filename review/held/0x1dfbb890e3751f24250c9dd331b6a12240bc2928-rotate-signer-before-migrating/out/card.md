[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Reward claims stop if the signer key moves its account to real code

Contract: EtherWithdraw 0x1dfbb890e3751f24250c9dd331b6a12240bc2928
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x20562d27198b52ac6085949cf6bb589816aa9184#code)

Why this severity: Breaks only if the signer's account takes real code; the owner can replace the signer first.

What happens: This contract pays ETH rewards to a caller who shows a signature of one stored signer key over the caller, amount and nonce. If that key's account takes real code, every claim fails; an EIP-7702 delegation keeps working. Claims are switched on, and the contract holds no ETH.

What the team can do: Replace the signer with setSigner before the signer key's account moves to real code.

Evidence:
- [claimRewards](https://etherscan.io/address/0x20562d27198b52ac6085949cf6bb589816aa9184#code) recovers the signature with ecrecover and compares it with the stored signer.
- The [owner](https://etherscan.io/address/0x7ddfde7054739f3336debd4f73eb8ccc4c666faf) can replace the signer with setSigner and take the ETH out with withdraw.
