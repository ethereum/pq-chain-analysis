---
id: contract-199b0999-fixed-gas-recovery
format: 2
title: A relayed-call wallet's fixed 3,000-gas owner check locks its tokens for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas is a constant; the wallet is no proxy, and changeOwner replaces the key, not the gas.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x199b0999e2ead19d0f0e9d459071351de77a210d'
  code: decompiled
  code_url: code/0x7ba8390bfb56a852e29e348e39800ac09a09329fcb068293316f1a269fbd9798.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x236ebd377a44925a3428ed2d322014e4c0dc781a'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: 'Owner 0x236e...781a: move the DAI out with a signed relayed transfer before EIP-8151; the wallet cannot
  be fixed.'
evidence_level: bytecode
checks:
- id: gascall
  bytecode: '0x199b0999e2ead19d0f0e9d459071351de77a210d'
  has: 61062060006001610bb8f15060c05161
  says: the code CALLs the ecrecover precompile with a constant 3,000 gas, ignores the success flag and reads the
    output word at 0xc0
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ownercmp
  bytecode: '0x199b0999e2ead19d0f0e9d459071351de77a210d'
  has: 6000546105a05114
  says: the recovered address is compared with the owner in storage slot 0
  for:
  - evidence-1
  - what
  - whose
- id: msg
  bytecode: '0x199b0999e2ead19d0f0e9d459071351de77a210d'
  has: 5369676e657220646f6573206e6f74206d61746368206f776e6572
  says: a mismatch reverts with "Signer does not match owner"
  for:
  - what
- id: changeowner
  bytecode: '0x199b0999e2ead19d0f0e9d459071351de77a210d'
  has: 63a6f9dae1600051141561010b57
  says: changeOwner(address) is in the dispatcher; it checks CALLER against slot 0 and writes slot 0
  for:
  - justification
- id: relayed
  bytecode: '0x199b0999e2ead19d0f0e9d459071351de77a210d'
  has: 631c54e580
  says: the relayed token-transfer function 0x1c54e580 is in the dispatcher
  for:
  - action
  - what
- id: owner
  storage: '0x199b0999e2ead19d0f0e9d459071351de77a210d'
  slot: '0x0'
  is: '0x000000000000000000000000236ebd377a44925a3428ed2d322014e4c0dc781a'
  says: the owner is 0x236e...781a
  for:
  - action
  - whose
- id: ownercode
  code: '0x236ebd377a44925a3428ed2d322014e4c0dc781a'
  is: empty
  says: the owner is an account with no code, so it can sign today
  for:
  - notes
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x199b0999e2ead19d0f0e9d459071351de77a210d'
  is: '478637138779179502'
  says: the wallet holds 0.4786 DAI
  for:
  - action
  - what
  - whose
- id: usetx
  tx: '0x12868c2ddd3ba65f77a5a12fc5cb1de1bec937d9a5be531b5dd41f9aff2be22c'
  to: '0x199b0999e2ead19d0f0e9d459071351de77a210d'
  ok: true
  says: a relayed call to the wallet succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-199b0999, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Vyper meta-transaction wallet: its relayed functions check the owner''s signature
    through a call to the ecrecover precompile with a fixed 3,000 gas and no update path, so under EIP-8151 every
    relayed call fails. Re-rated MEDIUM to CRITICAL by the PQ-14 rule (candidate). Author and refuter agreed; filed
    at the study lead''s word (2026-12-02).'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: runtime 0x3de: CALL(3000, 0x01), result popped, output word 0xc0 compared with the owner in slot 0; no DELEGATECALL, one SSTORE"
  claims: "8abd8afb19d43e542cb44678d168c8bca3070c48c881162e348e73f1f02b715c"
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the owner, or a relayer it chooses, sends the relayed call (no caller check); the sender warms the owner''s address with an access list, and the fixed 3,000 gas then covers the 3,000-gas warm recovery.'
related: []
---

## What happens

This wallet moves tokens only on its owner's signature, checked with a 3,000-gas ecrecover; it holds 0.4786 DAI. EIP-8151 raises the cost above 3,000, so every relayed call reverts with "Signer does not match owner" and the DAI stays stuck.

## Evidence

- The [runtime code](https://etherscan.io/address/0x199b0999e2ead19d0f0e9d459071351de77a210d#code) calls address 1 with a constant 3,000 gas and compares the result with the stored owner.
- A [relayed call](https://etherscan.io/tx/0x12868c2ddd3ba65f77a5a12fc5cb1de1bec937d9a5be531b5dd41f9aff2be22c) recovered the owner and succeeded.

## Reviewer notes

### Mechanism

Unverified Vyper code. The four relayed functions (selectors 049afdbf, c9162298, f6acc645, 1c54e580) run one private check: it builds the ecrecover input at memory 0x620 and CALLs address 1 with a literal 3,000 gas, output to 0xc0 (bytes 61062060006001610bb8f15060c05161 at offset 0x3d5); the result of the CALL is popped, and the word at 0xc0 is compared with storage slot 0, the owner (6000546105a05114), reverting with "Signer does not match owner". Under EIP-8151 a successful recovery costs at least 3,200 gas, so the CALL fails, 0xc0 keeps no recovered address, and every relayed call reverts. The only function without a signature is changeOwner (a6f9dae1), guarded by CALLER == slot 0; it replaces the key, not the gas, so the token exits stay dead. No proxy slot or upgrade exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An update path: changeOwner replaces the owner key only; the 3,000 gas is a PUSH2 constant and the wallet is no proxy.
- Ruled out: A direct owner path to move the tokens: the only CALLER check in the code guards changeOwner.
- Ruled out: changeOwner to the zero address as an exit: a failed recovery leaves the signer word zero, so with a zero owner every relayed call would pass for any caller; that hands the wallet to whoever calls first and is no update path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: confirmed by a second check of the runtime and every check.
