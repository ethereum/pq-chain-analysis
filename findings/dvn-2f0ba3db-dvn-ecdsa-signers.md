---
id: dvn-2f0ba3db-dvn-ecdsa-signers
format: 2
title: LayerZero DVN accepts ECDSA signer quorums that a quantum attacker could forge
status: confirmed
severity: LOW
justification: "No LayerZero application had chosen this verifier at block 26,700,000, so a forged approval reaches no funds."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x2f0ba3dbb93cf087e32c15aab46726fdb4fb24cf'
  name: DVN
  project: layerzero
  code: bytecode
  code_url: https://etherscan.io/address/0x2f0ba3dbb93cf087e32c15aab46726fdb4fb24cf#code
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
  source: '0x2f0ba3dbb93cf087e32c15aab46726fdb4fb24cf'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: each signature is recovered with ECDSA.tryRecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c3
  source: '0x2f0ba3dbb93cf087e32c15aab46726fdb4fb24cf'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - action
  - evidence-2
  - justification
  - what
- id: c4
  source: '0x2f0ba3dbb93cf087e32c15aab46726fdb4fb24cf'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: setSigner is callable only by the contract itself
  for:
  - evidence-3
  - justification
- id: n1
  source: '0x2f0ba3dbb93cf087e32c15aab46726fdb4fb24cf'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (_signatures.length != uint256(quorum) * 65) {
  line: 94
  says: exactly quorum 65-byte signatures are required
  for:
  - what
- id: n2
  source: '0x2f0ba3dbb93cf087e32c15aab46726fdb4fb24cf'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  line: 108
  says: each recovered signer must be in the committee
  for:
  - evidence-1
  - what
- id: x1
  source: '0x2f0ba3dbb93cf087e32c15aab46726fdb4fb24cf'
  file: contracts/Worker.sol
  line: 127
  has: function withdrawToken(address _token, address _to, uint256 _amount) external onlyRole(ADMIN_ROLE) {
  says: an ADMIN_ROLE holder can withdraw any token or native balance the DVN holds
  for:
  - justification
  - notes
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2f0ba3dbb93cf087e32c15aab46726fdb4fb24cf'
  is: '0'
  says: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies
  for:
  - whose
- id: declared-name
  source: '0x2f0ba3dbb93cf087e32c15aab46726fdb4fb24cf'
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
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignatures (MultiSig.sol:93-112) needs quorum*65 bytes, ecrecover via tryRecover, ordered committee signers; execute (DVN.sol:176) and quorumChangeAdmin (137) gate on it."
  claims: "9b93d8865c0dfc93dffe17d3a5d53ebf18ad748ec0af72bebfab4c8f761e5ca4"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "234abda4c06734da76ce11dba6f1afecb27a34223c59ee76c0bb440ff622a8a9"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are recovered with ECDSA, and new signers are ECDSA keys too. No application's settings name it."
  claims: "8b647ec40d2a56dcfb3ccf8b0419a431f09e831bb141e6f04c8359c435ea66fd"
related: []
---

## What happens

This DVN accepts a call only with a quorum of ECDSA signatures from its signer set, recovered with ecrecover. A quantum attacker who recovers enough signer keys can forge that quorum and have the DVN verify fabricated cross-chain messages.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x2f0ba3dbb93cf087e32c15aab46726fdb4fb24cf#code) recovers each 65-byte signature with ECDSA and requires the signer to be in the committee.
- [tryRecover](https://etherscan.io/address/0x2f0ba3dbb93cf087e32c15aab46726fdb4fb24cf#code) relies on the ecrecover precompile (secp256k1).
- [setSigner](https://etherscan.io/address/0x2f0ba3dbb93cf087e32c15aab46726fdb4fb24cf#code) is onlySelf, so it changes members of the ECDSA signer set.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (lines 93-112) requires _signatures.length == quorum*65 (line 94), hashes with the EIP-191 prefix (line 98), and for each slice calls ECDSA.tryRecover (line 104), which uses ecrecover (ECDSA.sol line 139). Recovered signers must be ascending (line 107) and in signerSet (line 108). The DVN's execute path relies on this check before forwarding calls such as ReceiveUln302.verify; once all required DVNs of an OApp verify a packet, it can be committed to EndpointV2 and executed via lzReceive. setSigner (DVN.sol line 104) is onlySelf and changes membership of the ECDSA signer set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- The DVN holds 0 ETH at the block (eth_getBalance); other tokens were not read, and the explorer lists none now. It is a verifier, not a vault: funds sit in the OApps that require it. Exits: Worker.withdrawToken (line 127) and withdrawFee (line 117) are ADMIN_ROLE-only and move whatever the DVN holds (collected fees, not user deposits); withdrawFeeFromUlnV2 (DVN.sol line 227) is ADMIN_ROLE-only and pulls fees from a message lib.
- Ruled out: Not upgradeable.
- Who relies on it: no application. No LayerZero application's settings name it at block 26,700,000, read from every UlnConfigSet event, and no default setting does.
- Etherscan shows the source only as a Similar Match, so `code` is bytecode.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: #5330: reason and action rewritten under R1/R2 (the owner, 2026-12-25): the applications' owners make the fix, not the operator's new deployment. MEDIUM to LOW: no application relies on it.
- 2026-12-27: re-pinned from block 26,438,999 to 26,700,000, the block of its family's list of 68, and its checks re-read there (#5863); activity is left empty, as the study counted it at the old block.
