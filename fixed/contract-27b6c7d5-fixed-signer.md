---
id: contract-27b6c7d5-fixed-signer
format: 2
title: ETH withdrawal stops if its one fixed key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the one fixed key's account takes real code; then the withdrawal of the ETH it holds
  reverts.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x27b6c7d5fecff62bd6947b2d1b54a3c705a5001c'
  code: decompiled
  code_url: code/0x943234123f3e1c4ed59cb72eb1fbe1225369284fb92bc57b8bd12d7b9b1ab1c2.sol
  copies: 2
  family: 3ac6f04266a6d53a6e244540eec3d0b0
  admin: '0x534cb12382d83c2baf16a8ae93e5c779aa606809'
value:
  usd: 163
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Withdraw the ETH with the key's account before that account takes real code; no function here replaces the
  key.
evidence_level: bytecode
checks:
- id: withdraw-entry
  bytecode: '0x27b6c7d5fecff62bd6947b2d1b54a3c705a5001c'
  has: 637556a6ea1461010457
  says: selector 0x7556a6ea jumps to 0x0104
  for:
  - action
  - evidence-1
  - what
- id: withdraw-jump
  bytecode: '0x27b6c7d5fecff62bd6947b2d1b54a3c705a5001c'
  has: 5b6104c7565b
  says: the jump target 0x0104 jumps on to the handler at 0x04c7
  for:
  - action
  - evidence-1
  - what
- id: withdraw-handler
  bytecode: '0x27b6c7d5fecff62bd6947b2d1b54a3c705a5001c'
  has: 5b346104f5576104d7366004610145565b6104df610f9c565b
  says: the handler at 0x04c7 refuses ETH sent with the call and runs the routine at 0x0f9c
  for:
  - action
  - evidence-1
  - what
- id: check-then-pay
  bytecode: '0x27b6c7d5fecff62bd6947b2d1b54a3c705a5001c'
  has: 5b610fa4610d1f565b56
  says: the routine at 0x0f9c runs the signature check at 0x0d1f before the payout
  for:
  - what
- id: rec-hash
  bytecode: '0x27b6c7d5fecff62bd6947b2d1b54a3c705a5001c'
  has: 60205f610d2c6006610c38565b610d396002600701610c5f565b
  says: the check loads the hash from slot 6 and v from slot 9 (r and s from slots 7 and 8)
  for:
  - evidence-1
  - what
- id: rec-call
  bytecode: '0x27b6c7d5fecff62bd6947b2d1b54a3c705a5001c'
  has: 60015afa15610e3157610d805f51610c6c565b610d92610d8c33610203565b91610203565b148015
  says: it calls precompile 1 with all gas and compares the recovered address with the caller
  for:
  - evidence-1
  - justification
  - what
- id: rec-second
  bytecode: '0x27b6c7d5fecff62bd6947b2d1b54a3c705a5001c'
  has: 60205f610dbb6006610c38565b610dc86002600a01610c5f56
  says: the second try uses the same hash (slot 6) with v from slot 12 (r and s from slots 10 and 11)
  for:
  - evidence-1
  - what
- id: payout
  bytecode: '0x27b6c7d5fecff62bd6947b2d1b54a3c705a5001c'
  has: 5b610f885f80610f2f30610e36565b3133
  says: the payout reads the contract's own balance and sends it to the caller
  for:
  - action
  - justification
  - what
- id: s6
  storage: '0x27b6c7d5fecff62bd6947b2d1b54a3c705a5001c'
  slot: '0x6'
  is: '0x9b874b9551d079ba0155943b43cda79de5332ee126b8ec946bcd1ea3965d4ac9'
  says: the stored hash
  for:
  - evidence-2
- id: s7
  storage: '0x27b6c7d5fecff62bd6947b2d1b54a3c705a5001c'
  slot: '0x7'
  is: '0xa6d1e4b3a3a1cb46e6f3b8d572401fabcf7926f140a6185465da929fdbb3e188'
  says: r of the first stored signature
  for:
  - evidence-2
- id: s8
  storage: '0x27b6c7d5fecff62bd6947b2d1b54a3c705a5001c'
  slot: '0x8'
  is: '0x4a5ca48cc66f8460497ec1029ff2450697a837b6cd0a3715445ca32c333ec7c2'
  says: s of the first stored signature
  for:
  - evidence-2
- id: s9
  storage: '0x27b6c7d5fecff62bd6947b2d1b54a3c705a5001c'
  slot: '0x9'
  is: '0x1b'
  says: v of the first stored signature is 27
  for:
  - evidence-2
- id: s10
  storage: '0x27b6c7d5fecff62bd6947b2d1b54a3c705a5001c'
  slot: '0xa'
  is: '0xa6d1e4b3a3a1cb46e6f3b8d572401fabcf7926f140a6185465da929fdbb3e188'
  says: r of the second stored signature, the same as the first
  for:
  - evidence-2
- id: s11
  storage: '0x27b6c7d5fecff62bd6947b2d1b54a3c705a5001c'
  slot: '0xb'
  is: '0x4a5ca48cc66f8460497ec1029ff2450697a837b6cd0a3715445ca32c333ec7c2'
  says: s of the second stored signature, the same as the first
  for:
  - evidence-2
- id: s12
  storage: '0x27b6c7d5fecff62bd6947b2d1b54a3c705a5001c'
  slot: '0xc'
  is: '0x1b'
  says: v of the second stored signature is 27
  for:
  - evidence-2
- id: key-call
  call: '0x27b6c7d5fecff62bd6947b2d1b54a3c705a5001c'
  data: '0x7556a6ea'
  from: '0x1a0572563f62beb7a3f6fcd97e08346ab18ddb47'
  is: 0x
  says: the withdrawal succeeds when 0x1a0572563f62beb7a3f6fcd97e08346ab18ddb47 calls it, so the stored signatures
    recover that address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: other-call
  call: '0x27b6c7d5fecff62bd6947b2d1b54a3c705a5001c'
  data: '0x7556a6ea'
  from: '0x534cb12382d83c2baf16a8ae93e5c779aa606809'
  reverts: true
  says: the same withdrawal reverts when the owner calls it
  for:
  - justification
  - what
- id: key-code
  code: '0x1a0572563f62beb7a3f6fcd97e08346ab18ddb47'
  is: empty
  says: the key's account has no code at the block
  for:
  - evidence-2
  - what
- id: key-nonce
  nonce: '0x1a0572563f62beb7a3f6fcd97e08346ab18ddb47'
  min: 335
  says: the key's account has sent at least 335 transactions
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x27b6c7d5fecff62bd6947b2d1b54a3c705a5001c'
  is: '90281011526633613'
  says: the contract holds about 0.09 ETH
  for:
  - what
- id: no-proxy
  storage: '0x27b6c7d5fecff62bd6947b2d1b54a3c705a5001c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: the address is not an upgradeable proxy'
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-27b6c7d5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-38, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified contract read from bytecode and a decompiler''s lead: it holds about 0.09 ETH and pays
    it out (a withdrawal 0x7556a6ea, a batch call 0xd11633dc, and a fallback delegate-calling Multicall3) only when
    two signatures stored in it recover to the caller, the key 0x1a05...db47, an account without code; no runtime
    code writes those slots, so the key is fixed. Nobody enters or registers here, so the row''s issue does not
    fit: moved to fixed-signer, PQ-17, INFORMATIONAL (was LOW). If that key''s account takes real code, nothing
    can move the ETH. Candidate on bytecode evidence; whose open. Refuter agreed, no objection; it recovered the
    key from the stored signature offline. No correction.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rec-call/rec-second check stored signatures (s6-s12) against CALLER; key-call passes only for 0x1a05..., other-call reverts, no runtime writer of slots 6-12 is shown"
  claims: "f7e03f3f95467b807d10875df016dfd9d042c66685509417f6470755b38ef2e0"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the key holder 0x1a05 loses and is the only one who can send: 0xd11633dc recovers the stored signatures (code/0x9432...sol:243-245; disassembly 0x1180, 0x1210) and requires the result to equal msg.sender (require at 0x0cf6), so the holder's own wallet calls it and vouches for the stored signature in the same call; it then runs caller-named calls (target, value, data) with all gas (CALL at 0x1325-0x1326), so the ETH can go to any account, not only by the 2,300-gas transfer of 0x7556a6ea (0x0f21-0x0f7a)."
related: []
---

## What happens

This unverified contract holds 0.09 ETH. Its withdrawal pays the whole balance to the caller only when a signature stored in the contract recovers to that caller. If that key's account takes real code, the withdrawal reverts; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x27b6c7d5fecff62bd6947b2d1b54a3c705a5001c#code) recovers a stored hash and signature with the precompile and requires the result to equal the caller.
- Both stored signatures are the same and recover [0x1a0572563f62beb7a3f6fcd97e08346ab18ddb47](https://etherscan.io/address/0x1a0572563f62beb7a3f6fcd97e08346ab18ddb47), an account without code.

## Reviewer notes

### Mechanism

Selector 0x7556a6ea (handler at 0x04c7, non-payable) jumps to 0x0f9c, which runs the check at 0x0d1f and then the payout at 0x0f21. The check calls precompile 1 with all remaining gas on (hash = slot 6, v = slot 9, r = slot 7, s = slot 8) and compares the result with CALLER; if that fails it recovers again on (slot 6, v = slot 12, r = slot 10, s = slot 11) and compares with CALLER; neither matching reverts. At the block both stored signatures are identical and recover 0x1a0572563f62beb7a3f6fcd97e08346ab18ddb47 (an account with no code, nonce 335). The payout sends address(this).balance to CALLER as a 2,300-gas transfer. The same two-signature check gates selector 0xd11633dc (recovery at 0x1180/0x1210, batch payout) and the fallback branch that delegate-calls Multicall3 tryAggregate (check at 0x2528, plus a hash of calldata against a constant). The runtime code has two SSTORE sites: one helper writes mapping slots 0 and 1 (balances, allowances), the other writes slot 5 (owner, in transferOwnership/renounceOwnership). Nothing at runtime writes slots 6 to 12, and the EIP-1967 implementation slot is empty, so the key was fixed at deployment and only a new deployment changes it. The owner 0x534cb12382d83c2baf16a8ae93e5c779aa606809 has no path to the ETH in the code read. Other CALL sites (0x14f2, 0x1b92, 0x1c2b) return CALLVALUE to CALLER in the receive and fallback paths; 0x26e4 reads Multicall3 getLastBlockHash.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the old claim of an entry or registration by the entrant's own signature: no function registers anyone; the recovered address is fixed by signatures stored in slots 6 to 12, not given by the caller.
- Ruled out: a fixed gas amount: the precompile call passes GAS (all remaining gas), bytes 60015afa.
- Ruled out: an unset key: slots 6 to 12 are non-zero and recover a live account with no code and nonce 335.
- Ruled out: an ERC-1271 or code-size path for the key: the check has none; every ETH payout path found (0x7556a6ea, 0xd11633dc, the Multicall3 delegate-call branch) is gated by the same recovery.
- Ruled out: a proxy or setter that could replace the key: the EIP-1967 slot is empty and no runtime SSTORE writes slots 6 to 12 (read from the disassembly, not checkable as a single read).
- Ruled out: the one other address running this code is not reviewed here; its stored key may differ.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
