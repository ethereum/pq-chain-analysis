---
id: dvn-15fadad8-dvn-ecdsa-signers
format: 2
title: LayerZero DVN accepts ECDSA signer quorums a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: "Forged signatures help fake messages to three applications; their three owners would each have to switch verifiers."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x15fadad87913c3bb95f8f9f2e2b287e71ba7817d'
  name: DVN
  project:
  code: bytecode
  code_url: https://etherscan.io/address/0x15fadad87913c3bb95f8f9f2e2b287e71ba7817d#code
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
  source: '0x15fadad87913c3bb95f8f9f2e2b287e71ba7817d'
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
  source: '0x15fadad87913c3bb95f8f9f2e2b287e71ba7817d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover uses the ecrecover precompile (secp256k1).
  for:
  - action
  - evidence-2
  - justification
  - what
- id: c4
  source: '0x15fadad87913c3bb95f8f9f2e2b287e71ba7817d'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: setSigner is callable only by the DVN itself.
  for:
  - evidence-3
  - justification
- id: vs-len
  source: '0x15fadad87913c3bb95f8f9f2e2b287e71ba7817d'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (_signatures.length != uint256(quorum) * 65) {
  line: 94
  says: Signatures must number exactly quorum 65-byte ECDSA signatures.
  for:
  - what
- id: vs-signer
  source: '0x15fadad87913c3bb95f8f9f2e2b287e71ba7817d'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  line: 108
  says: Each recovered address must be in the signer committee.
  for:
  - evidence-1
  - what
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x15fadad87913c3bb95f8f9f2e2b287e71ba7817d'
  is: '0'
  says: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies
  for:
  - whose
- id: "uses-1"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000005692a0ed4f2ab616efa4c06f0740835718a99dfb0000000000000000000000000000000000000000000000000000000000007595"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000015fadad87913c3bb95f8f9f2e2b287e71ba7817d0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x5692a0ed requires this verifier for messages from endpoint 30101"
  for: [justification, action, notes]
- id: "owner-1"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x5692a0ed4f2ab616efa4c06f0740835718a99dfb"]
  is: "0x39f86ecef62c5bce23428d6b7c7050d9ecb0e346"
  at: 26700000
  says: "0x39f86ece can change the verifiers of 0x5692a0ed"
  for: [justification, action, notes]
- id: "uses-2"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000061fac5f038515572d6f42d4bcb6b581642753d500000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc000000000000000000000000000000000000000000000000000000000000000400000000000000000000000015fadad87913c3bb95f8f9f2e2b287e71ba7817d0000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e30000000000000000000000000771d10d0c86e26ea8d3b778ad4d31b30533b9cbf000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  at: 26700000
  says: "application 0x61fac5f0 counts this verifier for messages from endpoint 30102"
  for: [justification, action, notes]
- id: "owner-2"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x61fac5f038515572d6f42d4bcb6b581642753d50"]
  is: "0x9ebafd1bf4cd0cddcbf049b0927464f72be2ec8d"
  at: 26700000
  says: "0x9ebafd1b can change the verifiers of 0x61fac5f0"
  for: [justification, action, notes]
- id: "uses-3"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000767bb0dc8180f3efdb8c73c0dfe7209e5286fc510000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc000000000000000000000000000000000000000000000000000000000000000500000000000000000000000015fadad87913c3bb95f8f9f2e2b287e71ba7817d00000000000000000000000038654142f5e672ae86a1b21523aafc765e6a1e080000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd20000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d18000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d8"
  at: 26700000
  says: "application 0x767bb0dc counts this verifier for messages from endpoint 30102"
  for: [justification, action, notes]
- id: "owner-3"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x767bb0dc8180f3efdb8c73c0dfe7209e5286fc51"]
  is: "0x9b62393f6fe3648f2f4327feea5a518aa7d10b11"
  at: 26700000
  says: "0x9b62393f can change the verifiers of 0x767bb0dc"
  for: [justification, action, notes]
- id: declared-name
  source: '0x15fadad87913c3bb95f8f9f2e2b287e71ba7817d'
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
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "ff7cb7a4cbf3e9915ff007ffd3337b35d3175c39e60fbe64e900670ececc5aa6"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are recovered with ECDSA, and new signers are ECDSA keys too. The settings read at block 26,700,000 show who must switch: their three owners would each have to switch verifiers."
  claims: "35b81351bfbe0987182bfd3a0533dc934c46b58bc546b02f4805a8e3d707c2b7"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Header-facts line now names 26,700,000; family hash, 68-copy list, as_of and 0 ETH hold there; all checks and header facts ok; MEDIUM follows (no PQ verifier to switch to yet, 2026-12-26 ruling)."
  claims: "b586f7f4be752101b870579a734d6794689308ed360e2173562445c13ebeb141"
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team emptied: only the project line and one History line differ from main, no check names a team, and every check re-ran ok at block 26,700,000."
  claims: "79981a41f337b18f75af5067b33cc9a11bfb40e8b06a9dba9352464c717a663b"
related: []
---

## What happens

This DVN attests cross-chain messages for LayerZero OApps after checking a quorum of ECDSA signatures from its signer set. A quantum attacker who recovers enough signer keys can pass this check and help verify fabricated messages that release OApp funds.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x15fadad87913c3bb95f8f9f2e2b287e71ba7817d#code) recovers each 65-byte signature with ECDSA and requires it to be a committee signer.
- [tryRecover](https://etherscan.io/address/0x15fadad87913c3bb95f8f9f2e2b287e71ba7817d#code) calls ecrecover on secp256k1 signatures.
- [setSigner](https://etherscan.io/address/0x15fadad87913c3bb95f8f9f2e2b287e71ba7817d#code) is onlySelf, so the signer set rotates only to other ECDSA signer addresses.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (MultiSig.sol lines 93-112) requires _signatures.length == quorum*65 (line 94), prefixes the hash as an Ethereum signed message (line 98), then for each slice calls ECDSA.tryRecover (line 104, ecrecover at ECDSA.sol line 139), requires ascending signer order (line 107) and isSigner (line 108). In the DVN, execute uses this check before making target calls such as ReceiveUln302.verify; once all required DVNs of an OApp have verified, the packet can be committed to EndpointV2 and executed via lzReceive. setSigner (DVN.sol line 104) is onlySelf, so rotation only swaps ECDSA addresses. The DVN itself holds about nothing; the funds at stake sit in the OApps that require it.

### Checks

- Header facts: this address alone, at block 26,700,000.
- Ruled out: The DVN contract itself holds no meaningful funds.
- Ruled out: Not upgradeable; no proxy admin read.
- Who can fix it (R1/R2, the owner, 2026-12-25): the applications' owners. At block 26,700,000 three applications with three owners name this verifier in their settings, read from every UlnConfigSet event and the settings then in force. A new verifier from the operator helps only once they switch to it, and none checks post-quantum signatures today.
- Etherscan shows the source only as a Similar Match, so `code` is bytecode.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: #5330: reason and action rewritten under R1/R2 (the owner, 2026-12-25): the applications' owners make the fix, not the operator's new deployment. Rating unchanged.
- 2026-12-27: re-pinned from block 26,438,999 to 26,700,000, the block of its family's list of 68, and its checks re-read there (#5863); activity is left empty, as the study counted it at the old block.
- 2026-12-29: #6359: the team is who runs this verifier, not LayerZero, who wrote its code; nobody's own source names it, so it is empty.
