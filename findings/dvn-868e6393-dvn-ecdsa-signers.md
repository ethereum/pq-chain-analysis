---
id: dvn-868e6393-dvn-ecdsa-signers
format: 2
title: LayerZero DVN accepts ECDSA signer quorums that a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: "Forged signatures help fake messages to two applications; their two owners would each have to switch verifiers."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6'
  name: DVN
  project:
  code: bytecode
  code_url: https://etherscan.io/address/0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6#code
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
  source: '0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: Each signature slice is recovered with ECDSA.tryRecover.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c3
  source: '0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: Recovery uses the secp256k1 ecrecover precompile.
  for:
  - evidence-2
  - justification
  - what
- id: c4
  source: '0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: Signer changes are onlySelf and set addresses.
  for:
  - action
  - evidence-3
  - justification
- id: vs-len
  source: '0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (_signatures.length != uint256(quorum) * 65) {
  line: 94
  says: Exactly quorum 65-byte signatures are required.
  for:
  - what
- id: sig-member
  source: '0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  line: 108
  says: Each recovered signer must be in the committee.
  for:
  - evidence-1
  - what
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6'
  is: '0'
  says: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies
  for:
  - whose
- id: "uses-1"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000d08b421a33f9b09a59e2ebf72afef2365ce5b08300000000000000000000000000000000000000000000000000000000000075e5"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000868e6393aea25e8c7e58bc5d4c90a5237c573ff60000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0xd08b421a requires this verifier for messages from endpoint 30181"
  for: [justification, action, notes]
- id: "owner-1"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xd08b421a33f9b09a59e2ebf72afef2365ce5b083"]
  is: "0x399be908ded5d4f7fc56a4bf47864b886d710390"
  at: 26700000
  says: "0x399be908 can change the verifiers of 0xd08b421a"
  for: [justification, action, notes]
- id: "uses-2"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000009fbc03780c1aac814e6bad2c35af4f55fcb31d6900000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000868e6393aea25e8c7e58bc5d4c90a5237c573ff6000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x9fbc0378 requires this verifier for messages from endpoint 30184"
  for: [justification, action, notes]
- id: "owner-2"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x9fbc03780c1aac814e6bad2c35af4f55fcb31d69"]
  is: "0x33dbd61eee31551073d9f81ced96eb924d6f10f7"
  at: 26700000
  says: "0x33dbd61e can change the verifiers of 0x9fbc0378"
  for: [justification, action, notes]
- id: declared-name
  source: '0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6'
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
  claims: "87ff02c065fc6d0a50742142414842fc67df2ee0173776a72081a9ed127e1824"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are recovered with ECDSA, and new signers are ECDSA keys too. The settings read at block 26,700,000 show who must switch: their two owners would each have to switch verifiers."
  claims: "587e4315c9c9c90c13225f4ac344fd61ba4a976b4362cb874a015e51f4e54617"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts hold at 26,700,000; both applications' configs name this DVN and their delegates are read (uses/owner checks ok); two owners, so MEDIUM follows; Header facts line now names 26,700,000"
  claims: "77e13070fbf23af0c456af6b6eef13ded9834cda83183d9f13e975be0c4e91ce"
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team emptied: only the project line and one History line differ from main, no check names a team, and every check re-ran ok at block 26,700,000."
  claims: "6240d2b6422f0f7fbaf2d1cbaf504901263412c4424a928483431de872cdd850"
related: []
---

## What happens

This DVN accepts a call only with a quorum of ECDSA signatures from its signer set. A quantum attacker who recovers a quorum of signer keys can sign fabricated packet verifications that OApps relying on this DVN would accept.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6#code) recovers each 65-byte signature with ECDSA and requires the signer to be in the committee.
- [tryRecover](https://etherscan.io/address/0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6#code) relies on the ecrecover precompile (secp256k1).
- [setSigner](https://etherscan.io/address/0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6#code) is onlySelf and adds signer addresses, so rotation stays within ECDSA keys.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (lines 93-112) requires _signatures.length == quorum*65 (line 94), applies the EIP-191 prefix (line 98), then for each 65-byte slice calls ECDSA.tryRecover (line 104), which uses ecrecover (ECDSA.sol line 139). Signers must be ascending (line 107) and in signerSet (line 108). Per kev's finding, DVN.execute checks these signatures before calling targets such as ReceiveUln302.verify; once all of an OApp's required DVNs verify, the payload can be committed to EndpointV2 and executed by lzReceive. setSigner (DVN.sol line 104) is onlySelf and only rotates to other address (ECDSA) signers.

### Checks

- Header facts: this address alone, at block 26,700,000.
- Ruled out: Contract is not upgradeable.
- Ruled out: DVN itself holds about $0; funds at risk sit in the OApps that use it.
- Who can fix it (R1/R2, the owner, 2026-12-25): the applications' owners. At block 26,700,000 two applications with two owners name this verifier in their settings, read from every UlnConfigSet event and the settings then in force. A new verifier from the operator helps only once they switch to it, and none checks post-quantum signatures today.
- Etherscan shows the source only as a Similar Match, so `code` is bytecode.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: #5330: reason and action rewritten under R1/R2 (the owner, 2026-12-25): the applications' owners make the fix, not the operator's new deployment. Rating unchanged.
- 2026-12-27: re-pinned from block 26,438,999 to 26,700,000, the block of its family's list of 68, and its checks re-read there (#5863); activity is left empty, as the study counted it at the old block.
- 2026-12-29: #6359: the team is who runs this verifier, not LayerZero, who wrote its code; nobody's own source names it, so it is empty.
