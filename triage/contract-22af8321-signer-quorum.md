---
id: contract-22af8321-signer-quorum
format: 2
title: "Native-token bridge pays out on validators' ECDSA keys"
status: candidate
severity: MEDIUM
justification: "Forged validator keys pay out the ETH held; the owner can replace validators, not the scheme."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  name:
  project:
  label:
  code: "bytecode"
  code_url: "https://etherscan.io/address/0x22af8321d324d27dfedcf9955f75f99c79e32895#code"
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8d704882266ce6affc5fec94e88eca5fc6442665"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move to a bridge that checks post-quantum validator signatures."
evidence_level: source
checks:
- id: "onlyval"
  source: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  file: "contracts/NativeBridge.sol"
  line: 388
  has: "require(_isValidator(msg.sender), \"Not validator\");"
  says: "the caller of the unlock function must be a validator"
  for:
  - evidence-1
  - what
- id: "verify"
  source: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  file: "contracts/NativeBridge.sol"
  line: 507
  has: "return recoverSigner(txKey, signature) == signer;"
  says: "the signature is accepted when the recovered address equals the signer passed in (the caller)"
  for:
  - evidence-1
  - what
- id: "addval"
  source: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  file: "contracts/NativeBridge.sol"
  line: 215
  has: "function addValidator(address validator) external onlyOwner {"
  says: "addValidator is owner-only"
  for:
  - evidence-2
  - justification
  - action
- id: "removeval"
  source: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  file: "contracts/NativeBridge.sol"
  line: 228
  has: "function removeValidator(address validator) external onlyOwner {"
  says: "removeValidator is owner-only"
  for:
  - evidence-2
- id: "ownable"
  source: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  file: "@openzeppelin/contracts/access/Ownable.sol"
  line: 35
  has: "modifier onlyOwner() {"
  says: "onlyOwner is the Ownable modifier that checks the owner"
  for:
  - evidence-2
- id: "owner"
  call: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  fn: "owner()(address)"
  is: "0x8d704882266ce6AFfC5fec94e88Eca5Fc6442665"
  says: "the owner is this address"
  for:
  - evidence-2
- id: "ecrecover"
  source: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  file: "contracts/NativeBridge.sol"
  line: 498
  has: "return ecrecover(ethSignedMessageHash, v, r, s);"
  says: "the recovery is a plain ecrecover"
  for:
  - what
- id: "exec"
  source: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  file: "contracts/NativeBridge.sol"
  lines: [428, 429]
  has: "if (signatureCount[payload.txKey] >= threshold) {"
  says: "the transfer runs once the signature count reaches the threshold"
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- nativebridge-22af8321-rotate-signer-before-migrating
---

## What happens

This bridge pays out ETH when enough of its validators have each sent their own ECDSA signature of the transfer. A quantum attacker who derives those validators' keys can pay itself what the bridge holds. It holds no ETH at the block.

## Evidence

- [unLockTokenVL](https://etherscan.io/address/0x22af8321d324d27dfedcf9955f75f99c79e32895#code) requires the caller to be a validator whose ECDSA signature recovers to the caller.
- [addValidator](https://etherscan.io/address/0x22af8321d324d27dfedcf9955f75f99c79e32895#code) and removeValidator are owner-only.

## Reviewer notes

### Mechanism

Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to.

### Checks

- eth_getCode at block 26,700,000: 20,788 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x8d704882266ce6affc5fec94e88eca5fc6442665
- Sourcify and Etherscan (a Similar Match only) for 0x22af8321d324d27dfedcf9955f75f99c79e32895: not verified; Etherscan shows only a Similar Match of 0xf85f01af597cc2a2e5bc565a2b49b1d043f982fd, a lead
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
