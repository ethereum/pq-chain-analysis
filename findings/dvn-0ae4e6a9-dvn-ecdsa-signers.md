---
id: dvn-0ae4e6a9-dvn-ecdsa-signers
format: 2
title: LayerZero DVN accepts ECDSA signer quorums that a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: "Forged signatures help fake messages to eight applications; their five owners would each have to switch verifiers."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ae4e6a9a8b01ee22c6a49af22b674a4e033a23d'
  name: DVN
  project: abracadabra
  code: verified
  code_url: https://etherscan.io/address/0x0ae4e6a9a8b01ee22c6a49af22b674a4e033a23d#code
  copies: 34
  family: '0xe3486cf05f2c00e00767dec63eb46d309ac8b8e4d3b870a9c13c3de4605009f9'
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: "Have each application switch to a verifier that checks post-quantum signatures, as soon as one exists."
evidence_level: source
checks:
- id: c1
  source: '0x0ae4e6a9a8b01ee22c6a49af22b674a4e033a23d'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: each signature slice is recovered with ECDSA.tryRecover
  for:
  - action
  - evidence-2
  - justification
  - what
- id: c3
  source: '0x0ae4e6a9a8b01ee22c6a49af22b674a4e033a23d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover uses the ecrecover precompile
  for:
  - action
  - justification
  - what
- id: c4
  source: '0x0ae4e6a9a8b01ee22c6a49af22b674a4e033a23d'
  file: contracts/uln/dvn/DVN.sol
  line: 99
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: setSigner is callable only by the DVN itself
  for:
  - evidence-3
- id: q1
  source: '0x0ae4e6a9a8b01ee22c6a49af22b674a4e033a23d'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (_signatures.length != uint256(quorum) * 65) {
  line: 82
  says: signatures must be exactly quorum 65-byte signatures
  for:
  - evidence-1
  - what
- id: s1
  source: '0x0ae4e6a9a8b01ee22c6a49af22b674a4e033a23d'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (!signers[currentSigner]) return (false, Errors.SignerNotInCommittee);
  line: 95
  says: recovered signer must be in the committee
  for:
  - evidence-2
  - what
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0ae4e6a9a8b01ee22c6a49af22b674a4e033a23d'
  is: '0'
  says: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies
  for:
  - whose
- id: "uses-1"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000048c95d958fd0ef6ecf7feb8d592c4d5a70f1afbe000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000ae4e6a9a8b01ee22c6a49af22b674a4e033a23d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x48c95d95 requires this verifier for messages from endpoint 30110"
  for: [justification, action, notes]
- id: "owner-1"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x48c95d958fd0ef6ecf7feb8d592c4d5a70f1afbe"]
  is: "0xdf2c270f610dc35d8ffda5b453e74db5471e126b"
  at: 26700000
  says: "0xdf2c270f can change the verifiers of 0x48c95d95"
  for: [justification, action, notes]
- id: "uses-2"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000006c9ddbd79563bddf2c859067961a26d4a1ecec6b000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000ae4e6a9a8b01ee22c6a49af22b674a4e033a23d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x6c9ddbd7 requires this verifier for messages from endpoint 30110"
  for: [justification, action, notes]
- id: "owner-2"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x6c9ddbd79563bddf2c859067961a26d4a1ecec6b"]
  is: "0xfb3485c2e209a5cfbdc1447674256578f1a80ee3"
  at: 26700000
  says: "0xfb3485c2 can change the verifiers of 0x6c9ddbd7"
  for: [justification, action, notes]
- id: "uses-3"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000090fd843fa0222e4222b5b8f2c839699ee84e50a00000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000000000000000000000000000000000000000000300000000000000000000000005d78174b97cf2ec223ee578cd1f401ff792ca3100000000000000000000000006559ee34d85a88317bf0bfe307444116c631b670000000000000000000000000ae4e6a9a8b01ee22c6a49af22b674a4e033a23d"
  at: 26700000
  says: "application 0x90fd843f counts this verifier for messages from endpoint 30102"
  for: [justification, action, notes]
- id: "owner-3"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x90fd843fa0222e4222b5b8f2c839699ee84e50a0"]
  is: "0x1f09ec21d7fd0a21879b919bf0f9c46e6b85ca8b"
  at: 26700000
  says: "0x1f09ec21 can change the verifiers of 0x90fd843f"
  for: [justification, action, notes]
- id: operator
  ref: "https://github.com/Abracadabra-money/abracadabra-oft-v2/blob/fcb4f5ab756818aa866e53d828d2948546f63d5f/test/AbraOFTForkTests.t.sol#L151"
  says: "Abracadabra's own repository names this verifier as that of MIM, its coin"
  for: [project]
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
  claims: "f84a992b519dc34dd8b2db54321e586a116c4d18bedc2445bb1b9e700c005c01"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are recovered with ECDSA, and new signers are ECDSA keys too. The settings read at block 26,700,000 show who must switch: their five owners would each have to switch verifiers."
  claims: "d7a523b6a5e5708881b808f1ed628ca219d0225865afd6898572ee9ebda8db8f"
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only the team, its check and History differ from main: Abracadabra's repository (AbraOFTForkTests.t.sol:151, pinned) names 0x0ae4..a23d MIM_DVN_ETH; every check passes at the block"
  claims: "f95cc110bb9e29abb0504ce1f010204b6f08d2c36deb733dd0c75734bf81ec6f"
related: []
---

## What happens

This DVN accepts a call only with a quorum of signatures, each recovered with ECDSA and checked against its signer set. A quantum attacker who derives the signer keys can sign a quorum for a fabricated packet and help verify it for OApps that require this DVN.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x0ae4e6a9a8b01ee22c6a49af22b674a4e033a23d#code) requires exactly quorum × 65 bytes of signatures.
- [verifySignatures](https://etherscan.io/address/0x0ae4e6a9a8b01ee22c6a49af22b674a4e033a23d#code) recovers each signer with ECDSA and requires it to be in the committee.
- [setSigner](https://etherscan.io/address/0x0ae4e6a9a8b01ee22c6a49af22b674a4e033a23d#code) is onlySelf: signers rotate to other ECDSA addresses.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (lines 81-99) requires _signatures.length == quorum*65 (line 82), wraps the hash as an Ethereum signed message (line 86), and for each 65-byte slice calls ECDSA.tryRecover (line 91), which uses ecrecover (ECDSA.sol line 139). The recovered signer must be ascending (line 94) and in signers (line 95). DVN.execute uses this check before calling targets such as ReceiveUln302.verify; once every required DVN of an OApp has verified, the payload can be committed to EndpointV2 and executed via lzReceive. setSigner (DVN.sol line 99) is onlySelf and only adds or removes ECDSA addresses.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The DVN holds about $0 itself; funds at stake sit in the OApps that require it.
- Ruled out: Not upgradeable; no admin read.
- Who can fix it (R1/R2, the owner, 2026-12-25): the applications' owners. At block 26,700,000 eight applications with five owners name this verifier in their settings, read from every UlnConfigSet event and the settings then in force. The checks show 0xdf2c270f, 0xfb3485c2, 0x1f09ec21. A new verifier from the operator helps only once they switch to it, and none checks post-quantum signatures today.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: #5330: reason and action rewritten under R1/R2 (the owner, 2026-12-25): the applications' owners make the fix, not the operator's new deployment. Rating unchanged.
- 2026-12-29: #6359: the team is who runs this verifier, not LayerZero, who wrote its code.
