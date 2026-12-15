# The card, as a reader sees it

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

# Sentences of What happens

- what-1: This contract sends USDC on an order that an approved sender submits, signed by a listed oracle key.  (checks: only-mpc, ecrecover, oracle-check, usdc-transfer)
- what-2: If oracle 0x3884350c moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working.  (checks: ecrecover, oracle-check, oracle-set, oracle-code)
- what-3: An approved sender, 0x22a8f85e, has sent no transaction; the proxy holds no USDC or ETH.  (checks: sender-set, sender-nonce, usdc-zero, eth-zero)

# Other parts and their checks

- evidence-1: checks ecrecover, oracle-check, oracle-msg
- evidence-2: checks set-oracle, admin
- evidence-3: checks oracle-set, sender-set, oracle-log, sender-log
- justification: checks oracle-check, set-oracle, admin
- action: checks set-oracle, admin, admin-live
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] only-mpc: the order function requires the caller to be flagged in the approved-sender mapping
    {"bytecode": "0x1e826d60876f78331a1c7f3401244a96e761cad6", "has": "33600090815260cc602052604090205460ff16151560011461054e57"}
    found: present in 6,504 bytes
- [ok] ecrecover: the code calls the ecrecover precompile with all remaining gas
    {"bytecode": "0x1e826d60876f78331a1c7f3401244a96e761cad6", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 6,504 bytes
- [ok] oracle-check: the recovered address is looked up in the oracle mapping and the order reverts if it is not flagged
    {"bytecode": "0x1e826d60876f78331a1c7f3401244a96e761cad6", "has": "5b6001600160a01b038116600090815260cd602052604090205490915060ff1661073257"}
    found: present in 6,504 bytes
- [ok] oracle-msg: the revert reason is 'not oracle address'
    {"bytecode": "0x1e826d60876f78331a1c7f3401244a96e761cad6", "has": "60126024820152716e6f74206f7261636c652061646472657373"}
    found: present in 6,504 bytes
- [ok] usdc-transfer: after the checks the code sends the token stored in slot 0xc9 with transfer
    {"bytecode": "0x1e826d60876f78331a1c7f3401244a96e761cad6", "has": "60c9546107b2906001600160a01b03168a8a610da956"}
    found: present in 6,504 bytes
- [ok] set-oracle: setOracleAddress checks that the caller is the administrator in slot 0xce before writing the oracle mapping
    {"bytecode": "0x1e826d60876f78331a1c7f3401244a96e761cad6", "has": "60ce546001600160a01b0316331461043b57"}
    found: present in 6,504 bytes
- [ok] set-oracle-sel: the implementation has setOracleAddress
    {"selector": "0x1e826d60876f78331a1c7f3401244a96e761cad6", "fn": "setOracleAddress(address,bool)"}
    found: 0x111772c9 present
- [ok] admin: the administrator at the block is 0x14e515f7
    {"call": "0xa3d8b9674f316964970ba2f7311bf47354250174", "fn": "administrator()(address)", "is": "0x14e515f7a72AdBb56f3e3f5eA13830E624D37D82"}
    found: 0x14e515f7a72adbb56f3e3f5ea13830e624d37d82
- [ok] admin-live: the administrator is an account with an EIP-7702 delegation, so it can still send transactions
    {"code": "0x14e515f7a72adbb56f3e3f5ea13830e624d37d82", "is": "delegation"}
    found: delegation, 23 bytes, delegated to 0x80296ff8d1ed46f8e3c7992664d13b833504c2bb
- [ok] usdc-zero: the proxy holds no USDC
    {"call": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "fn": "balanceOf(address)(uint256)", "args": ["0xa3d8b9674f316964970ba2f7311bf47354250174"], "is": 0}
    found: 0
- [ok] eth-zero: the proxy holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xa3d8b9674f316964970ba2f7311bf47354250174"], "is": 0}
    found: 0
- [ok] oracle-set: 0x3884350c is flagged in the oracle mapping (slot 0xcd)
    {"storage": "0xa3d8b9674f316964970ba2f7311bf47354250174", "slot": "0x37adf094b0e903749df899c659a0b6f7d13a8ca9578bc11b84d7eb14cf4530e0", "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] oracle-not-sender: 0x3884350c is not an approved sender (slot 0xcc)
    {"storage": "0xa3d8b9674f316964970ba2f7311bf47354250174", "slot": "0x5126be8405437b9d00d4c90d9e60aea83fb287d36f2b9d8c3e41a7eef66beaec", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] sender-set: 0x22a8f85e is flagged in the approved-sender mapping (slot 0xcc)
    {"storage": "0xa3d8b9674f316964970ba2f7311bf47354250174", "slot": "0x6f2f078eeb8ee3ecced138c0fae8e0ec19e71a6734beeedaf8dd0da306395013", "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] sender-not-oracle: 0x22a8f85e is not an oracle (slot 0xcd)
    {"storage": "0xa3d8b9674f316964970ba2f7311bf47354250174", "slot": "0x7d85eec45a6933e067095f38b05392295509850de3c9bd5857f2d41a8d45091a", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] oracle-code: the oracle account has no code
    {"code": "0x3884350ce7e5f6dc2b2aa57d456f133b59c124a0", "is": "empty"}
    found: empty, 0 bytes
- [ok] sender-nonce: the approved sender has never sent a transaction
    {"nonce": "0x22a8f85edfaa46664ae97c79ff22cf2a1f97216e", "is": 0}
    found: 0
- [ok] oracle-log: setOracleAddress flagged 0x3884350c at block 18,570,215
    {"logs": "0xa3d8b9674f316964970ba2f7311bf47354250174", "topic": "0x610f8538fdbaca54b0396718ca44bdf89b0a42d0435f3e8e8c8e52ec5ffe9ea4", "from": 18570000, "to": 18570999, "count": 1, "has": "3884350ce7e5f6dc2b2aa57d456f133b59c124a0"}
    found: 1 logs in blocks 18,570,000 to 18,570,999, the last in block 18,570,215
- [ok] sender-log: the sender setter flagged 0x22a8f85e at block 18,570,214
    {"logs": "0xa3d8b9674f316964970ba2f7311bf47354250174", "topic": "0xa25aff25575d7151db8c4bb1c072773dd5289c2f60a655385151c672523ae489", "from": 18570000, "to": 18570999, "count": 1, "has": "22a8f85edfaa46664ae97c79ff22cf2a1f97216e"}
    found: 1 logs in blocks 18,570,000 to 18,570,999, the last in block 18,570,214
