---
id: l1erc1155predicate-99c22d16-signer-key
format: 2
title: "NFT bridge pays withdrawals on one validator's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key takes every token; the admin key can upgrade the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x99c22d16d63eb27326a66a9b3137aa83b2ed057f"
  name: "L1ERC1155Predicate"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x99c22d16d63eb27326a66a9b3137aa83b2ed057f#code
  proxy_of: "0xa484931797f2fb7093ba21042e1c23b3ea143f28"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum validator signatures."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xa484931797f2fb7093ba21042e1c23b3ea143f28"
  file: "contracts/bridge/L1/predicates/L1ERC1155Predicate.sol"
  line: 176
  has: "address signer = _messageHash.toEthSignedMessageHash().recover(_signatures[i]);"
  says: "each signature is recovered with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "valid"
  source: "0xa484931797f2fb7093ba21042e1c23b3ea143f28"
  file: "contracts/bridge/L1/predicates/L1ERC1155Predicate.sol"
  lines: [177, 178]
  has: "validValidator(signer)"
  says: "the signer must equal the listed validator and be a registry validator"
  for: [evidence-1, what, justification, action, notes]
- id: "threshold"
  source: "0xa484931797f2fb7093ba21042e1c23b3ea143f28"
  file: "contracts/bridge/L1/predicates/L1ERC1155Predicate.sol"
  line: 194
  has: "require(cumulativePower >= _powerThreshold"
  says: "the summed power must reach the threshold"
  for: [what, notes]
- id: "only-validator"
  call: "0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2"
  fn: "getValidators()((address,uint256)[])"
  is: [["0xb1c20e3d123e5e58e80e3256eba28c3369afbeb5", 80]]
  says: "the registry lists one validator"
  for: [evidence-2, what, notes]
- id: "power"
  call: "0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2"
  fn: "getPower(address)(uint256)"
  args: ["0xb1c20e3d123e5e58e80e3256eba28c3369afbeb5"]
  is: "80"
  says: "the validator has 80 power"
  for: [evidence-2, what, notes]
- id: "threshold-value"
  call: "0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2"
  fn: "consensusPowerThreshold()(uint256)"
  is: "80"
  says: "the threshold is 80"
  for: [evidence-2, what, notes]
- id: "do-upgrade"
  call: "0x99c22d16d63eb27326a66a9b3137aa83b2ed057f"
  data: "0x3659cfe6000000000000000000000000a484931797f2fb7093ba21042e1c23b3ea143f28"
  from: "0xce68a565c0f46c99ba5596cf369ddea741b677a5"
  is: "0x"
  says: "an upgrade passes when 0xce68…77a5 calls it"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0x99c22d16d63eb27326a66a9b3137aa83b2ed057f"
  data: "0x3659cfe6000000000000000000000000a484931797f2fb7093ba21042e1c23b3ea143f28"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: nFT bridge pays withdrawals on one validator's forgeable signature."
  claims: "9c0640cb9713b6efd92268ecb617515507c6d1cab6161e282f25cd04a8c34f62"
related:
- l1erc1155predicate-99c22d16-rotate-signer-before-migrating
---

## What happens

This bridge holds deposited ERC-1155 tokens and pays a withdrawal when registered validators with enough power sign with ECDSA. One validator has all the power needed. A quantum attacker who derives that key can sign withdrawals of every token to any address.

## Evidence

- [syncWithdraw](https://etherscan.io/address/0xa484931797f2fb7093ba21042e1c23b3ea143f28#code) recovers each signature with ECDSA and requires a registry validator.
- [Registry](https://etherscan.io/address/0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2#readProxyContract) gives its one validator 80 power, the whole threshold.

## Reviewer notes

### Mechanism

syncWithdraw (L1ERC1155Predicate.sol 165-196) recovers each signature with ECDSA, requires the validator named, a registry validator and summed power up to consensusPowerThreshold (80 of 80 held by one). The registry's admin key changes validators and authorises the upgrade. The last withdrawal was in block 23,311,926. The signed path is live: one validator holds all 80 power and syncWithdraw is open to any account. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 177 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xa484931797f2fb7093ba21042e1c23b3ea143f28
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- the verified source of 0xa484931797f2fb7093ba21042e1c23b3ea143f28 can upgrade: _authorizeUpgrade in L1ERC1155Predicate does not always revert
- Sourcify for 0x99c22d16d63eb27326a66a9b3137aa83b2ed057f: verified, name NormalProxy
- Sourcify for 0xa484931797f2fb7093ba21042e1c23b3ea143f28: verified, name L1ERC1155Predicate
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a second validator being needed: one holds the whole threshold.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
