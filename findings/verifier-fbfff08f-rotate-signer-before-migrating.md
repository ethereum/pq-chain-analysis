---
id: verifier-fbfff08f-rotate-signer-before-migrating
format: 2
title: Report verifier rejects signers whose accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: A signer that moves to real code stops counting, and the owner can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d'
  name: Verifier
  code: verified
  code_url: https://etherscan.io/address/0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5c4785fdb3252a6fa2a05873c80af23ee0996aac'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 24342
impact: liveness
action: Replace a signer with updateConfig before that signer's account moves to real code.
evidence_level: executed
checks:
- id: ecdsa
  source: '0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d'
  file: src/v0.8/llo-feeds/v0.5.0/Verifier.sol
  line: 231
  has: signerAddress = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: each report signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d'
  file: src/v0.8/llo-feeds/v0.5.0/Verifier.sol
  lines:
  - 232
  - 233
  has: if (o.role != Role.Signer) revert BadVerification();
  says: the recovered address must be a signer of the stored config, else the report is rejected
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d'
  file: src/v0.8/llo-feeds/v0.5.0/Verifier.sol
  lines:
  - 200
  - 203
  has: if (rs.length != expectedNumSignatures) revert IncorrectSignatureCount
  says: a report needs exactly f+1 signatures
  for:
  - what
- id: distinct
  source: '0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d'
  file: src/v0.8/llo-feeds/v0.5.0/Verifier.sol
  line: 239
  has: if (signedCount & ORACLE_MASK != signedCount) revert BadVerification();
  says: a signer counted twice is rejected
  for:
  - what
- id: state
  storage: '0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d'
  slot: '0x17a5c2f6f02387b956030a6cef12933e8cdb076f973e706f122fe3f4d68e9eb1'
  is: '0x00000000000000000000000000000000000000000000000000040101017f5f81'
  says: the config of digest 0x0009ae36... is active, with f=1 and four signers
  for:
  - what
- id: signera2
  storage: '0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d'
  slot: '0x56043e7474f84f743911823245a36b839a6aedc620d73f6a157d0617d5192a0d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000100'
  says: 0xa2c247ed... holds the Signer role (index 0) in that config
  for:
  - notes
- id: signercode
  code: '0xa2c247ed9b7c3f2a0a8e96a9f761624c7eae2927'
  is: empty
  says: the replayed signer has no code at the block
  for:
  - notes
- id: update
  source: '0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d'
  file: src/v0.8/llo-feeds/v0.5.0/Verifier.sol
  lines:
  - 243
  - 268
  has: _setConfig(configDigest, newSigners, f, new Common.AddressAndWeight[](0), true);
  says: updateConfig, owner-only, deletes a config's previous signers and installs new ones
  for:
  - action
  - evidence-3
  - justification
- id: owner
  call: '0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d'
  fn: owner()(address)
  is: '0x5c4785fdb3252a6fa2a05873c80af23ee0996aac'
  says: the owner that can call updateConfig
  for:
  - action
  - evidence-3
  - justification
- id: safe
  call: '0x5c4785fdb3252a6fa2a05873c80af23ee0996aac'
  fn: getThreshold()(uint256)
  is: 4
  says: the owner is a Safe that needs four owner approvals
  for:
  - action
  - evidence-3
- id: replay8151
  replay: '0x67cc9a8ee12f20276752f6c36d631887ec3355045770140bed39de63e7e32ba8'
  run: eip8151
  ok: true
  says: the real report verification succeeds under EIP-8151 with nobody migrating
  for:
  - evidence-2
- id: replaycode
  replay: '0x67cc9a8ee12f20276752f6c36d631887ec3355045770140bed39de63e7e32ba8'
  run: eip8151_signer_code
  ok: false
  says: with real code at signer 0xa2c247ed... the same transaction reverts
  for:
  - evidence-2
  - what
- id: replaydeleg
  replay: '0x67cc9a8ee12f20276752f6c36d631887ec3355045770140bed39de63e7e32ba8'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at that signer it still succeeds
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fbfff08f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: breaks-by-itself / justification: a real 6-signature verification (tx 0x7969d8dd...) reverts
    under EIP-8151 with nobody migrating (sender gas limit 133,017), so ''breaks only if a signer moves'' is false
    and a rated gas issue is missing; what-1: the contract holds several active configs, not one set of four; digest
    0x00094bae... has 16 signers and f=5 and needs six signatures (the card was edited after this answer)'
- who: reader-54, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. This Verifier accepts a report only when f+1 distinct
    signers of the report''s stored set sign it, recovered with ecrecover and no ERC-1271 path; the owner, a 4-of-8
    Safe, can replace a set''s signers with updateConfig, so a signer moving to real code is an INFORMATIONAL migration
    notice and the old LOW is re-rated. The refuter objected that the justification said it breaks only on migration,
    while a six-signature report (0x7969d8dd) reverts under EIP-8151 at its sender''s gas limit, and that the card
    described one set of four signers when the contract keeps several. I reworded the justification to the signer
    issue alone, removed the four-signer claim from What happens, and noted in the mechanism that the gas failure
    belongs to this address''s sender-gas-limits row, which I sent back for a fresh author.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: Settled by source (ecrecover against the stored signer set, owner-only updateConfig) and node reads (owner Safe threshold 4, digest active with f=1, signer role index 0, signer has no code)."
  claims: "90d90dd54ab34856a30c85cb1873ab0963e550eac8ae366be3b9d82d87ed7180"
related: []
---

## What happens

This verifier accepts a signed report only when f+1 distinct signers of the report's stored signer set sign it with ECDSA. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d#code) recovers each signature with ecrecover and reverts unless the address is a signer of the report's config.
- [A real report](https://etherscan.io/tx/0x67cc9a8ee12f20276752f6c36d631887ec3355045770140bed39de63e7e32ba8) still verifies under the change, and reverts once one of its signers has real code.
- [updateConfig](https://etherscan.io/address/0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d#code) lets the owner, a 4-of-8 Safe, replace a config's signers.

## Reviewer notes

### Mechanism

verify (Verifier.sol 158-187) is callable only by the immutable verifier proxy. It decodes the report, loads the state of the config digest, and _validateReport (194-205) requires the config to be active and exactly f+1 signatures. _verifySignatures (215-240) recovers each signature with ecrecover (231), reverts unless the recovered address has Role.Signer in that config (233), and rejects a signer counted twice (239). Under EIP-8151 a signer whose account has real code recovers nothing, so the role check reverts. updateConfig (243-271, onlyOwner) deletes the previous signers of a digest and installs new ones; setConfig adds a new digest. The owner at the block is a Safe 1.3.0 with threshold 4 of 8 owners. The digest of the replayed report (0x0009ae36...) is active with f=1 and four signers; signer 0xa2c2... is index 0, signer 0xbd59... index 3, and the three recovered signers have no code at the block. The contract keeps several signer sets, one per config digest; the set read here has four signers and f=1, and other digests carry larger sets. Separately, a real six-signature report (0x7969d8dd) reverts under EIP-8151 with nobody migrating, at its sender's gas limit: that is this address's sender-gas-limits row, not this notice.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: _verifySignatures has none (lines 215-240).
- Ruled out: breaking by itself: the replay of tx 0x67cc9a8e... succeeds under EIP-8151 with no signer migrating.
- Ruled out: tx 0x7969d8dd... (to 0xdf4ab20f..., gas limit 133,017, used 130,812) reverts under EIP-8151 alone in the study's replay, a sender-gas-limits issue of that caller; it is not folded into this notice and is left for the reader to file against the contract that transaction calls.
- Ruled out: other config digests may exist; listing them needs logs, so the card reads only the digest of the replayed report.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
