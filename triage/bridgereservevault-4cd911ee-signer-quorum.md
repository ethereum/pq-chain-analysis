---
id: bridgereservevault-4cd911ee-signer-quorum
format: 2
title: "Bridge vault releases tokens on two of three signers' ECDSA keys"
status: candidate
severity: MEDIUM
justification: "Two forged keys release what is locked once the vault is unpaused; its owner can replace signers only."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c"
  name: "BridgeReserveVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf7761357f9ad72ac90e31613af89ddd1a6027cf3"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use a vault that checks post-quantum signatures instead of opening this one."
evidence_level: source
checks:
- id: "check"
  source: "0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c"
  file: "BridgeVault.sol"
  line: 174
  has: "_verifyThreshold(digest, sig)"
  says: "release needs the signers' signatures"
  for:
  - what
  - evidence-1
- id: "loop"
  source: "0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c"
  file: "BridgeVault.sol"
  line: 307
  has: "function _verifyThreshold("
  says: "the signatures are checked one by one"
  for:
  - what
  - evidence-1
- id: "pay"
  source: "0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c"
  file: "BridgeVault.sol"
  line: 192
  has: "_push(token, to, amount)"
  says: "release then pays the receiver"
  for:
  - what
  - evidence-1
- id: "need"
  call: "0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c"
  fn: "threshold()(uint256)"
  is: 2
  says: "two signatures are needed"
  for:
  - what
  - evidence-2
- id: "count"
  call: "0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c"
  fn: "signerCount()(uint256)"
  is: 3
  says: "three signers are set"
  for:
  - what
  - evidence-2
- id: "paused"
  call: "0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c"
  fn: "paused()(bool)"
  is: true
  says: "the vault is paused at the block"
  for:
  - what
  - evidence-2
  - justification
- id: "add"
  source: "0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c"
  file: "BridgeVault.sol"
  line: 228
  has: "function addSigner(address s) external onlyOwner"
  says: "the owner can add a signer"
  for:
  - justification
  - action
- id: "owner"
  call: "0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c"
  fn: "owner()(address)"
  is: "0xf7761357f9ad72ac90e31613af89ddd1a6027cf3"
  says: "the owner, one account"
  for:
  - justification
  - action
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This vault locks users' tokens for another chain and releases them when two of its three signers have signed with ECDSA. It is paused and empty at the block. Once its owner opens it, a quantum attacker who derives two keys can take what users lock.

## Evidence

- [release](https://etherscan.io/address/0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c#code) recovers the signatures with ECDSA, needs the threshold of listed signers, then pays the token out.
- The vault has [three signers](https://etherscan.io/address/0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c), needs two, and is paused.

## Reviewer notes

### Mechanism

release (line 166) hashes token, receiver, amount and nonce, and _verifyThreshold (line 307) walks the 65-byte signatures, recovers each and counts listed signers in ascending order until the threshold. The payment is limited by what is locked and by an optional cap per window. addSigner, removeSigner, setThreshold and setPaused belong to the owner, the last also to a guard. The contract is no proxy. Rated MEDIUM (exposure rubric, step 3): a new vault.

### Checks

- eth_getCode at block 26,700,000: 11,055 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xf7761357f9ad72ac90e31613af89ddd1a6027cf3
- Etherscan for 0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c: verified, name BridgeReserveVault
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the keys.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
