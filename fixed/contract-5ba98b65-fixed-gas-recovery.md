---
id: contract-5ba98b65-fixed-gas-recovery
format: 2
title: A cosigner wallet's signed sends use a fixed 3,000-gas ecrecover
status: candidate
severity: LOW
justification: Signed sends and cosigner changes stop for good; three cosigners can still approve a disband by direct
  call.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ba98b652a2fae619f173fe680eacf7358cd1eda'
  code: bytecode
  code_url: https://etherscan.io/address/0x5ba98b652a2fae619f173fe680eacf7358cd1eda#code
  copies: 2
  family: 589554c0c35c54510ebbef0eb65ffcf7
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Move funds by the disband path (three cosigner approvals by direct call, then disbandTo); signed sends will
  fail.
evidence_level: bytecode
checks:
- id: gasbc
  bytecode: '0x5ba98b652a2fae619f173fe680eacf7358cd1eda'
  has: 60208160808360006001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: sendsel
  bytecode: '0x5ba98b652a2fae619f173fe680eacf7358cd1eda'
  has: 6391f34dbd14
  says: the signed send function 0x91f34dbd is in the dispatcher
  for:
  - what
- id: setsel
  bytecode: '0x5ba98b652a2fae619f173fe680eacf7358cd1eda'
  has: 63a0175b9614
  says: the signed cosigner-replacement function 0xa0175b96 is in the dispatcher
  for:
  - what
- id: sendgate
  bytecode: '0x5ba98b652a2fae619f173fe680eacf7358cd1eda'
  has: 5b60025460009033600160a060020a039081169116146106cb5760006000fd
  says: a signed function requires CALLER == the owner in slot 2
  for:
  - whose
- id: owner
  storage: '0x5ba98b652a2fae619f173fe680eacf7358cd1eda'
  slot: '0x2'
  is: '0x0000000000000000000000004a1d6f9bb9a1ad869b9f60873897e524820951c9'
  says: slot 2, the owner, is 0x4a1d...51c9
  for:
  - whose
- id: ownercode
  code: '0x4a1d6f9bb9a1ad869b9f60873897e524820951c9'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: cosigners
  storage: '0x5ba98b652a2fae619f173fe680eacf7358cd1eda'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000008'
  says: the cosigner array holds 8 accounts
  for:
  - what
- id: approvals
  storage: '0x5ba98b652a2fae619f173fe680eacf7358cd1eda'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no disband approval is recorded at the block
  for:
  - notes
- id: c0code
  code: '0xa893ac1487b04d2f8baf875d06cd6f5c0b4e87af'
  is: empty
  says: cosigner 0 has no code
  for:
  - notes
- id: approvebody
  bytecode: '0x5ba98b652a2fae619f173fe680eacf7358cd1eda'
  has: 5b6003548110156103875733600160a060020a031660038281
  says: approveDisband compares CALLER with each cosigner in slot 3, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: disbandreq
  bytecode: '0x5ba98b652a2fae619f173fe680eacf7358cd1eda'
  has: 5b600254600090819033600160a060020a039081169116146108cc5760006000fd
  says: disbandTo requires CALLER == the owner in slot 2
  for:
  - action
  - evidence-2
  - justification
  - what
- id: disbandpay
  bytecode: '0x5ba98b652a2fae619f173fe680eacf7358cd1eda'
  has: 604051600160a060020a0380851691309091163180156108fc02916000818181858888f1
  says: disbandTo then transfers address(this).balance to its argument
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5ba98b652a2fae619f173fe680eacf7358cd1eda'
  is: '0'
  says: the wallet holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-5ba98b65, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Unverified 8-cosigner wallet of the same owner as 0x9307f489 (filed LOW): signed sends and cosigner
    changes recover through a constant 3,000-gas CALL to 0x01, no update path; three cosigners can approve a disband
    by direct call and the owner then pays out the whole balance with no signature. Re-rated MEDIUM -> LOW PQ-14
    (the same act stays open by another path), as its sibling. The author proposed CRITICAL; the reader rated it
    as the merged sibling before the refuter, who agreed and confirmed the disband path works today. Holds 0 ETH.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only call to address 1 passes a constant 3,000 gas (gasbc); signed send/replace die; approveDisband and disbandTo by direct call still pay out (approvebody, disbandreq, disbandpay)"
  claims: "dd9dd3a02d6a3b5123b96c5807efc62d3cfdc917aaa2146f9caae806409439d6"
related: []
---

## What happens

This wallet sends ETH or replaces its 8 cosigners only with cosigner signatures checked by a 3,000-gas ecrecover. Under EIP-8151 those checks fail for every signature. The owner can still pay out the whole balance by disband once more than 2 cosigners approve by direct call.

## Evidence

- [Runtime code](https://etherscan.io/address/0x5ba98b652a2fae619f173fe680eacf7358cd1eda#code) calls address 1 with a constant 3,000 gas (0x0bb8).
- [Runtime code](https://etherscan.io/address/0x5ba98b652a2fae619f173fe680eacf7358cd1eda#code): disbandTo pays the whole balance to the owner's choice once more than 2 cosigners approve.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Slot 2 holds the owner 0x4a1d...51c9 (no code), slot 3 the cosigner array (8 accounts, none with code), slot 4 the disband approvals (empty). The code's only call to address 1 (offset 0xd25) passes a constant 3,000 gas; the signed send 0x91f34dbd and cosigner replacement 0xa0175b96 take signature arrays and recover them through it, behind an owner check (offset 0x6ac). Under EIP-8151 a recovery can cost up to 6,100 gas, so the call fails and both functions fail for every signature. The code has no DELEGATECALL and no upgrade function, so the gas cannot change. approveDisband (offset 0x2ec) compares CALLER with each cosigner in slot 3 and records it, with no signature; disbandTo (offset 0x8ab) requires CALLER == owner, with more than 6 cosigners more than 2 approvals, then transfers address(this).balance to its argument.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: CRITICAL (no update path): the gas is fixed, but the disband path moves the same ETH without any signature, so nothing is locked; rated as the same owner's wallet 0x9307f489, filed LOW.
- Ruled out: An update path: no DELEGATECALL opcode, no proxy slots and no upgrade selector.
- Ruled out: A cosigner or owner with code: the owner and the cosigners read have no code at the block.
- Ruled out: Other copies: 0x9307f4893416dce16ffd85171db3e6d3f0c290b8 has the same owner and cosigners and its own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
