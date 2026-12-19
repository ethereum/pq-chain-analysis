---
id: liquiditygaugev6-8ae5035a-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for an owner whose account takes real code; approve from the owner still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ae5035a2a4215c936492f30ea90b04d36ccd583'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x8ae5035a2a4215c936492f30ea90b04d36ccd583#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve the spender with approve from the account itself before moving that account to real code.
evidence_level: source
checks:
- id: rec
  source: '0x8ae5035a2a4215c936492f30ea90b04d36ccd583'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ecrecover result to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: body
  source: '0x8ae5035a2a4215c936492f30ea90b04d36ccd583'
  file: LiquidityGaugeV6.vy
  lines:
  - 560
  - 577
  has: 'nonce: uint256 = self.nonces[_owner]'
  says: the permit body from the nonce read to the nonce update holds one signature check, the ecrecover line
  for:
  - evidence-1
- id: approve
  source: '0x8ae5035a2a4215c936492f30ea90b04d36ccd583'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the allowance for the caller with no signature
  for:
  - action
  - justification
  - what
- id: approvecall
  call: '0x8ae5035a2a4215c936492f30ea90b04d36ccd583'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - 1
  from: '0x74a4125DB826B39B21C471483276C5c9DCca0667'
  is: true
  says: approve succeeds from the owner's own address
  for:
  - action
  - what
- id: valid
  call: '0x8ae5035a2a4215c936492f30ea90b04d36ccd583'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x74a4125DB826B39B21C471483276C5c9DCca0667'
  - '0x00000000000000000000000000000000000000a1'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0xa8c4e09f984d991696dffafa0411cb4ab5a66d88f1ab95f489a5c6824fe183d2'
  - '0x141d2702441c30b63ccd72da9c7dd141d249999a7e2442248b0351c0c37ae2b4'
  is: true
  says: permit accepts a valid signature by the owner
  for:
  - justification
  - what
- id: badsig
  call: '0x8ae5035a2a4215c936492f30ea90b04d36ccd583'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x74a4125DB826B39B21C471483276C5c9DCca0667'
  - '0x00000000000000000000000000000000000000a1'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0xa8c4e09f984d991696dffafa0411cb4ab5a66d88f1ab95f489a5c6824fe183d2'
  - '0x141d2702441c30b63ccd72da9c7dd141d249999a7e2442248b0351c0c37ae2b5'
  reverts: true
  says: permit refuses a changed signature
  for:
  - notes
- id: nostub
  call: '0x8ae5035a2a4215c936492f30ea90b04d36ccd583'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x74a4125DB826B39B21C471483276C5c9DCca0667'
  - '0x00000000000000000000000000000000000000a1'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0xa8c4e09f984d991696dffafa0411cb4ab5a66d88f1ab95f489a5c6824fe183d2'
  - '0x141d2702441c30b63ccd72da9c7dd141d249999a7e2442248b0351c0c37ae2b5'
  override:
    '0x74a4125db826b39b21c471483276c5c9dcca0667':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: permit still refuses the changed signature when the owner holds code that answers the ERC-1271 magic value
  for:
  - what
- id: supply
  call: '0x8ae5035a2a4215c936492f30ea90b04d36ccd583'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0x8ae5035a2a4215c936492f30ea90b04d36ccd583'
  fn: is_killed()(bool)
  args: []
  is: false
  says: the killed flag reads false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x8ae5035a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit has one signature check, ecrecover == _owner (LiquidityGaugeV6.vy:573); approve (line 527) and the owner call succeed; supply 0, killed false read."
  claims: "f497bebd65416686bb04b0442bdb09cc700b0fcf450d6d2991652fbe555e1fa4"
related: []
---

## What happens

Permit sets an allowance only if ecrecover of the signed digest equals the owner. An owner whose account takes real code stops recovering, so its permits fail; approve from the account still works. Total supply reads 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x8ae5035a2a4215c936492f30ea90b04d36ccd583#code) compares the ecrecover result with the owner and has no other signature check.

## Reviewer notes

### Mechanism

rec: permit's only signature check is the ecrecover comparison with the owner. body: no other signature check in permit. valid: a valid signature is accepted; badsig: a changed signature is refused; nostub: a changed signature is still refused when the owner holds code that answers the ERC-1271 magic value, so no ERC-1271 branch is asked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: nostub: an ERC-1271 branch for owners with code: a refused signature stays refused with the stub at the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
