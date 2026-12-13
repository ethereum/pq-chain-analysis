---
id: dvn-4184dd22-dvn-ecdsa-signers
format: 2
title: LayerZero DVN accepts ECDSA signer quorums that a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: Forged signer quorums verify fake messages; the DVN operator fixes it by deploying a post-quantum
  DVN.
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  name: DVN
  project: layerzero
  code: verified
  code_url: https://etherscan.io/address/0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Deploy a DVN that verifies post-quantum signatures or proofs and move OApp configs to it.
evidence_level: source
checks:
- id: c1
  source: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: verifySignatures recovers each signature with ECDSA.tryRecover.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c3
  source: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover uses the ecrecover precompile.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: c4
  source: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: setSigner is onlySelf and manages ECDSA signer addresses.
  for:
  - evidence-3
  - justification
  - what
- id: s-len
  source: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (_signatures.length != uint256(quorum) * 65) {
  line: 94
  says: Signature bundle must be exactly quorum 65-byte signatures.
  for:
  - what
- id: s-member
  source: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  line: 108
  says: Each recovered address must be in the signer set.
  for:
  - evidence-1
  - what
- id: s-fee
  source: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  file: contracts/uln/dvn/DVN.sol
  line: 227
  has: function withdrawFeeFromUlnV2(address _lib, address payable _to, uint256 _amount) external onlyRole(ADMIN_ROLE) {
  says: withdrawFeeFromUlnV2 moves funds out and is callable by the admin role.
  for:
  - notes
  - justification
- id: s-wfee
  source: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  file: contracts/Worker.sol
  line: 117
  has: function withdrawFee(address _lib, address _to, uint256 _amount) external onlyRole(ADMIN_ROLE) {
  says: withdrawFee moves funds out and is callable by the admin role.
  for:
  - notes
- id: s-wtok
  source: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  file: contracts/Worker.sol
  line: 127
  has: function withdrawToken(address _token, address _to, uint256 _amount) external onlyRole(ADMIN_ROLE) {
  says: withdrawToken moves any token or native ETH out and is callable by the admin role.
  for:
  - notes
- id: s-exec
  source: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  file: contracts/uln/dvn/DVN.sol
  line: 176
  has: function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {
  says: execute is callable only by the admin role, so the signer quorum alone cannot call it.
  for:
  - notes
- id: s-qca
  source: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  file: contracts/uln/dvn/DVN.sol
  line: 159
  has: _grantRole(ADMIN_ROLE, abi.decode(_param.callData, (address)));
  says: quorumChangeAdmin grants ADMIN_ROLE after a valid signer quorum, with no role check on the caller.
  for:
  - notes
- id: g-quorum
  call: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  fn: quorum()(uint64)
  is: 2
  says: The quorum is 2 signatures at the block.
  for:
  - notes
- id: g-signers
  call: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  fn: signerSize()(uint256)
  is: 3
  says: The signer set has 3 addresses at the block.
  for:
  - notes
- id: g-paused
  call: '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  fn: paused()(bool)
  is: false
  says: The worker is not paused at the block.
  for:
  - notes
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108'
  is: '0'
  says: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies
  for:
  - whose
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
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MultiSig.sol:104 recovers signers with ecrecover (ECDSA.sol:139) against signerSet (line 108); DVN.quorumChangeAdmin (DVN.sol:137-159) grants ADMIN_ROLE on a valid quorum; 2 of 3, unpaused."
  claims: "1c16862c32f8d2e14f6fe661059a33b41cade87b00f04a256b7ceaac33bc7730"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "d536a4d001d8adf27d67e8a727faae32da1604bdc1b2bf8f1b0aee5c27aecba3"
related: []
---

## What happens

This DVN accepts an action when a quorum of signatures recovers, via ECDSA, to addresses in its signer set. A quantum attacker who derives the signers' private keys from their public keys can produce a quorum the DVN accepts. Signers rotate only to other ECDSA keys.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108#code) recovers each 65-byte signature with ECDSA.tryRecover and requires it to be in the signer set.
- [tryRecover](https://etherscan.io/address/0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108#code) calls the ecrecover precompile (secp256k1).
- [setSigner](https://etherscan.io/address/0x4184dd22692c8b50d8d7ee0d7b6028e45dbf8108#code) is onlySelf and changes the set of ECDSA signer addresses.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures(hash, signatures) requires signatures.length == quorum * 65 (line 94). It wraps the hash as an Ethereum signed message (line 98). For each 65-byte slice it calls ECDSA.tryRecover (line 104), which calls ecrecover (ECDSA.sol line 139). Signers must appear in ascending order (line 107) and be members of signerSet (line 108). DVN.execute is onlyRole(ADMIN_ROLE) (line 176), so a quorum alone cannot call it; but quorumChangeAdmin (line 137) grants ADMIN_ROLE to any address on a valid quorum with no role check (line 159), so a forged quorum can make itself admin and then call execute. setSigner and setQuorum are onlySelf (DVN.sol line 104), so signer rotation stays within ECDSA addresses. The path is live at the block: quorum 2 of 3 signers, not paused (activity in the last 90 days was 0 transactions). With signer keys recovered by a quantum computer, an attacker can verify fabricated packets for OApps that require this DVN.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Contract is not upgradeable. Holdings were not read beyond the header's value; no balance is claimed.
- Exits (compiled functions that move funds, all admin role): withdrawFeeFromUlnV2 (DVN.sol line 227) and withdrawFee (Worker.sol line 117) pull fees from a library; withdrawToken (Worker.sol line 127) moves any token or native ETH held by the DVN. A forged quorum reaches them through quorumChangeAdmin. The DVN is not built to keep user deposits; the fix is a new DVN that OApps move to.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
