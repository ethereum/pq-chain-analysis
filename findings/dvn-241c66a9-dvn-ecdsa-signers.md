---
id: dvn-241c66a9-dvn-ecdsa-signers
format: 2
title: LayerZero DVN accepts ECDSA signer quorums that a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: "Forged signatures help fake messages to seven applications; their five owners would each have to switch verifiers."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x241c66a979125f230c239e79d103e0c2128c6618'
  name: DVN
  project:
  code: verified
  code_url: https://etherscan.io/address/0x241c66a979125f230c239e79d103e0c2128c6618#code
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
  source: '0x241c66a979125f230c239e79d103e0c2128c6618'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: each signature slice is checked with ECDSA.tryRecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c3
  source: '0x241c66a979125f230c239e79d103e0c2128c6618'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - evidence-2
  - justification
  - what
- id: c4
  source: '0x241c66a979125f230c239e79d103e0c2128c6618'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: signer changes go through the contract's own signature-checked path
  for:
  - evidence-3
- id: vs-len
  source: '0x241c66a979125f230c239e79d103e0c2128c6618'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (_signatures.length != uint256(quorum) * 65) {
  line: 94
  says: quorum of 65-byte signatures required
  for:
  - evidence-1
  - what
- id: c-member
  source: '0x241c66a979125f230c239e79d103e0c2128c6618'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  line: 108
  says: recovered signer must be a committee member
  for:
  - evidence-2
  - what
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x241c66a979125f230c239e79d103e0c2128c6618'
  is: '0'
  says: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies
  for:
  - whose
- id: "uses-1"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000a6275720b3fb1efe3e6ef2b5bf2293148852307d0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000241c66a979125f230c239e79d103e0c2128c6618000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c61af5706b80ca941a0aab1c7b3d7a953e4dd8c4000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0xa6275720 requires this verifier for messages from endpoint 30102"
  for: [justification, action, notes]
- id: "owner-1"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xa6275720b3fb1efe3e6ef2b5bf2293148852307d"]
  is: "0x1a694a09494e214a3be3652e4b343b7b81a73ad7"
  at: 26700000
  says: "0x1a694a09 can change the verifiers of 0xa6275720"
  for: [justification, action, notes]
- id: "uses-2"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000004d794bddcfaf8ae44401ab7161c062efea9b638c000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000241c66a979125f230c239e79d103e0c2128c66180000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x4d794bdd requires this verifier for messages from endpoint 30110"
  for: [justification, action, notes]
- id: "owner-2"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x4d794bddcfaf8ae44401ab7161c062efea9b638c"]
  is: "0x7d43d4fe8275552e9efb8361a4c6d17eb4c9ef03"
  at: 26700000
  says: "0x7d43d4fe can change the verifiers of 0x4d794bdd"
  for: [justification, action, notes]
- id: "uses-3"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000ff2baba46df92919705e60120c477ae5b7341eb30000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000241c66a979125f230c239e79d103e0c2128c6618000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c61af5706b80ca941a0aab1c7b3d7a953e4dd8c4000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0xff2baba4 requires this verifier for messages from endpoint 30102"
  for: [justification, action, notes]
- id: "owner-3"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xff2baba46df92919705e60120c477ae5b7341eb3"]
  is: "0x71a4d411b5f7941dee020417fca30413712f1646"
  at: 26700000
  says: "0x71a4d411 can change the verifiers of 0xff2baba4"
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
  claims: "15dc3e8a802497da0864ff5b867504415f9c6ab485d727bd46fa40c091616fc3"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are recovered with ECDSA, and new signers are ECDSA keys too. The settings read at block 26,700,000 show who must switch: their five owners would each have to switch verifiers."
  claims: "5fb08f6b759564f297ae4cb9c68ed66d6cec8e09a7e7b87fa6cb3af091756545"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Header facts line now names 26,700,000; all checks ok at the block, owner counts (5, 4, 6) stay 'several' so MEDIUM holds; the old block appears only in the re-pin History line."
  claims: "bbb5817f931c48fd82fed9cfeb4759d68dc32910636aae04c38394233faec13e"
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only the team and History differ from main: the team is emptied, since LayerZero wrote the code and no source names who runs it; every check passes at the block"
  claims: "21932bd1192127c533b237073e8519bec84fc1bdf13118b3b7a5a5b7b2fc3697"
related: []
---

## What happens

This DVN accepts a call only when a quorum of ECDSA signatures recovers to addresses in its signer set. A quantum attacker who recovers a quorum of signer keys can make the DVN verify a fabricated cross-chain message for OApps that require it.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x241c66a979125f230c239e79d103e0c2128c6618#code) requires exactly quorum × 65 bytes and runs ECDSA.tryRecover on each slice.
- [tryRecover](https://etherscan.io/address/0x241c66a979125f230c239e79d103e0c2128c6618#code) recovers the signer with ecrecover, and the result must be a committee member.
- [setSigner](https://etherscan.io/address/0x241c66a979125f230c239e79d103e0c2128c6618#code) is onlySelf: signers rotate through the same signature check, to other address keys.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (lines 93-112) checks _signatures.length == quorum*65 (line 94), prefixes the hash with the EIP-191 message header (line 98), then for each 65-byte slice calls ECDSA.tryRecover (line 104), which calls ecrecover (ECDSA.sol line 139). Signers must be in ascending order (line 107) and in signerSet (line 108). DVN.execute uses this check before making the target call, typically ReceiveUln302.verify; once all required DVNs verify, the payload is committed to EndpointV2 and the OApp's lzReceive executes it. setSigner (DVN.sol line 104) is onlySelf, so rotation only swaps in other ECDSA keys. Signer public keys are exposed by any signature they posted.

### Checks

- Header facts: this address alone, at block 26,700,000.
- Ruled out: The DVN itself holds no funds; the funds at stake sit in the OApps that require it.
- Who can fix it (R1/R2, the owner, 2026-12-25): the applications' owners. At block 26,700,000 seven applications with five owners name this verifier in their settings, read from every UlnConfigSet event and the settings then in force. The checks show 0x1a694a09, 0x7d43d4fe, 0x71a4d411. A new verifier from the operator helps only once they switch to it, and none checks post-quantum signatures today.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: #5330: reason and action rewritten under R1/R2 (the owner, 2026-12-25): the applications' owners make the fix, not the operator's new deployment. Rating unchanged.
- 2026-12-27: re-pinned from block 26,438,999 to 26,700,000, the block of its family's list of 68, and its checks re-read there (#5863); activity is left empty, as the study counted it at the old block.
- 2026-12-29: #6359: the team is who runs this verifier, not LayerZero, who wrote its code; nobody's own source names it, so it is empty.
