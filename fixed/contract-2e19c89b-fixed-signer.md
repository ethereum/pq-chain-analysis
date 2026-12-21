---
id: contract-2e19c89b-fixed-signer
format: 2
title: Umia permit signer key stops working if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Permit accepts one stored signer; it stops working if that key's account takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e19c89b394d525f5e3c692e3db3cc999174a06a'
  code: bytecode
  code_url: https://etherscan.io/address/0x2e19c89b394d525f5e3c692e3db3cc999174a06a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the stored signer's account free of real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x2e19c89b394d525f5e3c692e3db3cc999174a06a'
  fn: name()(string)
  is: Umia
  says: the token's name() returns Umia
  for:
  - what
- id: slot15
  storage: '0x2e19c89b394d525f5e3c692e3db3cc999174a06a'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000f'
  is: '0x0000000000000000000000005a2636100e78ebe9b45047dcfc36113b5fe69973'
  says: storage slot 15 holds 0x5a2636100e78ebe9b45047dcfc36113b5fe69973
  for:
  - evidence-2
  - what
- id: owner
  call: '0x2e19c89b394d525f5e3c692e3db3cc999174a06a'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: owner() is the zero address
  for:
  - notes
- id: supply
  call: '0x2e19c89b394d525f5e3c692e3db3cc999174a06a'
  fn: totalSupply()(uint256)
  is: '50000000000000000000000000'
  says: the token's total supply is 50,000,000 units of 18 decimals
  for:
  - notes
- id: sigcode
  code: '0x5a2636100e78ebe9b45047dcfc36113b5fe69973'
  is: empty
  says: the stored address has no code
  for:
  - evidence-2
  - what
- id: signonce
  nonce: '0x5a2636100e78ebe9b45047dcfc36113b5fe69973'
  is: 5
  says: the stored address has sent 5 transactions
  for:
  - evidence-2
  - what
- id: read
  bytecode: '0x2e19c89b394d525f5e3c692e3db3cc999174a06a'
  has: 600f54
  says: the code reads slot 15 (PUSH1 0x0f SLOAD)
  for:
  - what
- id: nostore
  bytecode: '0x2e19c89b394d525f5e3c692e3db3cc999174a06a'
  has: 600f55
  absent: true
  says: the code has no PUSH1 0x0f SSTORE, so no function writes slot 15 by that form
  for:
  - what
- id: ownrej
  call: '0x2e19c89b394d525f5e3c692e3db3cc999174a06a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x9214d1958017f22a99b4f4913b1bfe7b952c0c3e7821b19b7593efc7951aa6c4'
  - '0x0c1ad04e543b889da5b274674714a4ea4c44387b79abcbfa944f1b5568b18795'
  reverts_with: '0x4b800e46'
  says: 'a permit that a throwaway key signs as the owner reverts: the recovered signer is not compared with the
    owner argument'
  for:
  - evidence-1
  - justification
  - what
- id: stored
  call: '0x2e19c89b394d525f5e3c692e3db3cc999174a06a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x9214d1958017f22a99b4f4913b1bfe7b952c0c3e7821b19b7593efc7951aa6c4'
  - '0x0c1ad04e543b889da5b274674714a4ea4c44387b79abcbfa944f1b5568b18795'
  override:
    '0x2e19c89b394d525f5e3c692e3db3cc999174a06a':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000f': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: ''
  says: with slot 15 set to the throwaway key's address, the same permit succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: otherown
  call: '0x2e19c89b394d525f5e3c692e3db3cc999174a06a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0xbfeb37fcb4f36e2771b06c9e962366b23355f0aa4481cdccf7e35a1846b2b05e'
  - '0x78005464ce31317255b024ef26c31b0b7bc0b08d6dae32eb9edade8e57c4fef0'
  override:
    '0x2e19c89b394d525f5e3c692e3db3cc999174a06a':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000f': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: ''
  says: with slot 15 set to the throwaway key's address, a permit for a different owner address signed by that key
    succeeds
  for:
  - evidence-1
  - what
- id: no1271
  call: '0x2e19c89b394d525f5e3c692e3db3cc999174a06a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x9214d1958017f22a99b4f4913b1bfe7b952c0c3e7821b19b7593efc7951aa6c4'
  - '0x0c1ad04e543b889da5b274674714a4ea4c44387b79abcbfa944f1b5568b18795'
  override:
    '0x2e19c89b394d525f5e3c692e3db3cc999174a06a':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000f': '0x0000000000000000000000000000000000000000000000000000000000005555'
    '0x0000000000000000000000000000000000005555':
      code: '0x7f1626ba7e000000000000000000000000000000000000000000000000000000005f5260205ff3'
  reverts_with: '0x4b800e46'
  says: 'with slot 15 set to a stub that answers ERC-1271''s magic value, the permit still reverts: no ERC-1271
    call'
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
- who: r-2e19c89b, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-64, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified permit token (name read: Umia): permit compares the recovered signer with the address
    stored in slot 15, not with the owner argument, so one stored key''s signature sets any owner''s allowance (differentials:
    another key reverts; the key written into slot 15 passes for any owner; no ERC-1271 call for a signer with code);
    that account has no code and has sent 5 transactions. Moved from signed-shortcut-lost (PQ-19: not a holder''s
    own-signature shortcut) to a stored-signer notice, PQ-17 INFORMATIONAL, candidate at bytecode level (code unverified).
    No function writes the slot by a direct-push SSTORE (a bytecode pattern, not proof); who could change the signer
    is an open question. This also corrects the earlier removal of this address''s rotate-signer-before-migrating
    row (batch 1), which rested on owner() zero and signer() reverting and missed the stored signer in slot 15:
    this card carries that issue. Reader corrections after the refuter agreed (no objections): dropped ''nothing
    writes it'', ''the only slot-15 access'', ''no owner path found'' and ''move users to a new token'' (stronger
    than the checks); the refuter''s answer is kept as refute-before-edit.json.'
- who: "reader-64"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit compares the recovered signer with slot 15, not the owner: ownrej reverts, stored and otherown succeed with slot 15 set, no1271 shows no ERC-1271 call; signer has no code and nonce 5."
  claims: "7e1e08fbe542674a9155300470550a745619a01bb101623c581ef089aacb760b"
related: []
---

## What happens

Umia's permit accepts only a signature from the address stored in slot 15, whatever owner address the permit names. That address has no code and has sent transactions. If it takes real code, permit stops accepting it. The code reads slot 15 and has no PUSH1 0x0f SSTORE.

## Evidence

- [Token code](https://etherscan.io/address/0x2e19c89b394d525f5e3c692e3db3cc999174a06a#code): a permit signed by another key reverts; with that key in slot 15 it passes for any owner address.
- [Stored signer](https://etherscan.io/address/0x5a2636100e78ebe9b45047dcfc36113b5fe69973): no code, five transactions sent.

## Reviewer notes

### Mechanism

Code is unverified. ownrej and stored show permit compares the recovered signer with slot 15, not the owner argument; otherown shows it for a different owner; no1271 shows no ERC-1271 call for a signer with code; read shows the code reads slot 15 and nostore that it has no PUSH1 0x0f SSTORE.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: owner is the zero address (owner) and total supply is nonzero (supply); a permit signed as the owner reverts (ownrej), so this is not a holder's own-signature shortcut.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
