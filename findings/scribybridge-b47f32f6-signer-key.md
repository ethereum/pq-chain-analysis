---
id: scribybridge-b47f32f6-signer-key
format: 2
title: "Scriby bridge returns locked tokens on one fixed key's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key refunds paid requests; the code is fixed, but the co-signer still signs and can close."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xb47f32f62cd89b2c948f6addcc840575d2cea364"
  name: "ScribyBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb47f32f62cd89b2c948f6addcc840575d2cea364#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xaa68bbaa4128a54289e574a9f2e0ad81a02a3795"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Close the open requests and move to a bridge that checks a post-quantum signature."
evidence_level: source
checks:
- id: "anyone"
  source: "0xb47f32f62cd89b2c948f6addcc840575d2cea364"
  file: "contracts/ScribyBridge.sol"
  has: "tokens back to the"
  lines: [27, 29]
  says: "the source says anyone submits a refund that carries the co-signer's signature"
  for: [what, evidence-1, notes]
- id: "refund-check"
  source: "0xb47f32f62cd89b2c948f6addcc840575d2cea364"
  file: "contracts/ScribyBridge.sol"
  has: "_requireCosigner(_refundDigest(id, token, requester, amount), cosignerSig);"
  line: 508
  says: "refund requires the co-signer's signature and does not restrict who sends it"
  for: [what, evidence-1, justification, action, notes]
- id: "fixed"
  source: "0xb47f32f62cd89b2c948f6addcc840575d2cea364"
  file: "contracts/ScribyBridge.sol"
  has: "address public immutable cosignerSigner;"
  lines: [174, 176]
  says: "the co-signer is immutable; the source calls it fixed forever"
  for: [what, evidence-2, justification, action, notes]
- id: "only-exit"
  source: "0xb47f32f62cd89b2c948f6addcc840575d2cea364"
  file: "contracts/ScribyBridge.sol"
  has: "only to the requester, only for a Pending request"
  lines: [36, 41]
  says: "the source names refund as the only way a requester gets locked tokens back"
  for: [what, evidence-1, notes]
- id: "cosigner"
  call: "0xb47f32f62cd89b2c948f6addcc840575d2cea364"
  fn: "cosignerSigner()(address)"
  is: "0xe1c7290517a3eb301d703eb1e6a01d829ee20134"
  says: "the co-signer's address"
  for: [evidence-2, notes]
- id: "no-upgrade"
  source: "0xb47f32f62cd89b2c948f6addcc840575d2cea364"
  file: "contracts/ScribyBridge.sol"
  has: "No upgradeability"
  line: 57
  says: "the contract cannot be upgraded"
  for: [justification, notes]
- id: "recent"
  tx: "0x2ad0db412e4ed4e9d985d3c66654d36f0c473ed770d97f79ef2bbda78cb8d15e"
  ok: true
  says: "a call to the bridge succeeded in block 26,687,442"
  for: [evidence-3, justification, action, notes]
- id: "paused"
  call: "0xb47f32f62cd89b2c948f6addcc840575d2cea364"
  fn: "paused()(bool)"
  is: true
  says: "the bridge is paused at the block"
  for: [what, evidence-3, notes]
- id: "requests"
  call: "0xb47f32f62cd89b2c948f6addcc840575d2cea364"
  fn: "requestCount()(uint256)"
  is: 2
  says: "two requests were opened"
  for: [what, notes]
- id: "admin"
  call: "0xb47f32f62cd89b2c948f6addcc840575d2cea364"
  fn: "admin()(address)"
  is: "0xaa68bbaa4128a54289e574a9f2e0ad81a02a3795"
  says: "the admin at the block"
  for: [what, notes]
- id: "queued"
  call: "0xb47f32f62cd89b2c948f6addcc840575d2cea364"
  fn: "queuedAdminOps()(uint256)"
  is: 0
  says: "no admin operation is queued"
  for: [what, notes]
- id: "guardian"
  call: "0xb47f32f62cd89b2c948f6addcc840575d2cea364"
  fn: "guardian()(address)"
  is: "0x4f8f0812ca9b5beadb35ca117bcaf9ee40f2f61b"
  says: "the guardian at the block"
  for: [what, notes]
- id: "attester"
  call: "0xb47f32f62cd89b2c948f6addcc840575d2cea364"
  fn: "attester()(address)"
  is: "0xefa1f2e071d8a67c296a33ac6774d89e3cdcd3da"
  says: "the attester at the block"
  for: [what, notes]
- id: "verifier"
  call: "0xb47f32f62cd89b2c948f6addcc840575d2cea364"
  fn: "releaseVerifier()(address)"
  is: "0xcd8ff70e7b834d94af7e6259b5a93a41ce0c0f3e"
  says: "the release verifier at the block"
  for: [what, notes]
- id: "pause-blocks"
  source: "0xb47f32f62cd89b2c948f6addcc840575d2cea364"
  file: "contracts/ScribyBridge.sol"
  lines: [436, 442]
  has: "if (paused) revert BridgePaused();"
  says: "bridgeToBitcoin reverts while paused"
  for: [what, notes]
- id: "pause-release"
  source: "0xb47f32f62cd89b2c948f6addcc840575d2cea364"
  file: "contracts/ScribyBridge.sol"
  line: 536
  has: "if (paused) revert BridgePaused();"
  says: "release reverts while paused"
  for: [what, notes]
- id: "unpause"
  source: "0xb47f32f62cd89b2c948f6addcc840575d2cea364"
  file: "contracts/ScribyBridge.sol"
  lines: [619, 626]
  has: "if (queuedAdminOps != 0) {"
  says: "with no queued operation the admin can unpause"
  for: [what, notes]
- id: "refund-pays"
  source: "0xb47f32f62cd89b2c948f6addcc840575d2cea364"
  file: "contracts/ScribyBridge.sol"
  line: 512
  has: "IERC20(token).safeTransfer(requester, amount);"
  says: "a refund pays the request's requester"
  for: [what, justification, notes]
- id: "cosigner-check"
  source: "0xb47f32f62cd89b2c948f6addcc840575d2cea364"
  file: "contracts/ScribyBridge.sol"
  lines: [992, 995]
  has: "if (err != ECDSA.RecoverError.NoError || signer != cosignerSigner) revert BadCosignerSignature();"
  says: "the co-signer check recovers with ECDSA.tryRecover against cosignerSigner"
  for: [what, evidence-1, justification, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: paused at the block; markSent and refund stay open on the immutable co-signer; admin can unpause."
  claims: "e8bc58462379d93fa6374736ddb74bcbea2c2b7d00b1d2da1b28394f48e0b0b2"
related:
- scribybridge-b47f32f6-fixed-signer
---

## What happens

This bridge locks tokens until a payout on Bitcoin. It is paused at the block; refunds and markSent of pending requests still run on one co-signer key's ECDSA signature. A quantum attacker who derives that key can refund a pending request or mark it sent without a payout. The admin can unpause.

## Evidence

- [The verified source](https://etherscan.io/address/0xb47f32f62cd89b2c948f6addcc840575d2cea364#code) lets anyone submit a refund or markSent with the co-signer's signature; both stay open while paused.
- The [co-signer](https://etherscan.io/address/0xe1c7290517a3eb301d703eb1e6a01d829ee20134) is immutable in the code; no function names another.
- The [co-signer's last signed call](https://etherscan.io/tx/0x2ad0db412e4ed4e9d985d3c66654d36f0c473ed770d97f79ef2bbda78cb8d15e) was in December 2026; the bridge is paused at the block.

## Reviewer notes

### Mechanism

bridgeToBitcoin locks tokens and opens a request; it reverts while paused. markSent closes a request after the payout and refund returns the tokens to the requester; both check _requireCosigner (ECDSA.tryRecover against the immutable cosignerSigner), are open to any account and stay open while paused. release pays an arbitrary recipient and needs the attester plus the release verifier's signature; it also reverts while paused. The bridge can't be upgraded. At the block paused is true, requestCount is 2, queuedAdminOps is 0, the guardian and admin can pause, and the admin can unpause. Rated MEDIUM (exposure rubric, step 3): a new contract; the co-signer still closes requests and the admin can reopen the rest.

### Checks

- eth_getCode at block 26,700,000: 14,475 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,700,000: 0xaa68bbaa4128a54289e574a9f2e0ad81a02a3795
- Sourcify for 0xb47f32f62cd89b2c948f6addcc840575d2cea364: verified, name ScribyBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a refund to someone else: it goes to the request's own sender.
- At the block the bridge is paused, so bridgeToBitcoin and release revert; markSent, refund and markReturned stay open. Request 2 exists; its tokens are not priced in tools/tokens.json.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; pause state, request count, roles and guards read; What happens corrected for the paused path.
