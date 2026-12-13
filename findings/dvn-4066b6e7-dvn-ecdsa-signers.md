---
id: dvn-4066b6e7-dvn-ecdsa-signers
format: 2
title: LayerZero DVN accepts ECDSA signer quorums that a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: Forged signer quorum lets fake messages verify; fix is a post-quantum DVN deployed by the operator,
  no protocol change.
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4066b6e7bfd761b579902e7e8d03f4feb9b9536e'
  name: DVN
  project: layerzero
  code: verified
  code_url: https://etherscan.io/address/0x4066b6e7bfd761b579902e7e8d03f4feb9b9536e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: funds-loss
action: Deploy a DVN that verifies post-quantum signatures or proofs and have OApps point their configs at it.
evidence_level: source
checks:
- id: c1
  source: '0x4066b6e7bfd761b579902e7e8d03f4feb9b9536e'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: each signature slice is checked with ECDSA.tryRecover
  for:
  - action
  - evidence-2
  - justification
  - what
- id: c3
  source: '0x4066b6e7bfd761b579902e7e8d03f4feb9b9536e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile (secp256k1)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: c4
  source: '0x4066b6e7bfd761b579902e7e8d03f4feb9b9536e'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: signers are changed only through self-call setSigner by address
  for:
  - evidence-3
- id: vs-len
  source: '0x4066b6e7bfd761b579902e7e8d03f4feb9b9536e'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (_signatures.length != uint256(quorum) * 65) {
  line: 94
  says: signatures must be exactly quorum 65-byte slices
  for:
  - evidence-1
  - what
- id: c-signer
  source: '0x4066b6e7bfd761b579902e7e8d03f4feb9b9536e'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  line: 108
  says: recovered signer must be in the committee
  for:
  - evidence-2
  - what
- id: x-withdraw
  source: '0x4066b6e7bfd761b579902e7e8d03f4feb9b9536e'
  file: contracts/Worker.sol
  line: 127
  has: function withdrawToken(address _token, address _to, uint256 _amount) external onlyRole(ADMIN_ROLE) {
  says: an ADMIN_ROLE holder can send out any token or ETH the DVN holds
  for:
  - notes
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4066b6e7bfd761b579902e7e8d03f4feb9b9536e'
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
  note: "tools/verify_card.py, another model, from --prepare: MultiSig.sol:94-108 requires quorum*65 bytes of ecrecover signatures from committee members; DVN.sol:104 setSigner is onlySelf and rotates ECDSA addresses; no other path or duplicate found."
  claims: "fab0ccb7fbc799ab442aa2723c41e5edaa68d9170ae097875c3156d289537d83"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "218f040aa5afe70676f3af9efef19eaed3751d8a49bd1c7014791004bd880c35"
related: []
---

## What happens

This DVN accepts a call only if a quorum of 65-byte ECDSA signatures recovers to addresses in its signer set. A quantum attacker who recovers enough signer keys can forge that quorum and have the DVN verify fabricated cross-chain messages for OApps that require it.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x4066b6e7bfd761b579902e7e8d03f4feb9b9536e#code) requires exactly quorum × 65 bytes of signatures.
- [verifySignatures](https://etherscan.io/address/0x4066b6e7bfd761b579902e7e8d03f4feb9b9536e#code) recovers each signer with ECDSA and rejects any not in the committee.
- [setSigner](https://etherscan.io/address/0x4066b6e7bfd761b579902e7e8d03f4feb9b9536e#code) swaps signers by address, so a rotation still uses ECDSA keys.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (MultiSig.sol lines 93-112) requires _signatures.length == quorum * 65 (line 94), prefixes the hash as an Ethereum signed message (line 98), then for each 65-byte slice calls ECDSA.tryRecover (line 104, ecrecover at ECDSA.sol line 139), demands ascending signer order (line 107) and committee membership via isSigner (line 108). DVN.execute uses this check before making the target call, in practice ReceiveUln302.verify; once all of an OApp's required DVNs verify, the payload can be committed to EndpointV2 and executed by lzReceive, releasing or minting funds. setSigner (DVN.sol line 104) is onlySelf and only rotates to other ECDSA addresses. At the block this DVN holds no priced asset (value.usd 0; the scaffold read ETH and priced tokens only, and one unpriced token was 1 HEX, dust); funds at risk sit in the OApps that require it. Its own tokens and ETH can be swept by an ADMIN_ROLE holder through withdrawToken (Worker.sol line 127); that is the operator's fee balance, not user deposits. The fix is a new post-quantum DVN that OApps point to.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The DVN holds no material balance of its own at the block (ETH 0, 1 HEX read); no exit of user deposits exists in it.
- Ruled out: Not upgradeable; no proxy admin read.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
