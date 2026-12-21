---
id: sos69069-7373dbc2-entry-by-own-signature-only
format: 2
title: 69069 ledger stops recording signers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its own account to real code; nothing of value is held or locked.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7373dbc24dcd785896e8ac3d5372c6ced9b75a8a'
  name: SOS69069
  code: verified
  code_url: https://etherscan.io/address/0x7373dbc24dcd785896e8ac3d5372c6ced9b75a8a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3142
impact: liveness
action: Record your signatures here before moving your account to real code; an EIP-7702 delegation keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x7373dbc24dcd785896e8ac3d5372c6ced9b75a8a'
  file: SOS69069.sol
  lines:
  - 645
  - 649
  has: if (recovered == address(0) || recovered != expectedSigner) {
  says: the signature must recover to the signer named in the call, or the record reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: single
  source: '0x7373dbc24dcd785896e8ac3d5372c6ced9b75a8a'
  file: SOS69069.sol
  line: 427
  has: bytes32 structHash = _verifySignature(signer, intendedTo, payloadHash, metadata, signature);
  says: recordSignature verifies the signer's ECDSA signature before counting
  for:
  - action
  - evidence-1
  - what
- id: batch
  source: '0x7373dbc24dcd785896e8ac3d5372c6ced9b75a8a'
  file: SOS69069.sol
  lines:
  - 490
  - 496
  has: bytes32 structHash = _verifySignature(
  says: recordSignatureOne verifies each item's ECDSA signature before counting
  for:
  - action
  - evidence-1
  - what
- id: no-eth
  source: '0x7373dbc24dcd785896e8ac3d5372c6ced9b75a8a'
  file: SOS69069.sol
  lines:
  - 654
  - 656
  has: revert NoETHAccepted();
  says: the contract refuses ETH
  for:
  - justification
- id: eth0
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7373dbc24dcd785896e8ac3d5372c6ced9b75a8a'
  is: 0
  says: the contract holds no ETH
  for:
  - justification
- id: tx
  tx: '0x6ea0694d345910e6e4409d61adcdd92069907b51e50b569a149e6fbfe99f6b3e'
  to: '0x7373dbc24dcd785896e8ac3d5372c6ced9b75a8a'
  ok: true
  says: a successful recordSignature transaction sent by the signer 0x08e5aacafaefef90d048ae4f97cd4a8690e85fee
  for:
  - evidence-2
- id: total
  call: '0x7373dbc24dcd785896e8ac3d5372c6ced9b75a8a'
  fn: totalRecorded()(uint256)
  is: 3756
  says: 3,756 records have been written
  for:
  - evidence-2
- id: push
  call: '0x7373dbc24dcd785896e8ac3d5372c6ced9b75a8a'
  fn: pushCountOf(address)(uint256)
  args:
  - '0x08e5aacafaefef90d048ae4f97cd4a8690e85fee'
  is: 134
  says: the signer of that transaction has 134 records as signer
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7373dbc2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x7373dbc2 is SOS69069 (verified, no admin or proxy): a signer is recorded only when ecrecover
    returns the named signer (lines 645-649), with no ERC-1271 or direct path, so an account that takes real code
    can no longer be recorded; a 7702 delegation still works. It holds and refuses ETH. Replays pass under EIP-8151
    alone. PQ-21, INFORMATIONAL (re-rated from LOW). Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: recover/single/batch checks and source confirm both record paths revert unless ecrecover returns the named signer, with no direct or ERC-1271 path; no other finding filed."
  claims: "96971db2bd49fb7ccc112dc6b68a40675210cd5eddabb2a409ecd8cfb7db2ff6"
related: []
---

## What happens

The 69069 ledger records a signed payload and counts it for the signer only when an ECDSA signature recovers to the signer named in the call. An account that moves to real code can no longer be recorded as a signer; an EIP-7702 delegation keeps working.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x7373dbc24dcd785896e8ac3d5372c6ced9b75a8a#code) reverts unless ecrecover returns the named signer; both record functions call it.
- [A signer records itself](https://etherscan.io/tx/0x6ea0694d345910e6e4409d61adcdd92069907b51e50b569a149e6fbfe99f6b3e) by its own signature; 3,756 records exist.

## Reviewer notes

### Mechanism

recordSignature (lines 414-442) and recordSignatureOne (lines 465-520) are the only write functions. Each calls _verifySignature (lines 599-650), which builds the EIP-712 digest over signer, intendedTo, payloadHash and metadata, calls ecrecover and reverts InvalidSignature unless the result equals the signer argument (line 647). Only then are the push and trust counters raised and the events emitted. msg.sender is used only as the submitter in the event, so a signer sending its own transaction still has to sign. Under EIP-8151 ecrecover returns nothing for an account with real code, so such an account can no longer be recorded as signer. It can still be named as intendedTo by others. The contract holds no ETH and rejects it (receive and fallback revert).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct-call path: no function records msg.sender as signer; msg.sender only appears as submitter (lines 433-441).
- Ruled out: an ERC-1271 or code-size branch for signers with code: _verifySignature has none (lines 599-650).
- Ruled out: breaks by itself: the three replays in the dossier succeed under EIP-8151 with the signers' empty code, and the call forwards all gas to ecrecover (no fixed gas amount).
- Ruled out: an upgrade or admin: the source has no proxy, owner or admin (line 142), and the scaffold reads it as not upgradeable.
- Ruled out: dormancy: the signer 0x08e5…5fee has 134 records and sent a successful record transaction at block 26,409,961.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
