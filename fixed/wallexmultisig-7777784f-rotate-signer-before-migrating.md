---
id: wallexmultisig-7777784f-rotate-signer-before-migrating
format: 2
title: WallexMultisig owners must rotate keys before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures are recovered with ECDSA and matched to stored owners, which are accounts with no code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7777784f2ef34b492f5eb7892488781d17277777'
  name: WallexMultisig
  code: verified
  code_url: https://etherscan.io/address/0x7777784f2ef34b492f5eb7892488781d17277777#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x7777784f2ef34b492f5eb7892488781d17277777'
  file: contracts/WallexMultisig.sol
  line: 15
  has: contract WallexMultisig is IMultisig, EIP712 {
  says: the contract declaration
  for:
  - name
- id: body
  source: '0x7777784f2ef34b492f5eb7892488781d17277777'
  file: contracts/WallexMultisig.sol
  lines:
  - 81
  - 139
  has: function executeTransaction(
  says: the whole executeTransaction function
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x7777784f2ef34b492f5eb7892488781d17277777'
  file: contracts/WallexMultisig.sol
  line: 100
  has: address signer = _recoverSigner(txHash, _signatures[i]);
  says: each signature is recovered to a signer address
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x7777784f2ef34b492f5eb7892488781d17277777'
  file: contracts/WallexMultisig.sol
  line: 205
  has: return ECDSA.recover(_hash, _signature);
  says: the recovery is the ECDSA library call
  for:
  - what
- id: thr
  call: '0x7777784f2ef34b492f5eb7892488781d17277777'
  fn: threshold()(uint8)
  is: 2
  says: threshold reads 2
  for:
  - what
- id: thr-decl
  source: '0x7777784f2ef34b492f5eb7892488781d17277777'
  file: contracts/WallexMultisig.sol
  line: 29
  has: uint8 public threshold;
  says: threshold is a public variable
  for:
  - what
- id: owners
  call: '0x7777784f2ef34b492f5eb7892488781d17277777'
  fn: getOwners()(address[])
  is:
  - '0x000000f3FbA795E99e2702B5900edAA4714E7777'
  - '0x00000735AC3dc03D3328fCA99030387a10A77777'
  says: the owner set read at the block
  for:
  - justification
  - what
- id: owners-decl
  source: '0x7777784f2ef34b492f5eb7892488781d17277777'
  file: contracts/WallexMultisig.sol
  line: 178
  has: function getOwners() external view returns (address[] memory) {
  says: getOwners returns the owner list
  for:
  - what
- id: code1
  code: '0x000000f3fba795e99e2702b5900edaa4714e7777'
  is: empty
  says: first owner has no code
  for:
  - justification
  - what
- id: code2
  code: '0x00000735ac3dc03d3328fca99030387a10a77777'
  is: empty
  says: second owner has no code
  for:
  - justification
  - what
- id: nonce1
  nonce: '0x000000f3fba795e99e2702b5900edaa4714e7777'
  is: 0
  says: first owner has sent no transaction
  for:
  - what
- id: nonce2
  nonce: '0x00000735ac3dc03d3328fca99030387a10a77777'
  is: 0
  says: second owner has sent no transaction
  for:
  - what
- id: nonce-call
  call: '0x7777784f2ef34b492f5eb7892488781d17277777'
  fn: nonce()(uint32)
  is: 0
  says: the contract's transaction counter reads 0
  for:
  - what
- id: nonce-decl
  source: '0x7777784f2ef34b492f5eb7892488781d17277777'
  file: contracts/WallexMultisig.sol
  line: 32
  has: uint32 public nonce;
  says: nonce is a public variable
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7777784f2ef34b492f5eb7892488781d17277777'
  is: 0
  says: ETH balance reads 0
  for:
  - what
- id: add-owner
  source: '0x7777784f2ef34b492f5eb7892488781d17277777'
  file: contracts/WallexMultisig.sol
  line: 144
  has: function addOwner(address newOwner) external multisigOnly {
  says: addOwner header
  for:
  - evidence-2
- id: guard
  source: '0x7777784f2ef34b492f5eb7892488781d17277777'
  file: contracts/WallexMultisig.sol
  line: 43
  has: if (msg.sender != address(this)) {
  says: the multisig guard reverts unless the caller is the contract itself
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x7777784f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures are recovered with ECDSA and matched to stored owners, which
    are accounts with no code.; the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeTransaction (WallexMultisig.sol:81-139) ECDSA-recovers signers and matches _owners (line 103); owners read with no code, nonce 0; addOwner is multisigOnly; no pause or end flag."
  claims: "a1ccf0c3aab4c6cdafde2157c0424937b6c0edda1e0d19a8c6cc6fb1c70cf724"
related: []
---

## What happens

executeTransaction recovers each signature with ECDSA and runs the call once threshold owners match. Threshold reads 2; getOwners returns two accounts with no code that have sent no transaction. Its nonce and ETH balance read 0.

## Evidence

- [executeTransaction](https://etherscan.io/address/0x7777784f2ef34b492f5eb7892488781d17277777#code) recovers each signature and checks the owner set.
- [addOwner](https://etherscan.io/address/0x7777784f2ef34b492f5eb7892488781d17277777#code) requires the caller to be the contract itself.

## Reviewer notes

### Mechanism

body shows the whole executeTransaction; recover shows the recovery call and ecdsa the library call; the owner set is read by owners with code1, code2, nonce1 and nonce2 for each account; add-owner and guard show the setter header and its caller line.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: deadline: line 89 of body requires a deadline later than the block time; the deadline is an argument, read by no check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: addOwner is multisigOnly (msg.sender == address(this)); the mechanical pass's probed caller was a single owner, refused as expected. Holds (the real path is a threshold-signed executeTransaction).
