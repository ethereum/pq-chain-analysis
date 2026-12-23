---
id: contract-0d5e8494-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed path stops; the holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d5e84940b1157545d319de46dae142aae411504'
  code: bytecode
  code_url: https://etherscan.io/address/0x0d5e84940b1157545d319de46dae142aae411504#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct call instead of a permit signature once the account holds real code.
evidence_level: bytecode
checks:
- id: name
  says: name() returns Uniswap V2
  call: '0x0d5e84940b1157545d319de46dae142aae411504'
  fn: name()(string)
  args: []
  is: Uniswap V2
  for:
  - notes
- id: supply
  says: total supply is 2928195862, nonzero
  call: '0x0d5e84940b1157545d319de46dae142aae411504'
  fn: totalSupply()(uint256)
  args: []
  is: '2928195862'
  for:
  - what
- id: noerc1271
  says: the code holds no ERC-1271 isValidSignature selector
  absent: true
  selector: '0x0d5e84940b1157545d319de46dae142aae411504'
  fn: isValidSignature(bytes32,bytes)
  for:
  - what
- id: permit
  says: permit with the owner's valid ECDSA signature executes
  call: '0x0d5e84940b1157545d319de46dae142aae411504'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xEB4665750b1382DF4AeBF49E04B429AAAc4d9929'
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '0x1b'
  - '0xbb292db5c12deb8a47b09adb416e3f26c6ede0579a9a6f74d8844920db7ab846'
  - '0x79eb2a63f83fb78405c1098e89a852e4858442bbaa285eeda6cb3b0cdfa54719'
  is: ''
  for:
  - evidence-1
  - justification
  - what
- id: badnone
  says: permit with a wrong signature for that owner reverts
  call: '0x0d5e84940b1157545d319de46dae142aae411504'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xEB4665750b1382DF4AeBF49E04B429AAAc4d9929'
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '0x1c'
  - '0xbb292db5c12deb8a47b09adb416e3f26c6ede0579a9a6f74d8844920db7ab846'
  - '0x79eb2a63f83fb78405c1098e89a852e4858442bbaa285eeda6cb3b0cdfa54719'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  for:
  - notes
- id: badstub
  says: the same call with answering ERC-1271 code at the owner still reverts
  call: '0x0d5e84940b1157545d319de46dae142aae411504'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xEB4665750b1382DF4AeBF49E04B429AAAc4d9929'
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '0x1c'
  - '0xbb292db5c12deb8a47b09adb416e3f26c6ede0579a9a6f74d8844920db7ab846'
  - '0x79eb2a63f83fb78405c1098e89a852e4858442bbaa285eeda6cb3b0cdfa54719'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  override:
    '0xeb4665750b1382df4aebf49e04b429aaac4d9929':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - evidence-1
  - what
- id: approve
  says: the owner's direct approve call succeeds
  call: '0x0d5e84940b1157545d319de46dae142aae411504'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0xEB4665750b1382DF4AeBF49E04B429AAAc4d9929'
  is: 'true'
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x0d5e8494, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence: unverified code): permit takes only an ECDSA
    signature and never asks the owner''s code, the owner''s direct approve works; refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit executes for a valid ECDSA signature (permit), still reverts with ERC-1271-answering code at the owner (badstub, one variable changed), approve works (approve), supply nonzero."
  claims: "fbfb9b462a55af9069d2fc689884d1d9a177bd4288619b12ece3c031ed2d7cb2"
related: []
---

## What happens

Holders of this token have permit and approve. Permit recovers an ECDSA signature and never asks the owner's own code. A holder whose account takes real code can no longer sign a permit, but approve still works. The path is live: the supply is nonzero and permit executes for a valid signature.

## Evidence

- [Contract code](https://etherscan.io/address/0x0d5e84940b1157545d319de46dae142aae411504#code): permit executes for a valid ECDSA signature and an owner with ERC-1271-answering code gets no other path.

## Reviewer notes

### Mechanism

permit executes for the owner's valid ECDSA signature (permit); the same wrong-signature call reverts with and without answering ERC-1271 code at the owner (badnone, badstub), and the code has no ERC-1271 selector (noerc1271). Direct approve works (approve).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 branch for owners with code: none (badstub, noerc1271).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
