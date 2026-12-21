---
id: babyapebeastcontract-9a68563d-signed-shortcut-lost
format: 2
title: Baby Ape Beast NFT holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay stops for a holder with real code; the same acts stay open by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a68563dab9444a2515fb06dcac40dabe2372665'
  name: BabyApeBeastContract
  code: verified
  code_url: https://etherscan.io/address/0x9a68563dab9444a2515fb06dcac40dabe2372665#code
  copies: 1
  upgradeable: 'no'
  admin: '0xff7e98664ffe33401bc85e71decce1cfbee561ed'
value:
  usd: 112
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that a move to real code ends relayed calls for them, and that direct calls keep working.
evidence_level: source
checks:
- id: exec
  source: '0x9a68563dab9444a2515fb06dcac40dabe2372665'
  file: BabyApeBeastContract.sol
  lines:
  - 407
  - 447
  has: address(this).call(
  says: executeMetaTransaction verifies the user's signature and calls the contract as that user
  for:
  - evidence-1
  - what
- id: verify
  source: '0x9a68563dab9444a2515fb06dcac40dabe2372665'
  file: BabyApeBeastContract.sol
  lines:
  - 463
  - 480
  has: ecrecover(
  says: the recovered address must equal the named user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x9a68563dab9444a2515fb06dcac40dabe2372665'
  file: BabyApeBeastContract.sol
  lines:
  - 137
  - 139
  has: sender = payable(msg.sender);
  says: a direct call acts as its caller, so the relayed functions are open by direct call
  for:
  - action
  - justification
  - what
- id: open
  call: '0x9a68563dab9444a2515fb06dcac40dabe2372665'
  fn: mintingOpen()(bool)
  is: 'true'
  says: minting is open at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9a68563d-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: executeMetaTransaction (lines 407-447) checks verify (lines 463-480): the ECDSA recovery of the
    EIP-712 hash must equal userAddress. It then calls the contract itself with userAddress appended; msgSender
    (lines 126-141) reads that appended address when the caller is the contract itself, and msg.sender otherwise.
    So every relayed function (transfer, approve, mint) is also open to the user''s direct call. Minting is open
    at the block (mintingOpen() true). INFORMATIONAL PQ-19 (was LOW), as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The source checks back the signed relay (verify requires the recovered address to equal the named user) and the direct-call fallback in msgSender; it is a PQ-19 migration notice, INFORMATIONAL, impact liveness, with a fitting action."
  claims: "c2f177fb02f111939a152dc5229411e2b71a7256f96e829e6e2d0d82a39dddd9"
related: []
---

## What happens

This NFT contract runs a call on a user's behalf when a relayer brings that user's ECDSA signature. A user whose account takes real code can no longer sign for it; an EIP-7702 delegation keeps working, and the user can still call the contract directly.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x9a68563dab9444a2515fb06dcac40dabe2372665#code) requires the recovered address to equal the named user, then calls the contract as that user.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 407-447) checks verify (lines 463-480): the ECDSA recovery of the EIP-712 hash must equal userAddress. It then calls the contract itself with userAddress appended; msgSender (lines 126-141) reads that appended address when the caller is the contract itself, and msg.sender otherwise. So every relayed function (transfer, approve, mint) is also open to the user's direct call. Minting is open at the block (mintingOpen() true).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify has none (lines 463-480).
- Ruled out: a fixed gas amount: ecrecover is called as a Solidity builtin with all gas (line 473).
- Ruled out: a path closed for good: mintingOpen() is true and the owner is set at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
