---
id: dvn-db979d0a-dvn-ecdsa-signers
format: 2
title: LayerZero DVN accepts ECDSA signer quorums that a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: "Forged signatures help fake messages to nine applications; their six owners would each have to switch verifiers."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-24
block: 26700000
contract:
  address: '0xdb979d0a36af0525afa60fc265b1525505c55d79'
  name: DVN
  project: layerzero
  code: verified
  code_url: https://etherscan.io/address/0xdb979d0a36af0525afa60fc265b1525505c55d79#code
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
  source: '0xdb979d0a36af0525afa60fc265b1525505c55d79'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: Each signature slice is recovered with ECDSA.tryRecover.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c2
  source: '0xdb979d0a36af0525afa60fc265b1525505c55d79'
  file: contracts/uln/dvn/MultiSig.sol
  line: 106
  has: if (error != ECDSA.RecoverError.NoError) return (false, Errors.SignatureError);
  says: A failed recovery rejects the signature set.
  for:
  - what
- id: c3
  source: '0xdb979d0a36af0525afa60fc265b1525505c55d79'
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
  source: '0xdb979d0a36af0525afa60fc265b1525505c55d79'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: setSigner is onlySelf and takes a signer address.
  for:
  - evidence-3
- id: new-verify
  source: '0xdb979d0a36af0525afa60fc265b1525505c55d79'
  file: contracts/uln/dvn/MultiSig.sol
  has: function verifySignatures(bytes32 _hash, bytes calldata _signatures) public view returns (bool, Errors) {
  line: 93
  says: Signature quorum check function.
  for:
  - what
- id: new-insigner
  source: '0xdb979d0a36af0525afa60fc265b1525505c55d79'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  line: 108
  says: Recovered address must be in the signer set.
  for:
  - evidence-1
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdb979d0a36af0525afa60fc265b1525505c55d79'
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
- id: "uses-2"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000069d72992bfff03f0ebe66108ec281f96d8777777000000000000000000000000000000000000000000000000000000000000759a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000db979d0a36af0525afa60fc265b1525505c55d790000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x69d72992 requires this verifier for messages from endpoint 30106"
  for: [justification, action, notes]
- id: "owner-2"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x69d72992bfff03f0ebe66108ec281f96d8777777"]
  is: "0xddd0050d1e084dfc72d5d06447cc10bcd3fef60f"
  at: 26700000
  says: "0xddd0050d can change the verifiers of 0x69d72992"
  for: [justification, action, notes]
- id: "uses-3"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000090b82a0cb1c82ae3d389b5d3170dc53c8cb6a47f0000000000000000000000000000000000000000000000000000000000007668"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000db979d0a36af0525afa60fc265b1525505c55d79000000000000000000000000f4064220871e3b94ca6ab3b0cee8e29178bf47de0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x90b82a0c requires this verifier for messages from endpoint 30312"
  for: [justification, action, notes]
- id: "owner-3"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x90b82a0cb1c82ae3d389b5d3170dc53c8cb6a47f"]
  is: "0xf58f19be7c3ab385500862dc2391f42b6596f978"
  at: 26700000
  says: "0xf58f19be can change the verifiers of 0x90b82a0c"
  for: [justification, action, notes]
- id: operator
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/1a9015b0da76b05153de3f2ed2fc3d8b332a601d/lz-verifier-operators/README.md#L51"
  says: "LayerZero's own list of verifiers names LayerZero Labs as this one's operator (a dated copy)"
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
  claims: "a269afbc781308dd788ca81e20762449e47ad2aac617eb05e94029e3d77cc461"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are recovered with ECDSA, and new signers are ECDSA keys too. The settings read at block 26,700,000 show who must switch: their six owners would each have to switch verifiers."
  claims: "40ba881877ae4a6a05f1d9c2038604f2917d94a5381652fbf45ff74733c7f72a"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Header facts line now names 26,700,000; all checks ok at the block, owner counts (5, 4, 6) stay 'several' so MEDIUM holds; the old block appears only in the re-pin History line."
  claims: "602230c2d6ffc1dbf6b5550d2d325fa81d62b248d5d36a46f8440f99cc46d2b3"
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only the team, its check and History differ from main: the dated copy of LayerZero's operator list (README.md:51, pinned) names LayerZero Labs for 0xdb97..5d79; every check passes at the block"
  claims: "b7a9a04fefacbdacb07118f8c11b25a441debb2144b65c0e44b8112eed6a71f5"
related: []
---

## What happens

This DVN acts on a call only when a quorum of signatures recovers, through ECDSA, to addresses in its signer set. A quantum attacker who recovers enough signer keys can sign a call this DVN accepts and verify fake cross-chain messages for OApps that require it.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xdb979d0a36af0525afa60fc265b1525505c55d79#code) recovers each 65-byte signature with ECDSA.tryRecover and checks the signer set.
- [tryRecover](https://etherscan.io/address/0xdb979d0a36af0525afa60fc265b1525505c55d79#code) calls the ecrecover precompile on secp256k1 signatures.
- [setSigner](https://etherscan.io/address/0xdb979d0a36af0525afa60fc265b1525505c55d79#code) is callable by the contract itself and adds signer addresses, which are ECDSA keys.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (MultiSig.sol lines 93-112) requires signatures.length == quorum*65, prefixes the hash with the Ethereum signed-message header (line 98), then for each 65-byte slice calls ECDSA.tryRecover (line 104, ecrecover at ECDSA.sol line 139), rejects errors (106), requires ascending signers (107) and membership in signerSet (108). Per kev, DVN.execute calls this before making the target call, in practice ReceiveUln302.verify, and quorumChangeAdmin grants ADMIN_ROLE on quorum signatures alone. setSigner (DVN.sol line 104) is onlySelf and only rotates to other ECDSA addresses. Funds sit in the OApps that require this DVN, not in the DVN.

### Checks

- Header facts: this address alone, at block 26,700,000.
- Ruled out: The DVN itself holds no funds.
- Ruled out: Not upgradeable; no proxy.
- Who can fix it (R1/R2, the owner, 2026-12-25): the applications' owners. At block 26,700,000 nine applications with six owners name this verifier in their settings, read from every UlnConfigSet event and the settings then in force. The checks show 0x40907540, 0xddd0050d, 0xf58f19be. A new verifier from the operator helps only once they switch to it, and none checks post-quantum signatures today.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: #5330: reason and action rewritten under R1/R2 (the owner, 2026-12-25): the applications' owners make the fix, not the operator's new deployment. Rating unchanged.
- 2026-12-27: re-pinned from block 26,438,999 to 26,700,000, the block of its family's list of 68, and its checks re-read there (#5863); activity is left empty, as the study counted it at the old block.
- 2026-12-29: #6359: the team is still LayerZero, now by a source that says it runs this verifier.
