---
id: timelocknontransferablepool-72112ae5-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves to real code loses permit; approve and delegate still work for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x72112ae526c6637052df2b3ede3cdc76fffd4e14'
  name: TimeLockNonTransferablePool
  code: verified
  code_url: https://etherscan.io/address/0x72112ae526c6637052df2b3ede3cdc76fffd4e14#code
  copies: 7
  family: 006a00d298c7cbd9ea697346fd6f0806
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve and delegate by direct call instead of signing before moving an account to real code.
evidence_level: source
checks:
- id: supply
  call: '0x72112ae526c6637052df2b3ede3cdc76fffd4e14'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: pok
  call: '0x72112ae526c6637052df2b3ede3cdc76fffd4e14'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xBD4511fFe1E896200D5C18e129294F236F285d88'
  - '0x0000000000000000000000000000000000001234'
  - '1'
  - '18446744073709551616'
  - '28'
  - '0x5dbdad0c453301839756210e679ef5ed12b8df4f58b147b2702325d801e09829'
  - '0x06757f8cf16d9a0ca03e1da73c9350bb59887c16734b2f7177f221b1534dfac2'
  is: ''
  says: permit with the owner's valid signature runs for an owner without code
  for:
  - what
- id: pbad
  call: '0x72112ae526c6637052df2b3ede3cdc76fffd4e14'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xBD4511fFe1E896200D5C18e129294F236F285d88'
  - '0x0000000000000000000000000000000000001234'
  - '1'
  - '18446744073709551616'
  - '27'
  - '0x5d13b0f0eaf94421fbcc36f436fe8a1a455aa2d578a8b36f1cba00b3fdddf82d'
  - '0x6d6933cda740df110c544fcfa0ba9a82557f12581f6acd456c7f202b14deca80'
  reverts_with: 'ERC20Permit: invalid signature'
  says: permit with another key's signature reverts for an owner without code
  for:
  - what
- id: pbadstub
  call: '0x72112ae526c6637052df2b3ede3cdc76fffd4e14'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xBD4511fFe1E896200D5C18e129294F236F285d88'
  - '0x0000000000000000000000000000000000001234'
  - '1'
  - '18446744073709551616'
  - '27'
  - '0x5d13b0f0eaf94421fbcc36f436fe8a1a455aa2d578a8b36f1cba00b3fdddf82d'
  - '0x6d6933cda740df110c544fcfa0ba9a82557f12581f6acd456c7f202b14deca80'
  override:
    '0xbd4511ffe1e896200d5c18e129294f236f285d88':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call reverts the same way when the owner has code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: appr
  call: '0x72112ae526c6637052df2b3ede3cdc76fffd4e14'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - '1'
  from: '0xBD4511fFe1E896200D5C18e129294F236F285d88'
  override:
    '0xbd4511ffe1e896200d5c18e129294f236f285d88':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: approve called by an owner that has code that answers the ERC-1271 magic value returns true
  for:
  - action
  - justification
  - what
- id: deleg
  call: '0x72112ae526c6637052df2b3ede3cdc76fffd4e14'
  fn: delegate(address)()
  args:
  - '0x0000000000000000000000000000000000001234'
  from: '0xBD4511fFe1E896200D5C18e129294F236F285d88'
  override:
    '0xbd4511ffe1e896200d5c18e129294f236f285d88':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: ''
  says: delegate called by that same owner runs
  for:
  - action
  - justification
  - what
- id: srcpermit
  source: '0x72112ae526c6637052df2b3ede3cdc76fffd4e14'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  lines:
  - 55
  - 56
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x72112ae5, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (draft-ERC20Permit.sol:55-56); pbadstub reverts as pbad with ERC-1271 code; appr and deleg run; supply 0 read."
  claims: "e49b4da6902cc1953c97e49f2172a68499e4ad8953308c8a14fa8e920487fe24"
related: []
---

## What happens

Total supply is 0 and no one holds a balance. Permit accepts only an ECDSA signature that recovers to the owner, with no ERC-1271 branch, so owners whose accounts take real code can no longer use it. Approve and delegate by direct call still work for such owners.

## Evidence

- [permit](https://etherscan.io/address/0x72112ae526c6637052df2b3ede3cdc76fffd4e14#code) recovers the signer with ECDSA and requires it to equal the owner.

## Reviewer notes

### Mechanism

srcpermit shows permit recovers with ECDSA and compares to the owner. pbad and pbadstub revert identically, so an owner with ERC-1271-answering code is not asked. pok shows a valid signature runs.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: An ERC-1271 branch: pbadstub reverts the same as pbad.
- Ruled out: A closed real path: pok runs without any code override.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
