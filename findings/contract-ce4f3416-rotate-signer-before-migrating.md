---
id: contract-ce4f3416-rotate-signer-before-migrating
format: 2
title: Link3 Mystery Box signer must rotate its key before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can replace the key first, so the mint
  is not lost.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce4f341622340d56e397740d325fd357e62b91cb'
  code: bytecode
  code_url: https://etherscan.io/address/0xce4f341622340d56e397740d325fd357e62b91cb#code
  proxy_of: '0x8aec8907e7f4ca94aae9d2d6f09bb085d0c50d3e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x39e0c6e610a8d7f408dd688011591583cbc1c3ce'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer key with setSigner before moving that signer's account to real code; an EIP-7702 delegation
  keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0xce4f341622340d56e397740d325fd357e62b91cb'
  fn: name()(string)
  is: Link3 Mystery Box
  says: the contract calls itself Link3 Mystery Box
  for:
  - notes
- id: paused
  call: '0xce4f341622340d56e397740d325fd357e62b91cb'
  fn: paused()(bool)
  is: true
  says: the pause flag is set at the block; it gates transfers, not the signed mint
  for:
  - what
- id: signer
  call: '0xce4f341622340d56e397740d325fd357e62b91cb'
  fn: getSigner()(address)
  is: '0x2a2ea826102c067ece82bc6e2b7cf38d7ebb1b82'
  says: the stored signer is 0x2a2e...1b82
  for:
  - action
  - justification
  - what
- id: signer-slot
  storage: '0xce4f341622340d56e397740d325fd357e62b91cb'
  slot: '0x0b'
  is: '0x0000000000000000000000002a2ea826102c067ece82bc6e2b7cf38d7ebb1b82'
  says: the signer getter returns the address in storage slot 11
  for:
  - notes
- id: owner
  call: '0xce4f341622340d56e397740d325fd357e62b91cb'
  fn: owner()(address)
  is: '0x39e0c6e610a8d7f408dd688011591583cbc1c3ce'
  says: the owner is 0x39e0...c3ce
  for:
  - what
- id: owner-code
  code: '0x39e0c6e610a8d7f408dd688011591583cbc1c3ce'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: signer-code
  code: '0x2a2ea826102c067ece82bc6e2b7cf38d7ebb1b82'
  is: empty
  says: the signer is an account with no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x39e0c6e610a8d7f408dd688011591583cbc1c3ce'
  min: 1
  says: the owner has sent transactions, so it is a live key
  for:
  - notes
- id: signer-nonce
  nonce: '0x2a2ea826102c067ece82bc6e2b7cf38d7ebb1b82'
  min: 1
  says: the signer has sent transactions, so it is a live key
  for:
  - notes
- id: set-signer-sel
  selector: '0x8aec8907e7f4ca94aae9d2d6f09bb085d0c50d3e'
  fn: setSigner(address)
  says: setSigner(address) is in the implementation's dispatcher
  for:
  - what
- id: no-1271
  selector: '0x8aec8907e7f4ca94aae9d2d6f09bb085d0c50d3e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 path for a signer that is a contract
  for:
  - what
- id: invalid-sig
  bytecode: '0x8aec8907e7f4ca94aae9d2d6f09bb085d0c50d3e'
  has: 494e56414c49445f5349474e4154555245
  says: the code reverts with the message INVALID_SIGNATURE
  for:
  - what
- id: all-gas
  bytecode: '0x8aec8907e7f4ca94aae9d2d6f09bb085d0c50d3e'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a staticcall that forwards all gas, not a fixed 3,000
  for:
  - notes
- id: signer-load
  bytecode: '0x8aec8907e7f4ca94aae9d2d6f09bb085d0c50d3e'
  has: 600b546001600160a01b03168461144a
  says: the signed call loads slot 11 and passes it to the signature checker
  for:
  - what
- id: mint-sel
  bytecode: '0x8aec8907e7f4ca94aae9d2d6f09bb085d0c50d3e'
  has: 63159a4095
  says: the implementation dispatches selector 0x159a4095, the signed call
  for:
  - what
- id: total-minted
  call: '0xce4f341622340d56e397740d325fd357e62b91cb'
  fn: totalMinted()(uint256)
  is: 5385
  says: 5,385 tokens have been minted at the block
  for:
  - what
- id: mint-call
  call: '0xce4f341622340d56e397740d325fd357e62b91cb'
  data: '0x159a409500000000000000000000000039e0c6e610a8d7f408dd688011591583cbc1c3ce000000000000000000000000000000000000000000000000000000000000001bc45250b5f6f4cab4446d42bdb4add24bed89b9cc2150cf30bd8273688a798536608b522c5a878241b6c43abf94ecb8d4748989b500b8ebd59243f8fb612222440000000000000000000000000000000000000000000000000000000077359400'
  from: '0x39e0c6e610a8d7f408dd688011591583cbc1c3ce'
  override:
    '0xce4f341622340d56e397740d325fd357e62b91cb':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000100'
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x000000000000000000000000f1c80710652aba88f31c0175e16a7b9f70cc4296'
  is: '0x000000000000000000000000000000000000000000000000000000000000150a'
  says: with that key in the signer slot the signed call mints token 5386
  for:
  - evidence-1
  - justification
  - what
- id: mint-reject
  call: '0xce4f341622340d56e397740d325fd357e62b91cb'
  data: '0x159a409500000000000000000000000039e0c6e610a8d7f408dd688011591583cbc1c3ce000000000000000000000000000000000000000000000000000000000000001bc45250b5f6f4cab4446d42bdb4add24bed89b9cc2150cf30bd8273688a798536608b522c5a878241b6c43abf94ecb8d4748989b500b8ebd59243f8fb612222440000000000000000000000000000000000000000000000000000000077359400'
  from: '0x39e0c6e610a8d7f408dd688011591583cbc1c3ce'
  override:
    '0xce4f341622340d56e397740d325fd357e62b91cb':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000100'
  reverts_with: INVALID_SIGNATURE
  says: with the stored signer left in place the same signature is refused
  for:
  - evidence-1
  - what
- id: set-signer-owner
  call: '0xce4f341622340d56e397740d325fd357e62b91cb'
  data: '0x6c19e7830000000000000000000000002222222222222222222222222222222222222222'
  from: '0x39e0c6e610a8d7f408dd688011591583cbc1c3ce'
  is: 0x
  says: the owner's setSigner call succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-signer-stranger
  call: '0xce4f341622340d56e397740d325fd357e62b91cb'
  data: '0x6c19e7830000000000000000000000002222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: UNAUTHORIZED
  says: anyone else's setSigner call reverts UNAUTHORIZED
  for:
  - evidence-2
- id: unpause-owner
  call: '0xce4f341622340d56e397740d325fd357e62b91cb'
  data: '0x02329a290000000000000000000000000000000000000000000000000000000000000000'
  from: '0x39e0c6e610a8d7f408dd688011591583cbc1c3ce'
  is: 0x
  says: the owner can clear the pause flag
  for:
  - what
- id: unpause-stranger
  call: '0xce4f341622340d56e397740d325fd357e62b91cb'
  data: '0x02329a290000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: UNAUTHORIZED
  says: anyone else cannot clear the pause flag
  for:
  - notes
- id: upgrade-owner
  call: '0xce4f341622340d56e397740d325fd357e62b91cb'
  data: '0x3659cfe60000000000000000000000008aec8907e7f4ca94aae9d2d6f09bb085d0c50d3e'
  from: '0x39e0c6e610a8d7f408dd688011591583cbc1c3ce'
  is: 0x
  says: the owner can change the implementation
  for:
  - notes
- id: upgrade-stranger
  call: '0xce4f341622340d56e397740d325fd357e62b91cb'
  data: '0x3659cfe60000000000000000000000008aec8907e7f4ca94aae9d2d6f09bb085d0c50d3e'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: UNAUTHORIZED
  says: anyone else cannot change the implementation
  for:
  - notes
- id: mint-live
  call: '0xce4f341622340d56e397740d325fd357e62b91cb'
  data: '0x159a409500000000000000000000000039e0c6e610a8d7f408dd688011591583cbc1c3ce000000000000000000000000000000000000000000000000000000000000001bc45250b5f6f4cab4446d42bdb4add24bed89b9cc2150cf30bd8273688a798536608b522c5a878241b6c43abf94ecb8d4748989b500b8ebd59243f8fb612222440000000000000000000000000000000000000000000000000000000077359400'
  from: '0x39e0c6e610a8d7f408dd688011591583cbc1c3ce'
  override:
    '0xce4f341622340d56e397740d325fd357e62b91cb':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x000000000000000000000000f1c80710652aba88f31c0175e16a7b9f70cc4296'
  is: '0x000000000000000000000000000000000000000000000000000000000000150a'
  says: with the real pause bit set and only the signer slot overridden, the signed call still mints token 5386
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ce4f3416, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-67, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Link3 Mystery Box (the proxy 0xce4f3416 over the unverified 0x8aec8907) mints on selector 0x159a4095
    only when the signature recovers with ecrecover (all gas forwarded) to the signer in slot 11, which setSigner
    (owner-gated, owner a live EOA with nonce 41) replaces; there is no ERC-1271 path. Re-rated LOW to INFORMATIONAL
    (migration notice, PQ-17), a candidate because the implementation is unverified and every code fact is bytecode
    plus a simulated call. The signed mint is live: the pause bit is set, but the call does not read it — with the
    signer slot overridden to the key its signature recovers, the same call returns token 5386 under the real pause
    bit. The refuter agreed and noted exactly that, so the reader corrected What happens, the mechanism and the
    ruled-out line (the first text said the mint was paused and the call required the pause bit clear) and re-checked.
    Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed call loads slot 11's signer, compares the ecrecover result with it, mints while the real pause bit is set, and setSigner is owner-gated for a live EOA owner; no ERC-1271 selector exists."
  claims: "884ccde9c41a1bf7a93aff17f48f75ec430e9f17c9cce9b3456e60f8119f823b"
related: []
---

## What happens

The contract mints token 5386 for a signature from the signer key it stores; the owner can replace that key. A signer whose account takes real code is not recovered, so the mint refuses its signatures until the key is replaced. The signed mint is live at the block: the pause flag does not gate it.

## Evidence

- In a simulated call, another key in the signer slot returns token 5386; the stored signer gets INVALID_SIGNATURE. ([code](https://etherscan.io/address/0xce4f341622340d56e397740d325fd357e62b91cb))
- setSigner replaces the stored key: the owner's call succeeds, a stranger's reverts UNAUTHORIZED. ([code](https://etherscan.io/address/0xce4f341622340d56e397740d325fd357e62b91cb))

## Reviewer notes

### Mechanism

Selector 0x159a4095 (a signed call taking an address, a uint8, two bytes32 and a deadline) does not read the pause bit (slot 0, byte 0) — a call with the real pause bit set still mints — reads nonces[to] from slot 9 and increments it, builds an EIP-712 digest over the contract's own domain, loads the signer from slot 11 (PUSH1 0x0b SLOAD) and calls a checker that recovers with ecrecover (GAS before STATICCALL, so all gas is forwarded) and compares the result with that signer, reverting INVALID_SIGNATURE otherwise. setSigner (0x6c19e783) writes slot 11 and requires msg.sender == owner (slot 10); a zero signer is refused. pause(bool) (0x02329a29) writes bit 0 of slot 0. The owner can also upgrade the implementation: upgradeTo from the owner succeeds, from anyone else it reverts UNAUTHORIZED.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 fallback: isValidSignature(bytes32,bytes) is absent from the runtime code, so a signer that is a contract is never asked.
- Ruled out: Not a fixed gas amount: the recovery is a STATICCALL preceded by GAS, so it forwards all gas and the extra 3,100 gas does not fail it.
- Ruled out: Live at the block: paused() is true, but the signed call does not read that flag — with the signer slot overridden to the key its signature recovers, the same call returns token 5386 while the real pause bit is set. The pause gates transfers, not the mint.
- Ruled out: The signer is an EOA at the block (no code, nonce 299) and the owner is a live EOA (no code, nonce 41); the owner's setSigner call succeeds, so the key can be replaced.
- Ruled out: The upgrade path is live: upgradeTo from the owner succeeds, from a stranger it reverts UNAUTHORIZED.
- Ruled out: No replay of a real mint exists in the study's tables for this address, so the evidence is a simulated call at the block, not a mined transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
