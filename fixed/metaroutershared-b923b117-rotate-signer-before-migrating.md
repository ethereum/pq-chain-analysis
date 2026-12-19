---
id: metaroutershared-b923b117-rotate-signer-before-migrating
format: 2
title: Stored signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A signer that takes real code stops matching; setSigner replaces the stored key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb923b1177e0745b498761b618f230f49cc3ecb8c'
  name: MetaRouterShared
  code: verified
  code_url: https://etherscan.io/address/0xb923b1177e0745b498761b618f230f49cc3ecb8c#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Rotate the stored signer with setSigner before its account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xb923b1177e0745b498761b618f230f49cc3ecb8c'
  file: src/meta-router/MetaRouterShared.sol
  line: 39
  has: contract MetaRouterShared is
  says: the contract's name
  for:
  - name
- id: ecdsa
  source: '0xb923b1177e0745b498761b618f230f49cc3ecb8c'
  file: src/meta-router/MetaRouterShared.sol
  line: 104
  has: require(ecrecover(hash, v, r, s) == signer, "invalid signature");
  says: the recovered address must equal signer
  for:
  - evidence-1
  - justification
  - what
- id: exec
  source: '0xb923b1177e0745b498761b618f230f49cc3ecb8c'
  file: src/meta-router/MetaRouterShared.sol
  line: 154
  has: function execute(Call[] calldata calls, uint deadline, bytes32 partnerId, uint nonce, bytes32 _extraData)
    external verifySig
  says: execute carries verifySig
  for:
  - what
- id: exeth
  source: '0xb923b1177e0745b498761b618f230f49cc3ecb8c'
  file: src/meta-router/MetaRouterShared.sol
  line: 134
  has: function executeEth(Call[] calldata calls, uint deadline, bytes32 partnerId, uint nonce, bytes32 _extraData)
    external payable verifySig
  says: executeEth carries verifySig
  for:
  - what
- id: set
  source: '0xb923b1177e0745b498761b618f230f49cc3ecb8c'
  file: src/meta-router/MetaRouterShared.sol
  lines:
  - 88
  - 91
  has: function setSigner(address _signer) external {
  says: setSigner assigns the signer
  for:
  - action
  - justification
- id: guard
  source: '0xb923b1177e0745b498761b618f230f49cc3ecb8c'
  file: src/meta-router/MetaRouterShared.sol
  line: 89
  has: require(msg.sender == admin);
  says: the caller must be the admin
  for:
  - evidence-1
  - justification
- id: signer
  call: '0xb923b1177e0745b498761b618f230f49cc3ecb8c'
  fn: signer()(address)
  is: '0xB222dA0F9c22AD2aDdCb0b0d6b150f398E44157A'
  says: the stored signer
  for:
  - what
- id: sigcode
  code: '0xb222da0f9c22ad2addcb0b0d6b150f398e44157a'
  is: delegation
  target: '0xaec9d6a9fb5446627debfcbbcda8bbc851541ef7'
  says: the signer holds an EIP-7702 delegation
  for:
  - what
- id: signonce
  nonce: '0xb222da0f9c22ad2addcb0b0d6b150f398e44157a'
  is: 12
  says: the signer's nonce reads 12
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb923b1177e0745b498761b618f230f49cc3ecb8c'
  is: '0'
  says: the router's ETH balance
  for:
  - what
- id: mod
  source: '0xb923b1177e0745b498761b618f230f49cc3ecb8c'
  file: src/meta-router/MetaRouterShared.sol
  lines:
  - 93
  - 106
  has: uint dataLen = msg.data.length - 65;
  says: the verifySig modifier reads the last 65 bytes of the call data as the signature and requires the recovered
    address to equal signer
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xb923b117, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-114, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A signer that takes real code stops matching; setSigner replaces the stored
    key.; the refuter was agree, with no objections.'
- who: "reader-114"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: verifySig on execute/executeEth (MetaRouterShared.sol:93-106,134,154), setSigner admin guard (88-91), delegation and nonce 12 read, 0 ETH read."
  claims: "bfc0af1e408d449714e76947071cc124f12562d0ecbcca83882313fb238e80ef"
related: []
---

## What happens

execute and executeEth require ecrecover of the call data's last 65 bytes to equal the stored signer. The stored signer's account holds an EIP-7702 delegation and its nonce reads 12. The router holds 0 ETH.

## Evidence

- [The modifier](https://etherscan.io/address/0xb923b1177e0745b498761b618f230f49cc3ecb8c#code) compares the ecrecover result with signer; the setSigner line requires msg.sender == admin.

## Reviewer notes

### Mechanism

ecdsa and exec/exeth show the signed entries use the verifySig modifier; set and guard show the setter.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch is not written about: only the ecdsa line is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
