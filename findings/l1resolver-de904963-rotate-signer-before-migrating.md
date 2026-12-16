---
id: l1resolver-de904963-rotate-signer-before-migrating
format: 2
title: Approved signers must be rotated before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures are recovered with ECDSA and matched to approved addresses; the owner can replace approved
  addresses.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31'
  name: L1Resolver
  code: verified
  code_url: https://etherscan.io/address/0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4caaeee090e6a1cbd355c2fe996e25844924e520'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner approve a new signer with addSigners and remove the old one with removeSigner before that
  signer's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31'
  file: src/L1/L1Resolver.sol
  line: 23
  has: contract L1Resolver is
  says: the contract is named L1Resolver
  for:
  - name
- id: verify
  source: '0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31'
  file: src/lib/SignatureVerifier.sol
  lines:
  - 29
  - 34
  has: address signer = ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig);
  says: the whole verify function recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: callback
  source: '0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31'
  file: src/L1/L1Resolver.sol
  lines:
  - 191
  - 195
  has: if (!signers[signer]) revert InvalidSigner();
  says: resolveWithProof reverts unless the recovered address is approved in signers
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31'
  file: src/L1/L1Resolver.sol
  line: 107
  has: function addSigners(address[] calldata signers_) external onlyOwner {
  says: addSigners is owner-guarded
  for:
  - action
  - justification
- id: remove
  source: '0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31'
  file: src/L1/L1Resolver.sol
  line: 119
  has: function removeSigner(address signer) external onlyOwner {
  says: removeSigner is owner-guarded
  for:
  - action
  - justification
- id: owner
  call: '0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31'
  fn: owner()(address)
  is: '0x4CAAeEe090E6a1cbD355c2FE996e25844924e520'
  says: the owner address at the block
  for:
  - action
  - justification
- id: ownercode
  code: '0x4caaeee090e6a1cbd355c2fe996e25844924e520'
  is: empty
  says: the owner address has empty code
  for:
  - action
- id: deploylog
  logs: '0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31'
  topic: '0xf0c86dfb7b670da451b3fbaafd9115373f8c42c5db463a2ca764520a57c7f9b1'
  from: 20420641
  to: 20420641
  has: 0ae910afa602f5460c4a6edec98a4f429901fae2
  says: an AddedSigners log of the creation block lists this address
  for:
  - what
- id: approved
  call: '0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31'
  fn: signers(address)(bool)
  args:
  - '0x0ae910afa602f5460c4a6edec98a4f429901fae2'
  is: true
  says: the address is approved in the signers mapping at the block
  for:
  - what
- id: signercode
  code: '0x0ae910afa602f5460c4a6edec98a4f429901fae2'
  is: empty
  says: the approved address has empty code
  for:
  - what
- id: signernonce
  nonce: '0x0ae910afa602f5460c4a6edec98a4f429901fae2'
  is: 0
  says: the approved address has sent no transactions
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
- who: r-0xde904963, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures are recovered with ECDSA and matched to approved addresses; the
    owner can replace approved addresses.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof (L1Resolver.sol:191-195) reverts unless ECDSA-recovered signer is in signers; approved signer 0x0ae9... has empty code, nonce 0; addSigners/removeSigner are onlyOwner (EOA)."
  claims: "641d87f3792e14375e729ae168c5473ac7f7ecff988fdb2c46ce93a2847759c8"
related: []
---

## What happens

A signed response is accepted when its signature recovers, with ECDSA, to an address in the signers mapping. An address approved at deployment (creation-block AddedSigners log) has empty code and nonce 0.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31#code) recovers the signer of the response and reverts unless that address is approved.

## Reviewer notes

### Mechanism

verify recovers the signer with ECDSA (check verify) and resolveWithProof requires the recovered address in the signers mapping (callback). addSigners and removeSigner change that mapping behind onlyOwner (add, remove); owner reads an address with empty code (owner, ownercode). The constructor's AddedSigners log lists an approved address (deploylog, approved) whose code is empty and whose nonce is 0 (signercode, signernonce).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The signer list is read from one log only (deploylog): later AddedSigners or RemovedSigner events were not scanned, so other approved addresses are not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
