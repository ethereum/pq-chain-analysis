---
id: inboxvalidatormanager-c343a705-signer-quorum
format: 2
title: "Message inbox accepts checkpoints on four of six forgeable keys"
status: confirmed
severity: MEDIUM
justification: "Four forged keys fake any message; the owner can replace the validators by a direct call."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8"
  name: "InboxValidatorManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x12c5ab61fe17df9c65739dba73df294708f78d23"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a validator manager that checks post-quantum signatures and point the inbox at it."
evidence_level: source
checks:
- id: "recover"
  source: "0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8"
  file: "InboxValidatorManager.sol"
  has: "return ECDSA.recover(ECDSA.toEthSignedMessageHash(_digest), _signature);"
  says: "the whole function that recovers a checkpoint signer ends in ECDSA.recover over the digest and the signature"
  lines: [3322, 3331]
  for: [what, justification, action, notes]
- id: "quorum-fn"
  source: "0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8"
  file: "InboxValidatorManager.sol"
  has: "function isQuorum("
  says: "isQuorum header"
  line: 3263
  for: [evidence-1]
- id: "quorum-count"
  source: "0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8"
  file: "InboxValidatorManager.sol"
  has: "if (isValidator(_signer)) {"
  says: "isQuorum recovers each signer, counts the ones that are validators and compares the count with the threshold"
  lines: [3263, 3294]
  for: [evidence-1, what, justification, action, notes]
- id: "process-q"
  source: "0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8"
  file: "InboxValidatorManager.sol"
  has: "require(isQuorum(_root, _index, _signatures), \"!quorum\");"
  says: "process requires isQuorum before it submits the message to the inbox"
  lines: [3935, 3946]
  for: [what, notes]
- id: "enroll-fn"
  source: "0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8"
  file: "InboxValidatorManager.sol"
  has: "function enrollValidator(address _validator) external onlyOwner {"
  says: "enrollValidator header with its owner guard"
  line: 3213
  for: [evidence-2, justification, notes]
- id: "unenroll-fn"
  source: "0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8"
  file: "InboxValidatorManager.sol"
  has: "function unenrollValidator(address _validator) external onlyOwner {"
  says: "unenrollValidator header with its owner guard"
  line: 3222
  for: [evidence-2, justification, notes]
- id: "enroll-guard"
  call: "0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8"
  fn: "enrollValidator(address)"
  args: ["0x0000000000000000000000000000000000000002"]
  from: "0x0000000000000000000000000000000000000001"
  reverts_with: "Ownable: caller is not the owner"
  says: "a non-owner caller is refused by enrollValidator"
  for: [evidence-2, justification]
- id: "unenroll-guard"
  call: "0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8"
  fn: "unenrollValidator(address)"
  args: ["0x013d01a570b5cfa19032c5176488b5824e225a6b"]
  from: "0x0000000000000000000000000000000000000001"
  reverts_with: "Ownable: caller is not the owner"
  says: "a non-owner caller is refused by unenrollValidator"
  for: [evidence-2, justification]
- id: "threshold"
  call: "0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8"
  fn: "threshold()(uint256)"
  is: 4
  says: "the threshold reads 4"
  for: [what, notes]
- id: "count"
  call: "0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8"
  fn: "validatorCount()(uint256)"
  is: 6
  says: "six validators are enrolled"
  for: [what]
- id: "isval0"
  call: "0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8"
  fn: "isValidator(address)(bool)"
  args: ["0x013d01a570b5cfa19032c5176488b5824e225a6b"]
  is: true
  says: "validator 1 is enrolled"
  for: [what]
- id: "isval1"
  call: "0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8"
  fn: "isValidator(address)(bool)"
  args: ["0x15328b90afd81f27799808fe33c6c7245163e74b"]
  is: true
  says: "validator 2 is enrolled"
  for: [what]
- id: "isval2"
  call: "0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8"
  fn: "isValidator(address)(bool)"
  args: ["0x417fe403198c7d817a4fcd8cd59d8d7421626296"]
  is: true
  says: "validator 3 is enrolled"
  for: [what]
- id: "isval3"
  call: "0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8"
  fn: "isValidator(address)(bool)"
  args: ["0x24f9004c3e02c8c354881685b221cad8faf4d9b0"]
  is: true
  says: "validator 4 is enrolled"
  for: [what]
- id: "isval4"
  call: "0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8"
  fn: "isValidator(address)(bool)"
  args: ["0x7e303dac8b6b24cac10b6f032e0ef373a1d80299"]
  is: true
  says: "validator 5 is enrolled"
  for: [what]
- id: "isval5"
  call: "0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8"
  fn: "isValidator(address)(bool)"
  args: ["0x73c7d898546a6c595ca7c32d52aa45d75f428a7d"]
  is: true
  says: "validator 6 is enrolled"
  for: [what]
- id: "name"
  source: "0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8"
  file: "InboxValidatorManager.sol"
  has: "contract InboxValidatorManager is MultisigValidatorManager {"
  says: "the contract declaration"
  line: 3902
  for: [name]
- id: "owner"
  call: "0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8"
  fn: "owner()(address)"
  is: "0x12c5ab61fe17df9c65739dba73df294708f78d23"
  says: "the owner at the block is 0x12c5ab61"
  for: [justification, notes]
- id: "owner-threshold"
  call: "0x12c5ab61fe17df9c65739dba73df294708f78d23"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the owner Safe needs three signatures"
  for: [notes]
- id: "owner-owners"
  call: "0x12c5ab61fe17df9c65739dba73df294708f78d23"
  fn: "getOwners()(address[])"
  is: ["0x5b73a98165778bcce72979b4ee3facdb31728b8e", "0x9d2871cbf06a0086ab0e47796754a4535bddb051", "0xef1b57c8af42898b01cb130568171e29ef6587d7", "0x483fd7284a696343fec0819ddf2cf7e06e8a06e5", "0x003ddd9eeab62013b7332ab4cc6b10077a8ca961", "0xc4b745d7c0574e28bc641608a0a36c7aea1632a2"]
  says: "the owner Safe has six signers"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show four of six ECDSA validators pass a checkpoint and a 3-of-6 owner Safe replaces them; MEDIUM fits one team fixing it."
  claims: "69e20251b986017a883724816ba8761d00f3c96cda6a94ea9a4098fb7ffcb34e"
related:
- inboxvalidatormanager-c343a705-rotate-signer-before-migrating
---

## What happens

This contract submits messages to a cross-chain inbox when four of its six validators sign a checkpoint with ECDSA. A quantum attacker who derives four keys can submit any message to the contracts that trust the inbox.

## Evidence

- [isQuorum](https://etherscan.io/address/0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8#code) counts the signers that recover to enrolled validators and compares the count with the threshold.
- [enrollValidator](https://etherscan.io/address/0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8#code) and unenrollValidator replace validators, and a non-owner caller is refused.

## Reviewer notes

### Mechanism

process requires isQuorum, which recovers each signature with ECDSA, counts enrolled validators and compares the count with the threshold (4); then it hands the message to the inbox. enrollValidator and unenrollValidator are the owner's. Not a proxy. The owner is a Safe that needs three of its six signers. Rated MEDIUM (exposure rubric, step 3): a new contract; the owner controls the set meanwhile.

### Checks

- eth_getCode at block 26,700,000: 6,088 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x12c5ab61fe17df9c65739dba73df294708f78d23
- Sourcify for 0xc343a7054838fe9f249d7e3ec1fa6f1d108694b8: verified, name InboxValidatorManager
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: one validator being enough: four are needed.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed MEDIUM: one team's Safe replaces the validators.
