---
id: dvn-864b42dd-dvn-ecdsa-signers
format: 2
title: LayerZero DVN accepts ECDSA signer quorums that a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: "Forged signatures help fake messages to four applications; their four owners would each have to switch verifiers."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x864b42dddc43a610e7506c163048c087f0b406ef'
  name: DVN
  project:
  code: verified
  code_url: https://etherscan.io/address/0x864b42dddc43a610e7506c163048c087f0b406ef#code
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
  source: '0x864b42dddc43a610e7506c163048c087f0b406ef'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: Each signature is recovered with ECDSA.tryRecover.
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: c2
  source: '0x864b42dddc43a610e7506c163048c087f0b406ef'
  file: contracts/uln/dvn/MultiSig.sol
  line: 106
  has: if (error != ECDSA.RecoverError.NoError) return (false, Errors.SignatureError);
  says: A failed recovery rejects the signature set.
  for:
  - what
- id: c3
  source: '0x864b42dddc43a610e7506c163048c087f0b406ef'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: Recovery uses the ecrecover precompile.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: c4
  source: '0x864b42dddc43a610e7506c163048c087f0b406ef'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: Signer changes are onlySelf.
  for:
  - evidence-3
- id: vs-len
  source: '0x864b42dddc43a610e7506c163048c087f0b406ef'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (_signatures.length != uint256(quorum) * 65) {
  line: 94
  says: Signatures must be exactly quorum 65-byte ECDSA signatures.
  for:
  - evidence-1
  - justification
  - what
- id: vs-committee
  source: '0x864b42dddc43a610e7506c163048c087f0b406ef'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  line: 108
  says: Recovered signer must be in the committee.
  for:
  - evidence-2
  - what
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x864b42dddc43a610e7506c163048c087f0b406ef'
  is: '0'
  says: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies
  for:
  - whose
- id: "uses-1"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000061b5a2a74fead15ffc45ecb8a18f6fd6b7d0a0400000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000864b42dddc43a610e7506c163048c087f0b406ef000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  at: 26700000
  says: "application 0x061b5a2a counts this verifier for messages from endpoint 30184"
  for: [justification, action, notes]
- id: "owner-1"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x061b5a2a74fead15ffc45ecb8a18f6fd6b7d0a04"]
  is: "0x772b1d8878702ca9a134736fb147085d3e60fe23"
  at: 26700000
  says: "0x772b1d88 can change the verifiers of 0x061b5a2a"
  for: [justification, action, notes]
- id: "uses-2"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000008ec6bfdb22690b9a57320f1661487bcc72fbfb7d00000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000864b42dddc43a610e7506c163048c087f0b406ef000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  at: 26700000
  says: "application 0x8ec6bfdb counts this verifier for messages from endpoint 30184"
  for: [justification, action, notes]
- id: "owner-2"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x8ec6bfdb22690b9a57320f1661487bcc72fbfb7d"]
  is: "0x9de1abeeb6cc60ded81de4e8c11930c3793f8bdb"
  at: 26700000
  says: "0x9de1abee can change the verifiers of 0x8ec6bfdb"
  for: [justification, action, notes]
- id: "uses-3"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000001700c9a8b7761da105966efc6b02900b6a62bb3300000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000864b42dddc43a610e7506c163048c087f0b406ef000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  at: 26700000
  says: "application 0x1700c9a8 counts this verifier for messages from endpoint 30184"
  for: [justification, action, notes]
- id: "owner-3"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x1700c9a8b7761da105966efc6b02900b6a62bb33"]
  is: "0x057f2a872fccd5e28873bdecd293ae82062ae355"
  at: 26700000
  says: "0x057f2a87 can change the verifiers of 0x1700c9a8"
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
  claims: "421f3ea3c313117acbf3d860ade660086b6eb40aae96f90de14da3f63a6ac3a3"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are recovered with ECDSA, and new signers are ECDSA keys too. The settings read at block 26,700,000 show who must switch: their four owners would each have to switch verifiers."
  claims: "f58631d2386fce72ba54dbe528cf9f7b5fe745e9e1be49c09c9dee217571c87d"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Header facts line now names 26,700,000; all checks ok at the block, owner counts (5, 4, 6) stay 'several' so MEDIUM holds; the old block appears only in the re-pin History line."
  claims: "feef387f2fb408f9603837e10463ce470e298b8a3643a500378cde3d21a97553"
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only the team and History differ from main: the team is emptied, since LayerZero wrote the code and no source names who runs it; every check passes at the block"
  claims: "1dbcaa4eabd7238a6bf5e51b761d1546da591456010b9adefcaf4900a7b7e6b0"
related: []
---

## What happens

This DVN acts on a call only when a quorum of signatures recovers, through ECDSA, to addresses in its signer set. A quantum attacker who recovers a quorum of signer keys can sign calls that this DVN accepts as its own verification of cross-chain messages.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x864b42dddc43a610e7506c163048c087f0b406ef#code) requires exactly quorum × 65 bytes of signatures.
- [verifySignatures](https://etherscan.io/address/0x864b42dddc43a610e7506c163048c087f0b406ef#code) recovers each signer with ECDSA (ecrecover) and checks it is in the committee.
- [setSigner](https://etherscan.io/address/0x864b42dddc43a610e7506c163048c087f0b406ef#code) is onlySelf, so signers rotate only to other addresses checked by ECDSA.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (lines 93-112) checks _signatures.length == quorum*65 (line 94), builds an EIP-191 digest (line 98), then for each 65-byte slice calls ECDSA.tryRecover (line 104), which calls ecrecover (ECDSA.sol line 139); recovered signers must be strictly ascending (line 107) and in signerSet (line 108). Per kev's finding, DVN.execute uses this check before calling ReceiveUln302.verify, and quorumChangeAdmin grants ADMIN_ROLE on quorum signatures alone. setSigner (DVN.sol line 104) is onlySelf and keeps ECDSA keys. Keys recovered from posted signatures let an attacker produce a valid quorum.

### Checks

- Header facts: this address alone, at block 26,700,000.
- Ruled out: Contract holds about $0 itself; funds sit in OApps that require this DVN.
- Ruled out: Not upgradeable per registry data.
- Who can fix it (R1/R2, the owner, 2026-12-25): the applications' owners. At block 26,700,000 four applications with four owners name this verifier in their settings, read from every UlnConfigSet event and the settings then in force. The checks show 0x772b1d88, 0x9de1abee, 0x057f2a87. A new verifier from the operator helps only once they switch to it, and none checks post-quantum signatures today.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: #5330: reason and action rewritten under R1/R2 (the owner, 2026-12-25): the applications' owners make the fix, not the operator's new deployment. Rating unchanged.
- 2026-12-27: re-pinned from block 26,438,999 to 26,700,000, the block of its family's list of 68, and its checks re-read there (#5863); activity is left empty, as the study counted it at the old block.
- 2026-12-29: #6359: the team is who runs this verifier, not LayerZero, who wrote its code; nobody's own source names it, so it is empty.
