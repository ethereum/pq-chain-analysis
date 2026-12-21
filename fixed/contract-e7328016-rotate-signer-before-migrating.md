---
id: contract-e7328016-rotate-signer-before-migrating
format: 2
title: Mint signer key must be rotated before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Signed mints stop once the stored signer's account takes real code; its owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe7328016221af5cd71f7b19f410b2300ec42c040'
  code: bytecode
  code_url: https://etherscan.io/address/0xe7328016221af5cd71f7b19f410b2300ec42c040#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0e0eae8c7faa02bc35e7237aa57a0ad4ee47fa72'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Call setAdminAddress with a new signer address before the account behind the current signer moves to real
  code.
evidence_level: bytecode
checks:
- id: accept
  call: '0xe7328016221af5cd71f7b19f410b2300ec42c040'
  data: '0x46ed37aa00000000000000000000000000000000000000000000000000000000000bde31000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000419d9eb2598decb093c0dae68e35935ef22ebe0bfb80bd5468fefac4f5bf463435303691b5bf42754d8388a8b58674512a032f2cb28d494cf66b38efdc34af7cdc1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0Bb733e6c802A45920674Bf1077DF1AF9DA482F9'
  override:
    '0xc7c18403264fa216e7c5300e575d0121e9c125c9':
      code: '0x600160005260206000f3'
    '0xe7328016221af5cd71f7b19f410b2300ec42c040':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000013': '0x0000000000000000000000000bb733e6c802a45920674bf1077df1af9da482f9'
  is: '0x00000000000000000000000000000000000000000000000000000000000008ef'
  says: with the stored admin slot set to the sender's own key, a mint signed by that key is accepted
  for:
  - evidence-1
  - justification
  - what
- id: refuse
  call: '0xe7328016221af5cd71f7b19f410b2300ec42c040'
  data: '0x46ed37aa00000000000000000000000000000000000000000000000000000000000bde31000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000419d9eb2598decb093c0dae68e35935ef22ebe0bfb80bd5468fefac4f5bf463435303691b5bf42754d8388a8b58674512a032f2cb28d494cf66b38efdc34af7cdc1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0Bb733e6c802A45920674Bf1077DF1AF9DA482F9'
  override:
    '0xc7c18403264fa216e7c5300e575d0121e9c125c9':
      code: '0x600160005260206000f3'
  reverts_with: Not authorized to mint
  says: the same call with the stored admin unchanged is refused
  for:
  - evidence-1
  - justification
  - what
- id: setter
  call: '0xe7328016221af5cd71f7b19f410b2300ec42c040'
  data: '0x2c1e816d0000000000000000000000000bb733e6c802a45920674bf1077df1af9da482f9'
  from: '0x0Bb733e6c802A45920674Bf1077DF1AF9DA482F9'
  reverts_with: 'Ownable: caller is not the owner'
  says: setAdminAddress refuses a caller that is not the owner
  for:
  - action
  - justification
  - what
- id: signer
  call: '0xe7328016221af5cd71f7b19f410b2300ec42c040'
  fn: getAdminAddress()(address)
  from: '0x0E0EAe8C7faA02bC35e7237aA57A0AD4Ee47fa72'
  is: '0x0E0EAe8C7faA02bC35e7237aA57A0AD4Ee47fa72'
  says: the stored admin address equals the owner address
  for:
  - action
  - justification
  - what
- id: nocode
  code: '0x0e0eae8c7faa02bc35e7237aa57a0ad4ee47fa72'
  is: empty
  says: the admin account has no code
  for:
  - action
  - justification
  - what
- id: nonce
  nonce: '0x0e0eae8c7faa02bc35e7237aa57a0ad4ee47fa72'
  min: 1
  says: the admin account has sent transactions
  for:
  - what
- id: no1271
  selector: '0xe7328016221af5cd71f7b19f410b2300ec42c040'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 isValidSignature function
  for:
  - justification
  - what
- id: active
  call: '0xe7328016221af5cd71f7b19f410b2300ec42c040'
  fn: gameIsActive()(bool)
  is: 'true'
  says: the game is active
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xe7328016, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-4: ''The signed path is live'' is overstated: the last recovery by this address was in 2022
    (block 14977050) and recent transactions are transfers; the card should state the signed path looks dormant
    but is open (owner active, game flag true) (the card was edited after this answer)'
- who: reader-86, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL candidate at bytecode level: a signature from the stored admin address mints
    and the owner can replace the admin; reader correction after the refuter''s objection (disagree: ''the signed
    path is live'' was overstated; the last recovery was in 2022 and recent transactions are transfers): the card
    now says the game is active and a simulated signed mint is accepted, the path is open, with no claim about use;
    refuter answer kept as refute-before-edit.json.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: accept/refuse differ only in stored admin slot (0x8ef vs 'Not authorized to mint'); signer=owner, nocode, nonce 9, gameIsActive true, no 1271 selector, setter owner-only revert."
  claims: "63d6d26060dc57980dc35d9a2ce36a7252e797e9310f3e2d3365de7ee39cbc77"
related: []
---

## What happens

A caller with a signature from the stored admin address can mint. The admin is the owner, a code-free account that has sent transactions; only the owner can replace it. If it takes real code, signed mints stop. The game is active and a simulated signed mint is accepted: the path is open.

## Evidence

- [Contract code](https://etherscan.io/address/0xe7328016221af5cd71f7b19f410b2300ec42c040#code): a signature from the stored admin address is accepted, another is refused with 'Not authorized to mint'.

## Reviewer notes

### Mechanism

accept and refuse run one signed-mint call from one sender, differing only in the stored admin slot (accept sets it to the signer's address). setter shows replacing the admin is refused to a non-owner; signer shows the admin read as the owner; nocode and nonce show that account's state; no1271 shows no ERC-1271 selector in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers with code: no1271 shows its selector is absent from the code.
- Ruled out: The code is not verified, so no source line is cited; a stub stands in for the token contract the call reads, in both accept and refuse.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
