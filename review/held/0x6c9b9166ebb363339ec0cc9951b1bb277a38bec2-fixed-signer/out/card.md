[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Withdrawals stop if the fixed signing key's account takes real code

Contract: EEEMoney 0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2
Found by: ecrecover-caller-census · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2#code)

Why this severity: Nothing breaks until the key's account takes real code; the key is fixed in the contract and users cannot make it vouch.

Not fixed by the amended EIP-8151: no-vouch

What happens: Registered users withdraw with a signature that recovers to the stored key, set in the constructor and never replaced. If the key's account takes real code, withdrawals fail: callers cannot make the key vouch; warming does not help. It is locked with no ETH at the block; the owner can unlock.

What the team can do: (left empty)

Evidence:
- The [verified source](https://etherscan.io/address/0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2#code) compares the recovered address with the stored key (lines 242-245) and requires a registered caller (line 247).
- The [same source](https://etherscan.io/address/0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2#code) sets the key in the constructor (line 87); no other function assigns it. An EIP-7702 delegation still works.
- The [key's address](https://etherscan.io/address/0x979330F7aaFd4e757066a70c4DbFAAC8423cF8b0) has no code at the block and is not a registered user here or in the old contract, so a registered user sends the call.
