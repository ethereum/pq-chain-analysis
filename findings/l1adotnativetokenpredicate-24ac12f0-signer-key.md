---
id: l1adotnativetokenpredicate-24ac12f0-signer-key
format: 2
title: "Bridge pays out its ETH on one validator's forgeable ECDSA signature"
status: confirmed
severity: MEDIUM
justification: "One forged key pays out the ETH; the admin key can upgrade the bridge and take the ETH out."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x24ac12f0593c67abde37ea05c42039cdcaf66da3"
  name: "L1AdotNativeTokenPredicate"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x24ac12f0593c67abde37ea05c42039cdcaf66da3#code
  proxy_of: "0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 6
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum validator signatures."
evidence_level: source
checks:
- id: "recover"
  source: "0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd"
  file: "contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol"
  line: 161
  has: "address signer = _messageHash.toEthSignedMessageHash().recover(_signatures[i]);"
  says: "each validator signature is recovered with ECDSA"
  for: [what, evidence-1, justification, action]
- id: "match"
  source: "0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd"
  file: "contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol"
  line: 162
  has: "require(signer == _currentValidators[i], \"Validator signature does not match.\");"
  says: "the recovered address must equal the validator named for it, or the withdrawal reverts"
  for: [evidence-1]
- id: "valid"
  source: "0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd"
  file: "contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol"
  line: 163
  has: "require(IBridgeRegistry(bridgeRegistry).validValidator(signer), \"Invalid validator\");"
  says: "the recovered address must be a valid validator of the bridge registry"
  for: [evidence-1]
- id: "power"
  source: "0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd"
  file: "contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol"
  line: 179
  has: "require(cumulativePower >= _powerThreshold"
  says: "the signing validators' power must reach the registry's threshold"
  for: [what, evidence-1]
- id: "pay"
  source: "0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd"
  file: "contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol"
  line: 90
  has: "(bool success, ) = to.call{ value: amount }(\"\");"
  says: "after the signatures pass, syncWithdraw sends the ETH to the recipient"
  for: [what, evidence-1]
- id: "deposit"
  source: "0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd"
  file: "contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol"
  line: 54
  has: "function deposit(address _l1Token) external payable {"
  says: "users deposit ETH into the bridge"
  for: [what]
- id: "recovery-fn"
  source: "0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd"
  file: "contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol"
  line: 48
  has: "function recovery(address _to) external requireMultisig {"
  says: "the admin key can send the bridge's ETH out without validator signatures"
  for: [evidence-3, justification]
- id: "registry"
  call: "0x24ac12f0593c67abde37ea05c42039cdcaf66da3"
  fn: "bridgeRegistry()(address)"
  is: "0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2"
  says: "the bridge registry this bridge asks"
  for: [evidence-2]
- id: "not-paused"
  call: "0x24ac12f0593c67abde37ea05c42039cdcaf66da3"
  fn: "isPaused()(bool)"
  is: false
  says: "withdrawals are not paused"
  for: [notes]
- id: "threshold"
  call: "0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2"
  fn: "consensusPowerThreshold()(uint256)"
  is: 80
  says: "the power threshold is 80"
  for: [what, evidence-2, justification]
- id: "v-valid"
  call: "0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2"
  fn: "validValidator(address)(bool)"
  args: ["0xb1c20e3d123e5e58e80e3256eba28c3369afbeb5"]
  is: true
  says: "0xb1c2… is a valid validator"
  for: [evidence-2]
- id: "v-power"
  call: "0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2"
  fn: "getPower(address)(uint256)"
  args: ["0xb1c20e3d123e5e58e80e3256eba28c3369afbeb5"]
  is: 80
  says: "that validator alone has power 80, the whole threshold"
  for: [what, evidence-2, justification]
- id: "multisig"
  call: "0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2"
  fn: "getMultisig()(address)"
  is: "0xce68a565c0f46c99ba5596cf369ddea741b677a5"
  says: "the registry's admin key"
  for: [evidence-3]
- id: "rotate"
  call: "0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2"
  data: "0x761c91c1000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b1c20e3d123e5e58e80e3256eba28c3369afbeb500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000050"
  from: "0xce68a565c0f46c99ba5596cf369ddea741b677a5"
  is: "0x"
  says: "modifyValidators succeeds when the admin key calls it"
  for: [evidence-3]
- id: "rotate-guard"
  call: "0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2"
  data: "0x761c91c1000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b1c20e3d123e5e58e80e3256eba28c3369afbeb500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000050"
  from: "0xb1c20e3d123e5e58e80e3256eba28c3369afbeb5"
  reverts_with: "Multisig required"
  says: "anyone else, the validator included, cannot change the validators"
  for: [evidence-3]
- id: "tx"
  tx: "0xd60285592b0e5ab2095a45c56d20995afccb0794b7e8fb56c0074a51f0f7b64a"
  to: "0x24ac12f0593c67abde37ea05c42039cdcaf66da3"
  ok: true
  says: "a successful syncWithdraw to this bridge"
  for: [what]
- id: "balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x24ac12f0593c67abde37ea05c42039cdcaf66da3"]
  is: 4100000000000000
  says: "the bridge holds 0.0041 ETH"
  for: [what]
- id: "upgrade"
  call: "0x24ac12f0593c67abde37ea05c42039cdcaf66da3"
  data: "0x3659cfe60000000000000000000000009e0d74becd397d2e0b0cb0f84312cedbb12494fd"
  from: "0xce68a565c0f46c99ba5596cf369ddea741b677a5"
  is: "0x"
  says: "an upgrade passes when 0xce68…77a5 calls it"
  for: [evidence-3, justification, action, notes]
- id: "upgrade-other"
  call: "0x24ac12f0593c67abde37ea05c42039cdcaf66da3"
  data: "0x3659cfe60000000000000000000000009e0d74becd397d2e0b0cb0f84312cedbb12494fd"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [evidence-3, justification, action, notes]
- id: "no-receive"
  source: "0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd"
  file: "contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol"
  line: 45
  has: "revert(\"Not supported\");"
  says: "plain ETH transfers are refused, so the ETH held comes from deposits"
  for: [whose]
- id: "signed-pay"
  call: "0x24ac12f0593c67abde37ea05c42039cdcaf66da3"
  data: "0x051d92bb000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d2431ca38735c2fd438e2caa23f094191d89675b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004107aea07e84aa4dbddba376bc1f210713a1b1dd2fdd35b90e04b03e085722fce67467f8eb7b556282b1a67148d761e73e318c61b56e7fd4b5b2425cbd9cfa97c01c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000cafe000000000000000000000000000000000000000000000000000000003ade68b100000000000000000000000000000000000000000000000000000000000000000000000000000000000000001dc3c4c51174dcf2f170d0e032616de197194ff3000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000e90eda3944000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2": {"stateDiff": {"0x7fb4302e8e91f9110a6554c2c0a24601252c2a42c2220ca988efcfe399914308": "0x000000000000000000000000d2431ca38735c2fd438e2caa23f094191d89675b", "0xf658dacd43d45d9927810fb610dde9aa2f68f8499060fc59ae6cb9a45451e60b": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  is: "0x"
  says: "a syncWithdraw of all the bridge's ETH to 0x...beef, signed by a test key put in the registry as the validator with power 80, passes"
  for: [what, evidence-1, justification]
- id: "signed-pay-refused"
  call: "0x24ac12f0593c67abde37ea05c42039cdcaf66da3"
  data: "0x051d92bb000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d2431ca38735c2fd438e2caa23f094191d89675b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004107aea07e84aa4dbddba376bc1f210713a1b1dd2fdd35b90e04b03e085722fce67467f8eb7b556282b1a67148d761e73e318c61b56e7fd4b5b2425cbd9cfa97c01c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000cafe000000000000000000000000000000000000000000000000000000003ade68b100000000000000000000000000000000000000000000000000000000000000000000000000000000000000001dc3c4c51174dcf2f170d0e032616de197194ff3000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000e90eda3944000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Invalid validator"
  says: "the same withdrawal is refused while the test key is not a validator"
  for: [what, evidence-1]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa28-c532-748a-bf58-95125984e053, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed-pay pays all the ETH on one test key in the registry with power 80 and signed-pay-refused refuses it otherwise; threshold and v-power read 80 of 80; upgrade shows the admin key upgrades"
  claims: "97f74b9d2a45a35a375f14f5c9ce53994923d7cc43a8026bdd905aeab0db47bf"
related:
- l1adotnativetokenpredicate-24ac12f0-rotate-signer-before-migrating
---

## What happens

This bridge holds deposited ETH and pays a withdrawal when registered validators with enough power sign it with ECDSA. One validator has all the power needed. A quantum attacker who derives that key can sign withdrawals of all the ETH to any address.

## Evidence

- [syncWithdraw](https://etherscan.io/address/0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd#code) recovers each validator's signature with ECDSA, checks its power and sends the ETH.
- In the [registry](https://etherscan.io/address/0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2) one validator holds 80 of the 80 power needed.
- The [admin key](https://etherscan.io/address/0xce68a565c0f46c99ba5596cf369ddea741b677a5) can upgrade the bridge and replace the validator.

## Reviewer notes

### Mechanism

syncWithdraw (L1AdotNativeTokenPredicate.sol 63-94) calls _checkValidatorSignatures (149-181): ECDSA.recover, equality with the validator named, validValidator and getPower of the registry, summed to consensusPowerThreshold (80). Then it sends the ETH: one test key put in the registry as the validator with power 80 signs a withdrawal of all of it. The registry's admin key changes validators, upgrades the bridge and can take the ETH out with recovery. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 177 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- the verified source of 0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd can upgrade: _authorizeUpgrade in L1AdotNativeTokenPredicate does not always revert
- Sourcify for 0x24ac12f0593c67abde37ea05c42039cdcaf66da3: verified, name NormalProxy
- Sourcify for 0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd: verified, name L1AdotNativeTokenPredicate
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $6
- Ruled out: a second validator being needed: one holds the whole threshold.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: checked by a second reader with a withdrawal signed by a test key; MEDIUM kept.
