---
id: dvn-c61af570-dvn-ecdsa-signers
format: 2
title: LayerZero DVN accepts ECDSA signer quorums that a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: "Forged signatures help fake messages to 13 applications; their ten owners would each have to switch verifiers."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-24
block: 26700000
contract:
  address: '0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4'
  name: DVN
  project: layerzero
  code: verified
  code_url: https://etherscan.io/address/0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4#code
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
  source: '0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: Each signature is checked by ECDSA recovery.
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: c3
  source: '0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: Recovery uses the ecrecover precompile (secp256k1).
  for:
  - evidence-2
  - what
- id: c4
  source: '0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: setSigner is onlySelf and changes signer addresses.
  for:
  - action
  - evidence-3
  - justification
- id: s94
  source: '0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (_signatures.length != uint256(quorum) * 65) {
  line: 94
  says: Exactly quorum 65-byte signatures are required.
  for:
  - evidence-1
  - justification
  - what
- id: s108
  source: '0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  line: 108
  says: Each recovered address must be in the signer set.
  for:
  - evidence-2
  - justification
  - what
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4'
  is: '0'
  says: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies
  for:
  - whose
- id: "uses-1"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000099c9a1f29822cfb01512db5ab4981cd0487c2c40000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c61af5706b80ca941a0aab1c7b3d7a953e4dd8c4000000000000000000000000f34d1b07c64c4f4d492ae3ddd0aab0658a2975eb000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x099c9a1f requires this verifier for messages from endpoint 30102"
  for: [justification, action, notes]
- id: "owner-1"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x099c9a1f29822cfb01512db5ab4981cd0487c2c4"]
  is: "0x43997c583ed206770754aa63cc4ef0d326720862"
  at: 26700000
  says: "0x43997c58 can change the verifiers of 0x099c9a1f"
  for: [justification, action, notes]
- id: "uses-2"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000a6275720b3fb1efe3e6ef2b5bf2293148852307d0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000241c66a979125f230c239e79d103e0c2128c6618000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c61af5706b80ca941a0aab1c7b3d7a953e4dd8c4000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0xa6275720 requires this verifier for messages from endpoint 30102"
  for: [justification, action, notes]
- id: "owner-2"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xa6275720b3fb1efe3e6ef2b5bf2293148852307d"]
  is: "0x1a694a09494e214a3be3652e4b343b7b81a73ad7"
  at: 26700000
  says: "0x1a694a09 can change the verifiers of 0xa6275720"
  for: [justification, action, notes]
- id: "uses-3"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000ef607b002e2b17b17dbaa97b26cc21de222a05e8000000000000000000000000000000000000000000000000000000000000759a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c61af5706b80ca941a0aab1c7b3d7a953e4dd8c40000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0xef607b00 requires this verifier for messages from endpoint 30106"
  for: [justification, action, notes]
- id: "owner-3"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xef607b002e2b17b17dbaa97b26cc21de222a05e8"]
  is: "0xed422098669cbb60caaf26e01485bafdbaf9ebea"
  at: 26700000
  says: "0xed422098 can change the verifiers of 0xef607b00"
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
  claims: "780c67849d01331d0c8538acb0f5570dfa7ae689004bcbfc8e65f8137c57ee62"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are recovered with ECDSA, and new signers are ECDSA keys too. The settings read at block 26,700,000 show who must switch: their ten owners would each have to switch verifiers."
  claims: "780ec0f4a94f6557f05e31427d546e8a039c24f95dda2d09133e5139180231b6"
related: []
---

## What happens

This DVN accepts a signed batch only if a quorum of ECDSA signatures recovers to addresses in its signer set. A quantum attacker who derives the signer keys forges that quorum and has the DVN attest fabricated cross-chain messages.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4#code) requires exactly quorum × 65 signature bytes.
- [verifySignatures](https://etherscan.io/address/0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4#code) recovers each signer with ECDSA (ecrecover) and rejects signers outside the committee.
- [setSigner](https://etherscan.io/address/0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4#code) is onlySelf and swaps signer addresses, which are again checked by ECDSA.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures(_hash, _signatures) (MultiSig.sol lines 93-112) requires _signatures.length == quorum*65 (line 94), wraps the hash as an EIP-191 message (line 98), and for each 65-byte slice calls ECDSA.tryRecover (line 104 -> ecrecover at ECDSA.sol line 139). Recovered addresses must be strictly ascending (line 107) and in signerSet (line 108). DVN.execute uses this check before making calls such as ReceiveUln302.verify; once all required DVNs of an OApp verify a packet, it can be committed to EndpointV2 and executed by lzReceive. Signer rotation via setSigner (DVN.sol line 104, onlySelf) only installs other ECDSA addresses. A quantum attacker recovering quorum keys from posted signatures forges valid batches.

### Checks

- Header facts: this address alone, at block 26,700,000.
- Ruled out: Contract holds about $0; funds at risk sit in OApps that require this DVN.
- Ruled out: Not upgradeable (no proxy).
- Who can fix it (R1/R2, the owner, 2026-12-25): the applications' owners. At block 26,700,000 13 applications with ten owners name this verifier in their settings, read from every UlnConfigSet event and the settings then in force. The checks show 0x43997c58, 0x1a694a09, 0xed422098. A new verifier from the operator helps only once they switch to it, and none checks post-quantum signatures today.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: #5330: reason and action rewritten under R1/R2 (the owner, 2026-12-25): the applications' owners make the fix, not the operator's new deployment. Rating unchanged.
- 2026-12-27: re-pinned from block 26,438,999 to 26,700,000, the block of its family's list of 68, and its checks re-read there (#5863); activity is left empty, as the study counted it at the old block.
