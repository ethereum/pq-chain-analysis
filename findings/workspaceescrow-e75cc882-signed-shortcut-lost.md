---
id: workspaceescrow-e75cc882-signed-shortcut-lost
format: 2
title: Escrow senders whose accounts take real code lose the signed early release
status: confirmed
severity: INFORMATIONAL
justification: A sender with real code loses the relayed early release but keeps the direct one; nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe75cc88262cc6ab0703aa1f291efdbf25b473d50'
  name: WorkspaceEscrow
  project: coinbax
  code: verified
  code_url: https://etherscan.io/address/0xb23d22deab6dbdbb007bdeae8e81142a8329a6f4#code
  proxy_of: '0xb23d22deab6dbdbb007bdeae8e81142a8329a6f4'
  copies: 1
  upgradeable: 'no'
  admin: '0x7cdd1bea6a4d12df9eec089ba6eff0985203bb51'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell senders whose accounts take real code to call releaseEarly themselves; the relayed early release refuses
  them.
evidence_level: source
checks:
- id: recover
  source: '0xb23d22deab6dbdbb007bdeae8e81142a8329a6f4'
  file: contracts/WorkspaceEscrow.sol
  lines:
  - 935
  - 936
  has: address signer = ECDSA.recover(digest, auth.v, auth.r, auth.s);
  says: the signed early release recovers the signer with ECDSA and requires it to be the escrow's sender
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relayer-only
  source: '0xb23d22deab6dbdbb007bdeae8e81142a8329a6f4'
  file: contracts/WorkspaceEscrow.sol
  line: 614
  has: if (msg.sender != authorizedRelayer) revert WorkspaceEscrow__NotAuthorizedRelayer();
  says: only the authorized relayer submits signed early releases
  for:
  - evidence-1
  - what
- id: relayer-set
  call: '0xe75cc88262cc6ab0703aa1f291efdbf25b473d50'
  fn: authorizedRelayer()(address)
  is: '0x4bcfce5943269d677eb8eb5594f65b1d74e2932f'
  says: a relayer is set at the block, so the signed path is open
  for:
  - what
- id: direct
  source: '0xb23d22deab6dbdbb007bdeae8e81142a8329a6f4'
  file: contracts/WorkspaceEscrow.sol
  lines:
  - 895
  - 899
  has: if (msg.sender != escrow.sender) revert WorkspaceEscrow__OnlySenderCanRelease();
  says: releaseEarly does the same release when the sender calls it directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: after-delay
  source: '0xb23d22deab6dbdbb007bdeae8e81142a8329a6f4'
  file: contracts/WorkspaceEscrow.sol
  lines:
  - 948
  - 953
  has: if (block.timestamp < escrow.releaseTime) revert WorkspaceEscrow__ReleaseTimeNotReached();
  says: anyone can release an escrow once its release time has passed
  for:
  - evidence-2
  - justification
- id: pull
  source: '0xb23d22deab6dbdbb007bdeae8e81142a8329a6f4'
  file: contracts/WorkspaceEscrow.sol
  line: 659
  has: IERC20(token).safeTransferFrom(msg.sender, address(this), leg.amount + fees.platformFee + fees.workspaceFee);
  says: the escrowed tokens are pulled from the sender
  for:
  - what
  - whose
- id: sender-recorded
  source: '0xb23d22deab6dbdbb007bdeae8e81142a8329a6f4'
  file: contracts/WorkspaceEscrow.sol
  line: 1418
  has: e.sender = sender;
  says: each escrow records its sender
  for:
  - what
  - whose
- id: pays-receiver
  source: '0xb23d22deab6dbdbb007bdeae8e81142a8329a6f4'
  file: contracts/WorkspaceEscrow.sol
  line: 1502
  has: _payoutOrCredit(escrowId, token, receiver, amount);
  says: a release pays the principal to the escrow's receiver
  for:
  - whose
- id: active
  call: '0xe75cc88262cc6ab0703aa1f291efdbf25b473d50'
  fn: activeEscrowCount()(uint256)
  is: '0'
  says: no escrow is open at the block
  for:
  - what
- id: count
  call: '0xe75cc88262cc6ab0703aa1f291efdbf25b473d50'
  fn: escrowCount()(uint256)
  is: '3'
  says: three escrows have been created here
  for:
  - what
- id: team
  source: '0xb23d22deab6dbdbb007bdeae8e81142a8329a6f4'
  file: contracts/WorkspaceEscrow.sol
  line: 66
  has: '@custom:security-contact security@coinbax.com'
  says: the verified source names Coinbax as its team
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e75cc882, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost: WorkspaceEscrow clone whose only signature check is the relayer-submitted
    early release, recovered with ECDSA against the escrow''s sender; attestor and relayer are checked as callers,
    never by signature. releaseEarly by direct call does the same, and cancel/release-after-delay need no signature,
    so nothing is locked. PQ-19 INFORMATIONAL. Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; a signed early release with direct and signature-free alternatives, a PQ-19 notice at INFORMATIONAL."
  claims: "03cdfa45b76efd106da50f0f0f579ad1a7bcfa6b83fe1d34f4e67374be2f30a0"
related: []
---

## What happens

This escrow holds a sender's stablecoins until release. The sender releases early by a direct call, or by an ECDSA signature its relayer submits. A sender whose account takes real code loses the signed path; an EIP-7702 delegation keeps it. At the block no escrow is open.

## Evidence

- [releaseEarlyWithAuthorizationFor](https://etherscan.io/address/0xb23d22deab6dbdbb007bdeae8e81142a8329a6f4#code) recovers the signer with ECDSA and requires it to be the escrow's sender.
- [releaseEarly](https://etherscan.io/address/0xb23d22deab6dbdbb007bdeae8e81142a8329a6f4#code) does the same release when the sender calls it, and releaseAfterDelay lets anyone release after the release time.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of WorkspaceEscrow. releaseEarlyWithAuthorizationFor (lines 924-941) may be called only by authorizedRelayer (line 614; set to an account at the block). It builds an EIP-712 digest over the escrow id and a deadline, recovers the signer with OpenZeppelin ECDSA.recover (line 935) and requires it to equal escrow.sender (line 936), then calls _release. Under EIP-8151 a sender whose account has real code recovers to nothing and the call reverts. releaseEarly (lines 895-900) does the same _release when msg.sender is escrow.sender, and releaseAfterDelay (lines 948-953) lets anyone release after releaseTime, so nothing is locked. escrow.sender is the funder recorded at create (line 1418); the funds are pulled from the sender (line 659) and paid to the receiver on release (line 1502).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a stored trusted signer (the row's old root issue): attestor and authorizedRelayer are checked as msg.sender (lines 607, 614), not by signature; the only recovery here compares with the escrow's own sender (line 936), and a direct call does the same act.
- Ruled out: an ERC-1271 path for senders with code in releaseEarlyWithAuthorizationFor: none (lines 924-941).
- Ruled out: a break with nobody migrating: ECDSA.recover forwards all gas to the precompile; no fixed gas amount.
- Ruled out: the EIP-3009 and Permit2 create paths: their signatures are checked by the token and by Permit2, not by this contract (lines 812-822, 882-887).
- Ruled out: holdings: the clone holds 0 USDC, 0 USDT (its two whitelisted tokens) and 0 ETH at the block; escrowCount is 3 and activeEscrowCount is 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
