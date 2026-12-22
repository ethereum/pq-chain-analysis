[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Golden Key Society's whitelist mints fail if the signer takes real code

Contract: GoldenKeySociety 0xe317e195493a5fee488929b3ec7a9ac05ee1800e
Found by: ecrecover-caller-census · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe317e195493a5fee488929b3ec7a9ac05ee1800e#code)

Why this severity: A notice: whitelist mints fail once the signer key's account takes real code, and the key cannot be replaced.

Not fixed by the amended EIP-8151: third-party

What happens: Whitelist mints need a signature from one signer key, set at deployment. If that key's account takes real code, its signatures fail unless it vouches; EIP-7702 delegations still work. Minters send signatures; a failed one loses the mint while public sale is shut, and they cannot make the key vouch.

What the team can do: Deploy a successor with a new signer key before that key's account takes real code; this contract cannot change its key.

Evidence:
- [The verified source](https://etherscan.io/address/0xe317e195493a5fee488929b3ec7a9ac05ee1800e#code): the key is set in the constructor (line 1184) and compared at line 1225.
- [The owner's account](https://etherscan.io/address/0x0084b4fe8c84fc8971607338c8aad1f56a6e4eaa) is live. At this block the mint is paused and both sales are shut; the owner can reopen them.
- [The amended EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md): an account with real code returns no address unless it vouches for the call.
