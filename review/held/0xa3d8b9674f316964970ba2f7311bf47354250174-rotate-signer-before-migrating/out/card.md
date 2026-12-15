[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
USDC order contract's oracle keys must be replaced before moving to real code

Contract: unnamed 0xa3d8b9674f316964970ba2f7311bf47354250174
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0xa3d8b9674f316964970ba2f7311bf47354250174#code)

Why this severity: Signed orders stop when an oracle account takes real code; the administrator can add a new oracle first.

What happens: This contract sends USDC on an order that an approved sender submits, signed by a listed oracle key. If oracle 0x3884350c moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. An approved sender, 0x22a8f85e, has sent no transaction; the proxy holds no USDC or ETH.

What the team can do: Add a new oracle key with setOracleAddress and remove the old one before an oracle's account moves to real code.

Evidence:
- The [implementation code](https://etherscan.io/address/0x1e826d60876f78331a1c7f3401244a96e761cad6#code) recovers the order's signer with ECDSA and reverts with "not oracle address" unless it is listed.
- The [administrator](https://etherscan.io/address/0x14e515f7a72adbb56f3e3f5ea13830e624d37d82) can add or remove oracles through setOracleAddress.
- [Oracle 0x3884350c](https://etherscan.io/address/0x3884350ce7e5f6dc2b2aa57d456f133b59c124a0) is flagged in the oracle list; [sender 0x22a8f85e](https://etherscan.io/address/0x22a8f85edfaa46664ae97c79ff22cf2a1f97216e) in the approved-sender list.
