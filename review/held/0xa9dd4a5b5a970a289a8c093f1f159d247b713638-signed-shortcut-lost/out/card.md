[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Metal token holders lose the signed permit when the account takes real code

Contract: Metal 0xa9dd4a5b5a970a289a8c093f1f159d247b713638
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0xa9dd4a5b5a970a289a8c093f1f159d247b713638#code)

Why this severity: Permit dies for a holder whose account takes real code; direct approve stays, nothing locks: a migration notice.

What happens: Metal (MTL) is a token whose holder can set an allowance by signed permit or direct approve. Permit reverts unless the recovered signer equals the owner argument; an account taking real code loses permit, keeps approve. An EIP-7702 delegation still recovers, so only real code breaks the path.

What the team can do: (left empty)

Evidence:
- [permit](https://etherscan.io/address/0xa9dd4a5b5a970a289a8c093f1f159d247b713638#code) recovers the signature and reverts with an invalid-signer error unless the signer equals the owner argument.
- [The recovery call](https://etherscan.io/address/0xa9dd4a5b5a970a289a8c093f1f159d247b713638#code) forwards all remaining gas, not a fixed amount, so the cost rise cannot stop it for lack of gas.
- The whole 78,588,888 MTL supply sits in the [owner account](https://etherscan.io/address/0x55accb849ea8385ecb223e94995ed1bca8074426), which has no code today.
