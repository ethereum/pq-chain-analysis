---
id: dvn-02041731-dvn-ecdsa-signers
format: 2
title: LayerZero DVN accepts ECDSA signer quorums a quantum attacker could forge
status: confirmed
severity: LOW
justification: "No LayerZero application had chosen this verifier at block 26,700,000, so a forged approval reaches no funds."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x02041731cb8cbae90838bb8632c359fc0c2b0775'
  name: DVN
  project: layerzero
  code: bytecode
  code_url: https://etherscan.io/address/0x02041731cb8cbae90838bb8632c359fc0c2b0775#code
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
action: "Keep this verifier unused; an application should choose one that checks post-quantum signatures."
evidence_level: source
checks:
- id: c1
  source: '0x02041731cb8cbae90838bb8632c359fc0c2b0775'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: Each signature slice is recovered with ECDSA.tryRecover.
  for:
  - evidence-1
  - justification
  - what
- id: c3
  source: '0x02041731cb8cbae90838bb8632c359fc0c2b0775'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: Recovery uses the ecrecover precompile (secp256k1).
  for:
  - justification
  - what
- id: c4
  source: '0x02041731cb8cbae90838bb8632c359fc0c2b0775'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: setSigner is onlySelf and takes an address-based signer.
  for:
  - action
  - evidence-3
  - justification
- id: len
  source: '0x02041731cb8cbae90838bb8632c359fc0c2b0775'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (_signatures.length != uint256(quorum) * 65) {
  line: 94
  says: Signatures must be exactly quorum 65-byte ECDSA signatures.
  for:
  - evidence-1
  - what
- id: member
  source: '0x02041731cb8cbae90838bb8632c359fc0c2b0775'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  line: 108
  says: A recovered address passes if it is in the signer set.
  for:
  - evidence-2
  - what
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x02041731cb8cbae90838bb8632c359fc0c2b0775'
  is: '0'
  says: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies
  for:
  - whose
- id: declared-name
  source: '0x02041731cb8cbae90838bb8632c359fc0c2b0775'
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
  claims: "3b24d71b81c53f91353c6a81dcb82e9f52903fade771145b880d3c689deda3a2"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are recovered with ECDSA, and new signers are ECDSA keys too. No application's settings name it."
  claims: "512cf827516153ba8b8dc5a9a73f56c4bbcde8f9d5ce01ea239ca6de79f31df8"
related: []
---

## What happens

This DVN verifies LayerZero cross-chain messages and accepts a call only with a quorum of ECDSA signatures from its signer set. A quantum attacker who derives the signers' private keys from their public keys can forge that quorum and verify fabricated messages.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x02041731cb8cbae90838bb8632c359fc0c2b0775#code) requires exactly quorum × 65 bytes of signatures and recovers each signer with ECDSA.
- [verifySignatures](https://etherscan.io/address/0x02041731cb8cbae90838bb8632c359fc0c2b0775#code) accepts a recovered address if it is in the signer set.
- [setSigner](https://etherscan.io/address/0x02041731cb8cbae90838bb8632c359fc0c2b0775#code) can only be called by the contract itself and only swaps one address-based signer for another.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures(hash, signatures) (MultiSig.sol lines 93-112) first requires signatures.length == quorum*65 (line 94). It then builds the EIP-191 digest (line 98). For each 65-byte slice it calls ECDSA.tryRecover (line 104), which uses ecrecover (ECDSA.sol line 139). It requires ascending signer order (line 107) and membership in signerSet (line 108). DVN.execute relies on this check before calling targets such as ReceiveUln302.verify. Once all of an OApp's required DVNs have verified a packet, it can be committed and delivered via lzReceive, releasing or minting funds. setSigner is onlySelf (DVN.sol line 104), so signers can only be rotated to other ECDSA addresses.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not upgradeable: no proxy.
- Ruled out: The DVN itself holds no funds; the funds at risk sit in the OApps that require it.
- Who relies on it: no application. No LayerZero application's settings name it at block 26,700,000, read from every UlnConfigSet event, and no default setting does.
- Etherscan shows the source only as a Similar Match, so `code` is bytecode.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: #5330: reason and action rewritten under R1/R2 (the owner, 2026-12-25): the applications' owners make the fix, not the operator's new deployment. MEDIUM to LOW: no application relies on it.
- 2026-12-27: re-pinned from block 26,438,999 to 26,700,000, the block of its family's list of 68, and its checks re-read there (#5863); activity is left empty, as the study counted it at the old block.
