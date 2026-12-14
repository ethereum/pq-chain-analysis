---
id: dvn-53af943a-dvn-ecdsa-signers
format: 2
title: LayerZero DVN accepts ECDSA signer quorums that a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: Forged signer quorum verifies fake messages for OApps requiring this DVN; operator must deploy a
  post-quantum DVN.
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x53af943a880b93eb53c8e39def519ae4dcaab0ef'
  name: DVN
  project: layerzero
  code: verified
  code_url: https://etherscan.io/address/0x53af943a880b93eb53c8e39def519ae4dcaab0ef#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: funds-loss
action: Deploy a DVN that verifies post-quantum signatures or proofs and have OApp configs point at it.
evidence_level: source
checks:
- id: c1
  source: '0x53af943a880b93eb53c8e39def519ae4dcaab0ef'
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
  source: '0x53af943a880b93eb53c8e39def519ae4dcaab0ef'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover uses ecrecover (secp256k1).
  for:
  - evidence-2
  - justification
  - what
- id: c4
  source: '0x53af943a880b93eb53c8e39def519ae4dcaab0ef'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: setSigner is onlySelf, rotating signer addresses.
  for:
  - evidence-3
- id: vs-len
  source: '0x53af943a880b93eb53c8e39def519ae4dcaab0ef'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (_signatures.length != uint256(quorum) * 65) {
  line: 94
  says: Signatures must be exactly quorum 65-byte slices.
  for:
  - evidence-1
  - what
- id: c8
  source: '0x53af943a880b93eb53c8e39def519ae4dcaab0ef'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  line: 108
  says: Recovered address must be in the signer set.
  for:
  - evidence-2
  - what
- id: exit-withdraw-token
  source: '0x53af943a880b93eb53c8e39def519ae4dcaab0ef'
  file: contracts/Worker.sol
  line: 127
  has: function withdrawToken(address _token, address _to, uint256 _amount) external onlyRole(ADMIN_ROLE) {
  says: An ADMIN_ROLE holder can withdraw tokens or ETH held by the DVN.
  for:
  - justification
  - notes
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x53af943a880b93eb53c8e39def519ae4dcaab0ef'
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
  note: "tools/verify_card.py, another model, from --prepare: verifySignatures (MultiSig.sol:94-108) needs quorum*65 bytes, ecrecover via tryRecover, signer-set membership; quorumChangeAdmin (DVN.sol:137) and execute rely on it; no other path or pause guard."
  claims: "f11db819e4f417332310bd93383d999e653cb7f44a6e58f99a3b51e2cd86288e"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "e15c03333bfd054e8f3bfd095893ce0c07e6f47b547775b112ceb812f1fbdac5"
related: []
---

## What happens

This DVN verifies LayerZero messages and accepts a call only when a quorum of signatures recovers, via ECDSA, to addresses in its signer set. A quantum attacker who derives the signer keys can sign a quorum and verify fabricated packets for OApps that require this DVN.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x53af943a880b93eb53c8e39def519ae4dcaab0ef#code) requires exactly quorum × 65 bytes of signatures.
- [verifySignatures](https://etherscan.io/address/0x53af943a880b93eb53c8e39def519ae4dcaab0ef#code) recovers each signer with ECDSA and accepts it if it is in the committee.
- [setSigner](https://etherscan.io/address/0x53af943a880b93eb53c8e39def519ae4dcaab0ef#code) is self-called and rotates signers to other ECDSA addresses.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (MultiSig.sol lines 93-112) requires _signatures.length == quorum*65, wraps the hash with the Ethereum signed-message prefix, then for each 65-byte slice calls ECDSA.tryRecover (line 104, ecrecover at ECDSA.sol line 139), requires ascending signer order (line 107) and membership in signerSet (line 108). Per kev's finding, DVN.execute checks this before calling ReceiveUln302.verify, and quorumChangeAdmin grants ADMIN_ROLE on quorum signatures alone; once all required DVNs of an OApp verify a packet it can be committed and executed by lzReceive. setSigner (DVN.sol line 104) is onlySelf and only rotates to other ECDSA addresses. Fund exits: Worker.withdrawToken (Worker.sol line 127) and withdrawFee are callable by ADMIN_ROLE, which the quorum can grant, and move only the DVN's own fees or tokens, not OApp funds. The fix is a new DVN that OApp configs point at.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Holdings: it holds 0 ETH at the block (read); the explorer lists no tokens now; other tokens were not read. The funds a forged quorum puts at risk sit in the OApps that require this DVN.
- Ruled out: Not upgradeable.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
