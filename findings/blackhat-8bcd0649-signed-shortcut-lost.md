---
id: blackhat-8bcd0649-signed-shortcut-lost
format: 2
title: BlackHat token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed way to approve is lost; holders keep approve by a direct call, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8bcd06492416a749c9369009b3429861b7f27f6e'
  name: BlackHat
  code: verified
  code_url: https://etherscan.io/address/0x8bcd06492416a749c9369009b3429861b7f27f6e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbf73371a46995007c99cfea9edae7d7801f37013'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: name
  call: '0x8bcd06492416a749c9369009b3429861b7f27f6e'
  fn: name()(string)
  is: BlackHat
  says: the token's name is BlackHat
  for:
  - what
- id: symbol
  call: '0x8bcd06492416a749c9369009b3429861b7f27f6e'
  fn: symbol()(string)
  is: BLKC
  says: the token's symbol is BLKC
  for:
  - what
- id: permit-recover
  source: '0x8bcd06492416a749c9369009b3429861b7f27f6e'
  file: BlackHat.sol
  line: 1282
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 Permit message with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-require
  source: '0x8bcd06492416a749c9369009b3429861b7f27f6e'
  file: BlackHat.sol
  lines:
  - 1283
  - 1285
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit sets the allowance only when the recovered address is the holder
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0x8bcd06492416a749c9369009b3429861b7f27f6e'
  file: BlackHat.sol
  lines:
  - 969
  - 972
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: not-paused
  call: '0x8bcd06492416a749c9369009b3429861b7f27f6e'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-8bcd0649, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BlackHat (BLKC): permit requires ECDSA.recover == owner (no ERC-1271); approve stays open and
    the pause does not block it. The owner-only signed burn is recorded in the notes, not rated. LOW to INFORMATIONAL
    PQ-19. Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "00a3490bbc5bca62d9018daa0b792e3c2a9b29a4c09e94036e06e9decbc0c3fa"
related: []
---

## What happens

The BlackHat (BLKC) token's permit sets an allowance only when an ECDSA signature recovers to the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by a direct call still works.

## Evidence

- [permit](https://etherscan.io/address/0x8bcd06492416a749c9369009b3429861b7f27f6e#code) recovers the signer with ECDSA and requires it to equal the holder; approve sets the same allowance for the caller.

## Reviewer notes

### Mechanism

permit (BlackHat.sol lines 1267-1286, OpenZeppelin ERC20Permit) checks the deadline, hashes the EIP-712 Permit struct with the holder's nonce, recovers the signer with ECDSA.recover and requires it to equal the holder, then calls _approve. There is no ERC-1271 branch. approve (lines 969-973) calls _approve for msg.sender with no signature. Neither permit nor approve passes through whenNotPaused, which guards only _beforeTokenTransfer (line 1348-1354); paused() is false at the block anyway. The owner is an EOA (no code, nonce 24).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 1267-1286).
- Ruled out: a pause blocking approve or permit: whenNotPaused guards only transfers, and paused() is false at the block.
- Ruled out: a rated issue: no recovery gets a fixed gas amount (ECDSA.recover uses the ecrecover builtin with all gas), and no signature another party relies on is checked later.
- Ruled out: the owner-only burn (lines 1356-1361) also needs the holder's ECDSA signature, so the owner cannot burn the tokens of a holder whose account has real code; that is the owner's function, and nothing of the holder is locked by it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
