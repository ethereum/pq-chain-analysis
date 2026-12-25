---
id: validatorsregistry-bcba1f21-signer-quorum
format: 2
title: "State registry approves updates on forgeable validator signatures"
status: confirmed
severity: MEDIUM
justification: "Forged keys pass a false state; the code is fixed, but validators signed in 2026 and can act."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xbcba1f21ca212f63f71536128d9e574dc3ae28d9"
  name: "ValidatorsRegistry"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbcba1f21ca212f63f71536128d9e574dc3ae28d9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x9a59b249b6ea7aad4a51dca08406ce0a1d6f3b01"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the validators close the bridge or move it to a registry that checks post-quantum signatures."
evidence_level: source
checks:
- id: "recover"
  source: "0xbcba1f21ca212f63f71536128d9e574dc3ae28d9"
  file: "contracts/ValidatorsRegistry.sol"
  line: 82
  has: "address signer = ECDSA.recover(messageHash, signatures[i]);"
  says: "each update signature is recovered with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "weight"
  source: "0xbcba1f21ca212f63f71536128d9e574dc3ae28d9"
  file: "contracts/ValidatorsRegistry.sol"
  lines: [83, 84]
  has: "require(signerWeight > 0, \"Invalid signer\");"
  says: "the recovered address must hold a stored validator weight"
  for: [evidence-1, what, justification, action, notes]
- id: "quorum"
  source: "0xbcba1f21ca212f63f71536128d9e574dc3ae28d9"
  file: "contracts/ValidatorsRegistry.sol"
  lines: [91, 98]
  has: "if (weight > (totalWeight * 2 / 3)) {"
  says: "the signers must hold more than two thirds of the weight, or more than getQuorum"
  for: [evidence-1, what, notes]
- id: "quorum-now"
  call: "0xbcba1f21ca212f63f71536128d9e574dc3ae28d9"
  fn: "getQuorum()(uint256)"
  is: "16666666666666666666666666"
  says: "at the block the quorum is one third of the total weight of 5e25"
  for: [evidence-1, what, notes]
- id: "setval"
  source: "0xbcba1f21ca212f63f71536128d9e574dc3ae28d9"
  file: "contracts/ValidatorsRegistry.sol"
  lines: [29, 57]
  has: "function setValidators(bytes calldata newValidatorsBytes) onlyOwner external {"
  says: "the owner replaces a validator's address by id"
  for: [evidence-2, justification]
- id: "owner"
  call: "0xbcba1f21ca212f63f71536128d9e574dc3ae28d9"
  fn: "owner()(address)"
  is: "0x9a59b249b6ea7aad4a51dca08406ce0a1d6f3b01"
  says: "the registry's owner is the update manager"
  for: [evidence-2, justification, notes]
- id: "um-verifier"
  call: "0x9a59b249b6ea7aad4a51dca08406ce0a1d6f3b01"
  fn: "updateVerifier()(address)"
  is: "0xbcba1f21ca212f63f71536128d9e574dc3ae28d9"
  says: "the update manager checks its updates with this registry"
  for: [what, justification]
- id: "um-verify"
  source: "0x9a59b249b6ea7aad4a51dca08406ce0a1d6f3b01"
  file: "contracts/UpdateManager.sol"
  line: 52
  has: "updateVerifier.verifyUpdate(blockNum, stateRoot, _chainId, newValidators, _proofVerifier, _updateVerifier, _exitAdmin, signatures);"
  says: "every update is verified by the registry's signature check before it takes effect"
  for: [evidence-2, what, notes]
- id: "um-update"
  source: "0x9a59b249b6ea7aad4a51dca08406ce0a1d6f3b01"
  file: "contracts/UpdateManager.sol"
  lines: [67, 69]
  has: "updateVerifier.setValidators(newValidators);"
  says: "a verified update can install new validators"
  for: [evidence-2, justification, notes]
- id: "bridge-oracle"
  call: "0xb903716b3dd10b0115e93eb29d8eb99e23336387"
  fn: "stateOracle()(address)"
  is: "0xb1703ad070241c862be4053dd9c8440e689c5df9"
  says: "the bridge reads the state oracle the update manager writes"
  for: [what, whose]
- id: "bridge-claim"
  source: "0xb903716b3dd10b0115e93eb29d8eb99e23336387"
  file: "contracts/TokenDeposit.sol"
  lines: [71, 79]
  has: "IERC20(token).safeTransfer(msg.sender, amount);"
  says: "the bridge pays users' claims proven against the oracle's state"
  for: [what, whose]
- id: "recent"
  tx: "0xec43f1dabfa0b525ae82bfb6c9276f041d95ff5b9fbe3302683bd3c237bb46d0"
  ok: true
  says: "the last signed update, in block 24,867,873"
  for: [evidence-3, justification, action, notes]
- id: "oracle-time"
  call: "0xb1703ad070241c862be4053dd9c8440e689c5df9"
  fn: "lastUpdateTime()(uint256)"
  is: 1776047459
  says: "the oracle's last update time is the timestamp of block 24,867,873 (2026-04-13)"
  for: [evidence-3, justification, notes]
- id: "weight-1"
  call: "0xbcba1f21ca212f63f71536128d9e574dc3ae28d9"
  fn: "validatorWeight(address)(uint256)"
  args: ["0xfc585f049f5b43a213785590fd8a995e7d3a3c3c"]
  is: 5000000000000000000000000
  says: "validator 1 holds a tenth of the total weight of 5e25"
  for: [notes]
- id: "last-id"
  call: "0xbcba1f21ca212f63f71536128d9e574dc3ae28d9"
  fn: "lastValidatorId()(uint256)"
  is: 10
  says: "the registry has ten validator ids"
  for: [notes]
- id: "bridge-owner"
  call: "0xb903716b3dd10b0115e93eb29d8eb99e23336387"
  fn: "owner()(address)"
  is: "0x9a59b249b6ea7aad4a51dca08406ce0a1d6f3b01"
  says: "the bridge's owner is the update manager"
  for: [justification, notes]
- id: "um-sets-verifier"
  source: "0x9a59b249b6ea7aad4a51dca08406ce0a1d6f3b01"
  file: "contracts/UpdateManager.sol"
  line: 57
  has: "provingContract.setProofVerifier(_proofVerifier);"
  says: "a verified update sets the bridge's proof verifier"
  for: [justification, notes]
- id: "um-sets-exit"
  source: "0x9a59b249b6ea7aad4a51dca08406ce0a1d6f3b01"
  file: "contracts/UpdateManager.sol"
  line: 60
  has: "provingContract.setExitAdministrator(_exitAdmin);"
  says: "a verified update sets the bridge's exit administrator"
  for: [notes]
- id: "bridge-weth"
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb903716b3dd10b0115e93eb29d8eb99e23336387"]
  is: 468550000000999900
  says: "the bridge holds about 0.47 WETH at the block"
  for: [what]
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
  note: "tools/verify_card.py, another model, from --prepare: Checks show four of ten equal validators sign a state, and a signed update sets the bridge's proof verifier and exit administrator; MEDIUM fits a few live parties."
  claims: "fd15dd1796182d0ecceaa7450112f036b57617e5067adfa05c3b60d510724526"
related:
- validatorsregistry-bcba1f21-rotate-signer-before-migrating
---

## What happens

A bridge pays claims proven against a state that this registry's validators sign with ECDSA. After a long pause in updates, a third of the weight is enough. A quantum attacker who derives those keys can store a false state and claim the bridge's WETH.

## Evidence

- [verifyUpdate](https://etherscan.io/address/0xbcba1f21ca212f63f71536128d9e574dc3ae28d9#code) recovers each signature with ECDSA and needs more than two thirds of the weight, or less once updates stop.
- [update](https://etherscan.io/address/0x9a59b249b6ea7aad4a51dca08406ce0a1d6f3b01#code), on the registry's owner, installs new validators only after the current ones sign the update.
- The [last signed update](https://etherscan.io/tx/0xec43f1dabfa0b525ae82bfb6c9276f041d95ff5b9fbe3302683bd3c237bb46d0) was in April 2026.

## Reviewer notes

### Mechanism

verifyUpdate (74-99) recovers each signature with ECDSA.recover (82), requires a stored weight and rising signers, and accepts more than two thirds of the weight, or more than getQuorum, which falls to a third as updates stop: four of the ten equal validators now. Its owner, the update manager, applies a signed update: a new state, validators, and the bridge's proof verifier and exit administrator, since it owns the bridge too. One forged update can name a verifier that passes any claim. No proxy. The last update was in block 24,867,873. Rated MEDIUM (exposure rubric, step 3): new contracts, which four validators can move the state to.

### Checks

- eth_getCode at block 26,700,000: 4,595 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x9a59b249b6ea7aad4a51dca08406ce0a1d6f3b01
- Sourcify for 0xbcba1f21ca212f63f71536128d9e574dc3ae28d9: verified, name ValidatorsRegistry
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: one validator being enough: each of ten holds a tenth of the weight.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed MEDIUM: four validators, who signed in 2026, can pay out the bridge or move it.
