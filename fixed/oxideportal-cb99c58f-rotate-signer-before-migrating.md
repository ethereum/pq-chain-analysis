---
id: oxideportal-cb99c58f-rotate-signer-before-migrating
format: 2
title: Oxide portal withdrawals stop if its enclave keys take real code
status: candidate
severity: INFORMATIONAL
justification: Works until a registered enclave key's account takes real code; its registry can register other keys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb99c58fe81ae6b2cb4835e46f7b703745879042'
  name: OxidePortal
  code: verified
  code_url: https://etherscan.io/address/0xcb99c58fe81ae6b2cb4835e46f7b703745879042#code
  copies: 3
  family: 30acf8f4fa7c18bb19e5ed020a2a130b
value:
  usd: 44873
  whose: users
  basis: held
activity:
  txs_90d: 906
impact: liveness
action: Keep at least one registered enclave key without real code, or register a new key before the last one moves
  to real code.
evidence_level: source
checks:
- id: withdraw-sig
  source: '0xcb99c58fe81ae6b2cb4835e46f7b703745879042'
  file: src/core/OxidePortal.sol
  line: 469
  has: address signer = ECDSA.recover(finalDigest, _teeSignature);
  says: the withdrawal signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: register-fn
  selector: '0x8b705c3519169f29850d156574ec377b686bd9cd'
  fn: registerTee(bytes,bytes,bytes32,bytes32,bytes32,bytes32)
  says: the registry has a function to register a new enclave key
  for:
  - action
  - justification
- id: check-reg
  source: '0xcb99c58fe81ae6b2cb4835e46f7b703745879042'
  file: src/core/OxidePortal.sol
  line: 426
  has: require(TEE_REGISTRY.isTeeRegistered(_tee)
  says: the recovered signer must be registered in the enclave registry
  for:
  - evidence-1
  - what
- id: deposit
  source: '0xcb99c58fe81ae6b2cb4835e46f7b703745879042'
  file: src/core/OxidePortal.sol
  line: 117
  has: UNDERLYING.safeTransferFrom(msg.sender, address(this), _amount);
  says: deposits pull users' tokens into the portal
  for:
  - what
  - whose
- id: dai
  call: '0xcb99c58fe81ae6b2cb4835e46f7b703745879042'
  fn: UNDERLYING()(address)
  args: []
  is: '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  says: the portal's token is DAI
  for:
  - what
  - whose
- id: registered
  call: '0x8b705c3519169f29850d156574ec377b686bd9cd'
  fn: isTeeRegistered(address)(bool)
  args:
  - '0xcb88d07f5d30837d3de8a10fcdb7ba8abb3fbec6'
  is: 'true'
  says: a key recovered in recent withdrawals is registered at the block
  for:
  - action
  - justification
- id: replay-code
  replay: '0x0676dbad3aedd4980ede5023a6cf62bdeead0a16f51690cc87eabdca3aabee11'
  run: eip8151_signer_code
  ok: false
  says: a real withdrawal reverts when the enclave key's account has real code
  for:
  - what
- id: replay-7702
  replay: '0x0676dbad3aedd4980ede5023a6cf62bdeead0a16f51690cc87eabdca3aabee11'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation it still succeeds
  for:
  - what
- id: second-key
  call: '0x8b705c3519169f29850d156574ec377b686bd9cd'
  fn: isTeeRegistered(address)(bool)
  args:
  - '0x04ffc6ad66934937737dd5fea303bd0903b7625e'
  is: 'true'
  says: a second enclave key is registered at the block
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cb99c58f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: a second registered enclave key exists and any registered key signs any withdrawal, so
    one key migrating locks nothing; impact should be liveness; action: empty; it should say to register a replacement
    enclave key (keep one that stays an EOA) before any key moves to code (the card was edited after this answer)'
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OxidePortal (verified): withdrawals and refunds of users'' bridged DAI pay out only with a signature
    recovered by ECDSA.recover (line 469) from an enclave key that its TEE registry (0x8b705c35) lists; registerTee
    adds keys. A registered key that takes real code stops counting: a migration notice (PQ-17), re-rated from the
    old LOW to INFORMATIONAL. The refuter objected that a second enclave key (0x04ffc6ad) is registered at the block
    and any registered key signs any withdrawal, so one key migrating locks nothing, and that the action was empty;
    the reader agreed, set impact liveness, added the action (keep one registered key without code, or register
    a new one before the last migrates) with the refuter''s check, and trimmed the question. Who may call registerTee
    and who holds the keys stay open, so it stays a candidate.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and all three refunds pay out only after ECDSA.recover plus TEE_REGISTRY.isTeeRegistered (OxidePortal.sol 241, 292, 365, 469, 426); both keys are registered and hold no code"
  claims: "e6311f6e3c06888d28e4a8b8456cc11d4e2937055051f6b9f1c3fab2a28d9979"
related: []
---

## What happens

This portal holds users' DAI bridged to a rollup and pays out withdrawals and refunds only with an ECDSA signature from an enclave key its registry lists. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [The withdrawal check](https://etherscan.io/address/0xcb99c58fe81ae6b2cb4835e46f7b703745879042#code) recovers the enclave's signature with ECDSA and requires its registry to list the signer.

## Reviewer notes

### Mechanism

withdraw and claimProverTips call _validateWithdrawalTeeSignature (OxidePortal.sol 454-471), which recovers the signer with ECDSA.recover (line 469) and requires TEE_REGISTRY.isTeeRegistered(signer) (line 426). refundFrozenNotes (241), refundFrozenDeposits (292) and refundUnprocessedDeposit (365) do the same. TEE_REGISTRY is immutable (0x8b705c35...). The two keys recovered in recent transactions are registered at the block and hold no code. A real withdrawal replayed with code at the signer reverts; with an EIP-7702 delegation it succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: the four recoveries call ECDSA.recover and only check the registry (lines 241, 292, 365, 469).
- Ruled out: breaks by itself: the replay under EIP-8151 alone succeeds.
- Ruled out: two other addresses run the same code; this card is this address's own.

### Questions

- Who can call the registry's registerTee (selector present in its bytecode; its source is not in the dossier), and can it remove a key? Who holds the enclave keys?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
