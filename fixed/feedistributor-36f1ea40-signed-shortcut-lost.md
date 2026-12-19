---
id: feedistributor-36f1ea40-signed-shortcut-lost
format: 2
title: Signed claim restriction stops working for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed route; the direct call stays open and nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36f1ea408451fe291117770e788061d49c66893e'
  name: FeeDistributor
  code: verified
  code_url: https://etherscan.io/address/0x36f1ea408451fe291117770e788061d49c66893e#code
  copies: 2
  family: 38eab0cbc7ecc9e460599393aa779c4e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell vote-escrow holders to set their claim restriction with a direct call to setOnlyCallerCheck before
  their account takes real code.
evidence_level: source
checks:
- id: signed
  source: '0x36f1ea408451fe291117770e788061d49c66893e'
  file: src/lib/OptionalOnlyCaller.sol
  lines:
  - 42
  - 46
  has: _ensureValidSignature(user, structHash, signature, INVALID_SIGNATURE_ERROR);
  says: the signed path sets the flag for the named user only after the signature check
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x36f1ea408451fe291117770e788061d49c66893e'
  file: src/lib/OptionalOnlyCaller.sol
  lines:
  - 38
  - 40
  has: _setOnlyCallerCheck(msg.sender, enabled);
  says: the caller sets the same flag for itself with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0x36f1ea408451fe291117770e788061d49c66893e'
  file: src/lib/EOASignaturesValidator.sol
  lines:
  - 95
  - 98
  has: recoveredAddress == account
  says: the signature counts only when ECDSA recovery returns the named account; there is no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x36f1ea408451fe291117770e788061d49c66893e'
  file: src/lib/OptionalOnlyCaller.sol
  lines:
  - 57
  - 63
  has: if (msg.sender != user) {
  says: with the flag on, claims for the user revert unless the user calls
  for:
  - what
- id: payout
  source: '0x36f1ea408451fe291117770e788061d49c66893e'
  file: src/FeeDistributor.sol
  line: 400
  has: token.safeTransfer(user, amount);
  says: claimed fees go to the vote-escrow holder
  for:
  - what
- id: cursor-now
  call: '0x36f1ea408451fe291117770e788061d49c66893e'
  fn: getTimeCursor()(uint256)
  args: []
  is: '1665014400'
  says: the weekly checkpoint cursor reads 6 October 2022 at the block
  for:
  - what
- id: cursor-early
  call: '0x36f1ea408451fe291117770e788061d49c66893e'
  fn: getTimeCursor()(uint256)
  args: []
  at: 15800000
  is: '1665014400'
  says: the cursor read the same near the start
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-36f1ea40, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card reads as a live distributor but this address is dormant (cursor frozen at 6
    Oct 2022 since block 15,800,000, $0 held, 0 calls in 90 days); the card must say so, tied to the cursor checks
    (a restart needs a checkpoint call) (the card was edited after this answer)'
- who: reader-27, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: FeeDistributor (verified): the signed setter of a holder''s claim restriction recovers with ECDSA
    only; setOnlyCallerCheck by direct call stays open; claims are paid to the holder either way. The refuter objected
    that the card read as a live distributor: it is dormant (weekly cursor 6 Oct 2022 at the block and at block
    15,800,000, $0 held, no calls in 90 days): I added a sentence with the refuter''s two cursor checks. INFORMATIONAL
    PQ-19.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setOnlyCallerCheckWithSignature uses ecrecover==user (EOASignaturesValidator.sol:95-98), no 1271; direct setOnlyCallerCheck (OptionalOnlyCaller.sol:38-40) remains; checks ok."
  claims: "2ced897ef9563c687990e6702dbfd8311702f043d9820c88edd3742752074055"
related: []
---

## What happens

FeeDistributor pays fees to vote-escrow holders; each holder can restrict claims to their own address. A holder sets that by a signed message or a direct call. An account with real code can no longer sign it; the direct call still works. Its cursor reads 6 Oct 2022, as at block 15,800,000.

## Evidence

- [setOnlyCallerCheckWithSignature](https://etherscan.io/address/0x36f1ea408451fe291117770e788061d49c66893e#code) accepts the change only when ECDSA recovery returns the named holder.
- [setOnlyCallerCheck](https://etherscan.io/address/0x36f1ea408451fe291117770e788061d49c66893e#code) makes the same change for the caller with no signature.

## Reviewer notes

### Mechanism

OptionalOnlyCaller.setOnlyCallerCheckWithSignature (lines 42-46) builds a struct hash for (user, enabled, nonce) and calls _ensureValidSignature, which uses EOASignaturesValidator._isValidSignature: ecrecover on a 65-byte signature, accepted when the result is non-zero and equals the named user (lines 95-98). There is no ERC-1271 branch and no gas amount passed to the recovery. setOnlyCallerCheck (lines 38-40) sets the same flag for msg.sender with no signature. The flag only makes claimToken and claimTokens revert for any caller but the user (_verifyCaller, lines 57-63); claims are paid to the user (FeeDistributor line 400), so a holder who cannot set the flag loses only the option to restrict who triggers claims, and the direct call restores it. Under EIP-8151 ecrecover returns nothing for an account with real code, so the signed route fails for it; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with real code: EOASignaturesValidator has none (lines 73-99).
- Ruled out: no direct path: setOnlyCallerCheck sets the flag for msg.sender (OptionalOnlyCaller lines 38-40), so nothing is locked.
- Ruled out: a gas amount fixed in the code: ecrecover is a plain call (EOASignaturesValidator line 95) with no gas argument.
- Ruled out: state at the block: the contract's checkpoint cursor has not moved between blocks 15,800,000 and 26,438,999, so no checkpoint or claim has run since early on; the contract is not upgradeable and a holder can still set the flag.
- Ruled out: the other address that runs this code (the family's richest, with the value) is its own row; the value in the old row is not this address's (it holds no ETH at the block).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
