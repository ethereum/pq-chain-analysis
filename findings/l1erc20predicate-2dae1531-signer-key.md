---
id: l1erc20predicate-2dae1531-signer-key
format: 2
title: "Token bridge releases deposits on one validator's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key releases the tokens; the admin key can upgrade the bridge and take them out."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x2dae1531a709bdf1b1912831864790998589f830"
  name: "L1ERC20Predicate"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2dae1531a709bdf1b1912831864790998589f830#code
  proxy_of: "0x1a41f2e08d99e28b48667ca81c3470a42e13133f"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum validator signatures."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x1a41f2e08d99e28b48667ca81c3470a42e13133f"
  file: "contracts/bridge/L1/predicates/L1ERC20Predicate.sol"
  line: 182
  has: "address signer = _messageHash.toEthSignedMessageHash().recover(_signatures[i]);"
  says: "each signature is recovered with ECDSA"
  for: [what, evidence-1, justification, action]
- id: "listed"
  source: "0x1a41f2e08d99e28b48667ca81c3470a42e13133f"
  file: "contracts/bridge/L1/predicates/L1ERC20Predicate.sol"
  lines: [183, 184]
  has: "validValidator(signer)"
  says: "the recovered address must match the listed validator and be registered"
  for: [evidence-1]
- id: "power"
  source: "0x1a41f2e08d99e28b48667ca81c3470a42e13133f"
  file: "contracts/bridge/L1/predicates/L1ERC20Predicate.sol"
  line: 200
  has: "require(cumulativePower >= _powerThreshold"
  says: "the summed power must reach the threshold"
  for: [what, evidence-1]
- id: "release"
  source: "0x1a41f2e08d99e28b48667ca81c3470a42e13133f"
  file: "contracts/bridge/L1/predicates/L1ERC20Predicate.sol"
  line: 98
  has: "IERC20(l1Token).safeTransfer(to, amount);"
  says: "after the signature check, syncWithdraw sends the tokens to the recipient"
  for: [what, evidence-1, whose]
- id: "deposit"
  source: "0x1a41f2e08d99e28b48667ca81c3470a42e13133f"
  file: "contracts/bridge/L1/predicates/L1ERC20Predicate.sol"
  line: 163
  has: "IERC20(_l1Token).safeTransferFrom(_from, address(this), _amount);"
  says: "the bridge holds tokens that users deposit"
  for: [what, whose]
- id: "threshold"
  call: "0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2"
  fn: "consensusPowerThreshold()(uint256)"
  is: 80
  says: "the registry's threshold is 80"
  for: [evidence-2, what]
- id: "validators"
  call: "0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2"
  fn: "getValidators()((address,uint256)[])"
  is: [["0xb1c20e3d123e5e58e80e3256eba28c3369afbeb5", 80]]
  says: "one validator holds power 80"
  for: [what, evidence-2, justification]
- id: "paused"
  call: "0x2dae1531a709bdf1b1912831864790998589f830"
  fn: "isPaused()(bool)"
  is: false
  says: "the bridge is not paused"
  for: [notes]
- id: "registry"
  call: "0x2dae1531a709bdf1b1912831864790998589f830"
  fn: "bridgeRegistry()(address)"
  is: "0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2"
  says: "the bridge reads its validators from this registry"
  for: [evidence-2]
- id: "multisig"
  call: "0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2"
  fn: "getMultisig()(address)"
  is: "0xce68a565c0f46c99ba5596cf369ddea741b677a5"
  says: "the registry's multisig address"
  for: [evidence-3]
- id: "multisig-ok"
  call: "0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2"
  data: "0x761c91c10000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xce68a565c0f46c99ba5596cf369ddea741b677a5"
  is: "0x"
  says: "a call to modifyValidators from the registry's multisig is accepted"
  for: [evidence-3]
- id: "gate"
  call: "0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2"
  fn: "removeValidators(address[])()"
  args: [[]]
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "Multisig required"
  says: "another caller is refused"
  for: [evidence-3]
- id: "do-upgrade"
  call: "0x2dae1531a709bdf1b1912831864790998589f830"
  data: "0x3659cfe60000000000000000000000001a41f2e08d99e28b48667ca81c3470a42e13133f"
  from: "0xce68a565c0f46c99ba5596cf369ddea741b677a5"
  is: "0x"
  says: "an upgrade passes when 0xce68…77a5 calls it"
  for: [evidence-3, justification, action, notes]
- id: "do-upgrade-other"
  call: "0x2dae1531a709bdf1b1912831864790998589f830"
  data: "0x3659cfe60000000000000000000000001a41f2e08d99e28b48667ca81c3470a42e13133f"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [evidence-3, justification, action, notes]
- id: "forge-withdraw"
  call: "0x2dae1531a709bdf1b1912831864790998589f830"
  data: "0x051d92bb000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d2431ca38735c2fd438e2caa23f094191d89675b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000417700bf3cc193ab7fea23c92e4e5abd6a0df1241639b1891b278f3582384b21321aaa777add6a18bfa679920ebdcf14fb1eca894e977346779245bbd245743e9d1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000001092000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000096e92ba889653bb694f0815b3eaa6aa116966a12000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000001e8480"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2": {"stateDiff": {"0x7fb4302e8e91f9110a6554c2c0a24601252c2a42c2220ca988efcfe399914308": "0x000000000000000000000000d2431ca38735c2fd438e2caa23f094191d89675b", "0xf658dacd43d45d9927810fb610dde9aa2f68f8499060fc59ae6cb9a45451e60b": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  is: "0x"
  says: "a withdrawal of all its 2 USDT to another address, signed by a test key set as the registry's validator, goes through"
  for: [what, evidence-1, evidence-2, justification, notes]
- id: "forge-withdraw-refused"
  call: "0x2dae1531a709bdf1b1912831864790998589f830"
  data: "0x051d92bb000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d2431ca38735c2fd438e2caa23f094191d89675b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000417700bf3cc193ab7fea23c92e4e5abd6a0df1241639b1891b278f3582384b21321aaa777add6a18bfa679920ebdcf14fb1eca894e977346779245bbd245743e9d1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000001092000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000096e92ba889653bb694f0815b3eaa6aa116966a12000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000001e8480"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Invalid validator"
  says: "the same withdrawal reverts with Invalid validator while the test key is not registered"
  for: [what, evidence-1]
- id: "first-deposit"
  tx: "0xe4d7976fde6d9e636d32e2cd6752f174f4b77850c3c817828b0c7274ff75f10a"
  to: "0x2dae1531a709bdf1b1912831864790998589f830"
  ok: true
  says: "its 2 USDT came in block 20,330,745 by a user's deposit call"
  for: [whose]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa28-c532-748a-bf58-95125984e053, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim has a passing check: forge-withdraw pays its 2 USDT on one test key set as the registry's validator and forge-withdraw-refused reverts otherwise; first-deposit shows a user's deposit; MEDIUM by step 3 (an upgrade)."
  claims: "ec31e7d6bbc582bfa8cd39185cfa8e6608007621641164d04abd2e67f1309140"
related:
- l1erc20predicate-2dae1531-rotate-signer-before-migrating
---

## What happens

This bridge holds deposited tokens and releases them when registered validators with enough power sign with ECDSA. One validator has all the power needed. A quantum attacker who derives that key can sign withdrawals of all of them to any address.

## Evidence

- [syncWithdraw](https://etherscan.io/address/0x1a41f2e08d99e28b48667ca81c3470a42e13133f#code) recovers each validator's signature with ECDSA, checks its power and sends the tokens.
- In the [registry](https://etherscan.io/address/0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2) one validator holds 80 of the 80 power needed.
- The [admin key](https://etherscan.io/address/0xce68a565c0f46c99ba5596cf369ddea741b677a5) can upgrade the bridge and replace the validator.

## Reviewer notes

### Mechanism

syncWithdraw (L1ERC20Predicate.sol 71-101) decodes the order and calls _checkValidatorSignatures (171-202): ECDSA.recover, equality with the validator named, validValidator and power of the registry, summed to consensusPowerThreshold (80). Then it sends the tokens (98). The registry's admin key changes validators, upgrades the bridge and can take tokens out with recovery (52-60). Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 177 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x1a41f2e08d99e28b48667ca81c3470a42e13133f
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- the verified source of 0x1a41f2e08d99e28b48667ca81c3470a42e13133f can upgrade: _authorizeUpgrade in L1ERC20Predicate does not always revert
- Sourcify for 0x2dae1531a709bdf1b1912831864790998589f830: verified, name NormalProxy
- Sourcify for 0x1a41f2e08d99e28b48667ca81c3470a42e13133f: verified, name L1ERC20Predicate
- value at block 26,700,000: 0.00 ETH + 1 priced token = $2
- Ruled out: a second validator being needed: one holds the whole threshold.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at MEDIUM; one test key set as the registry's validator signs a withdrawal of the 2 USDT a user deposited.
