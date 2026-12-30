---
id: dvn-96a28940-dvn-ecdsa-signers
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
  address: '0x96a2894042dfec802a23b1ad02f0314ac24b6010'
  name: DVN
  project:
  code: bytecode
  code_url: https://etherscan.io/address/0x96a2894042dfec802a23b1ad02f0314ac24b6010#code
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
  source: '0x96a2894042dfec802a23b1ad02f0314ac24b6010'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: Each signature slice is recovered with ECDSA.tryRecover.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: c2
  source: '0x96a2894042dfec802a23b1ad02f0314ac24b6010'
  file: contracts/uln/dvn/MultiSig.sol
  line: 106
  has: if (error != ECDSA.RecoverError.NoError) return (false, Errors.SignatureError);
  says: A failed recovery rejects the quorum.
  for:
  - what
- id: c3
  source: '0x96a2894042dfec802a23b1ad02f0314ac24b6010'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: Recovery uses the ecrecover precompile.
  for:
  - evidence-3
  - justification
  - what
- id: c4
  source: '0x96a2894042dfec802a23b1ad02f0314ac24b6010'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: Signers change only through onlySelf setSigner.
  for:
  - evidence-3
- id: s-len
  source: '0x96a2894042dfec802a23b1ad02f0314ac24b6010'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (_signatures.length != uint256(quorum) * 65) {
  line: 94
  says: Signatures must be exactly quorum 65-byte entries.
  for:
  - evidence-1
  - what
- id: s-member
  source: '0x96a2894042dfec802a23b1ad02f0314ac24b6010'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  line: 108
  says: Recovered signer must be in the committee.
  for:
  - evidence-2
  - what
- id: s-exit
  source: '0x96a2894042dfec802a23b1ad02f0314ac24b6010'
  file: contracts/Worker.sol
  line: 127
  has: function withdrawToken(address _token, address _to, uint256 _amount) external onlyRole(ADMIN_ROLE) {
  says: An ADMIN_ROLE holder can withdraw any token or native ETH to any address.
  for:
  - notes
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x96a2894042dfec802a23b1ad02f0314ac24b6010'
  is: '0'
  says: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies
  for:
  - whose
- id: "uses-1"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000060af2681bcc4886935f428a1386a4a68973f7c4f00000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b00000000000000000000000096a2894042dfec802a23b1ad02f0314ac24b6010000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x60af2681 requires this verifier for messages from endpoint 30168"
  for: [justification, action, notes]
- id: "owner-1"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x60af2681bcc4886935f428a1386a4a68973f7c4f"]
  is: "0x4e59e778a0fb77fbb305637435c62faed9aed40f"
  at: 26700000
  says: "0x4e59e778 can change the verifiers of 0x60af2681"
  for: [justification, action, notes]
- id: "uses-2"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000003f96f9a3e9a4007b007985e25fdcdff1bb2f87a0000000000000000000000000000000000000000000000000000000000007595"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000096a2894042dfec802a23b1ad02f0314ac24b60100000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x03f96f9a requires this verifier for messages from endpoint 30101"
  for: [justification, action, notes]
- id: "owner-2"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x03f96f9a3e9a4007b007985e25fdcdff1bb2f87a"]
  is: "0x954ae9423c1e06f70a0e45dfa14fbe20aa24c7d4"
  at: 26700000
  says: "0x954ae942 can change the verifiers of 0x03f96f9a"
  for: [justification, action, notes]
- id: declared-name
  source: '0x96a2894042dfec802a23b1ad02f0314ac24b6010'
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
  note: "tools/verify_card.py, another model, from --prepare: MultiSig.verifySignatures (MultiSig.sol:93-112) requires quorum*65 bytes, recovers each via ECDSA.tryRecover/ecrecover, checks committee; setSigner (DVN.sol:104) is onlySelf; all checks pass."
  claims: "43cf4f80dc085248144486b46190a1ec073f9705dd317c3c75c8906cbd3baadb"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "6fa5431e5d251839c28e19720ee1a87477f3a5886f76ecdfae42504562dbb536"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are recovered with ECDSA, and new signers are ECDSA keys too. The settings read at block 26,700,000 show who must switch: their two owners would each have to switch verifiers."
  claims: "ba32ca37144100acbcb6119b4544d4968d363e55841e9a7a2aaa4b393415fd03"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 14 checks and the header facts hold at 26,700,000; the old-block activity sentence is gone and two applications with two owners are checked; MEDIUM stands: two owners must switch verifiers."
  claims: "bdb0135614d9f4cca218bf4807c341cabdb20205bb4618d2d904b584ba083690"
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team emptied: only the project line and one History line differ from main, no check names a team, and every check re-ran ok at block 26,700,000."
  claims: "c7dd6fbc8f6c2cc2e7e5e21d899f44f417f14a4b15f4de495ccac563b68d8a5f"
related: []
---

## What happens

This DVN accepts a call when a quorum of 65-byte signatures each recovers, via ECDSA, to an address in its signer set. A quantum attacker who derives the signer keys from their public keys can sign a fabricated packet verification for OApps that require this DVN.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x96a2894042dfec802a23b1ad02f0314ac24b6010#code) requires exactly quorum × 65 bytes of signatures.
- [verifySignatures](https://etherscan.io/address/0x96a2894042dfec802a23b1ad02f0314ac24b6010#code) recovers each signer with ECDSA.tryRecover and checks it is in the committee.
- [setSigner](https://etherscan.io/address/0x96a2894042dfec802a23b1ad02f0314ac24b6010#code) is onlySelf, so signers can be swapped only for other addresses checked by ecrecover.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (MultiSig.sol lines 93-112) requires _signatures.length == quorum*65 (line 94), wraps the hash with the EIP-191 prefix (line 98), then for each 65-byte slice calls ECDSA.tryRecover (line 104), which uses ecrecover (ECDSA.sol line 139). Each recovered signer must be strictly ascending (line 107) and in signerSet (line 108). In the finding, DVN.execute uses this check before calling ReceiveUln302.verify for the receiving OApp's packet. quorumChangeAdmin grants ADMIN_ROLE on quorum signatures alone. setSigner (DVN.sol line 104) is onlySelf and only rotates to other ECDSA addresses.

### Checks

- Header facts: this address alone, at block 26,700,000.
- Ruled out: Contract is not upgradeable. It holds 0 ETH at the block (no priced token was listed on it by the explorer); other tokens were not read.
- Exits: ADMIN_ROLE holders can move ETH or any token out through withdrawToken (Worker.sol line 127) and can call any target through execute, which needs a quorum signature; withdrawFee only pulls collected fees from a send library. Granting ADMIN_ROLE needs the signer quorum (quorumChangeAdmin) or an existing admin. The fix is a new DVN deployment that OApps point to.
- Who can fix it (R1/R2, the owner, 2026-12-25): the applications' owners. At block 26,700,000 two applications with two owners name this verifier in their settings, read from every UlnConfigSet event and the settings then in force. A new verifier from the operator helps only once they switch to it, and none checks post-quantum signatures today.
- Etherscan shows the source only as a Similar Match, so `code` is bytecode.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: #5330: reason and action rewritten under R1/R2 (the owner, 2026-12-25): the applications' owners make the fix, not the operator's new deployment. Rating unchanged.
- 2026-12-27: re-pinned from block 26,438,999 to 26,700,000, the block of its family's list of 68, and its checks re-read there (#5863); activity is left empty, as the study counted it at the old block.
- 2026-12-29: #6359: the team is who runs this verifier, not LayerZero, who wrote its code; nobody's own source names it, so it is empty.
