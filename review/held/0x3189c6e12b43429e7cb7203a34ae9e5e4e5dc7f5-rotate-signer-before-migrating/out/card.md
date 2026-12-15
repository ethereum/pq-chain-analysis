[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Safe owner loses off-chain signing if its account takes real code

Contract: GnosisSafeProxy 0x3189c6e12b43429e7cb7203a34ae9e5e4e5dc7f5
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5#code)

Why this severity: Off-chain owner signatures stop counting once the owner's account has real code; on-chain approval still works.

What happens: This Safe 1.3.0 wallet has one owner, an ordinary account, and a threshold of one; it has executed no transaction yet. It accepts the owner's ECDSA signature, which stops counting if that account takes real code; an EIP-7702 delegation keeps working, and the owner can still approve on chain.

What the team can do: Before moving the owner account to real code, approve Safe transactions on chain with approveHash or by sending them yourself.

Evidence:
- [checkNSignatures](https://etherscan.io/address/0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5#code) recovers the signer with ecrecover and requires it to be a stored owner.
- [The same function](https://etherscan.io/address/0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5#code) accepts an owner that sent the transaction itself or approved its hash with approveHash.
