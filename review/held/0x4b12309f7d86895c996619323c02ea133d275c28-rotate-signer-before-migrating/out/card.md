[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Brighter vault's PnL signer must rotate its key before moving to real code

Contract: unnamed 0x4b12309f7d86895c996619323c02ea133d275c28
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, the operator's own
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x4b12309f7d86895c996619323c02ea133d275c28#code)

Why this severity: Breaks only if the signer account moves to real code; the owner can set a new signer first.

What happens: This Brighter vault settles an epoch only with a profit-and-loss report signed by its stored PnL signer, an ordinary account that is also its owner and bot. If that account takes real code, the report stops verifying; an EIP-7702 delegation keeps working.

What the team can do: Set a new PnL signer with setTradingPnlSigner before moving the owner and signer account to real code.

Evidence:
- [The vault's code](https://etherscan.io/address/0x0b502e1f8c7a342e09ff360e610f622b433b9028#code) recovers the report's signer with ECDSA and reverts unless it equals the stored PnL signer.
- [The vault](https://etherscan.io/address/0x4b12309f7d86895c996619323c02ea133d275c28#readProxyContract) names one ordinary account as its owner, PnL signer and bot.
