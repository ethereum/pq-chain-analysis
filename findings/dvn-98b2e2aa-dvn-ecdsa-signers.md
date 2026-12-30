---
id: dvn-98b2e2aa-dvn-ecdsa-signers
format: 2
title: LayerZero DVN accepts ECDSA signer quorums that a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: 'Forged signatures help fake messages to one application; the owner can switch once a post-quantum one exists.'
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x98b2e2aa4694680ed610d4f0a9bb78e8f7f1f200'
  name: DVN
  project:
  code: bytecode
  code_url: https://etherscan.io/address/0x98b2e2aa4694680ed610d4f0a9bb78e8f7f1f200#code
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
  source: '0x98b2e2aa4694680ed610d4f0a9bb78e8f7f1f200'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: Each signature is checked with ECDSA.tryRecover.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c3
  source: '0x98b2e2aa4694680ed610d4f0a9bb78e8f7f1f200'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover uses the ecrecover precompile.
  for:
  - evidence-2
  - justification
  - what
- id: c4
  source: '0x98b2e2aa4694680ed610d4f0a9bb78e8f7f1f200'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: Signers are changed only by the contract itself via setSigner.
  for:
  - evidence-3
- id: v93
  source: '0x98b2e2aa4694680ed610d4f0a9bb78e8f7f1f200'
  file: contracts/uln/dvn/MultiSig.sol
  has: function verifySignatures(bytes32 _hash, bytes calldata _signatures) public view returns (bool, Errors) {
  line: 93
  says: The DVN verifies a quorum of signatures over a hash.
  for:
  - what
- id: v108
  source: '0x98b2e2aa4694680ed610d4f0a9bb78e8f7f1f200'
  file: contracts/uln/dvn/MultiSig.sol
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  line: 108
  says: Recovered address must be in the signer set.
  for:
  - what
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x98b2e2aa4694680ed610d4f0a9bb78e8f7f1f200'
  is: '0'
  says: the DVN holds no ETH at the block, so the money at stake is in the OApps whose messages its quorum verifies
  for:
  - whose
- id: "uses-1"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000004cf852409fedb19c3cab48f067ce25e8d0d81a550000000000000000000000000000000000000000000000000000000000007595"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000098b2e2aa4694680ed610d4f0a9bb78e8f7f1f2000000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "application 0x4cf85240 requires this verifier for messages from endpoint 30101"
  for: [justification, action, notes]
- id: "owner-1"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x4cf852409fedb19c3cab48f067ce25e8d0d81a55"]
  is: "0x39f86ecef62c5bce23428d6b7c7050d9ecb0e346"
  at: 26700000
  says: "0x39f86ece can change the verifiers of 0x4cf85240"
  for: [justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000004cf852409fedb19c3cab48f067ce25e8d0d81a55000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x39f86ecef62c5bce23428d6b7c7050d9ecb0e346"
  is: "0x"
  at: 26700000
  says: "that account can set another verifier with one call"
  for: [justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000004cf852409fedb19c3cab48f067ce25e8d0d81a55000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xc4c52593"
  at: 26700000
  says: "the same call from another account is refused"
  for: [notes]
- id: declared-name
  source: '0x98b2e2aa4694680ed610d4f0a9bb78e8f7f1f200'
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
  claims: "4a90c66ebdf51d2e0b7650ee9e2f5c26292fb4ca3e002cbf4486afb4c3335485"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are recovered with ECDSA, and new signers are ECDSA keys too. The settings read at block 26,700,000 show who must switch: the one owner can switch verifiers with one call."
  claims: "27018ff90edc8d325c8ab89092eda921b7804efa75d4a173034ba88bd9a04c66"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM follows: one application's owner switches the verifier with one call (other account refused), but a setting can only name a DVN and none is post-quantum yet"
  claims: "6c997bd8e561e32c9dd9b14cee773651dfe7d850866a0a6f5dfbeb17e30044eb"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at 26,700,000; the header-facts line names that block, the old-block activity sentences are gone, and MEDIUM follows (an application owner can switch; no post-quantum verifier yet)."
  claims: "96fd8a010eb49d936dfd320ec48b5b49c9f930b67734933c1736db2a6e72b754"
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team emptied: only the project line and one History line differ from main, no check names a team, and every check re-ran ok at block 26,700,000."
  claims: "219031243e7c0ef4eb8dc11d7f8965ceeda471e208b0b109cbdee9db3f68f9d9"
related: []
---

## What happens

This DVN verifies cross-chain messages for LayerZero OApps once a quorum of its signers has signed. Each signature is checked with ECDSA recovery against the signer set, so a quantum attacker who derives signer keys can forge a quorum and verify fake messages.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x98b2e2aa4694680ed610d4f0a9bb78e8f7f1f200#code) recovers each 65-byte signature with ECDSA.tryRecover.
- [tryRecover](https://etherscan.io/address/0x98b2e2aa4694680ed610d4f0a9bb78e8f7f1f200#code) relies on the ecrecover precompile (secp256k1).
- [setSigner](https://etherscan.io/address/0x98b2e2aa4694680ed610d4f0a9bb78e8f7f1f200#code) rotates signers to other addresses checked by the same ECDSA logic.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (MultiSig.sol lines 93-112) requires signatures.length == quorum*65, then for each slice calls ECDSA.tryRecover (line 104), which calls ecrecover (ECDSA.sol line 139); the recovered address must be ascending and in signerSet (line 108). Per kev's finding, DVN.execute uses this check before calling ReceiveUln302.verify, and quorumChangeAdmin grants ADMIN_ROLE on quorum signatures alone. setSigner (DVN.sol line 104) is onlySelf and only swaps in other ECDSA addresses.

### Checks

- Header facts: this address alone, at block 26,700,000.
- Ruled out: Contract holds about $0 itself; funds at stake sit in the OApps that require this DVN.
- Ruled out: Not upgradeable.
- Who can fix it (R1/R2, the owner, 2026-12-25): the applications' owners. At block 26,700,000 one application with one owner name this verifier in their settings, read from every UlnConfigSet event and the settings then in force. A new verifier from the operator helps only once they switch to it, and none checks post-quantum signatures today.
- Etherscan shows the source only as a Similar Match, so `code` is bytecode.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: #5330: reason and action rewritten under R1/R2 (the owner, 2026-12-25): the applications' owners make the fix, not the operator's new deployment. MEDIUM to LOW: one owner can do it with one setting.
- 2026-12-26: LOW to MEDIUM: no post-quantum verifier exists yet to switch to (the owner on LayerZero, 2026-12-26, #209).
- 2026-12-27: re-pinned from block 26,438,999 to 26,700,000, the block of its family's list of 68, and its checks re-read there (#5863); activity is left empty, as the study counted it at the old block.
- 2026-12-29: #6359: the team is who runs this verifier, not LayerZero, who wrote its code; nobody's own source names it, so it is empty.
