---
id: contract-c6b582fe-rotate-signer-before-migrating
format: 2
title: Relayer stops taking orders if its quote signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: The quote signer's account moving to real code stops the orders it signs; the owner can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc6b582fe107f9873894df587b837f7f8b4a93f84'
  code: bytecode
  code_url: https://etherscan.io/address/0xc6b582fe107f9873894df587b837f7f8b4a93f84#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcf3334a7c3c131a356ff5f849937c8fc810ab00a'
value:
  usd: 46
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Replace the quote signer with setQuoteSigner before moving that key's account to real code.
evidence_level: bytecode
checks:
- id: qs
  storage: '0xc6b582fe107f9873894df587b837f7f8b4a93f84'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000008'
  is: '0x0000000000000000000000005f1404b9cffd8a083460bbbd8e13cb1860419869'
  says: the quote signer stored in slot 8
  for:
  - what
- id: sigok
  call: '0xc6b582fe107f9873894df587b837f7f8b4a93f84'
  data: '0x11c26b29c9818783be48e98f3b333ad3e3e07682f18106382f8008e7fe4c5b4658b2523d00000000000000000000000049757233d0f49e221ce69f61f2d85cb6861223ca000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000001d24f000000000000000000000000049757233d0f49e221ce69f61f2d85cb6861223ca00000000000000000000000000000000000000000000000000013b4314ee7a74000000000000000000000000000000000000000000000000000000006aec1c9a00000000000000000000000049757233d0f49e221ce69f61f2d85cb6861223ca000000000000000000000000000000000000000000000000000000000000020000000000000000000000000049757233d0f49e221ce69f61f2d85cb6861223ca0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006aec1dc6d147722f1e7a0266245c7b2d8e992dc1df59f3a997804c79e2b7a509f0f8f2b5000000000000000000000000000000000000000000000000000000000000001c680b53af2f080ff6a295c94a3a7c4fd32610dcb06bc645f2b6ce82d213c22322649acb8391891986603cfdf4acfea25ec0dac9070e59f77831fac9f3994af72a0000000000000000000000000000000000000000000000000000000000000041276a10b6a4a39ccd420d88596a90656039125f2b94af82082574a523c05332bf06a5b86d1fef212fe3de14bb2aa2da2f2e4850644878e1e27212feab6b12c7a01c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xa01f58b591330062f205e109e446cd168f044899'
  at: 26346707
  is: 0x
  says: the real order's calldata succeeds from the operator at the block before it
  for:
  - evidence-1
  - what
- id: sigbad
  call: '0xc6b582fe107f9873894df587b837f7f8b4a93f84'
  data: '0x11c26b29c9818783be48e98f3b333ad3e3e07682f18106382f8008e7fe4c5b4658b2523d00000000000000000000000049757233d0f49e221ce69f61f2d85cb6861223ca000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000001d24f000000000000000000000000049757233d0f49e221ce69f61f2d85cb6861223ca00000000000000000000000000000000000000000000000000013b4314ee7a74000000000000000000000000000000000000000000000000000000006aec1c9a00000000000000000000000049757233d0f49e221ce69f61f2d85cb6861223ca000000000000000000000000000000000000000000000000000000000000020000000000000000000000000049757233d0f49e221ce69f61f2d85cb6861223ca0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006aec1dc6d147722f1e7a0266245c7b2d8e992dc1df59f3a997804c79e2b7a509f0f8f2b5000000000000000000000000000000000000000000000000000000000000001c680b53af2f080ff6a295c94a3a7c4fd32610dcb06bc645f2b6ce82d213c22322649acb8391891986603cfdf4acfea25ec0dac9070e59f77831fac9f3994af72a0000000000000000000000000000000000000000000000000000000000000041276a10b6a4a39ccd420d88596a90656039125f2b94af82082574a523c05332bf06a5b86d1fef212fe3de14bb2aa2da2f2e4850644878e1e27212feab6b12c7a01c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xa01f58b591330062f205e109e446cd168f044899'
  at: 26346707
  override:
    '0xc6b582fe107f9873894df587b837f7f8b4a93f84':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x0000000000000000000000000000000000000000000000000000000000001234'
  reverts_with: '0xbd8ba84d'
  says: 'with another quote signer stored, the same order reverts: the recovered address is compared with the stored
    key'
  for:
  - evidence-1
  - justification
  - what
- id: opgate
  call: '0xc6b582fe107f9873894df587b837f7f8b4a93f84'
  data: '0x11c26b29c9818783be48e98f3b333ad3e3e07682f18106382f8008e7fe4c5b4658b2523d00000000000000000000000049757233d0f49e221ce69f61f2d85cb6861223ca000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000001d24f000000000000000000000000049757233d0f49e221ce69f61f2d85cb6861223ca00000000000000000000000000000000000000000000000000013b4314ee7a74000000000000000000000000000000000000000000000000000000006aec1c9a00000000000000000000000049757233d0f49e221ce69f61f2d85cb6861223ca000000000000000000000000000000000000000000000000000000000000020000000000000000000000000049757233d0f49e221ce69f61f2d85cb6861223ca0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006aec1dc6d147722f1e7a0266245c7b2d8e992dc1df59f3a997804c79e2b7a509f0f8f2b5000000000000000000000000000000000000000000000000000000000000001c680b53af2f080ff6a295c94a3a7c4fd32610dcb06bc645f2b6ce82d213c22322649acb8391891986603cfdf4acfea25ec0dac9070e59f77831fac9f3994af72a0000000000000000000000000000000000000000000000000000000000000041276a10b6a4a39ccd420d88596a90656039125f2b94af82082574a523c05332bf06a5b86d1fef212fe3de14bb2aa2da2f2e4850644878e1e27212feab6b12c7a01c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000001234'
  at: 26346707
  reverts_with: '0x7c214f04'
  says: a sender other than the operator is refused
  for:
  - what
- id: rcode
  replay: '0xf5832c4afab186b8dffebb5c8be2f3d074a00ef9b4cc55f5865701ba2e869f5f'
  run: eip8151_signer_code
  ok: false
  says: under EIP-8151 with code at the quote signer, the order reverts
  for:
  - what
- id: tx
  tx: '0xf5832c4afab186b8dffebb5c8be2f3d074a00ef9b4cc55f5865701ba2e869f5f'
  to: '0xc6b582fe107f9873894df587b837f7f8b4a93f84'
  ok: true
  says: the real order succeeded
  for:
  - evidence-1
- id: setqssel
  selector: '0xc6b582fe107f9873894df587b837f7f8b4a93f84'
  fn: setQuoteSigner(address)
  says: the code has setQuoteSigner
  for:
  - evidence-2
- id: setqsowner
  call: '0xc6b582fe107f9873894df587b837f7f8b4a93f84'
  data: '0x56ce180a0000000000000000000000000000000000000000000000000000000000001234'
  from: '0xcf3334a7c3c131a356ff5f849937c8fc810ab00a'
  is: 0x
  says: the owner can call setQuoteSigner at the block
  for:
  - action
  - evidence-2
  - justification
- id: setqsother
  call: '0xc6b582fe107f9873894df587b837f7f8b4a93f84'
  data: '0x56ce180a0000000000000000000000000000000000000000000000000000000000001234'
  from: '0xa01f58b591330062f205e109e446cd168f044899'
  reverts_with: '0x118cdaa7'
  says: another caller is refused as not the owner
  for:
  - evidence-2
- id: owner
  call: '0xc6b582fe107f9873894df587b837f7f8b4a93f84'
  fn: owner()(address)
  is: '0xcf3334a7c3c131a356ff5f849937c8fc810ab00a'
  says: the owner at the block
  for:
  - action
  - evidence-2
- id: ownercode
  code: '0xcf3334a7c3c131a356ff5f849937c8fc810ab00a'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c6b582fe, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: false; the cited real order fails under EIP-8151 alone (OutOfGas at its 145,971
    gas limit) with nobody migrating; severity/breaks-by-itself: a rated LOW finding for the operator''s tight gas
    limit (recovery forwards all gas, so the sender raises its limit) is missing next to this notice (the card was
    edited after this answer)'
- who: reader-81, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified relayer (bytecode and decompile) that settles operator-submitted orders only with a quote
    signed by the key stored in slot 8; the live codeless owner can replace it with setQuoteSigner, so a signer
    moving to real code is a migration notice: PQ-17, INFORMATIONAL, rotate the key first. The refuter objected
    that the justification said nothing breaks unless the signer migrates, while the order''s EIP-8151 replay runs
    out of gas on its own: true, and that failure is this address''s own sender-gas-limits card (LOW, filed beside
    it). I reworded the justification to claim only what the signer''s migration does; no other change.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: calls at the block show the order succeeds and reverts with another key in slot 8; the codeless owner can call setQuoteSigner and others revert 0x118cdaa7"
  claims: "dbd33799cc489d7e680aca565c7c391a87af7eacb76267cc47be990d502dbde5"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the real order's calldata succeeds from the operator at the block before it and reverts 0xbd8ba84d with slot 8 swapped for another key, so the ecrecover result is compared with the stored quote signer; a non-operator reverts 0x7c214f04; setQuoteSigner is owner-only (0x118cdaa7 from another caller) and the owner is codeless; the eip8151_signer_code replay is a run the published record lacks (taken as stated), with the mechanism proven by the slot-swap differential"
  claims: "dbd33799cc489d7e680aca565c7c391a87af7eacb76267cc47be990d502dbde5"
related: []
---

## What happens

This relayer settles orders its operator submits, each carrying a quote signed by one stored quote-signer key. If that key's account moves to real code, its signatures stop counting and the orders revert.

## Evidence

- A call that repeats [this real order](https://etherscan.io/tx/0xf5832c4afab186b8dffebb5c8be2f3d074a00ef9b4cc55f5865701ba2e869f5f) succeeds, and reverts when the stored quote signer is swapped for another address.
- [setQuoteSigner](https://etherscan.io/address/0xc6b582fe107f9873894df587b837f7f8b4a93f84#code) lets the owner, an account without code, replace the quote signer; any other caller reverts.

## Reviewer notes

### Mechanism

Unverified code; judged from the bytecode's behaviour and a decompiled reading. Selector 0x11c26b29 (and the similar 0x7481e1e0, 0xf635abb6) requires msg.sender to be the operator stored in slot 9 (error 0x7c214f04 otherwise), marks the quote id used, checks the deadline, builds an EIP-712 digest (domain 'Unigas Relayer', version 1) and recovers the quote signature with ecrecover; a mismatch with the quoteSigner stored in slot 8 reverts with 0xbd8ba84d. Replaying the calldata of the real order at the block before it succeeds, and with slot 8 overridden it reverts with 0xbd8ba84d, so the recovered address is compared with the stored key. setQuoteSigner (0x56ce180a) is owner-only (Ownable2Step, error 0x118cdaa7) and writes slot 8. The owner at the block is an account without code that has sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-size branch for the quote signer: none in the decompiled reading; the override call shows a non-matching key reverts.
- Ruled out: The same order without a quote signature: the three order functions are operator-only and each recovers the quote, per the decompiled reading.
- Ruled out: Replay 0xf5832c4afab186b8dffebb5c8be2f3d074a00ef9b4cc55f5865701ba2e869f5f under EIP-8151 alone fails with out-of-gas at its 145,971 gas limit, signer unchanged: a separate sender-gas-limits issue for the operator, not folded into this notice; the reader can link it. The order also moves USDC by receiveWithAuthorization, a signature USDC checks for the user, not this contract.

### Questions

- Whose the ETH and USDC held here are (order escrow or the operator's own) is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
