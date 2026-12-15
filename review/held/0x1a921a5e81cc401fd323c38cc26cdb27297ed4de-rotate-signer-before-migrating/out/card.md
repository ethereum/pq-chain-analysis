[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Frooties whitelist mint stops if its signer's account takes real code

Contract: Frooties 0x1a921a5e81cc401fd323c38cc26cdb27297ed4de
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1a921a5e81cc401fd323c38cc26cdb27297ed4de#code)

Why this severity: Breaks only if the whitelist signer moves to real code; the admin can replace that key first.

What happens: Frooties lets buyers mint when a stored whitelist signer signs their address with ECDSA. If that signer's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. Public minting is open at the block at the same price, so buyers can still mint directly.

What the team can do: Replace the whitelist signer with setGovernance before that signer's account moves to real code.

Evidence:
- [whitelistMint](https://etherscan.io/address/0x1a921a5e81cc401fd323c38cc26cdb27297ed4de#code) recovers the signature with ecrecover and requires it to match the stored whitelistSigner.
- [setGovernance](https://etherscan.io/address/0x1a921a5e81cc401fd323c38cc26cdb27297ed4de#code) lets the admin, an account without code, replace the whitelist signer.
