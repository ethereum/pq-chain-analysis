---
id: digixreserve-c8a66fe9-rotate-signer-before-migrating
format: 2
title: Signing operator must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the operator's account takes real code; the admin can replace the operator.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8a66fe965f4e1f009c1a43f5c61ae2672dfcfbb'
  name: DigixReserve
  code: verified
  code_url: https://etherscan.io/address/0xc8a66fe965f4e1f009c1a43f5c61ae2672dfcfbb#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd0643bc0d0c879f175556509dbcee9373379d5c3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xc8a66fe965f4e1f009c1a43f5c61ae2672dfcfbb'
  file: DigixReserve.sol
  line: 283
  has: contract DigixReserve is KyberReserveInterface, Withdrawable, Utils {
  says: the contract's declared name
  for:
  - name
- id: setpf
  source: '0xc8a66fe965f4e1f009c1a43f5c61ae2672dfcfbb'
  file: DigixReserve.sol
  line: 343
  has: require(verifySignature(keccak256(blockNumber, nonce, ask1KDigix, bid1KDigix), v, r, s));
  says: setPriceFeed requires verifySignature to pass
  for:
  - what
- id: ecr
  source: '0xc8a66fe965f4e1f009c1a43f5c61ae2672dfcfbb'
  file: DigixReserve.sol
  line: 559
  has: address signer = ecrecover(hash, v, r, s);
  says: verifySignature recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: lookup
  source: '0xc8a66fe965f4e1f009c1a43f5c61ae2672dfcfbb'
  file: DigixReserve.sol
  line: 560
  has: return operators[signer];
  says: the recovered address is looked up in the operator mapping
  for:
  - evidence-1
  - justification
  - what
- id: ops
  call: '0xc8a66fe965f4e1f009c1a43f5c61ae2672dfcfbb'
  fn: getOperators()(address[])
  is:
  - '0xd0643BC0D0C879F175556509dbcEe9373379D5C3'
  says: the operator list at the block
  for:
  - what
- id: admin
  call: '0xc8a66fe965f4e1f009c1a43f5c61ae2672dfcfbb'
  fn: admin()(address)
  is: '0xd0643BC0D0C879F175556509dbcEe9373379D5C3'
  says: the admin is the same address as the operator
  for:
  - justification
  - what
- id: op-code
  code: '0xd0643bc0d0c879f175556509dbcee9373379d5c3'
  is: empty
  says: the operator account holds no code
  for:
  - what
- id: op-nonce
  nonce: '0xd0643bc0d0c879f175556509dbcee9373379d5c3'
  min: 1
  says: the operator account has sent transactions
  for:
  - what
- id: add-guard
  call: '0xc8a66fe965f4e1f009c1a43f5c61ae2672dfcfbb'
  fn: addOperator(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts: true
  says: addOperator reverts for a caller that is not the admin
  for:
  - justification
  - what
- id: add-ok
  call: '0xc8a66fe965f4e1f009c1a43f5c61ae2672dfcfbb'
  from: '0xd0643BC0D0C879F175556509dbcEe9373379D5C3'
  reverts: false
  says: the same call from the admin passes
  data: '0x9870d7fe0000000000000000000000000000000000000000000000000000000000000001'
  for:
  - justification
  - what
- id: rm
  source: '0xc8a66fe965f4e1f009c1a43f5c61ae2672dfcfbb'
  file: DigixReserve.sol
  line: 230
  has: function removeOperator (address operator) public onlyAdmin {
  says: removeOperator is guarded by the admin check
  for:
  - what
- id: feed
  call: '0xc8a66fe965f4e1f009c1a43f5c61ae2672dfcfbb'
  fn: getPriceFeed()(uint256,uint256,uint256,uint256)
  is:
  - '0'
  - '0'
  - '0'
  - '0'
  says: the stored feed block, nonce, ask and bid all read 0
  for:
  - what
- id: g-nonce
  source: '0xc8a66fe965f4e1f009c1a43f5c61ae2672dfcfbb'
  file: DigixReserve.sol
  line: 339
  has: require(nonce > prevNonce);
  says: the call needs a nonce above the stored one
  for:
  - what
- id: g-drift
  source: '0xc8a66fe965f4e1f009c1a43f5c61ae2672dfcfbb'
  file: DigixReserve.sol
  line: 340
  has: require(blockNumber + maxBlockDrift > block.number);
  says: the call needs a block number within maxBlockDrift of the current block
  for:
  - what
- id: g-future
  source: '0xc8a66fe965f4e1f009c1a43f5c61ae2672dfcfbb'
  file: DigixReserve.sol
  line: 341
  has: require(blockNumber <= block.number);
  says: the block number may not be in the future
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
- who: r-0xc8a66fe9, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until the operator''s account takes real code; the admin can replace
    the operator. (candidate); the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed by a source line or call the node returned; the card is a candidate and states what it reads (feed nonce 0, nonce and block guards) and leaves maxBlockDrift as an open question, so it claims no live or closed state."
  claims: "be9ba86e0b5827009f7ce20acd38da2615af81928d4dd7098679382c44e1958e"
related: []
---

## What happens

setPriceFeed takes an ECDSA-signed price feed; the recovered address must be an operator. The list reads one address, the admin's, with no code and sent transactions. The admin adds and removes operators. The feed's stored nonce reads 0; the call also needs a higher nonce and a recent block number.

## Evidence

- [verifySignature](https://etherscan.io/address/0xc8a66fe965f4e1f009c1a43f5c61ae2672dfcfbb#code) recovers the signer with ecrecover and returns whether it is an operator.

## Reviewer notes

### Mechanism

setpf: setPriceFeed reads the stored feed (feed), requires a higher nonce (g-nonce), a block number within maxBlockDrift of the current block (g-drift) and not in the future (g-future), then passes the signature to verifySignature (ecr, lookup), which recovers an address with ecrecover and returns the operator mapping value for it. ops/admin/op-code/op-nonce read the current operator, admin and that account. add-guard/add-ok/rm show the admin guards operator changes.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The block number and nonce are inputs of the signed message; maxBlockDrift has no getter and is not read here, so the card states no live or closed state.

### Questions

- maxBlockDrift is an internal variable with no getter and was not read at the block; the nonce and block number are caller inputs, so whether a valid signed feed can be submitted is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
