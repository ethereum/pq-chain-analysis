---
id: scribybridge-b47f32f6-signer-key
format: 2
title: "Scriby bridge returns locked tokens on one fixed key's forgeable signature"
status: candidate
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
  for: [what, evidence-1]
- id: "refund-check"
  source: "0xb47f32f62cd89b2c948f6addcc840575d2cea364"
  file: "contracts/ScribyBridge.sol"
  has: "_requireCosigner(_refundDigest(id, token, requester, amount), cosignerSig);"
  line: 508
  says: "refund requires the co-signer's signature and does not restrict who sends it"
  for: [what, evidence-1, justification, action]
- id: "fixed"
  source: "0xb47f32f62cd89b2c948f6addcc840575d2cea364"
  file: "contracts/ScribyBridge.sol"
  has: "address public immutable cosignerSigner;"
  lines: [174, 176]
  says: "the co-signer is immutable; the source calls it fixed forever"
  for: [what, evidence-2, justification, action]
- id: "only-exit"
  source: "0xb47f32f62cd89b2c948f6addcc840575d2cea364"
  file: "contracts/ScribyBridge.sol"
  has: "only to the requester, only for a Pending request"
  lines: [36, 41]
  says: "the source names refund as the only way a requester gets locked tokens back"
  for: [what, evidence-1]
- id: "cosigner"
  call: "0xb47f32f62cd89b2c948f6addcc840575d2cea364"
  fn: "cosignerSigner()(address)"
  is: "0xe1c7290517a3eb301d703eb1e6a01d829ee20134"
  says: "the co-signer's address"
  for: [evidence-2]
- id: "no-upgrade"
  source: "0xb47f32f62cd89b2c948f6addcc840575d2cea364"
  file: "contracts/ScribyBridge.sol"
  has: "No upgradeability"
  line: 57
  says: "the contract cannot be upgraded"
  for: [justification]
- id: "recent"
  tx: "0x2ad0db412e4ed4e9d985d3c66654d36f0c473ed770d97f79ef2bbda78cb8d15e"
  ok: true
  says: "a call to the bridge succeeded in block 26,687,442"
  for: [evidence-3, justification, action]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- scribybridge-b47f32f6-fixed-signer
---

## What happens

This bridge locks tokens until a payout on Bitcoin. A refund to the requester needs an ECDSA signature of one co-signer key, fixed in the code. A quantum attacker who derives that key can open a request, take the Bitcoin payout and refund itself too.

## Evidence

- [The verified source](https://etherscan.io/address/0xb47f32f62cd89b2c948f6addcc840575d2cea364#code) lets anyone submit a refund, which pays the requester only with the co-signer's signature.
- The [co-signer](https://etherscan.io/address/0xe1c7290517a3eb301d703eb1e6a01d829ee20134) is immutable in the code; no function names another.
- The [co-signer's last signed call](https://etherscan.io/tx/0x2ad0db412e4ed4e9d985d3c66654d36f0c473ed770d97f79ef2bbda78cb8d15e) was in December 2026.

## Reviewer notes

### Mechanism

bridgeToBitcoin locks tokens and opens a request. markSent closes it after the payout, refund returns the tokens to the requester; both check _requireCosigner (ECDSA.tryRecover against the immutable cosignerSigner) and take any caller. A forged signature refunds a request before the operator marks it sent, or marks one sent that was never paid. The bridge can't be upgraded. Rated MEDIUM (exposure rubric, step 3): a new contract; the co-signer still closes requests.

### Checks

- eth_getCode at block 26,700,000: 14,475 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,700,000: 0xaa68bbaa4128a54289e574a9f2e0ad81a02a3795
- Sourcify for 0xb47f32f62cd89b2c948f6addcc840575d2cea364: verified, name ScribyBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a refund to someone else: it goes to the request's own sender.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
