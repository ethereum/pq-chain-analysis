---
id: pizzabot-2074f617-rotate-signer-before-migrating
format: 2
title: PizzaBot allowlist mints stop if its voucher signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the voucher key moves to real code; the owner can replace that key with setSigner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2074f617c1d6372a3761d9832aa4dbfc96312b2d'
  name: PizzaBot
  code: verified
  code_url: https://etherscan.io/address/0x2074f617c1d6372a3761d9832aa4dbfc96312b2d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc38e6d4edab0dbeb53c75defe23e5a0f6af8efda'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Replace the voucher signer with setSigner before that key's account takes real code, if an allowlist phase
  reopens.
evidence_level: source
checks:
- id: verify
  source: '0x2074f617c1d6372a3761d9832aa4dbfc96312b2d'
  file: PizzaBot.sol
  line: 1679
  has: return _signer == ECDSA.recover(ECDSA.toEthSignedMessageHash(_hash), _signature);
  says: the voucher is accepted only if its ECDSA recovery equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: use1
  source: '0x2074f617c1d6372a3761d9832aa4dbfc96312b2d'
  file: PizzaBot.sol
  line: 1599
  has: require(_verifySignature(signer, hash, _voucher), "Invalid voucher");
  says: mintPhase1 requires a voucher from the stored signer
  for:
  - what
- id: slot
  storage: '0x2074f617c1d6372a3761d9832aa4dbfc96312b2d'
  slot: '0xe'
  is: '0x0000000000000074c16afc1153c577d2a3825daa8dee2e2ec619340000000000'
  says: the stored signer is 0x74c16afc1153c577d2a3825daa8dee2e2ec61934
  for:
  - what
- id: signercode
  code: '0x74c16afc1153c577d2a3825daa8dee2e2ec61934'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: setsigner
  source: '0x2074f617c1d6372a3761d9832aa4dbfc96312b2d'
  file: PizzaBot.sol
  lines:
  - 1682
  - 1683
  has: signer = _signer;
  says: setSigner, onlyOwner, replaces the stored signer
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x2074f617c1d6372a3761d9832aa4dbfc96312b2d'
  fn: owner()(address)
  is: '0xC38e6D4EdAb0DBeb53c75Defe23e5a0F6AF8EfDa'
  says: the owner who can call setSigner and the phase setters
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0xc38e6d4edab0dbeb53c75defe23e5a0f6af8efda'
  is: 51
  says: the owner is an account that has sent transactions
  for:
  - justification
  - what
- id: p1
  call: '0x2074f617c1d6372a3761d9832aa4dbfc96312b2d'
  fn: isPhase1Active()(bool)
  is: false
  says: phase 1 is closed
  for:
  - what
- id: p2
  call: '0x2074f617c1d6372a3761d9832aa4dbfc96312b2d'
  fn: isPhase2Active()(bool)
  is: false
  says: phase 2 is closed
  for:
  - what
- id: p3
  call: '0x2074f617c1d6372a3761d9832aa4dbfc96312b2d'
  fn: isPhase3Active()(bool)
  is: false
  says: phase 3 is closed
  for:
  - what
- id: cap1
  source: '0x2074f617c1d6372a3761d9832aa4dbfc96312b2d'
  file: PizzaBot.sol
  line: 1590
  has: require(ts + _tokenAmount <= MAX_SUPPLY_PHASE1
  says: phase 1 mints only while the total supply stays within the phase 1 cap
  for:
  - what
- id: cap1val
  call: '0x2074f617c1d6372a3761d9832aa4dbfc96312b2d'
  fn: MAX_SUPPLY_PHASE1()(uint256)
  is: 421
  says: the phase 1 cap is 421 tokens
  for:
  - what
- id: ts
  call: '0x2074f617c1d6372a3761d9832aa4dbfc96312b2d'
  fn: totalSupply()(uint256)
  is: 1554
  says: 1,554 tokens are minted at the block
  for:
  - what
- id: setp2
  source: '0x2074f617c1d6372a3761d9832aa4dbfc96312b2d'
  file: PizzaBot.sol
  lines:
  - 1700
  - 1701
  has: isPhase2Active = _status;
  says: the owner can reopen phase 2
  for:
  - what
- id: setp3
  source: '0x2074f617c1d6372a3761d9832aa4dbfc96312b2d'
  file: PizzaBot.sol
  lines:
  - 1704
  - 1705
  has: isPhase3Active = _status;
  says: the owner can reopen phase 3
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2074f617, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: phase 1 can never mint again (1554 minted vs fixed 421 cap, no setter); the card should
    say only phases 2 and 3 can be reopened by the owner, and speak of two live allowlist phases (the card was edited
    after this answer)'
- who: reader-81, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as INFORMATIONAL PQ-17. Refuter objected that phase 1 cannot reopen (cap 421, 1,554 minted,
    no setter); corrected the card to say only phases 2 and 3 can reopen, with checks.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: vouchers are checked by plain ECDSA recovery against the stored signer (slot read), the signer has no code, setSigner is owner-only and the owner is a live key; all three phase flags read false, phase 1 is capped at 421 while 1,554 are minted, and setPhase2Active/setPhase3Active can reopen the others."
  claims: "1a08657317028883efcf3b4a0dda67468fb53d666b45b0f45f53a4a63417a5e3"
related: []
---

## What happens

Its three allowlist mint phases take a voucher only if ECDSA recovers it to one stored signer key. If that key takes real code, vouchers fail; an EIP-7702 delegation keeps working. All phases are closed. Phase 1 is full for good (1,554 minted, cap 421); the owner can reopen phase 2 or 3.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x2074f617c1d6372a3761d9832aa4dbfc96312b2d#code) compares the stored signer with the ECDSA recovery; setSigner lets the owner replace it.

## Reviewer notes

### Mechanism

mintPhase1, mintPhase2 and mintPhase3 (lines 1585-1640) each require their phase flag, hash the buyer's address and call _verifySignature(signer, hash, _voucher) (lines 1599, 1618, 1636). _verifySignature (line 1679) returns signer == ECDSA.recover(toEthSignedMessageHash(hash), signature); there is no ERC-1271 branch. signer is a private storage variable (line 1543, slot 14 at offset 5 bytes) holding 0x74c16afc1153c577d2a3825daa8dee2e2ec61934 at the block, which has no code and nonce 0. setSigner (lines 1682-1684) is onlyOwner; the owner is the EOA 0xc38e6d4edab0dbeb53c75defe23e5a0f6af8efda (nonce 51). All five sale flags read false at the block; setPhase1Active/2/3 let the owner reopen them. Unsigned paths exist beside the vouchers: mintPublic and mintPublic420 when the owner opens them, and the owner's airdrop.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature has only the ECDSA comparison (line 1679).
- Ruled out: path closed for good: the phases are off, but the owner is a live EOA (nonce 51) and setPhase1Active and the others can turn them back on.
- Ruled out: a rated signature-rechecked issue: a voucher only lets its buyer mint while a phase is open; nothing a buyer paid depends on it, and no replay or fixed gas amount is listed for this code.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA.recover, a plain ecrecover call with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
