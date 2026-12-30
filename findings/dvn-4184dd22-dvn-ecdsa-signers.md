---
id: dvn-4184dd22-dvn-ecdsa-signers
format: 2
title: LayerZero DVN accepts ECDSA signer quorums that a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: 'Forged signatures help fake messages to one application; the owner can switch once a post-quantum one exists.'
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  name: DVN
  project:
  code: bytecode
  code_url: https://etherscan.io/address/0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108#code
  copies: 68
  family: '0xd0ea859fedd3f99f736b36d9dd4e2c59a9297182bb2a5c66cd627f537fa9e99b'
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
impact: funds-loss
action: "Have each application switch to a verifier that checks post-quantum signatures, as soon as one exists."
evidence_level: source
checks:
- id: c1
  source: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: verifySignatures recovers each signature with ECDSA.tryRecover.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c3
  source: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover uses the ecrecover precompile.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: c4
  source: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: setSigner is onlySelf and manages ECDSA signer addresses.
  for:
  - evidence-3
  - justification
  - what
- id: s-len
  source: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (_signatures.length != uint256(quorum) * 65) {
  line: 94
  says: Signature bundle must be exactly quorum 65-byte signatures.
  for:
  - what
- id: s-member
  source: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  line: 108
  says: Each recovered address must be in the signer set.
  for:
  - evidence-1
  - what
- id: s-fee
  source: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  file: contracts/uln/dvn/DVN.sol
  line: 227
  has: function withdrawFeeFromUlnV2(address _lib, address payable _to, uint256 _amount) external onlyRole(ADMIN_ROLE) {
  says: withdrawFeeFromUlnV2 moves funds out and is callable by the admin role.
  for:
  - notes
  - justification
- id: s-wfee
  source: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  file: contracts/Worker.sol
  line: 117
  has: function withdrawFee(address _lib, address _to, uint256 _amount) external onlyRole(ADMIN_ROLE) {
  says: withdrawFee moves funds out and is callable by the admin role.
  for:
  - notes
- id: s-wtok
  source: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  file: contracts/Worker.sol
  line: 127
  has: function withdrawToken(address _token, address _to, uint256 _amount) external onlyRole(ADMIN_ROLE) {
  says: withdrawToken moves any token or native ETH out and is callable by the admin role.
  for:
  - notes
- id: s-exec
  source: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  file: contracts/uln/dvn/DVN.sol
  line: 176
  has: function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {
  says: execute is callable only by the admin role, so the signer quorum alone cannot call it.
  for:
  - notes
- id: s-qca
  source: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  file: contracts/uln/dvn/DVN.sol
  line: 159
  has: _grantRole(ADMIN_ROLE, abi.decode(_param.callData, (address)));
  says: quorumChangeAdmin grants ADMIN_ROLE after a valid signer quorum, with no role check on the caller.
  for:
  - notes
- id: g-quorum
  call: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  fn: quorum()(uint64)
  is: 2
  says: The quorum is 2 signatures at the block.
  for:
  - notes
- id: g-signers
  call: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  fn: signerSize()(uint256)
  is: 3
  says: The signer set has 3 addresses at the block.
  for:
  - notes
- id: g-paused
  call: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  fn: paused()(bool)
  is: false
  says: The worker is not paused at the block.
  for:
  - notes
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  is: '0'
  says: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies
  for:
  - whose
- id: "uses-1"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000aac57f7487151303e5ea8df4c5e4ea92d9c0f15a0000000000000000000000000000000000000000000000000000000000007595"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000004184dd22692c8b50d8d7ee0d7b6028e45dbf81080000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0xaac57f74 requires this verifier for messages from endpoint 30101"
  for: [justification, action, notes]
- id: "owner-1"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xaac57f7487151303e5ea8df4c5e4ea92d9c0f15a"]
  is: "0x39f86ecef62c5bce23428d6b7c7050d9ecb0e346"
  at: 26700000
  says: "0x39f86ece can change the verifiers of 0xaac57f74"
  for: [justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000aac57f7487151303e5ea8df4c5e4ea92d9c0f15a000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x39f86ecef62c5bce23428d6b7c7050d9ecb0e346"
  is: "0x"
  at: 26700000
  says: "that account can set another verifier with one call"
  for: [justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000aac57f7487151303e5ea8df4c5e4ea92d9c0f15a000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xc4c52593"
  at: 26700000
  says: "the same call from another account is refused"
  for: [notes]
- id: declared-name
  source: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  file: contracts/uln/dvn/DVN.sol
  line: 22
  has: contract DVN is
  says: the source Etherscan matches to this bytecode declares DVN
  for:
  - name
  - notes
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review04)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MultiSig.sol:104 recovers signers with ecrecover (ECDSA.sol:139) against signerSet (line 108); DVN.quorumChangeAdmin (DVN.sol:137-159) grants ADMIN_ROLE on a valid quorum; 2 of 3, unpaused."
  claims: "1c16862c32f8d2e14f6fe661059a33b41cade87b00f04a256b7ceaac33bc7730"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "d536a4d001d8adf27d67e8a727faae32da1604bdc1b2bf8f1b0aee5c27aecba3"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are recovered with ECDSA, and new signers are ECDSA keys too. The settings read at block 26,700,000 show who must switch: the one owner can switch verifiers with one call."
  claims: "0bb0cb6b7fce3799a2e61cf7931128ca2f918b6c9d0442f3f31bc01e0f12c529"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LayerZero DVN 2-of-3 ecrecover signer set; one application's owner can switch with one setConfig (checked, other refused) but only to an ECDSA verifier kind, so MEDIUM follows under the ruling."
  claims: "2175e78c3c83460f5382ebd1073e0e4fcab9ecb65a7f527a9cdb2a088cee4eef"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at 26,700,000; the header-facts line names that block, the old-block activity sentences are gone, and MEDIUM follows (an application owner can switch; no post-quantum verifier yet)."
  claims: "00c24c60c9ed322d7e743e66500e3f33ba09370afc716af6dfc9319db16fe015"
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team emptied: only the project line and one History line differ from main, no check names a team, and every check re-ran ok at block 26,700,000."
  claims: "3772bac09e1614c4faa088458c416e096170768d1e24e3a67165aea3f7d8e561"
related: []
---

## What happens

This DVN accepts an action when a quorum of signatures recovers, via ECDSA, to addresses in its signer set. A quantum attacker who derives the signers' private keys from their public keys can produce a quorum the DVN accepts. Signers rotate only to other ECDSA keys.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108#code) recovers each 65-byte signature with ECDSA.tryRecover and requires it to be in the signer set.
- [tryRecover](https://etherscan.io/address/0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108#code) calls the ecrecover precompile (secp256k1).
- [setSigner](https://etherscan.io/address/0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108#code) is onlySelf and changes the set of ECDSA signer addresses.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures(hash, signatures) requires signatures.length == quorum * 65 (line 94). It wraps the hash as an Ethereum signed message (line 98). For each 65-byte slice it calls ECDSA.tryRecover (line 104), which calls ecrecover (ECDSA.sol line 139). Signers must appear in ascending order (line 107) and be members of signerSet (line 108). DVN.execute is onlyRole(ADMIN_ROLE) (line 176), so a quorum alone cannot call it; but quorumChangeAdmin (line 137) grants ADMIN_ROLE to any address on a valid quorum with no role check (line 159), so a forged quorum can make itself admin and then call execute. setSigner and setQuorum are onlySelf (DVN.sol line 104), so signer rotation stays within ECDSA addresses. The path is live at the block: quorum 2 of 3 signers, not paused. With signer keys recovered by a quantum computer, an attacker can verify fabricated packets for OApps that require this DVN.

### Checks

- Header facts: this address alone, at block 26,700,000.
- Ruled out: Contract is not upgradeable. Holdings were not read beyond the header's value; no balance is claimed.
- Exits (compiled functions that move funds, all admin role): withdrawFeeFromUlnV2 (DVN.sol line 227) and withdrawFee (Worker.sol line 117) pull fees from a library; withdrawToken (Worker.sol line 127) moves any token or native ETH held by the DVN. A forged quorum reaches them through quorumChangeAdmin. The DVN is not built to keep user deposits; the fix is a new DVN that OApps move to.
- Who can fix it (R1/R2, the owner, 2026-12-25): the applications' owners. At block 26,700,000 one application with one owner name this verifier in their settings, read from every UlnConfigSet event and the settings then in force. A new verifier from the operator helps only once they switch to it, and none checks post-quantum signatures today.
- Etherscan shows the source only as a Similar Match, so `code` is bytecode.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: #5330: reason and action rewritten under R1/R2 (the owner, 2026-12-25): the applications' owners make the fix, not the operator's new deployment. MEDIUM to LOW: one owner can do it with one setting.
- 2026-12-26: LOW to MEDIUM: no post-quantum verifier exists yet to switch to (the owner on LayerZero, 2026-12-26, #209).
- 2026-12-27: re-pinned from block 26,438,999 to 26,700,000, the block of its family's list of 68, and its checks re-read there (#5863); activity is left empty, as the study counted it at the old block.
- 2026-12-29: #6359: the team is who runs this verifier, not LayerZero, who wrote its code; nobody's own source names it, so it is empty.
