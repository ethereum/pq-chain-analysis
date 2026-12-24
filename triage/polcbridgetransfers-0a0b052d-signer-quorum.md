---
id: polcbridgetransfers-0a0b052d-signer-quorum
format: 2
title: "POLC bridge settings change on two of three managers' keys"
status: candidate
severity: MEDIUM
justification: "Two forged manager keys redirect deposits to a vault they choose; managers can only replace each other."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x0a0b052d93eaa7c67f498fb3f8d9f4f56456ba51"
  name: "POLCBridgeTransfers"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0a0b052d93eaa7c67f498fb3f8d9f4f56456ba51#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge whose settings need a post-quantum approval."
evidence_level: source
checks:
- id: "recover"
  source: "0x0a0b052d93eaa7c67f498fb3f8d9f4f56456ba51"
  file: "POLCBridgeTransfers.sol"
  line: 317
  has: "address mSigner = ECDSA.recover(ECDSA.toEthSignedMessageHash(_taskHash), _sig);"
  says: "the approval signature is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "match"
  source: "0x0a0b052d93eaa7c67f498fb3f8d9f4f56456ba51"
  file: "POLCBridgeTransfers.sol"
  line: 318
  has: "require(mSigner == managers[0] || mSigner == managers[1] || mSigner == managers[2]"
  says: "the recovered address must be one of the three stored managers"
  for:
  - evidence-1
  - what
- id: "notself"
  source: "0x0a0b052d93eaa7c67f498fb3f8d9f4f56456ba51"
  file: "POLCBridgeTransfers.sol"
  line: 319
  has: "require(mSigner != msg.sender"
  says: "the signer must be a manager other than the caller"
  for:
  - evidence-1
- id: "ismgr"
  source: "0x0a0b052d93eaa7c67f498fb3f8d9f4f56456ba51"
  file: "POLCBridgeTransfers.sol"
  line: 248
  has: "require(managers[0] == msg.sender || managers[1] == msg.sender || managers[2] == msg.sender"
  says: "the caller of a setter must be a manager, checked by msg.sender"
  for:
  - what
  - justification
  - action
- id: "rotate"
  source: "0x0a0b052d93eaa7c67f498fb3f8d9f4f56456ba51"
  file: "POLCBridgeTransfers.sol"
  lines: [324, 329]
  has: "managers[_index] = _manager;"
  says: "changeManager replaces a manager after another manager's approval"
  for:
  - what
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- polcbridgetransfers-0a0b052d-rotate-signer-before-migrating
---

## What happens

Three managers run this POLC bridge: one calls, and another signs with ECDSA. Together they set the vault that receives deposits, and the fees. A quantum attacker who derives two managers' keys can send users' later deposits to itself.

## Evidence

- [verifyApproval](https://etherscan.io/address/0x0a0b052d93eaa7c67f498fb3f8d9f4f56456ba51#code) recovers the signature with ECDSA and requires a stored manager other than the caller.

## Reviewer notes

### Mechanism

setBankVault, setFeesVault, setFee, setProfitsContract, setGasFee and changeManager (lines 280-330) are isManager (msg.sender is one of managers[0..2], line 248) and call verifyApproval (lines 315-322): it recovers an EIP-191 signature over keccak(value, taskIndex, id) with ECDSA, requires the signer to be one of the three stored managers and not the caller, and marks the task executed. changeManager writes managers[_index] (line 329). At the block the managers are 0x00d6e103..., 0xea50ce6e... and 0xb1a95114..., all without code; taskIndex is 1. bridgeSend needs no signature: it sends the ETH fee to bankVault and pulls POLC from the sender straight to feesVault (lines 274-275), so the contract keeps nothing. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to.

### Checks

- eth_getCode at block 26,700,000: 5,407 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x0a0b052d93eaa7c67f498fb3f8d9f4f56456ba51: verified, name POLCBridgeTransfers
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
