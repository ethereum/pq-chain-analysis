---
id: batchcallandsponsor-5bed7825-7702-own-key-only
format: 2
title: Batch account logic stops working if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an account takes this logic as real code; the holder can keep the delegation.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5bed782510fa2cd5af309e056356a05730264f86'
  name: BatchCallAndSponsor
  code: verified
  code_url: https://etherscan.io/address/0x5bed782510fa2cd5af309e056356a05730264f86#code
  copies: 2
  family: 1c83ff8c84547709f966ffe4a79b5411
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the delegation to this logic rather than moving the account to real code.
evidence_level: source
checks:
- id: signedok
  call: '0x07054005e371923fd7e2e9433ec0871eff63206e'
  fn: execute((address,uint256,bytes)[],bytes)()
  args:
  - []
  - '0xf56482c4478de4c2626e208258f389260a96fb307ecc49ca7ff4be8c270322f31d05dc3407363a50526c368bfcb234fc43d3f6477675db90f8a5e615e90d0d7f1b'
  from: '0x168B4042811f817C48285a3c6B184F3bF3988527'
  override:
    '0x07054005e371923fd7e2e9433ec0871eff63206e':
      code: '0xef01005bed782510fa2cd5af309e056356a05730264f86'
  says: a throwaway account given this delegation accepts an empty batch signed by its own key
  is: ''
  for:
  - action
  - justification
  - what
- id: signedbad
  call: '0x07054005e371923fd7e2e9433ec0871eff63206e'
  fn: execute((address,uint256,bytes)[],bytes)()
  args:
  - []
  - '0x886d69aa4154de67258e14e1803cacba67a0a5b54d8a4336382c065ca33850ed7a75a28c4b656e94c35304ad80f4d8fee54d32d9a47473759f7c090cef3f49191c'
  from: '0x168B4042811f817C48285a3c6B184F3bF3988527'
  override:
    '0x07054005e371923fd7e2e9433ec0871eff63206e':
      code: '0xef01005bed782510fa2cd5af309e056356a05730264f86'
  says: the same call with a signature by another key reverts with Invalid signature
  reverts_with: Invalid signature
  for:
  - what
- id: signedorigin
  call: '0x07054005e371923fd7e2e9433ec0871eff63206e'
  fn: execute((address,uint256,bytes)[],bytes)()
  args:
  - []
  - '0xf56482c4478de4c2626e208258f389260a96fb307ecc49ca7ff4be8c270322f31d05dc3407363a50526c368bfcb234fc43d3f6477675db90f8a5e615e90d0d7f1b'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x07054005e371923fd7e2e9433ec0871eff63206e':
      code: '0xef01005bed782510fa2cd5af309e056356a05730264f86'
  says: the same signed call from another sender reverts with Unauthorized relayer
  reverts_with: Unauthorized relayer
  for:
  - notes
- id: directok
  call: '0x07054005e371923fd7e2e9433ec0871eff63206e'
  fn: execute((address,uint256,bytes)[])()
  args:
  - []
  from: '0x07054005e371923fd7e2e9433ec0871eff63206e'
  override:
    '0x07054005e371923fd7e2e9433ec0871eff63206e':
      code: '0xef01005bed782510fa2cd5af309e056356a05730264f86'
  is: ''
  says: the same account calling itself runs the unsigned batch
  for:
  - notes
- id: directbad
  call: '0x07054005e371923fd7e2e9433ec0871eff63206e'
  fn: execute((address,uint256,bytes)[])()
  args:
  - []
  from: '0x168B4042811f817C48285a3c6B184F3bF3988527'
  override:
    '0x07054005e371923fd7e2e9433ec0871eff63206e':
      code: '0xef01005bed782510fa2cd5af309e056356a05730264f86'
  reverts_with: Invalid authority
  says: any other caller of the unsigned batch reverts with Invalid authority
  for:
  - notes
- id: name
  source: '0x5bed782510fa2cd5af309e056356a05730264f86'
  file: src/BatchCallAndSponsor.sol
  line: 24
  has: contract BatchCallAndSponsor {
  says: the verified contract is BatchCallAndSponsor
  for:
  - name
  - what
- id: fn
  source: '0x5bed782510fa2cd5af309e056356a05730264f86'
  file: src/BatchCallAndSponsor.sol
  lines:
  - 54
  - 74
  has: require(recovered == address(this), "Invalid signature");
  says: the signed execute recovers the signer with ECDSA and requires it to equal the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0x5bed7825, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: Breaks only if an account takes this logic as real code; the holder can
    keep the delegation.; the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fn (BatchCallAndSponsor.sol 54-74, header line execute(Call[],bytes)) has require(recovered == address(this)); signedok/signedbad differential on a delegated account backs every sentence."
  claims: "190a01409aa6c9c4c67391f8faa44eb1f9d778a1959c9b653531232615e225e1"
related: []
---

## What happens

BatchCallAndSponsor runs a signed batch only if the signature recovers to the account running it. An account that takes this logic as real code can no longer authorise a signed batch.

## Evidence

- [execute](https://etherscan.io/address/0x5bed782510fa2cd5af309e056356a05730264f86#code) requires the recovered signer to equal the account itself.

## Reviewer notes

### Mechanism

fn shows the signed execute recovers an ECDSA signer and requires it to equal the account. signedok and signedbad differ only in the signature; signedorigin differs only in the sender. directok and directbad show the unsigned execute needs the account itself as caller.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: fn covers the whole signed function and has none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
