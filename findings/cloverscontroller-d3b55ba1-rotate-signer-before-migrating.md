---
id: cloverscontroller-d3b55ba1-rotate-signer-before-migrating
format: 2
title: Clover claims by signature revert until the controller is re-pointed
status: candidate
severity: INFORMATIONAL
justification: Claims revert now; if the Clovers owner re-points the controller, a signer on real code stops them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3b55ba131ce66c1f4299917e1347533ad16e06c'
  name: CloversController
  code: verified
  code_url: https://etherscan.io/address/0xd3b55ba131ce66c1f4299917e1347533ad16e06c#code
  copies: 1
  admin: '0xe7d134c26292e4eeb6fc7f95bc4188a04658d0e3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xd3b55ba131ce66c1f4299917e1347533ad16e06c'
  file: CloversController.sol
  line: 797
  has: contract CloversController is Ownable
  says: the contract declaration
  for:
  - name
- id: claim
  source: '0xd3b55ba131ce66c1f4299917e1347533ad16e06c'
  file: CloversController.sol
  line: 965
  has: function claimCloverWithSignature(
  says: the signed claim function header, with the notPaused modifier
  for:
  - evidence-1
  - what
- id: use
  source: '0xd3b55ba131ce66c1f4299917e1347533ad16e06c'
  file: CloversController.sol
  line: 969
  has: checkSignature(tokenId, moves, symmetries, keep, msg.sender, signature, oracle)
  says: the claim passes the stored oracle as the signer
  for:
  - evidence-1
  - what
- id: checksig
  source: '0xd3b55ba131ce66c1f4299917e1347533ad16e06c'
  file: CloversController.sol
  lines:
  - 1181
  - 1193
  has: return (result != address(0) && result == signer);
  says: the recovered address is compared with the given signer
  for:
  - evidence-2
  - justification
  - what
- id: setter
  source: '0xd3b55ba131ce66c1f4299917e1347533ad16e06c'
  file: CloversController.sol
  line: 1087
  has: function updateOracle(address _oracle) public onlyOwner {
  says: the oracle setter carries the onlyOwner guard
  for:
  - notes
- id: oracle
  call: '0xd3b55ba131ce66c1f4299917e1347533ad16e06c'
  fn: oracle()(address)
  is: '0xaB0F3326F7F32988963D446543A0b3bbC21B8b92'
  says: the stored oracle at the block
  for:
  - justification
  - what
- id: paused
  call: '0xd3b55ba131ce66c1f4299917e1347533ad16e06c'
  fn: paused()(bool)
  is: false
  says: the paused flag reads false
  for:
  - notes
- id: oracle-code
  code: '0xab0f3326f7f32988963d446543a0b3bbc21b8b92'
  is: empty
  says: the oracle account holds no code
  for:
  - notes
- id: oracle-nonce
  nonce: '0xab0f3326f7f32988963d446543a0b3bbc21b8b92'
  min: 1
  says: the oracle has sent transactions
  for:
  - notes
- id: clovers
  call: '0xd3b55ba131ce66c1f4299917e1347533ad16e06c'
  fn: clovers()(address)
  is: '0xB55C5cAc5014C662fDBF21A2C59Cd45403C482Fd'
  says: the Clovers contract this controller calls
  for:
  - what
- id: clovers-ctrl
  call: '0xb55c5cac5014c662fdbf21a2c59cd45403c482fd'
  fn: cloversController()(address)
  is: '0x3c037014486aaA5D509c5171d413C8B3022f1072'
  says: the controller address Clovers reads, not this contract
  for:
  - justification
  - what
- id: clovers-owner
  call: '0xb55c5cac5014c662fdbf21a2c59cd45403c482fd'
  fn: owner()(address)
  is: '0xe7d134c26292e4EEB6fc7F95bc4188a04658d0E3'
  says: the Clovers owner
  for:
  - justification
  - what
- id: clovers-guard
  source: '0xb55c5cac5014c662fdbf21a2c59cd45403c482fd'
  file: Clovers.sol
  line: 1939
  has: function setCloverMoves(uint256 _tokenId, bytes28[2] moves) public onlyOwnerOrController
  says: the call the claim makes carries onlyOwnerOrController
  for:
  - what
- id: clovers-setter
  source: '0xb55c5cac5014c662fdbf21a2c59cd45403c482fd'
  file: Clovers.sol
  line: 1979
  has: function updateCloversControllerAddress(address _cloversController) public onlyOwner
  says: the controller setter carries onlyOwner
  for:
  - justification
  - what
- id: modifier
  source: '0xb55c5cac5014c662fdbf21a2c59cd45403c482fd'
  file: Clovers.sol
  lines:
  - 1836
  - 1843
  has: msg.sender == cloversController ||
  says: the modifier body lets the controller address, the owner or an admin through
  for:
  - what
- id: this-reverts
  call: '0xb55c5cac5014c662fdbf21a2c59cd45403c482fd'
  fn: setCloverMoves(uint256,bytes28[2])()
  args:
  - 999999
  - - '0x00000000000000000000000000000000000000000000000000000000'
    - '0x00000000000000000000000000000000000000000000000000000000'
  from: '0xd3b55ba131ce66c1f4299917e1347533ad16e06c'
  reverts: true
  says: called from this contract the setCloverMoves call reverts
  for:
  - justification
  - what
- id: ctrl-ok
  call: '0xb55c5cac5014c662fdbf21a2c59cd45403c482fd'
  fn: setCloverMoves(uint256,bytes28[2])()
  args:
  - 999999
  - - '0x00000000000000000000000000000000000000000000000000000000'
    - '0x00000000000000000000000000000000000000000000000000000000'
  from: '0x3c037014486aaA5D509c5171d413C8B3022f1072'
  is: []
  says: called from the address Clovers reads as controller it does not revert
  for:
  - justification
  - what
- id: claim-calls
  source: '0xd3b55ba131ce66c1f4299917e1347533ad16e06c'
  file: CloversController.sol
  line: 970
  has: require(_claimClover(tokenId, moves, symmetries, msg.sender, keep)
  says: the signed claim function calls the internal claim function after the signature check
  for:
  - justification
  - what
- id: internal-header
  source: '0xd3b55ba131ce66c1f4299917e1347533ad16e06c'
  file: CloversController.sol
  line: 974
  has: function _claimClover(uint256 tokenId
  says: header of the internal claim function
  for:
  - justification
  - what
- id: internal-calls
  source: '0xd3b55ba131ce66c1f4299917e1347533ad16e06c'
  file: CloversController.sol
  line: 975
  has: clovers.setCloverMoves(tokenId, moves);
  says: the internal claim function calls setCloverMoves on the Clovers contract
  for:
  - justification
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
- who: r-0xd3b55ba1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Claims revert now; if the Clovers owner re-points the controller, a signer
    on real code stops them. (candidate); the refuter was agree, with no objections. The wording the refuter or
    reviewer remarked on was fixed by the author after that answer and the reviewer accepts it later, so no new
    refuter was run.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: the signed path (claim, use, checksig, claim-calls, internal-calls) ends in Clovers.setCloverMoves, which carries onlyOwnerOrController (clovers-guard, modifier); the same call reverts from this contract and passes from the controller Clovers reads (this-reverts, ctrl-ok, clovers-ctrl); the owner and the onlyOwner setter back the re-pointing (clovers-owner, clovers-setter). Rule 6: the path is stated closed from guards read; the open question (nothing says the owner will re-point) is stated and the card is a candidate."
  claims: "2132406bfcc34c6314c6a7945d037b7a17758e45f7fba3eadc0cb7e148f0e7b5"
related: []
---

## What happens

The signed claim function requires a signature that recovers to the stored oracle address. The Clovers contract it calls reads another address as its controller; its setCloverMoves call reverts from this contract and not from that address. The Clovers owner can re-point the controller.

## Evidence

- [claimCloverWithSignature](https://etherscan.io/address/0xd3b55ba131ce66c1f4299917e1347533ad16e06c#code) requires checkSignature against the oracle.
- [checkSignature](https://etherscan.io/address/0xd3b55ba131ce66c1f4299917e1347533ad16e06c#code) compares the recovered address with the signer it is given.

## Reviewer notes

### Mechanism

claim, use and checksig show the signed claim path; oracle, oracle-code, oracle-nonce and paused read the signer and flag; clovers, clovers-ctrl, clovers-guard, modifier, this-reverts and ctrl-ok read the Clovers controller and the call; clovers-owner and clovers-setter show who can re-point it.

### Checks

- Header facts: this address alone, at block 26,438,999.

### Questions

- The Clovers owner (read value) is the account that could re-point the controller; nothing read says it will.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
