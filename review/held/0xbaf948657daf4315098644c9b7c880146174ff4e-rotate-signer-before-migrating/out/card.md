[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Claims stop validating if the issuer's management key takes real code

Contract: ClaimIssuer 0xbaf948657daf4315098644c9b7c880146174ff4e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xbaf948657daf4315098644c9b7c880146174ff4e#code)

Why this severity: A 7702 delegation keeps working; an account taking real code breaks the claims it signs, and a key can be added first.

What happens: A claim is valid only when its signature recovers to a key this issuer holds for signing claims. Its one key is a management key whose account holds an EIP-7702 delegation. If that account takes real code, the claims it signs stop validating; a new key can be added first.

What the team can do: Add a separate claim key with addKey from the management account before it takes real code, and re-sign the claims it issued.

Evidence:
- [isClaimValid](https://eth.blockscout.com/address/0xbaf948657daf4315098644c9b7c880146174ff4e?tab=contract) recovers the signer with ecrecover, requires claim purpose 3 and an unrevoked signature.
- [The account of its one key](https://etherscan.io/address/0x5979d0e5a7e6ab00dfa857daea1349a58f8668ea) holds an EIP-7702 delegation, so its claims still validate, and it can add a replacement key.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) returns nothing for an account with real code; an EIP-7702 delegation still recovers.
