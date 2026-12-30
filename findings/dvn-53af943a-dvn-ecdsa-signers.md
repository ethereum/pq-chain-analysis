---
id: dvn-53af943a-dvn-ecdsa-signers
format: 2
title: LayerZero DVN accepts ECDSA signer quorums that a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: "Forged signatures help fake messages to seven applications; their four owners would each have to switch verifiers."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x53af943a880b93eb53c8e39def519ae4dcaab0ef'
  name: DVN
  project:
  code: bytecode
  code_url: https://etherscan.io/address/0x53af943a880b93eb53c8e39def519ae4dcaab0ef#code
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
- id: "uses-1"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000006f855c82b38b2b79f8c69708fde6dfaf9e36328100000000000000000000000000000000000000000000000000000000000076aa"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000053af943a880b93eb53c8e39def519ae4dcaab0ef000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x6f855c82 requires this verifier for messages from endpoint 30378"
  for: [justification, action, notes]
- id: "owner-1"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x6f855c82b38b2b79f8c69708fde6dfaf9e363281"]
  is: "0x8f50bfd417ff9e2b24d1e0c353e71aef200a11d8"
  at: 26700000
  says: "0x8f50bfd4 can change the verifiers of 0x6f855c82"
  for: [justification, action, notes]
- id: "uses-2"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000f6a4c0cfd578ca944bc030b9c9645674df6da40600000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000053af943a880b93eb53c8e39def519ae4dcaab0ef000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0xf6a4c0cf requires this verifier for messages from endpoint 30168"
  for: [justification, action, notes]
- id: "owner-2"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xf6a4c0cfd578ca944bc030b9c9645674df6da406"]
  is: "0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9"
  at: 26700000
  says: "0xd5bc4bc0 can change the verifiers of 0xf6a4c0cf"
  for: [justification, action, notes]
- id: "uses-3"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000000966383c8dab25dd65bda6f1018124e946494802000000000000000000000000000000000000000000000000000000000000769a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000200000000000000000000000053af943a880b93eb53c8e39def519ae4dcaab0ef000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x0966383c requires this verifier for messages from endpoint 30362"
  for: [justification, action, notes]
- id: "owner-3"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x0966383c8dab25dd65bda6f1018124e946494802"]
  is: "0x516f423da342b48819b2e34566b77c5e8a68c9be"
  at: 26700000
  says: "0x516f423d can change the verifiers of 0x0966383c"
  for: [justification, action, notes]
- id: declared-name
  source: '0x53af943a880b93eb53c8e39def519ae4dcaab0ef'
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
  note: "tools/verify_card.py, another model, from --prepare: verifySignatures (MultiSig.sol:94-108) needs quorum*65 bytes, ecrecover via tryRecover, signer-set membership; quorumChangeAdmin (DVN.sol:137) and execute rely on it; no other path or pause guard."
  claims: "f11db819e4f417332310bd93383d999e653cb7f44a6e58f99a3b51e2cd86288e"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "e15c03333bfd054e8f3bfd095893ce0c07e6f47b547775b112ceb812f1fbdac5"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are recovered with ECDSA, and new signers are ECDSA keys too. The settings read at block 26,700,000 show who must switch: their four owners would each have to switch verifiers."
  claims: "1818d737dca3a8c5db9e97e96ea2b70cb5d57e16f9257c2906fdb7bfff899e2b"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Header-facts line now names 26,700,000; all 14 checks ok; MEDIUM follows: seven applications and four owners are 'several' (no more than ten); text names no old-block count"
  claims: "f27c92123770040146c1ed44817dc41d90e11ecc58edb8bb55ca5e76bb12d365"
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team emptied: only the project line and one History line differ from main, no check names a team, and every check re-ran ok at block 26,700,000."
  claims: "7fca9a3d0baddb12075ed764976cee7ca1ec3769080641d40fe3a3bcddce1cc7"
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

- Header facts: this address alone, at block 26,700,000.
- Holdings: it holds 0 ETH at the block (read); the explorer lists no tokens now; other tokens were not read. The funds a forged quorum puts at risk sit in the OApps that require this DVN.
- Ruled out: Not upgradeable.
- Who can fix it (R1/R2, the owner, 2026-12-25): the applications' owners. At block 26,700,000 seven applications with four owners name this verifier in their settings, read from every UlnConfigSet event and the settings then in force. The checks show 0x8f50bfd4, 0xd5bc4bc0, 0x516f423d. A new verifier from the operator helps only once they switch to it, and none checks post-quantum signatures today.
- Etherscan shows the source only as a Similar Match, so `code` is bytecode.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: #5330: reason and action rewritten under R1/R2 (the owner, 2026-12-25): the applications' owners make the fix, not the operator's new deployment. Rating unchanged.
- 2026-12-27: re-pinned from block 26,438,999 to 26,700,000, the block of its family's list of 68, and its checks re-read there (#5863); activity is left empty, as the study counted it at the old block.
- 2026-12-29: #6359: the team is who runs this verifier, not LayerZero, who wrote its code; nobody's own source names it, so it is empty.
