---
id: mscontrol-bace265d-rotate-signer-before-migrating
format: 2
title: Multisig control refuses signers whose accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if signers move their accounts to real code; the admins can vote to replace a signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbace265d7b07e8bba150b689501cd1143d7d8549'
  name: MsControl
  code: verified
  code_url: https://etherscan.io/address/0xbace265d7b07e8bba150b689501cd1143d7d8549#code
  copies: 5
  family: 11e8064046f3c890df2ad3a270927566
value:
  usd: 0
  basis: held
activity:
  txs_90d: 132
impact: liveness
action: Replace a signer by admin vote, adding the new key and removing the old one, before that signer's account
  moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbace265d7b07e8bba150b689501cd1143d7d8549'
  file: src/MsControl.sol
  line: 83
  has: address txSigner = txHashs.recover(signature);
  says: each non-empty signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xbace265d7b07e8bba150b689501cd1143d7d8549'
  file: src/MsControl.sol
  line: 84
  has: if (txSigner != _signers[i]) {
  says: the recovered address must equal the stored signer of that slot
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0xbace265d7b07e8bba150b689501cd1143d7d8549'
  file: src/MsControl.sol
  line: 97
  has: return count >= _requiredSignatures;
  says: the matches must reach the required count
  for:
  - evidence-1
  - what
- id: zero
  source: '0xbace265d7b07e8bba150b689501cd1143d7d8549'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 149
  has: if (signer == address(0)) {
  says: a recovery that returns nothing is an invalid signature, which recover reverts on
  for:
  - what
- id: add
  source: '0xbace265d7b07e8bba150b689501cd1143d7d8549'
  file: src/MsConfig.sol
  line: 194
  has: function proposeAddSigner(address signer) public onlyAdmin returns (uint256) {
  says: an admin can propose a new signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0xbace265d7b07e8bba150b689501cd1143d7d8549'
  file: src/MsConfig.sol
  line: 199
  has: function proposeRemoveSigner(address signer) public onlyAdmin returns (uint256) {
  says: an admin can propose removing a signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: execute
  source: '0xbace265d7b07e8bba150b689501cd1143d7d8549'
  file: src/utils/Voting.sol
  line: 177
  has: return (approvals, approvals >= requiredApprovals());
  says: a proposal is approved once the required number of admins voted for it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signers
  call: '0xbace265d7b07e8bba150b689501cd1143d7d8549'
  fn: signers()(address[])
  is:
  - '0xde8059922fc165b453bbcee26174a8b3d03210d8'
  - '0xebe3e5c77597619a441a6d709bb37301fd38b85c'
  - '0xb477dd455ca4e2b964d5f371f015f32c5727439d'
  says: three signers are stored
  for:
  - what
- id: required
  call: '0xbace265d7b07e8bba150b689501cd1143d7d8549'
  fn: requiredSignatures()(uint160)
  is: 2
  says: two signatures are required
  for:
  - what
- id: admins
  call: '0xbace265d7b07e8bba150b689501cd1143d7d8549'
  fn: admins()(address[])
  is:
  - '0x621539c38a37e09bd0f3be0a3a7852c4acf0336e'
  - '0x97107476a5b5b01b5faef57c6c6f4e72d2dd02af'
  - '0x6cd76f99e1f50027cccba5b3004f584670a2046b'
  says: three admins are stored
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approvals
  call: '0xbace265d7b07e8bba150b689501cd1143d7d8549'
  fn: requiredApprovals()(uint160)
  is: 2
  says: two admin approvals pass a proposal
  for:
  - evidence-2
  - what
- id: admin2
  nonce: '0x97107476a5b5b01b5faef57c6c6f4e72d2dd02af'
  is: 40
  says: this admin has sent transactions
  for:
  - notes
- id: admin3
  nonce: '0x6cd76f99e1f50027cccba5b3004f584670a2046b'
  is: 27
  says: this admin has sent transactions
  for:
  - notes
- id: notpaused
  call: '0xbace265d7b07e8bba150b689501cd1143d7d8549'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bace265d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MsControl (verified): it approves an action only when 2 of its 3 stored signers sign with ECDSA
    (OpenZeppelin recover, which reverts on a zero result), with no ERC-1271 path; 2 of its 3 admins (accounts without
    code, two of which have sent transactions) can vote to replace a signer. Re-rated from LOW to INFORMATIONAL
    PQ-17: replace a signer before its account moves to real code. The family''s replay passes under EIP-8151 alone.
    Refuter agreed; no correction by the reader.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateSignatures recovers each slot with ECDSA.recover and compares to _signers[i] (MsControl.sol:83-97); admins replace signers by 2-of-3 vote (MsConfig.sol:194-202, Voting.sol:100-177)."
  claims: "9dd64e5d989826a155f0d4c9aea176981b03484ea6147f6514e371ea373ad503"
related: []
---

## What happens

It approves an action when two of its three stored signers sign it with ECDSA. A signer whose account moves to real code no longer counts, and its signature makes the check revert; an EIP-7702 delegation keeps working. Three admins can replace a signer by a vote of two.

## Evidence

- The [verified source](https://etherscan.io/address/0xbace265d7b07e8bba150b689501cd1143d7d8549#code) recovers each signature with ECDSA, compares it with the stored signer in that slot and counts the matches.
- [Admins](https://etherscan.io/address/0xbace265d7b07e8bba150b689501cd1143d7d8549#readContract) propose adding or removing a signer, and a proposal runs once two of the three approve it.

## Reviewer notes

### Mechanism

beforeExecute (MsControl.sol line 45) calls validateSignatures (lines 55-98): the signature array must have one slot per stored signer; an empty slot is skipped; each other slot is recovered with OpenZeppelin ECDSA.recover and must equal _signers[i], else the function returns false; the count of matches must reach requiredSignatures (2 of 3 at the block). ECDSA.recover reverts when ecrecover returns zero (ECDSA.sol line 149), which is what EIP-8151 gives for a signer with real code. Signers change only through admin proposals: proposeAddSigner and proposeRemoveSigner (MsConfig.sol lines 194-202) create a vote, and execute (Voting.sol line 100) runs it once requiredApprovals (2) of the 3 admins approved. Admins act by sending transactions themselves (onlyAdmin checks msg.sender), not by signature. At the block: not paused, owner renounced to zero, no vote ever created (currentVoteId 0), the three admins are accounts without code with nonces 2, 40 and 27.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: validateSignatures has none (lines 66-97).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all gas; the replay under EIP-8151 alone succeeds (gas 319,353 against 309,853 today), so no sender-gas-limits failure is cited here.
- Ruled out: an owner path: the owner is the zero address at the block (renounced in init), so only admin votes change signers.
- Ruled out: one migrated signer alone does not stop it: with 2 of 3 required, that signer can leave its slot empty and the other two still suffice; the service stops only when two signers migrate without being replaced.
- Ruled out: the replay of 0xb386cb2a… under signer code (run eip8151_signer_code) is not cited: its record says ok, and the transaction is an ERC-4337 bundle through an EIP-7702 account whose link to this address was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
