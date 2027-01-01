---
id: contract-ad2406ae-fixed-signer
format: 2
title: PrimaBlock pool signing key cannot be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, contributors lose the deposit and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xad2406ae4eadca4176c8d72a5bc6c70351b741a2'
  code: decompiled
  code_url: code/0x9bdc7cab213d4a677f5ccd4bfe9b1f92938a20e2506bb436ca7b135e84a08576.sol
  copies: 123
  family: 'ca4939cf9b90ecbd76ec15b49a77ae81'
value:
  usd: 19850
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep key 0xaa0afc85 free of real code (an EIP-7702 delegation keeps working) while this pool takes deposits.
evidence_level: bytecode
checks:
- id: r2-slot
  storage: '0xad2406ae4eadca4176c8d72a5bc6c70351b741a2'
  slot: '0x13'
  is: '0x000000000000000000000000aa0afc85bc509270345bb579e6b3f4dffe4d8777'
  says: key in slot 0x13
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r2-lib
  bytecode: '0xad2406ae4eadca4176c8d72a5bc6c70351b741a2'
  has: 7318d13dc217928e416044aca1ee3d2d89c969349b
  says: pool delegates to the library
  for:
  - what
- id: r2-fac
  storage: '0xad2406ae4eadca4176c8d72a5bc6c70351b741a2'
  slot: '0x16'
  is: '0x0000000000000000000000008ad364b5754b0b691a8cee22f4df91ee16ee1c28'
  says: factory in slot 0x16
  for:
  - what
- id: r2-facsel
  bytecode: '0x8ad364b5754b0b691a8cee22f4df91ee16ee1c28'
  has: 63e891c0cd
  says: factory create entry
  for:
  - what
- id: r2-facset
  bytecode: '0x8ad364b5754b0b691a8cee22f4df91ee16ee1c28'
  has: 635295dfe6
  says: factory calls the key setter (from its create entry)
  for:
  - what
- id: r2-eoa
  code: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: empty
  says: key has no code
  for:
  - justification
- id: r2-live
  nonce: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  min: 223
  says: key live
  for:
  - action
- id: r2-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xad2406ae4eadca4176c8d72a5bc6c70351b741a2'
  is: '11000000000000000000'
  says: 11 ETH
  for:
  - evidence-1
  - what
  - whose
- id: r2-state
  storage: '0xad2406ae4eadca4176c8d72a5bc6c70351b741a2'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: state 0, open
  for:
  - what
  - whose
- id: r2-contrib
  storage: '0xad2406ae4eadca4176c8d72a5bc6c70351b741a2'
  slot: '0x7'
  is: '0x00000000000000000000000000000000000000000000000098a7d9b8314c0000'
  says: recorded contributions 11 ETH
  for:
  - evidence-1
  - what
  - whose
- id: r2-wd
  bytecode: '0xad2406ae4eadca4176c8d72a5bc6c70351b741a2'
  has: 632e1a7d4d
  says: withdraw(uint256) entry
  for:
  - action
  - what
- id: r2-wdall
  bytecode: '0xad2406ae4eadca4176c8d72a5bc6c70351b741a2'
  has: 63853828b6
  says: withdraw-all entry
  for:
  - action
  - what
- id: r2-close-signer
  call: '0xad2406ae4eadca4176c8d72a5bc6c70351b741a2'
  data: '0xa9cc4718'
  from: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: 0x
  says: the key closes the pool by a direct call
  for:
  - what
- id: r2-close-other
  call: '0xad2406ae4eadca4176c8d72a5bc6c70351b741a2'
  data: '0xa9cc4718'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: another caller cannot
  for:
  - what
- id: r2-no1271
  bytecode: '0xad2406ae4eadca4176c8d72a5bc6c70351b741a2'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 in pool
  for:
  - notes
- id: r2-no1271-lib
  bytecode: '0x18d13dc217928e416044aca1ee3d2d89c969349b'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 in library
  for:
  - notes
- id: rec
  tx: '0x04e31f307bbedcd6b82e901cd7efab56b3e5b6463bdf0b80d0fd925fc817875b'
  ok: true
  says: a signed call to the pool succeeded
  for:
  - notes
- id: "who-sends"
  tx: "0x04e31f307bbedcd6b82e901cd7efab56b3e5b6463bdf0b80d0fd925fc817875b"
  to: "0xad2406ae4eadca4176c8d72a5bc6c70351b741a2"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
- id: "exit"
  call: "0x60b9127afacd5ec5a80d9b03d397a7f21ae2c166"
  data: "0x853828b6"
  from: "0x1111111111111111111111111111111111111111"
  override: {"0x60b9127afacd5ec5a80d9b03d397a7f21ae2c166": {"code": "0x3615604257365f5f375f5f365f5f73ad2406ae4eadca4176c8d72a5bc6c70351b741a25af15073ad2406ae4eadca4176c8d72a5bc6c70351b741a2315f5260205ff35b00"}}
  is: "0x0000000000000000000000000000000000000000000000000de0b6b3a7640000"
  says: "withdrawAll, sent by a contributor through stand-in code, takes its 10 ETH out unsigned: the pool goes from 11 to 1 ETH"
  for:
  - notes
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ad2406ae-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: funds-locked is wrong; the key''s migration locks nothing (unsigned withdrawals, direct
    close); impact should be liveness. The 2,300-gas payout is real (library bytecode ISZERO PUSH2 0x08fc MUL) but
    concerns a contributor''s own receive code, not the key (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified PrimaBlock pool: deposits and an admin call are signed by key 0xaa0afc85, which only
    the factory sets on a new pool; if the key takes real code the signed steps stop, but it still closes the pool
    by direct call and contributors withdraw their 11 ETH unsigned: liveness. Moved to fixed-signer, PQ-17, INFORMATIONAL.
    The refuter''s second-round objection (impact liveness, not funds-locked: the 2,300-gas payout depends on the
    contributor''s account, not the key) was applied by the reader, with the action now for the key holder.'
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: library checks signature against slot-0x13 key 0xaa0afc85 (bytecode), only factory sets it on new pools; state 0 open, 11 ETH withdrawable unsigned (exit 11->1); key no code; contributors lose, unfixed third-party"
  claims: "e7e734731617787a7851c6dca9460e771d97ef9c0c34f636180b5b6f0135a999"
related: []
---

## What happens

This open pool takes deposits, and an admin call, only with an ECDSA signature from one stored key nobody can replace. If its account takes real code, both stop for good and contributors can't make it vouch. They still withdraw the 11 ETH held without a signature.

## Evidence

- [The pool](https://etherscan.io/address/0xad2406ae4eadca4176c8d72a5bc6c70351b741a2#code) holds 11 ETH of contributions and the key 0xaa0afc85 in slot 0x13.

## Reviewer notes

### Mechanism

The pool wrapper delegatecalls each entry to library 0x18d13dc2. Signed deposits (aa0b7db7 to 14c937bb) and the admin call 1fb75dbf (to 148b9557) recover a signature and compare it with the signer in slot 19, 0xaa0afc85; past recoveries returned that key 16 times. 5295dfe6, which sets it, requires msg.sender to equal slot 0x16, the factory 0x8ad364b5; the factory's dispatcher has a single entry, e891c0cd, which creates a new pool and initialises it, so no route reaches an existing pool. The library also requires slot 0x13 == msg.sender in its close, confirm, refund and fee paths, so the key closes the pool (0xa9cc4718) directly at the block. Contributors withdraw (0x2e1a7d4d, 0x853828b6) with no signature, paid by a 2,300-gas transfer. Amended text: contributors need the key's signature and lose the deposit when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 123 addresses run this code.
- Ruled out: a signed shortcut for users: the signature checked is the operator key, not the caller's.
- Ruled out: an ERC-1271 path: neither pool nor library has 0x1626ba7e.
- Ruled out: a replace path: the setter is factory-only, called from its create entry.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
