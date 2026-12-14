---
id: liquiditygaugev6-9ab99a32-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed path stops; approve from the holder still works, so a holder can prepare.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ab99a323fc3244d89a049dd96dc8f533283c36a'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x9ab99a323fc3244d89a049dd96dc8f533283c36a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve instead of permit before moving the account to real code; an EIP-7702 delegation keeps working.
evidence_level: source
checks:
- id: ecr
  source: '0x9ab99a323fc3244d89a049dd96dc8f533283c36a'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: appr
  source: '0x9ab99a323fc3244d89a049dd96dc8f533283c36a'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 530
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - justification
- id: live
  call: '0x9ab99a323fc3244d89a049dd96dc8f533283c36a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  - '99999999999'
  - '27'
  - '0x3b81703df03f5d5ba44705e6ea3312c8c2e3f3679647002b24ff1790c5067af0'
  - '0x3bd6b9f97c6d9a288df91efc635ed861695ba44ebcd1a6d0736a239a16f9634a'
  says: a valid permit signature by a test key is accepted
  is: true
  for:
  - what
- id: stub
  call: '0x9ab99a323fc3244d89a049dd96dc8f533283c36a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  - '99999999999'
  - '27'
  - '0x3b81703df03f5d5ba44705e6ea3312c8c2e3f3679647002b24ff1790c5067af0'
  - '0x3bd6b9f97c6d9a288df91efc635ed861695ba44ebcd1a6d0736a239a16f9634a'
  says: a permit for an owner address that holds code answering the ERC-1271 magic value reverts, the signature
    being by another key
  reverts: true
  override:
    '0x00000000000000000000000000000000000000bb':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - what
- id: ctl
  call: '0x9ab99a323fc3244d89a049dd96dc8f533283c36a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  - '99999999999'
  - '27'
  - '0x3b81703df03f5d5ba44705e6ea3312c8c2e3f3679647002b24ff1790c5067af0'
  - '0x3bd6b9f97c6d9a288df91efc635ed861695ba44ebcd1a6d0736a239a16f9634a'
  says: the same permit with no code at that owner reverts too
  reverts: true
  for:
  - what
- id: direct
  call: '0x9ab99a323fc3244d89a049dd96dc8f533283c36a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  from: '0x00000000000000000000000000000000000000bb'
  override:
    '0x00000000000000000000000000000000000000bb':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve from an address that holds code succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x9ab99a323fc3244d89a049dd96dc8f533283c36a'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x9ab99a323fc3244d89a049dd96dc8f533283c36a'
  fn: is_killed()(bool)
  args: []
  is: true
  says: the killed flag reads true
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x9ab99a32, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); stub and ctl revert alike; supply 0, killed true and a valid permit accepted are read values."
  claims: "bae43def01763bbd6df9709719b343218cb66a3203e78446bba4a5d96311b4c1"
related: []
---

## What happens

Permit accepts a signature only if ECDSA recovers the owner; it has no ERC-1271 path. A holder whose account takes real code can still approve, but its permit signatures stop. Total supply is 0 and the killed flag reads true; a valid signature is still accepted.

## Evidence

- [permit](https://etherscan.io/address/0x9ab99a323fc3244d89a049dd96dc8f533283c36a#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

ecr shows permit compares the ecrecover result to the owner; stub and ctl both revert for an owner address that is not the signer, so code answering the magic value changes nothing; live shows the path executes.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: stub and ctl revert alike.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
