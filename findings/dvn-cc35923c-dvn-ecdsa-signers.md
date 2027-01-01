---
id: dvn-cc35923c-dvn-ecdsa-signers
format: 2
title: LayerZero DVN accepts ECDSA signer quorums that a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: 'Forged signatures help fake messages to four applications; the owner can switch once a post-quantum one exists.'
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-24
block: 26700000
contract:
  address: '0xcc35923c43893cc31f2815e216afd7efb60f1fb0'
  name: DVN
  project: swiss-stake
  code: bytecode
  code_url: https://etherscan.io/address/0xcc35923c43893cc31f2815e216afd7efb60f1fb0#code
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
  source: '0xcc35923c43893cc31f2815e216afd7efb60f1fb0'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: Each signature slice is checked with ECDSA.tryRecover.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: c3
  source: '0xcc35923c43893cc31f2815e216afd7efb60f1fb0'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover uses the ecrecover precompile.
  for:
  - evidence-2
  - justification
  - what
- id: c4
  source: '0xcc35923c43893cc31f2815e216afd7efb60f1fb0'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: setSigner is onlySelf and takes an address (ECDSA key).
  for:
  - action
  - evidence-3
- id: q94
  source: '0xcc35923c43893cc31f2815e216afd7efb60f1fb0'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (_signatures.length != uint256(quorum) * 65) {
  line: 94
  says: Signatures must be exactly quorum 65-byte ECDSA signatures.
  for:
  - evidence-1
  - justification
  - what
- id: q108
  source: '0xcc35923c43893cc31f2815e216afd7efb60f1fb0'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  line: 108
  says: Each recovered address must be in the signer set.
  for:
  - evidence-2
  - what
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcc35923c43893cc31f2815e216afd7efb60f1fb0'
  is: '0'
  says: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies
  for:
  - whose
- id: "uses-1"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000033469c70fda0a73b5b06e9d857ba396f869767a60000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000cc35923c43893cc31f2815e216afd7efb60f1fb0000000000000000000000000db979d0a36af0525afa60fc265b1525505c55d79000000000000000000000000f4064220871e3b94ca6ab3b0cee8e29178bf47de0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x33469c70 requires this verifier for messages from endpoint 30102"
  for: [justification, action, notes]
- id: "owner-1"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x33469c70fda0a73b5b06e9d857ba396f869767a6"]
  is: "0x40907540d8a6c65c637785e8f8b742ae6b0b9968"
  at: 26700000
  says: "0x40907540 can change the verifiers of 0x33469c70"
  for: [justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000033469c70fda0a73b5b06e9d857ba396f869767a6000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x40907540d8a6c65c637785e8f8b742ae6b0b9968"
  is: "0x"
  at: 26700000
  says: "that account can set another verifier with one call"
  for: [justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000033469c70fda0a73b5b06e9d857ba396f869767a6000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xc4c52593"
  at: 26700000
  says: "the same call from another account is refused"
  for: [notes]
- id: declared-name
  source: '0xcc35923c43893cc31f2815e216afd7efb60f1fb0'
  file: contracts/uln/dvn/DVN.sol
  line: 22
  has: contract DVN is
  says: the source Etherscan matches to this bytecode declares DVN
  for:
  - name
  - notes
- id: operator
  ref: "https://github.com/curvefi/fast-bridge/blob/078591fe2784da13fff947969dc0b1145d2cb0c6/scripts/deploy.py#L82"
  says: "Curve's fast-bridge deploy script labels this verifier's address Swiss Stake (line 82)"
  for: [project]
- id: "swiss-stake"
  ref: "https://github.com/curvefi/docs/blob/80d8b21b9c097c86d214cbbe4b0f24d40dbfd410/docs/protocol/pool/guides/deploy-stableswap.md?plain=1#L187"
  says: "Curve's own documentation calls Swiss Stake the service provider developing Curve's technology"
  for: [notes]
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
  claims: "d3885697d3999cb73953571173b8fb50ff73c5cff94b0da21123c250599e2408"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are recovered with ECDSA, and new signers are ECDSA keys too. The settings read at block 26,700,000 show who must switch: the one owner can switch verifiers with one call."
  claims: "f5d7f12b01a058a3487744bec2ce8e1499f77f2006b42743589becb0464cfa2e"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM follows: four applications, one owner, one setting each (switch passes, other refused); it can only name a DVN and none checks post-quantum signatures"
  claims: "c4ce7f28f53ee9966f7651214029779c71dbe28ee751ef22e6a5e8e5b5a4d301"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Header-facts line now names 26,700,000; family hash, 68-copy list, as_of and 0 ETH hold there; all checks and header facts ok; MEDIUM follows (no PQ verifier to switch to yet, 2026-12-26 ruling)."
  claims: "45192e06f4124d1c4d4ec75d6b380626cb1e090ddbbcaee353a2b467a4466a4b"
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: project curve: curvefi/fast-bridge deploy.py line 82 labels 0xcc35923c \"Swiss Stake\", and Curve's docs line 187 call Swiss Stake the developer of Curve's technology; rest unchanged."
  claims: "df1dd3e70ea89de02c22dadd5ac452008121d1c89d4de932b18c454698639ce2"
- who: "skylenet:T-01a2d152-261f-70ac-8eac-9fc1f317e407, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim and check holds; the local read (Routescan) serves the Similar-Match twin and disagrees on code only: Etherscan's page shows a Source Code Verified Similar Match of 0x5d93bb67...D71929334, which settles code: bytecode. project swiss-stake is backed by the for: [project] ref to Curve's fast-bridge deploy script at 078591fe line 82, which labels this address Swiss Stake; Curve stays in the notes as an inference."
  claims: "9fab975cfd31bd392e37caf91e62f9e15d099e24e892cdb72cd525e48c2fe1b3"
related: []
---

## What happens

This DVN accepts a call only when a quorum of secp256k1 signatures recovers to addresses in its signer set. A quantum attacker who derives the signer keys can sign a quorum and have the DVN verify fabricated cross-chain messages.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xcc35923c43893cc31f2815e216afd7efb60f1fb0#code) requires exactly quorum × 65 signature bytes.
- [verifySignatures](https://etherscan.io/address/0xcc35923c43893cc31f2815e216afd7efb60f1fb0#code) recovers each signer with ECDSA (ecrecover) and checks it is in the committee.
- [setSigner](https://etherscan.io/address/0xcc35923c43893cc31f2815e216afd7efb60f1fb0#code) is callable only by the contract itself and swaps one ECDSA signer address for another.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (MultiSig.sol lines 93-112) requires _signatures.length == quorum*65 (line 94), wraps the hash as an Ethereum signed message (line 98), and for each 65-byte slice calls ECDSA.tryRecover (line 104), which uses ecrecover (ECDSA.sol line 139). Recovered signers must be strictly ascending (line 107) and in signerSet (line 108). Per kev's finding, DVN.execute uses this check before calling ReceiveUln302.verify, so a forged quorum lets fabricated packets be verified for OApps requiring this DVN. setSigner (DVN.sol line 104) is onlySelf and only rotates to other ECDSA addresses.

### Checks

- Header facts: this address alone, at block 26,700,000.
- Ruled out: The DVN itself holds about $0; funds at risk sit in the OApps that require it.
- Ruled out: Not upgradeable per study data.
- Who can fix it (R1/R2, the owner, 2026-12-25): the applications' owners. At block 26,700,000 four applications with one owner name this verifier in their settings, read from every UlnConfigSet event and the settings then in force. A new verifier from the operator helps only once they switch to it, and none checks post-quantum signatures today.
- Etherscan shows the source only as a Similar Match, so `code` is bytecode.
- Team: Swiss Stake, the operator that holds and rotates the signer keys; Curve's deploy script labels this address as Swiss Stake's. Curve's fast bridge uses this verifier and Curve's documentation calls Swiss Stake its developer, so Curve is a likely contact too; that is inferred, no check shows it. As an application, Curve can only switch verifiers.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: #5330: reason and action rewritten under R1/R2 (the owner, 2026-12-25): the applications' owners make the fix, not the operator's new deployment. MEDIUM to LOW: one owner can do it with one setting.
- 2026-12-26: LOW to MEDIUM: no post-quantum verifier exists yet to switch to (the owner on LayerZero, 2026-12-26, #209).
- 2026-12-27: re-pinned from block 26,438,999 to 26,700,000, the block of its family's list of 68, and its checks re-read there (#5863); activity is left empty, as the study counted it at the old block.
- 2026-12-29: #6359: the team is who runs this verifier, not LayerZero, who wrote its code. Two sources: Curve's repository names Swiss Stake for this address, and Curve's documentation says Swiss Stake develops its technology.
- 2027-01-01: team curve to swiss-stake, the operator that holds the keys, by the census's ruling on #7270; Curve stays in the notes.
