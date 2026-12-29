---
id: dvn-b0b2ef16-dvn-ecdsa-signers
format: 2
title: Paxos LayerZero DVN accepts one ECDSA signature a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: "Forged signatures help fake messages to eight applications; their four owners would each have to switch verifiers."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0b2ef168f52f6d1e42f461e11117295ef992daf'
  name: DVN
  project:
  code: verified
  code_url: https://etherscan.io/address/0xb0b2ef168f52f6d1e42f461e11117295ef992daf#code
  copies: 11
  family: '0x7f3322c27435e1b60bd551276e6e8b868108344fe29a8a5427057f822c203f9a'
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 24255
impact: funds-loss
action: "Have each application switch to a verifier that checks post-quantum signatures, as soon as one exists."
evidence_level: source
checks:
- id: c1
  source: '0xb0b2ef168f52f6d1e42f461e11117295ef992daf'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: verifySignatures recovers each signer with ECDSA.tryRecover.
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: c3
  source: '0xb0b2ef168f52f6d1e42f461e11117295ef992daf'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover calls the ecrecover precompile.
  for:
  - evidence-2
  - justification
  - what
- id: c4
  source: '0xb0b2ef168f52f6d1e42f461e11117295ef992daf'
  file: contracts/uln/dvn/DVN.sol
  line: 99
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: setSigner is onlySelf, changing signers via the multisig.
  for:
  - evidence-3
- id: c-len
  source: '0xb0b2ef168f52f6d1e42f461e11117295ef992daf'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (_signatures.length != uint256(quorum) * 65) {
  line: 82
  says: Exactly quorum 65-byte signatures are required.
  for:
  - what
- id: c-member
  source: '0xb0b2ef168f52f6d1e42f461e11117295ef992daf'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (!signers[currentSigner]) return (false, Errors.SignerNotInCommittee);
  line: 95
  says: Each recovered address must be a committee signer.
  for:
  - evidence-1
  - what
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb0b2ef168f52f6d1e42f461e11117295ef992daf'
  is: '0'
  says: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies
  for:
  - whose
- id: "uses-1"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000a2c323fe5a74adffad2bf3e007e36bb029606444000000000000000000000000000000000000000000000000000000000000759d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000b0b2ef168f52f6d1e42f461e11117295ef992daf0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0xa2c323fe requires this verifier for messages from endpoint 30109"
  for: [justification, action, notes]
- id: "owner-1"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xa2c323fe5a74adffad2bf3e007e36bb029606444"]
  is: "0x3af3e85f4f97de7ad0f000b724fb77fe5ffc024b"
  at: 26700000
  says: "0x3af3e85f can change the verifiers of 0xa2c323fe"
  for: [justification, action, notes]
- id: "uses-2"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000008ec46c52470988043ee927dc24dc054eca789dd500000000000000000000000000000000000000000000000000000000000076d0"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000b0b2ef168f52f6d1e42f461e11117295ef992daf0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x8ec46c52 requires this verifier for messages from endpoint 30416"
  for: [justification, action, notes]
- id: "owner-2"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x8ec46c52470988043ee927dc24dc054eca789dd5"]
  is: "0x85296c9b1f578f404a0a38f1fe715235f5ed325a"
  at: 26700000
  says: "0x85296c9b can change the verifiers of 0x8ec46c52"
  for: [justification, action, notes]
- id: "uses-3"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000009430f128dfef8612da16baf1f0884ed6effdcc3000000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000b0b2ef168f52f6d1e42f461e11117295ef992daf000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x9430f128 requires this verifier for messages from endpoint 30168"
  for: [justification, action, notes]
- id: "owner-3"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x9430f128dfef8612da16baf1f0884ed6effdcc30"]
  is: "0x7775bee9213388a2d68639a95eece79c84f214fe"
  at: 26700000
  says: "0x7775bee9 can change the verifiers of 0x9430f128"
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
  claims: "264701943afb35230f58de27d1413ade52b0d81a318a0ac883ae70aaa01053b2"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are recovered with ECDSA, and new signers are ECDSA keys too. The settings read at block 26,700,000 show who must switch: their four owners would each have to switch verifiers."
  claims: "9d61dbde9a11d3ebace3011e6579a1525db23d34d0074e052b41d9aeced280eb"
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only the team and History differ from main: the team is emptied, since LayerZero wrote the code and no source names who runs it; every check passes at the block"
  claims: "c08c75b79cfadf2773d643d71e746eaff54f2ba8f22a4e6fb5db33b66ec874d2"
related: []
---

## What happens

This DVN acts on cross-chain messages only after a quorum of its signers sign, checked by recovering each ECDSA signature. A quantum attacker who derives a signer key forges the quorum and makes the DVN verify fabricated messages.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xb0b2ef168f52f6d1e42f461e11117295ef992daf#code) recovers each 65-byte signature with ECDSA and requires the signer to be in the committee.
- [tryRecover](https://etherscan.io/address/0xb0b2ef168f52f6d1e42f461e11117295ef992daf#code) uses the ecrecover precompile on secp256k1 signatures.
- [setSigner](https://etherscan.io/address/0xb0b2ef168f52f6d1e42f461e11117295ef992daf#code) rotates signers only to other addresses checked the same ECDSA way.

## Reviewer notes

### Mechanism

DVN.execute (ADMIN_ROLE) hashes the target calls and calls MultiSig.verifySignatures (MultiSig.sol lines 81-99): it requires signatures.length == quorum*65 (line 82), recovers each slice with ECDSA.tryRecover (line 91, ecrecover at ECDSA.sol line 139), enforces ascending order (line 94) and committee membership (line 95). The call that follows is ReceiveUln302.verify; once all required DVNs of an OApp have verified, the payload hash is committed to EndpointV2 and lzReceive executes it. Per kev's census this DVN's quorum is 1 of 1, so a single recovered key suffices. quorumChangeAdmin grants ADMIN_ROLE on quorum signatures alone; setSigner/setQuorum are onlySelf (DVN.sol line 99) and keep ECDSA keys.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The DVN holds no funds itself; value sits in the OApps that require it.
- Ruled out: Not upgradeable; no proxy.
- Who can fix it (R1/R2, the owner, 2026-12-25): the applications' owners. At block 26,700,000 eight applications with four owners name this verifier in their settings, read from every UlnConfigSet event and the settings then in force. The checks show 0x3af3e85f, 0x85296c9b, 0x7775bee9. A new verifier from the operator helps only once they switch to it, and none checks post-quantum signatures today.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: #5330: reason and action rewritten under R1/R2 (the owner, 2026-12-25): the applications' owners make the fix, not the operator's new deployment. Rating unchanged.
- 2026-12-29: #6359: the team is who runs this verifier, not LayerZero, who wrote its code; nobody's own source names it, so it is empty.
