---
id: foxconnect-b453ba76-rotate-signer-before-migrating
format: 2
title: FoxConnect signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed batches stop passing if the signer's account takes real code; the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb453ba76d9ca952115e9e32ca069c96e846c5d9d'
  name: FoxConnect
  code: verified
  code_url: https://etherscan.io/address/0xb453ba76d9ca952115e9e32ca069c96e846c5d9d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0cb401073876352fd3d23ed05f3dd74b4e649a33'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Replace the signer with setSignerAddress before the signer's account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xb453ba76d9ca952115e9e32ca069c96e846c5d9d'
  file: FoxConnect.sol
  line: 248
  has: address signer = ECDSA.recover(hash, _v, _r, _s);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xb453ba76d9ca952115e9e32ca069c96e846c5d9d'
  file: FoxConnect.sol
  line: 250
  has: require(signer == signerAddress,
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xb453ba76d9ca952115e9e32ca069c96e846c5d9d'
  file: FoxConnect.sol
  line: 336
  has: function setSignerAddress(address _signerAddress) public onlyOwner
  says: the signer is replaced by an owner-only function
  for:
  - action
  - justification
  - what
- id: setter-owner
  call: '0xb453ba76d9ca952115e9e32ca069c96e846c5d9d'
  fn: setSignerAddress(address)()
  args:
  - '0x00000000000000000000000000000000000000a1'
  from: '0x0Cb401073876352fd3D23ED05F3DD74b4E649A33'
  is: []
  says: a call from the owner account succeeds
  for:
  - action
  - justification
  - what
- id: setter-other
  call: '0xb453ba76d9ca952115e9e32ca069c96e846c5d9d'
  fn: setSignerAddress(address)()
  args:
  - '0x00000000000000000000000000000000000000a1'
  from: '0x00000000000000000000000000000000000000b2'
  reverts_with: '0x118cdaa700000000000000000000000000000000000000000000000000000000000000b2'
  says: a call from another address reverts
  for:
  - action
  - justification
  - what
- id: signer
  call: '0xb453ba76d9ca952115e9e32ca069c96e846c5d9d'
  fn: getSignerAddress()(address)
  args: []
  is: '0x11084c82563aBcbbfA14F739b0CcA72cd5D356CB'
  says: the stored signer
  for:
  - what
- id: ops-gate
  source: '0xb453ba76d9ca952115e9e32ca069c96e846c5d9d'
  file: FoxConnect.sol
  line: 208
  has: multiSendOperatorMap[msg.sender],
  says: the batch function needs a listed operator as caller
  for:
  - what
- id: ops-empty
  call: '0xb453ba76d9ca952115e9e32ca069c96e846c5d9d'
  fn: getMultiSendOperators()(address[])
  args: []
  is: []
  says: no batch operator is listed
  for:
  - what
- id: add-op-owner
  call: '0xb453ba76d9ca952115e9e32ca069c96e846c5d9d'
  fn: addMultiSendOperator(address)()
  args:
  - '0x00000000000000000000000000000000000000a1'
  from: '0x0Cb401073876352fd3D23ED05F3DD74b4E649A33'
  is: []
  says: the owner can add an operator
  for:
  - what
- id: signer-code
  code: '0x11084c82563abcbbfa14f739b0cca72cd5d356cb'
  is: empty
  says: the signer account has no code
  for:
  - notes
- id: signer-nonce
  nonce: '0x11084c82563abcbbfa14f739b0cca72cd5d356cb'
  is: 0
  says: the signer has sent no transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b453ba76, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-17): multiSend requires the recovered signer to equal
    the stored signer address, which the owner replaces; no operator is listed, so the path is dormant as read.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: multiSend (FoxConnect.sol:248-250) requires ECDSA.recover == signerAddress; setSignerAddress is onlyOwner; no operator listed (dormant); no ERC-1271 or timed exit in source."
  claims: "311a8043725ea0b7ebbc3e47bba762ea0d3c92af46af4e315b51fd6d918789d2"
related: []
---

## What happens

FoxConnect runs a signed batch token transfer only if the signature recovers, with ECDSA, to the stored signer. A signer whose account takes real code stops matching. The owner can replace the signer. At the block no batch operator is listed, so the path is dormant until the owner adds one.

## Evidence

- [multiSend](https://etherscan.io/address/0xb453ba76d9ca952115e9e32ca069c96e846c5d9d#code) recovers the signature and requires it to equal the stored signer.

## Reviewer notes

### Mechanism

recover and compare: the batch function recovers the signature and requires the stored signer. setter, setter-owner, setter-other: only the owner replaces the signer. signer-code and signer-nonce: the signer account has no code and has sent no transaction. ops-gate, ops-empty, add-op-owner: the batch function needs a listed operator caller; none is listed; the owner can add one.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: recover uses the plain ECDSA recovery and the compare is on the recovered address (recover, compare).
- Ruled out: A signer set only in the constructor: setter shows a replacement function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
