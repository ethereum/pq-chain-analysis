---
id: dvn-f4064220-dvn-ecdsa-signers
format: 2
title: LayerZero DVN accepts ECDSA signer quorums that a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: "Forged signatures help fake messages to 13 applications; their five owners would each have to switch verifiers."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-24
block: 26700000
contract:
  address: '0xf4064220871e3b94ca6ab3b0cee8e29178bf47de'
  name: DVN
  project:
  code: verified
  code_url: https://etherscan.io/address/0xf4064220871e3b94ca6ab3b0cee8e29178bf47de#code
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
  source: '0xf4064220871e3b94ca6ab3b0cee8e29178bf47de'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: verifySignatures recovers each signer with ECDSA.tryRecover.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c3
  source: '0xf4064220871e3b94ca6ab3b0cee8e29178bf47de'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover uses the ecrecover precompile.
  for:
  - evidence-2
  - justification
  - what
- id: c4
  source: '0xf4064220871e3b94ca6ab3b0cee8e29178bf47de'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: setSigner is onlySelf and takes an address (ECDSA key).
  for:
  - evidence-3
- id: nc-len
  source: '0xf4064220871e3b94ca6ab3b0cee8e29178bf47de'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (_signatures.length != uint256(quorum) * 65) {
  line: 94
  says: Signatures must be exactly quorum 65-byte ECDSA signatures.
  for:
  - what
- id: nc-committee
  source: '0xf4064220871e3b94ca6ab3b0cee8e29178bf47de'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  line: 108
  says: Each recovered signer must be in the signer set.
  for:
  - evidence-1
  - what
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf4064220871e3b94ca6ab3b0cee8e29178bf47de'
  is: '0'
  says: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies
  for:
  - whose
- id: "uses-1"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000090b82a0cb1c82ae3d389b5d3170dc53c8cb6a47f0000000000000000000000000000000000000000000000000000000000007668"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000db979d0a36af0525afa60fc265b1525505c55d79000000000000000000000000f4064220871e3b94ca6ab3b0cee8e29178bf47de0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x90b82a0c requires this verifier for messages from endpoint 30312"
  for: [justification, action, notes]
- id: "owner-1"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x90b82a0cb1c82ae3d389b5d3170dc53c8cb6a47f"]
  is: "0xf58f19be7c3ab385500862dc2391f42b6596f978"
  at: 26700000
  says: "0xf58f19be can change the verifiers of 0x90b82a0c"
  for: [justification, action, notes]
- id: "uses-2"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000033469c70fda0a73b5b06e9d857ba396f869767a60000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000cc35923c43893cc31f2815e216afd7efb60f1fb0000000000000000000000000db979d0a36af0525afa60fc265b1525505c55d79000000000000000000000000f4064220871e3b94ca6ab3b0cee8e29178bf47de0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x33469c70 requires this verifier for messages from endpoint 30102"
  for: [justification, action, notes]
- id: "owner-2"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x33469c70fda0a73b5b06e9d857ba396f869767a6"]
  is: "0x40907540d8a6c65c637785e8f8b742ae6b0b9968"
  at: 26700000
  says: "0x40907540 can change the verifiers of 0x33469c70"
  for: [justification, action, notes]
- id: "uses-3"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000002bfbe071d928877f5586759d5388a8b96388af130000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000db979d0a36af0525afa60fc265b1525505c55d79000000000000000000000000f4064220871e3b94ca6ab3b0cee8e29178bf47de0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x2bfbe071 requires this verifier for messages from endpoint 30102"
  for: [justification, action, notes]
- id: "owner-3"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x2bfbe071d928877f5586759d5388a8b96388af13"]
  is: "0x7794de82aa21ce22863102fb07e319daf85dd1c5"
  at: 26700000
  says: "0x7794de82 can change the verifiers of 0x2bfbe071"
  for: [justification, action, notes]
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
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "53bde51809a55396c3c6bfc1f749d96b93a013878149b4e93851842fc98fc8df"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are recovered with ECDSA, and new signers are ECDSA keys too. The settings read at block 26,700,000 show who must switch: their five owners would each have to switch verifiers."
  claims: "ad63e4ff46f3a16cc0131bfd7ae21a7d0950ca6a3e7e94241d9c48dbbf85d5e2"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts hold at 26,700,000; three applications' configs name this DVN with three delegates read (checks ok); owners are few, so MEDIUM follows; Header facts line now names 26,700,000"
  claims: "0a5d76eb3e718d1bdd244a37e1664e1670b188a368c6543d40f6d822f046cd4c"
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only the team and History differ from main: the team is emptied, since LayerZero wrote the code and no source names who runs it; every check passes at the block"
  claims: "6a83ee3105db58e313b793b280686b59c487c40c3133ed09046c3c18fbc6d6a5"
related: []
---

## What happens

This DVN verifies LayerZero messages for OApps when a quorum of its signers signs; each signature is checked with ECDSA recovery. A quantum attacker who recovers a quorum of signer keys can sign fabricated verifications that OApps relying on this DVN act on.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xf4064220871e3b94ca6ab3b0cee8e29178bf47de#code) recovers each 65-byte signature with ECDSA.tryRecover and requires the signer in the committee.
- [tryRecover](https://etherscan.io/address/0xf4064220871e3b94ca6ab3b0cee8e29178bf47de#code) calls ecrecover to get the signer address.
- [setSigner](https://etherscan.io/address/0xf4064220871e3b94ca6ab3b0cee8e29178bf47de#code) is onlySelf and swaps signer addresses, which are ECDSA keys.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (MultiSig.sol lines 93-112) requires _signatures.length == quorum * 65, prefixes the hash with the Ethereum signed-message header, then for each 65-byte slice calls ECDSA.tryRecover (line 104), which calls ecrecover (ECDSA.sol line 139); recovered signers must be strictly ascending and in signerSet (line 108). In the DVN, execute uses this check before calling targets such as ReceiveUln302.verify, so a quorum of recovered secp256k1 keys suffices to verify a fabricated packet header and payload hash. setSigner (DVN.sol line 104) is onlySelf and only rotates to other ECDSA addresses.

### Checks

- Header facts: this address alone, at block 26,700,000.
- Ruled out: Not upgradeable; holds about no funds itself
- Who can fix it (R1/R2, the owner, 2026-12-25): the applications' owners. At block 26,700,000 13 applications with five owners name this verifier in their settings, read from every UlnConfigSet event and the settings then in force. The checks show 0xf58f19be, 0x40907540, 0x7794de82. A new verifier from the operator helps only once they switch to it, and none checks post-quantum signatures today.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: #5330: reason and action rewritten under R1/R2 (the owner, 2026-12-25): the applications' owners make the fix, not the operator's new deployment. Rating unchanged.
- 2026-12-27: re-pinned from block 26,438,999 to 26,700,000, the block of its family's list of 68, and its checks re-read there (#5863); activity is left empty, as the study counted it at the old block.
- 2026-12-29: #6359: the team is who runs this verifier, not LayerZero, who wrote its code; nobody's own source names it, so it is empty.
