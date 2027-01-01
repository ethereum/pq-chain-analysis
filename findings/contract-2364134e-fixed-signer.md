---
id: contract-2364134e-fixed-signer
format: 2
title: Pool's forwarded calls need one key nothing can replace
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, pool admins lose the co-signed call and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2364134ef692d0c4a1ce809915f8f3c9be708d62'
  code: bytecode
  code_url: https://etherscan.io/address/0x2364134ef692d0c4a1ce809915f8f3c9be708d62#code
  copies: 18
  family: 'b83a5ae9662c97800282b08c56154e49'
value:
  usd: 2820
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code; a new key needs a new factory and a new pool.
evidence_level: bytecode
checks:
- id: fwd-entry
  bytecode: '0x2364134ef692d0c4a1ce809915f8f3c9be708d62'
  has: 736cedbe5dd194a81a3aafe7bc46e2b348a58254d663148b9557
  says: the pool delegate-calls library function 0x148b9557 (forwarded call)
  for:
  - notes
- id: fwd-sig
  bytecode: '0x6cedbe5dd194a81a3aafe7bc46e2b348a58254d6'
  has: 601387015461091a90600160a060020a03166040517f666f72776172645472616e73616374696f6e
  says: the forwarded call hashes 'forwardTransaction' and checks it against the key in slot 19
  for:
  - evidence-1
  - justification
  - what
- id: fwd-req
  bytecode: '0x6cedbe5dd194a81a3aafe7bc46e2b348a58254d6'
  has: 836128f4565b151561092557600080fd
  says: the call reverts unless the signature check passes
  for:
  - notes
- id: issigned
  bytecode: '0x6cedbe5dd194a81a3aafe7bc46e2b348a58254d6'
  has: 612909612903856137c6565b84613809565b600160a060020a0395861695169490941494
  says: the check returns whether the recovered address equals the given key
  for:
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x6cedbe5dd194a81a3aafe7bc46e2b348a58254d6'
  has: 5b6001868285856040516000815260200160405260405193845260ff9092166020808501919091526040808501929092526060840192909252608090920191516020810390808403906000865af1
  says: the recovery is a CALL to address 1 given all remaining gas
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x6cedbe5dd194a81a3aafe7bc46e2b348a58254d6'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the library
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6cedbe5dd194a81a3aafe7bc46e2b348a58254d6'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the library
  for:
  - evidence-1
  - what
- id: setter
  bytecode: '0x6cedbe5dd194a81a3aafe7bc46e2b348a58254d6'
  has: 60158301805460ff1916821515179055601383018054600160a060020a031916
  says: library 0x61d67ca5 writes the skip flag in slot 21 and the key in slot 19
  for:
  - notes
- id: gate
  bytecode: '0x2364134ef692d0c4a1ce809915f8f3c9be708d62'
  has: 5b60165433600160a060020a0390811691161461091157600080fd5b736cedbe5dd194a81a3aafe7bc46e2b348a58254d66361d67ca5
  says: 0x5295dfe6 requires msg.sender to equal slot 22, then runs the setter
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x2364134ef692d0c4a1ce809915f8f3c9be708d62'
  slot: '0x13'
  is: '0x000000000000000000000000aa0afc85bc509270345bb579e6b3f4dffe4d8777'
  says: the key is 0xaa0afc85
  for:
  - what
- id: flag
  storage: '0x2364134ef692d0c4a1ce809915f8f3c9be708d62'
  slot: '0x15'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: slot 21 bit 0 is set, which turns on the signature checks of deposit, payToPresale and withdraw
  for:
  - notes
- id: owner
  storage: '0x2364134ef692d0c4a1ce809915f8f3c9be708d62'
  slot: '0x16'
  is: '0x000000000000000000000000c85588bd4d0a4fa0cf73c29681c1aaf27b8c4936'
  says: slot 22 holds the factory 0xc85588bd
  for:
  - notes
- id: signer-code
  code: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: empty
  says: the key's account has no code
  for:
  - action
  - what
- id: f-code
  code: '0xc85588bd4d0a4fa0cf73c29681c1aaf27b8c4936'
  is: contract
  says: the factory is a contract
  for:
  - evidence-2
- id: fdisp
  bytecode: '0xc85588bd4d0a4fa0cf73c29681c1aaf27b8c4936'
  has: 6060604052600436106100275763ffffffff60e060020a600035041663e891c0cd811461002c575b600080fd
  says: the factory dispatches only 0xe891c0cd
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fset
  bytecode: '0xc85588bd4d0a4fa0cf73c29681c1aaf27b8c4936'
  has: 6000f080151561015d57600080fd5b600154909150600160a060020a0380831691635295dfe691
  says: after CREATE the factory calls 0x5295dfe6 on the new pool with its slot-1 key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: f-signer
  storage: '0xc85588bd4d0a4fa0cf73c29681c1aaf27b8c4936'
  slot: '0x1'
  is: '0x000000000000000000000000aa0afc85bc509270345bb579e6b3f4dffe4d8777'
  says: the factory's slot-1 key is the same key
  for:
  - action
- id: rot-ok
  call: '0x2364134ef692d0c4a1ce809915f8f3c9be708d62'
  data: '0x5295dfe6000000000000000000000000aa0afc85bc509270345bb579e6b3f4dffe4d87770000000000000000000000000000000000000000000000000000000000000001'
  from: '0xc85588bd4d0a4fa0cf73c29681c1aaf27b8c4936'
  is: 0x
  says: 0x5295dfe6 succeeds when sent from the factory
  for:
  - evidence-2
  - what
- id: rot-other
  call: '0x2364134ef692d0c4a1ce809915f8f3c9be708d62'
  data: '0x5295dfe6000000000000000000000000aa0afc85bc509270345bb579e6b3f4dffe4d87770000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000beef'
  reverts: true
  says: 0x5295dfe6 reverts from any other account
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2364134ef692d0c4a1ce809915f8f3c9be708d62'
  is: '1562814070351758794'
  says: the pool holds 1.56 ETH
  for:
  - notes
- id: dep-sig
  bytecode: '0x6cedbe5dd194a81a3aafe7bc46e2b348a58254d6'
  has: 601587015460ff1615610bed576013870154600160a060020a0316158015
  says: deposit checks a signature against the slot-19 key when the slot-21 flag is set
  for:
  - notes
- id: pay-sig
  bytecode: '0x6cedbe5dd194a81a3aafe7bc46e2b348a58254d6'
  has: 60158b015460ff1615611c8d5760138b0154600160a060020a0316158015
  says: payToPresale checks a signature against the slot-19 key when the slot-21 flag is set
  for:
  - notes
- id: wd-sig
  bytecode: '0x6cedbe5dd194a81a3aafe7bc46e2b348a58254d6'
  has: 601588015460ff16156122eb576013880154600160a060020a0316158015
  says: withdraw checks a signature against the slot-19 key when the slot-21 flag is set
  for:
  - notes
- id: wd-tag
  bytecode: '0x6cedbe5dd194a81a3aafe7bc46e2b348a58254d6'
  has: 60138801546122c490600160a060020a03166040517f7769746864726177
  says: the withdraw signature is over the tag 'withdraw' and checked against the slot-19 key
  for:
  - notes
- id: state-paid
  storage: '0x2364134ef692d0c4a1ce809915f8f3c9be708d62'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the pool's state is 2 (Paid)
  for:
  - what
- id: state-helper
  bytecode: '0x6cedbe5dd194a81a3aafe7bc46e2b348a58254d6'
  has: 5b806003811115610ff357fe5b825460ff16600381111561100357fe5b1461100d57600080fd
  says: helper 0xfe7 reverts unless the state equals the required one
  for:
  - what
- id: dep-open
  bytecode: '0x6cedbe5dd194a81a3aafe7bc46e2b348a58254d6'
  has: 610aa4876000610fe7
  says: deposit requires state 0
  for:
  - what
- id: wd-open
  bytecode: '0x6cedbe5dd194a81a3aafe7bc46e2b348a58254d6'
  has: 6121dd886000610fe7
  says: withdraw requires state 0
  for:
  - what
- id: pay-open
  bytecode: '0x6cedbe5dd194a81a3aafe7bc46e2b348a58254d6'
  has: 611ae08b6000610fe7
  says: payToPresale requires state 0
  for:
  - what
- id: no-reopen
  bytecode: '0x6cedbe5dd194a81a3aafe7bc46e2b348a58254d6'
  has: '600061352956'
  absent: true
  says: the state setter 0x3529 is never called with state 0
  for:
  - what
- id: fwd-admin
  bytecode: '0x6cedbe5dd194a81a3aafe7bc46e2b348a58254d6'
  has: 6107ec876107b4565b6013870154600160a060020a0316158015
  says: forwardTransaction runs the admin check, then the key check without reading the slot-0x15 flag
  for:
  - evidence-1
  - what
- id: fees-all
  storage: '0x2364134ef692d0c4a1ce809915f8f3c9be708d62'
  slot: '0x10'
  is: '0x00000000000000000000000000000000000000000000000015b03b1de94c85ca'
  says: the fee counter equals the pool's whole ETH balance (1,562,814,070,351,758,794 wei)
  for:
  - notes
- id: "who-sends"
  tx: "0x39201015b6e360081f6651b8e74590aae208bb1eb251a15bf8ddfb0431b9334b"
  to: "0x2364134ef692d0c4a1ce809915f8f3c9be708d62"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
- id: "exit"
  call: "0x2364134ef692d0c4a1ce809915f8f3c9be708d62"
  data: "0x12d7e533"
  from: "0xaa0afc85bc509270345bb579e6b3f4dffe4d8777"
  is: "0x"
  says: "the key takes the fee out by a direct call, which its account can still send"
  for:
  - notes
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2364134e-c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/what-3/title: deposit, withdraw and payToPresale are already closed for good (pool state
    Paid, no path back to Open); only the admins'' forwardTransaction still depends on the key; whose: the whole
    1.56 ETH is the fee counter (slot 0x10), owed to the fee manager, i.e. the operator''s, not members'' (the card
    was edited after this answer)'
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified pool (later version of the contract-937478e7 family): its admins'' forwardTransaction
    needs an ECDSA signature (all gas, no ERC-1271) from key 0xaa0afc85, which only the factory 0xc85588bd sets,
    on a pool it just created, so nothing can replace it: moved from rotate-signer-before-migrating to fixed-signer,
    INFORMATIONAL PQ-17. Deposit, withdraw and payToPresale are closed for good (state 2, paid). Reworked after
    the card check: whose is left open, with the question of who can pay out the fee balance that equals the pool''s
    ETH. Stays a candidate (bytecode only).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran OK on the node at the block: the forwarded call recovers by ecrecover against the stored key with no ERC-1271, only the factory can set that key and only on a pool it creates, and deposit, withdraw and payToPresale are closed for good. PQ-17 INFORMATIONAL migration-notice and the action follow the rules; the fee-payout question leaves the impact open and keeps the card a candidate."
  claims: "4000af66c81955e3c443fdd5ad771d68c00e4914c21f879697ac561813b69b9c"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover checks against the slot-19 key (fwd-sig/issigned); only the factory sets it and sets the same key; state 2 closes deposit/withdraw/pay; key has no code; exit runs; admins lose, unfixed third-party"
  claims: "e397f906987429d5e522a71ce9b79155502c0df08bd8a9798ef77249552c26bc"
related: []
---

## What happens

This finished pool forwards a call only on an ECDSA signature from one stored key that nobody can replace. If that key's account takes real code, such calls stop and pool admins can't make it vouch. The 1.56 ETH held is the fee, which the key takes out by a direct call.

## Evidence

- [The pool's library](https://etherscan.io/address/0x6cedbe5dd194a81a3aafe7bc46e2b348a58254d6#code) checks forwarded-call signatures by ecrecover against the stored key, with no ERC-1271.
- [The factory](https://etherscan.io/address/0xc85588bd4d0a4fa0cf73c29681c1aaf27b8c4936#code), the only account allowed to set the key, sets it right after creating a pool and has no other function.

## Reviewer notes

### Mechanism

Unverified; read from bytecode, decompiler as a lead. The pool (version() 7) delegate-calls library 0x6cedbe5d with its own storage. Four library paths hash a tag ('forwardTransaction' at pc 0x82d, 'deposit' 0xb33, 'payToPresale' 0x1b64, 'withdraw' 0x222b) with the pool and arguments and require a signature recovered, by a CALL to address 1 with all gas, to equal the key in slot 19 (0xaa0afc85). forwardTransaction always checks; deposit, payToPresale and withdraw check when slot 21 bit 0 is set (SLOAD, ISZERO, JUMPI past the check), and it is set here (slot 21 = 1). Only 0x5295dfe6 writes the key (slot 19) and the flag (slot 21), and it requires msg.sender to equal slot 22, the factory 0xc85588bd. The factory dispatches only 0xe891c0cd, which CREATEs a pool and calls 0x5295dfe6 on that new pool with its slot-1 key (the same 0xaa0afc85). Amended text: pool admins need the key's signature and lose the co-signed call when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 18 addresses run this code.
- Ruled out: The row's root issue: the key is stored, but only the factory can set it, and only on a pool it is creating; no live account can rotate it, so this is filed as fixed-signer.
- Ruled out: An ERC-1271 route: the library holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: A fixed gas amount: the recovery CALL forwards all remaining gas.
- Ruled out: The family: 18 addresses run this code; this is the richest, and the factory gives every pool it creates the same key.
- Ruled out: Whose money: the pool holds 1.56 ETH at stage 2 (slot 0), equal to slot 16; who owns it was not established, so whose is left empty.
- The ETH held equals the fee counter; the key takes it out by a direct call, which an account with code can still make.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.
