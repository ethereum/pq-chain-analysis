---
id: settler-8be430d2-signer-key
format: 2
title: "Mimic's settler runs swaps on two forgeable operator signatures"
status: confirmed
severity: MEDIUM
justification: "Forged operator keys settle users' intents on bad terms; the owner can upgrade the settler."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x8be430d29a2c5692f9345a28506b849c6a99edaa"
  name: "Settler"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8be430d29a2c5692f9345a28506b849c6a99edaa#code
  proxy_of: "0x4773878c6cb3a1318a8c8d97edab3cc38320e9ce"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xff7723f03958b0e457b132657849b62811d53ae3"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the settler to check post-quantum validator and proposal signatures."
evidence_level: source
checks:
- id: "team"
  source: "0x4773878c6cb3a1318a8c8d97edab3cc38320e9ce"
  file: "contracts/Settler.sol"
  line: 95
  has: "__EIP712_init('Mimic Protocol Settler', '1');"
  says: "the settler's own EIP-712 domain names Mimic Protocol"
  for: [what]
- id: "val-rec"
  source: "0x4773878c6cb3a1318a8c8d97edab3cc38320e9ce"
  file: "contracts/Settler.sol"
  line: 469
  has: "address validator = ECDSA.recover(typedDataHash, intent.validations[i]);"
  says: "each validation is recovered with ECDSA"
  for: [evidence-1, what, justification, action]
- id: "val-cmp"
  source: "0x4773878c6cb3a1318a8c8d97edab3cc38320e9ce"
  file: "contracts/Settler.sol"
  lines: [474, 475]
  has: "bool isValidatorNotAllowed = !IController(controller).isValidatorAllowed(validator); if (isValidatorNotAllowed) revert SettlerValidatorNotAllowed(validator);"
  says: "a recovered validator not in the controller's list makes the execution revert"
  for: [evidence-1, what]
- id: "minv"
  source: "0x4773878c6cb3a1318a8c8d97edab3cc38320e9ce"
  file: "contracts/Settler.sol"
  lines: [458, 463]
  has: "uint8 minValidations = IController(controller).minValidations();"
  says: "the number of validations required comes from the controller"
  for: [what]
- id: "minv-call"
  call: "0x6002825babc837776a08799404fa55f15dceda6b"
  fn: "minValidations()(uint8)"
  is: 1
  says: "the controller requires at least one validation at the block"
  for: [what]
- id: "sig-rec"
  source: "0x4773878c6cb3a1318a8c8d97edab3cc38320e9ce"
  file: "contracts/Settler.sol"
  line: 478
  has: "address signer = ECDSA.recover(_hashTypedDataV4(proposal.hash(intent, _msgSender())), signature);"
  says: "the proposal signature is recovered with ECDSA"
  for: [evidence-1, what, justification, action]
- id: "sig-cmp"
  source: "0x4773878c6cb3a1318a8c8d97edab3cc38320e9ce"
  file: "contracts/Settler.sol"
  lines: [479, 480]
  has: "bool isProposalSignerNotAllowed = !IController(controller).isProposalSignerAllowed(signer) && !simulated; if (isProposalSignerNotAllowed) revert SettlerProposalSignerNotAllowed(signer);"
  says: "a recovered proposal signer not in the controller's list makes a real execution revert"
  for: [evidence-1, what]
- id: "ctrl"
  call: "0x8be430d29a2c5692f9345a28506b849c6a99edaa"
  fn: "controller()(address)"
  is: "0x6002825babc837776a08799404fa55f15dceda6b"
  says: "this settler uses controller 0x6002825b"
  for: [evidence-2, what]
- id: "ctrl-owner"
  call: "0x6002825babc837776a08799404fa55f15dceda6b"
  fn: "owner()(address)"
  is: "0x3a0ce8115b4913f42c4928d6bc3f554e9a81468b"
  says: "the controller's owner is 0x3a0ce811"
  for: [evidence-2, what]
- id: "proxy-admin"
  storage: "0x8be430d29a2c5692f9345a28506b849c6a99edaa"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000ff7723f03958b0e457b132657849b62811d53ae3"
  says: "the proxy's admin contract is 0xff77…3ae3"
  for: [justification, action, notes]
- id: "upgrader"
  call: "0xff7723f03958b0e457b132657849b62811d53ae3"
  fn: "owner()(address)"
  is: "0xf568444ea82f6f8b638ab9196be745554a51ca6b"
  says: "the admin contract's owner is 0xf568…ca6b"
  for: [justification, action, notes]
- id: "do-upgrade"
  call: "0xff7723f03958b0e457b132657849b62811d53ae3"
  data: "0x9623609d0000000000000000000000008be430d29a2c5692f9345a28506b849c6a99edaa0000000000000000000000004773878c6cb3a1318a8c8d97edab3cc38320e9ce00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0xf568444ea82f6f8b638ab9196be745554a51ca6b"
  is: "0x"
  says: "an upgrade of this proxy passes when 0xf568…ca6b calls the admin contract"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0xff7723f03958b0e457b132657849b62811d53ae3"
  data: "0x9623609d0000000000000000000000008be430d29a2c5692f9345a28506b849c6a99edaa0000000000000000000000004773878c6cb3a1318a8c8d97edab3cc38320e9ce00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
- id: "whose-swap"
  source: "0x4773878c6cb3a1318a8c8d97edab3cc38320e9ce"
  file: "contracts/Settler.sol"
  line: 309
  has: "_transferFrom(tokenIn.token, operation.user, swapProposal.executor, tokenIn.amount, isSmartAccount);"
  says: "an executed swap moves the user's own tokens"
  for: [whose]
- id: "whose-pull"
  source: "0x4773878c6cb3a1318a8c8d97edab3cc38320e9ce"
  file: "contracts/Settler.sol"
  line: 667
  has: "IERC20(token).safeTransferFrom(from, to, amount);"
  says: "tokens are pulled from the user's account at execution"
  for: [whose]
- id: "rot-v"
  call: "0x6002825babc837776a08799404fa55f15dceda6b"
  data: "0x84aaa224000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x3a0ce8115b4913f42c4928d6bc3f554e9a81468b"
  is: "0x"
  says: "setAllowedValidators([0x...beef], [true]) passes when the controller's owner sends it"
  for: [evidence-2]
- id: "rot-v-other"
  call: "0x6002825babc837776a08799404fa55f15dceda6b"
  data: "0x84aaa224000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead"
  says: "the same call from another account reverts as not the owner"
  for: [evidence-2]
- id: "rot-p"
  call: "0x6002825babc837776a08799404fa55f15dceda6b"
  data: "0x090de7df000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x3a0ce8115b4913f42c4928d6bc3f554e9a81468b"
  is: "0x"
  says: "setAllowedProposalSigners([0x...beef], [true]) passes when the controller's owner sends it"
  for: [evidence-2]
- id: "rot-p-other"
  call: "0x6002825babc837776a08799404fa55f15dceda6b"
  data: "0x090de7df000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead"
  says: "the same call from another account reverts as not the owner"
  for: [evidence-2]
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
  note: "tools/verify_card.py, another model, from --prepare: execute needs validations (469-475) and a proposal signature (478-480) recovered with ECDSA against the controller's lists, which its owner sets; the admin's owner upgrades the settler"
  claims: "9e8c33f5280eea1e5513be6b20e107ce1f2d4f4d570b34679fabeeea97c91d4b"
related:
- settler-8be430d2-rotate-signer-before-migrating
---

## What happens

This contract swaps users' tokens on intents that a validator and a proposal signer approved with ECDSA, sent by an allowed solver. A quantum attacker who derives these operator keys can settle users' open intents at the worst price they allow.

## Evidence

- [_validateIntent](https://etherscan.io/address/0x4773878c6cb3a1318a8c8d97edab3cc38320e9ce#code) recovers each validation and the proposal signature with ECDSA and checks the controller's allow lists.
- The [controller](https://etherscan.io/address/0x6002825babc837776a08799404fa55f15dceda6b#code)'s owner replaces these keys with setAllowedValidators and setAllowedProposalSigners.

## Reviewer notes

### Mechanism

execute (onlySolver) calls _validateIntent, which recovers each validation (469) and the proposal signature (478) with ECDSA and asks the controller's lists; minValidations is 1. The user's own intent bounds each swap. The controller's owner keeps the lists of solvers, validators and signers. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 1,338 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x4773878c6cb3a1318a8c8d97edab3cc38320e9ce
- EIP-1967 admin slot at block 26,700,000: 0xff7723f03958b0e457b132657849b62811d53ae3
- Etherscan for 0x8be430d29a2c5692f9345a28506b849c6a99edaa: verified, name Proxy
- Etherscan for 0x4773878c6cb3a1318a8c8d97edab3cc38320e9ce: verified, name Settler
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: taking tokens without an intent: the settler moves only what a user's intent names.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read again for #5237 (skylenet): the controller's setters are backed by calls from its owner, since their source is only on one explorer; each swap is bounded by the user's own intent and the upgrade is the fix, so MEDIUM stands.
