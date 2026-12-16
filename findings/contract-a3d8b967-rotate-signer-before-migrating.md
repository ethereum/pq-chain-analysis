---
id: contract-a3d8b967-rotate-signer-before-migrating
format: 2
title: USDC order contract's oracle keys must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Signed orders stop when an oracle account takes real code; the administrator can add a new oracle
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa3d8b9674f316964970ba2f7311bf47354250174'
  code: bytecode
  code_url: https://etherscan.io/address/0xa3d8b9674f316964970ba2f7311bf47354250174#code
  proxy_of: '0x1e826d60876f78331a1c7f3401244a96e761cad6'
  copies: 1
  upgradeable: 'yes'
  admin: '0x340d84ebb127681556ce6974e718049cf4a77640'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new oracle key with setOracleAddress and remove the old one before an oracle's account moves to real
  code.
evidence_level: bytecode
checks:
- id: only-mpc
  bytecode: '0x1e826d60876f78331a1c7f3401244a96e761cad6'
  has: 33600090815260cc602052604090205460ff16151560011461054e57
  says: the order function requires the caller to be flagged in the approved-sender mapping
  for:
  - what
- id: ecrecover
  bytecode: '0x1e826d60876f78331a1c7f3401244a96e761cad6'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: oracle-check
  bytecode: '0x1e826d60876f78331a1c7f3401244a96e761cad6'
  has: 5b6001600160a01b038116600090815260cd602052604090205490915060ff1661073257
  says: the recovered address is looked up in the oracle mapping and the order reverts if it is not flagged
  for:
  - evidence-1
  - justification
  - what
- id: oracle-msg
  bytecode: '0x1e826d60876f78331a1c7f3401244a96e761cad6'
  has: 60126024820152716e6f74206f7261636c652061646472657373
  says: the revert reason is 'not oracle address'
  for:
  - evidence-1
- id: usdc-transfer
  bytecode: '0x1e826d60876f78331a1c7f3401244a96e761cad6'
  has: 60c9546107b2906001600160a01b03168a8a610da956
  says: after the checks the code sends the token stored in slot 0xc9 with transfer
  for:
  - what
- id: set-oracle
  bytecode: '0x1e826d60876f78331a1c7f3401244a96e761cad6'
  has: 60ce546001600160a01b0316331461043b57
  says: setOracleAddress checks that the caller is the administrator in slot 0xce before writing the oracle mapping
  for:
  - action
  - evidence-2
  - justification
- id: set-oracle-sel
  selector: '0x1e826d60876f78331a1c7f3401244a96e761cad6'
  fn: setOracleAddress(address,bool)
  says: the implementation has setOracleAddress
  for:
  - notes
- id: admin
  call: '0xa3d8b9674f316964970ba2f7311bf47354250174'
  fn: administrator()(address)
  is: '0x14e515f7a72AdBb56f3e3f5eA13830E624D37D82'
  says: the administrator at the block is 0x14e515f7
  for:
  - action
  - evidence-2
  - justification
- id: admin-live
  code: '0x14e515f7a72adbb56f3e3f5ea13830e624d37d82'
  is: delegation
  says: the administrator is an account with an EIP-7702 delegation, so it can still send transactions
  for:
  - action
- id: usdc-zero
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa3d8b9674f316964970ba2f7311bf47354250174'
  is: 0
  says: the proxy holds no USDC
  for:
  - what
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa3d8b9674f316964970ba2f7311bf47354250174'
  is: 0
  says: the proxy holds no ETH
  for:
  - what
- id: oracle-set
  storage: '0xa3d8b9674f316964970ba2f7311bf47354250174'
  slot: '0x37adf094b0e903749df899c659a0b6f7d13a8ca9578bc11b84d7eb14cf4530e0'
  is: 1
  says: 0x3884350c is flagged in the oracle mapping (slot 0xcd)
  for:
  - evidence-3
  - what
- id: oracle-not-sender
  storage: '0xa3d8b9674f316964970ba2f7311bf47354250174'
  slot: '0x5126be8405437b9d00d4c90d9e60aea83fb287d36f2b9d8c3e41a7eef66beaec'
  is: 0
  says: 0x3884350c is not an approved sender (slot 0xcc)
  for:
  - notes
- id: sender-set
  storage: '0xa3d8b9674f316964970ba2f7311bf47354250174'
  slot: '0x6f2f078eeb8ee3ecced138c0fae8e0ec19e71a6734beeedaf8dd0da306395013'
  is: 1
  says: 0x22a8f85e is flagged in the approved-sender mapping (slot 0xcc)
  for:
  - evidence-3
  - what
- id: sender-not-oracle
  storage: '0xa3d8b9674f316964970ba2f7311bf47354250174'
  slot: '0x7d85eec45a6933e067095f38b05392295509850de3c9bd5857f2d41a8d45091a'
  is: 0
  says: 0x22a8f85e is not an oracle (slot 0xcd)
  for:
  - notes
- id: oracle-code
  code: '0x3884350ce7e5f6dc2b2aa57d456f133b59c124a0'
  is: empty
  says: the oracle account has no code
  for:
  - what
- id: sender-nonce
  nonce: '0x22a8f85edfaa46664ae97c79ff22cf2a1f97216e'
  is: 0
  says: the approved sender has never sent a transaction
  for:
  - what
- id: oracle-log
  logs: '0xa3d8b9674f316964970ba2f7311bf47354250174'
  topic: '0x610f8538fdbaca54b0396718ca44bdf89b0a42d0435f3e8e8c8e52ec5ffe9ea4'
  from: 18570000
  to: 18570999
  count: 1
  has: 3884350ce7e5f6dc2b2aa57d456f133b59c124a0
  says: setOracleAddress flagged 0x3884350c at block 18,570,215
  for:
  - evidence-3
- id: sender-log
  logs: '0xa3d8b9674f316964970ba2f7311bf47354250174'
  topic: '0xa25aff25575d7151db8c4bb1c072773dd5289c2f60a655385151c672523ae489'
  from: 18570000
  to: 18570999
  count: 1
  has: 22a8f85edfaa46664ae97c79ff22cf2a1f97216e
  says: the sender setter flagged 0x22a8f85e at block 18,570,214
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: reader-125, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rated INFORMATIONAL: breaks only if an oracle moves its account to code, and the administrator
    can add another with setOracleAddress; stays a candidate on unverified code. On the refuter''s point, the card
    now names an approved sender rather than the only one.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show order 0x1956c245 needs an oracle flagged in mapping 0xcd via ecrecover; setOracleAddress is admin-gated; node shows 0x3884350c flagged, admin 0x14e515f7."
  claims: "8ea6733dbe803681fccc8f3133fe19e19a1a3d96a515c295ddbe9ee928132b7f"
related: []
---

## What happens

This contract sends USDC on an order that an approved sender submits, signed by a listed oracle key. If oracle 0x3884350c moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. An approved sender, 0x22a8f85e, has sent no transaction; the proxy holds no USDC or ETH.

## Evidence

- The [implementation code](https://etherscan.io/address/0x1e826d60876f78331a1c7f3401244a96e761cad6#code) recovers the order's signer with ECDSA and reverts with "not oracle address" unless it is listed.
- The [administrator](https://etherscan.io/address/0x14e515f7a72adbb56f3e3f5ea13830e624d37d82) can add or remove oracles through setOracleAddress.
- [Oracle 0x3884350c](https://etherscan.io/address/0x3884350ce7e5f6dc2b2aa57d456f133b59c124a0) is flagged in the oracle list; [sender 0x22a8f85e](https://etherscan.io/address/0x22a8f85edfaa46664ae97c79ff22cf2a1f97216e) in the approved-sender list.

## Reviewer notes

### Mechanism

The proxy runs unverified implementation 0x1e826d60. Function 0x1956c245 (nonReentrant, whenNotPaused) requires msg.sender to be flagged in mapping slot 0xcc (revert 'only mpc'), checks the recipient and expiry, builds a hash over 'FAST', the chain id, the arguments and address(this), applies the Ethereum Signed Message prefix and recovers the signer with ECDSA (precompile 0x01 via STATICCALL with all gas). The recovered address must be flagged in mapping slot 0xcd (revert 'not oracle address'); the order id is then marked in mapping 0xcb (revert 'repeated order' if reused) and USDC is sent from the contract with transfer. setOracleAddress(address,bool) (0x111772c9) writes mapping 0xcd and is gated to the administrator (slot 0xce); 0x8c6ab973 does the same for the mpc senders. administrator() and owner() both return 0x14e515f7, an account with an EIP-7702 delegation and nonce 81; it also owns the ProxyAdmin 0x340d84eb. At the block, oracle mapping 0xcd flags 0x3884350ce7e5f6dc2b2aa57d456f133b59c124a0 (set by event 0x610f8538 at block 18,570,215) and sender mapping 0xcc flags 0x22a8f85edfaa46664ae97c79ff22cf2a1f97216e (event 0xa25aff25 at block 18,570,214); each other mapping reads 0 for the other address. Both accounts have no code and nonce 0: the sender has never sent a transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for oracles with code: neither 0x1626ba7e nor 0x20c13b0b appears in the implementation code.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards GAS, so the higher price breaks nothing by itself.
- Ruled out: the administrator as an oracle: the two address-to-bool getters return false for it.

### Questions

- Are 0x3884350c and 0x22a8f85e the only oracle and the only approved sender over the proxy's life? An outside log listing says so; the node only re-reads narrow ranges.
- Who holds the oracle key (the team or an outside service)?
- Does the proxy hold any unpriced token, and what does withdrawDust (0x41f4a959) let the administrator move?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
