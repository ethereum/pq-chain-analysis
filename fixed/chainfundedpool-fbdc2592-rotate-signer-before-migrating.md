---
id: chainfundedpool-fbdc2592-rotate-signer-before-migrating
format: 2
title: ChainFunded payout signers must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves to real code; the owner can swap that signer out first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfbdc2592f7d8ae59d1abebb88cf33b2ac70383fc'
  name: ChainFundedPool
  project: chainfunded
  code: verified
  code_url: https://etherscan.io/address/0xc420f778d85cab30eedd314af965dd68541e275b#code
  proxy_of: '0xc420f778d85cab30eedd314af965dd68541e275b'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7172ec3dbcdcbfed1f439af4c330a94063428f10'
value:
  usd: 303
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace a backend signer with addSigner and removeSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc420f778d85cab30eedd314af965dd68541e275b'
  file: contracts/ChainFundedPool.sol
  lines:
  - 1047
  - 1048
  has: if (!authorizedSigners[recovered]) revert UnauthorizedSigner();
  says: claimPayout recovers each signature with ECDSA and reverts unless it is a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: threshold-src
  source: '0xc420f778d85cab30eedd314af965dd68541e275b'
  file: contracts/ChainFundedPool.sol
  line: 1028
  has: if (signatures.length < signatureThreshold) revert InsufficientSignatures();
  says: claimPayout needs at least the threshold number of signatures
  for:
  - evidence-1
  - what
- id: pay
  source: '0xc420f778d85cab30eedd314af965dd68541e275b'
  file: contracts/ChainFundedPool.sol
  line: 1079
  has: usdc.safeTransfer(ch.trader, traderNet);
  says: claimPayout pays the trader in USDC
  for:
  - what
- id: count
  call: '0xfbdc2592f7d8ae59d1abebb88cf33b2ac70383fc'
  fn: signerCount()(uint256)
  is: '5'
  says: five signers are stored at the block
  for:
  - what
- id: threshold
  call: '0xfbdc2592f7d8ae59d1abebb88cf33b2ac70383fc'
  fn: signatureThreshold()(uint256)
  is: '3'
  says: three signatures are required at the block
  for:
  - what
- id: paused
  call: '0xfbdc2592f7d8ae59d1abebb88cf33b2ac70383fc'
  fn: paused()(bool)
  is: 'false'
  says: the pool is not paused at the block
  for:
  - what
- id: add
  source: '0xc420f778d85cab30eedd314af965dd68541e275b'
  file: contracts/ChainFundedPool.sol
  lines:
  - 1349
  - 1352
  has: function addSigner(address signer) external onlyOwner {
  says: the owner can add a signer
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0xc420f778d85cab30eedd314af965dd68541e275b'
  file: contracts/ChainFundedPool.sol
  lines:
  - 1357
  - 1361
  has: function removeSigner(address signer) external onlyOwner {
  says: the owner can remove a signer while the count stays at or above the threshold
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xfbdc2592f7d8ae59d1abebb88cf33b2ac70383fc'
  fn: owner()(address)
  is: '0x7172ec3dbcdcbfed1f439af4c330a94063428f10'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-live
  nonce: '0x7172ec3dbcdcbfed1f439af4c330a94063428f10'
  is: 115
  says: the owner has sent transactions, so it is a live key
  for:
  - justification
- id: backend
  source: '0xc420f778d85cab30eedd314af965dd68541e275b'
  file: contracts/ChainFundedPool.sol
  lines:
  - 821
  - 822
  has: Backend multi-sig
  says: the signers are the team's backend
  for:
  - action
- id: lp
  source: '0xc420f778d85cab30eedd314af965dd68541e275b'
  file: contracts/ChainFundedPool.sol
  lines:
  - 59
  - 60
  has: LPs deposit USDC and receive CFND tokens
  says: the pool holds liquidity providers' USDC
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfbdc2592f7d8ae59d1abebb88cf33b2ac70383fc'
  is: '302600002'
  says: the pool holds 302.6 USDC at the block
  for:
  - whose
- id: team
  source: '0xc420f778d85cab30eedd314af965dd68541e275b'
  file: contracts/ChainFundedPool.sol
  line: 80
  has: ChainFunded Labs
  says: the verified source names ChainFunded Labs as the protocol's team
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-fbdc2592, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ChainFundedPool pays out on 3 of 5 stored signers'' ECDSA signatures; the live owner can swap
    a signer: INFORMATIONAL under PQ-17 (was LOW). Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimPayout and the three register functions recover with ECDSA against authorizedSigners (lines 869, 947, 1047, 1147); onlyOwner addSigner/removeSigner (1349-1363); owner live EOA, 5 signers, threshold 3"
  claims: "17cd8b12187a7239b578bf79cdb15c8a88f17862c4e67ff242cde2bf24265b09"
related: []
---

## What happens

This pool pays traders in USDC when 3 of its 5 stored signers attest the payout with ECDSA. A signer whose account moves to real code no longer counts, so payouts and phase moves fail without enough other signers. An EIP-7702 delegation keeps working.

## Evidence

- [claimPayout](https://etherscan.io/address/0xc420f778d85cab30eedd314af965dd68541e275b#code) recovers each signature with ECDSA and requires it to be a stored signer.
- [addSigner and removeSigner](https://etherscan.io/address/0xc420f778d85cab30eedd314af965dd68541e275b#code) let the owner change the signer set.

## Reviewer notes

### Mechanism

The proxy runs ChainFundedPool. claimPayout (lines 1002-1090), registerPhase2 (831-892), registerFunded (909-970) and registerPostPayout (1111-1169) each require at least signatureThreshold signatures, recover each with OpenZeppelin ECDSA.recover (ecrecover, which reverts on a zero result), and revert unless the recovered address is in authorizedSigners and the list is ascending. At block 26,438,999 signerCount is 5 and signatureThreshold is 3; the pool is not paused. addSigner and removeSigner (lines 1349-1363) are onlyOwner; removeSigner reverts if the count would fall below the threshold. The owner is 0x7172ec3d, an account without code that has sent 115 transactions; it can also upgrade the implementation (line 518). Under EIP-8151 a signer whose account has real code recovers to nothing, so ECDSA.recover reverts and that signer cannot contribute.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the four signed functions call only ECDSA.recover and check authorizedSigners (lines 868-873, 946-951, 1046-1053, 1146-1151).
- Ruled out: a signature another party acted on: each attestation is checked in the same call that uses it, with a deadline, and the backend can sign again with a new key, so this is a notice, not a rated finding.
- Ruled out: a failure with nobody migrating: ECDSA.recover forwards all gas to the precompile; no fixed gas amount is in this code.
- Ruled out: the signer addresses are set in initialize and by addSigner and are known only from logs; the notice applies to each signer key held by an account without real code.
- Ruled out: a direct path: the owner can register challenges without signatures (adminRegisterChallenge, not disabled), but claimPayout has no unsigned path; the owner's emergency withdrawal moves funds but does not pay a trader's claim.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
