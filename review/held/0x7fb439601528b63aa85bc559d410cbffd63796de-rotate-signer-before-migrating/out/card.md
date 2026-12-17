[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
MBLK deposits and collections stop if their signer moves to real code

Contract: MBLKVesting 0x7fb439601528b63aa85bc559d410cbffd63796de
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x7fb439601528b63aa85bc559d410cbffd63796de#code)

Why this severity: Works until an approved signer's account takes real code; the owner can approve a new signer first.

What happens: Users deposit and collect MBLK with a signature from an owner-approved signer; two keys without code are approved. If a signer's account takes real code, its signatures stop counting; EIP-7702 delegation still works. The owner can approve a new signer; the owner and admins can also move the tokens.

What the team can do: Approve a new signer with updateSignerStatus before moving an approved signer's account to real code.

Evidence:
- [DepositFunds and CollectFunds](https://etherscan.io/address/0x7fb439601528b63aa85bc559d410cbffd63796de#code) accept a signature only if ECDSA recovers an approved signer.
- [updateSignerStatus](https://etherscan.io/address/0x7fb439601528b63aa85bc559d410cbffd63796de#code) lets the owner, an account without code, approve or remove signers.
- The [contract](https://etherscan.io/address/0x7fb439601528b63aa85bc559d410cbffd63796de#code) is not paused and holds 1,156,450 MBLK, which AdminTransfer can also move out.
