[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
TelePay owner's signed trading shortcut stops once its account takes real code

Contract: TelePay 0x9647b14c71def559de3259dbfcf3eae82f59f1b6
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9647b14c71def559de3259dbfcf3eae82f59f1b6#code)

Why this severity: The signed shortcut stops for an owner account with real code; the direct call does the same, so nothing is locked.

What happens: TelePay is an ERC-20 token; its owner enables trading by direct call or by an ECDSA signature, and trading is already enabled at the block. Under EIP-8151 the signed path stops working once the owner account takes real code; the direct call still works, and an EIP-7702 delegation keeps working.

What the team can do: Call enableTrading directly if the owner account takes real code; the signed enableTradingWithPermit path then reverts.

Evidence:
- [enableTradingWithPermit](https://etherscan.io/address/0x9647b14c71def559de3259dbfcf3eae82f59f1b6#code) recovers the signer with ecrecover and requires it to equal the owner.
- [enableTrading](https://etherscan.io/address/0x9647b14c71def559de3259dbfcf3eae82f59f1b6#code) sets the same two flags and requires the caller to be the owner.
