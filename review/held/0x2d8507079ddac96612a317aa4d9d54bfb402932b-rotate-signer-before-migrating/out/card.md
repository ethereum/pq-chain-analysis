[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Token claims stop if the oracle key's account moves to real code

Contract: ETHClaim 0x2d8507079ddac96612a317aa4d9d54bfb402932b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2d8507079ddac96612a317aa4d9d54bfb402932b#code)

Why this severity: Nothing breaks unless the oracle's account takes real code, and the owner can replace the oracle key first.

What happens: This contract pays out a token, named MockTEST, to a recipient when one stored oracle key signs the claim with ECDSA. If the oracle's account moves to real code, claims stop until the owner sets a new key; an EIP-7702 delegation keeps working. The owner can also withdraw the tokens.

What the team can do: Replace the oracle key with setOracle before the oracle's account moves to real code.

Evidence:
- [claim](https://etherscan.io/address/0x2d8507079ddac96612a317aa4d9d54bfb402932b#code) recovers the signer with ECDSA and reverts unless it is the stored oracle.
- The [owner](https://etherscan.io/address/0xb590964de90e21279cd4638088efbbaa8cdaa56f) can replace the oracle with setOracle and withdraw any token with recoverERC20.
