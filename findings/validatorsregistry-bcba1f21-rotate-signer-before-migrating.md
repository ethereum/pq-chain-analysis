---
id: validatorsregistry-bcba1f21-rotate-signer-before-migrating
format: 2
title: Old bridge validators must rotate their keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If too many validators take real code, updates stop and users can''t make one vouch; the bridge already lets them exit.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbcba1f21ca212f63f71536128d9e574dc3ae28d9'
  name: ValidatorsRegistry
  project: fantom-foundation
  code: verified
  code_url: https://etherscan.io/address/0xbcba1f21ca212f63f71536128d9e574dc3ae28d9#code
  copies: 2
  family: 11454bb5558ac2fb5aae1adf4ed9bb8f
  upgradeable: 'no'
  admin: '0x9a59b249b6ea7aad4a51dca08406ce0a1d6f3b01'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Replace a validator's key through a signed update carrying new validators before that validator's account
  moves to real code.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: recover
  source: '0xbcba1f21ca212f63f71536128d9e574dc3ae28d9'
  file: contracts/ValidatorsRegistry.sol
  line: 82
  has: address signer = ECDSA.recover(messageHash, signatures[i]);
  says: each update signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: weight
  source: '0xbcba1f21ca212f63f71536128d9e574dc3ae28d9'
  file: contracts/ValidatorsRegistry.sol
  lines:
  - 83
  - 84
  has: require(signerWeight > 0, "Invalid signer");
  says: the recovered address must hold a stored validator weight
  for:
  - evidence-1
  - what
- id: quorum
  source: '0xbcba1f21ca212f63f71536128d9e574dc3ae28d9'
  file: contracts/ValidatorsRegistry.sol
  lines:
  - 91
  - 98
  has: if (weight > (totalWeight * 2 / 3)) {
  says: the signers must hold more than two thirds of the weight, or more than getQuorum
  for:
  - evidence-1
  - what
- id: quorum-now
  call: '0xbcba1f21ca212f63f71536128d9e574dc3ae28d9'
  fn: getQuorum()(uint256)
  is: '16666666666666666666666666'
  says: at the block the quorum is one third of the total weight of 5e25
  for:
  - evidence-1
- id: setval
  source: '0xbcba1f21ca212f63f71536128d9e574dc3ae28d9'
  file: contracts/ValidatorsRegistry.sol
  lines:
  - 29
  - 57
  has: function setValidators(bytes calldata newValidatorsBytes) onlyOwner external {
  says: the owner replaces a validator's address by id
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xbcba1f21ca212f63f71536128d9e574dc3ae28d9'
  fn: owner()(address)
  is: '0x9a59b249b6ea7aad4a51dca08406ce0a1d6f3b01'
  says: the registry's owner is the update manager
  for:
  - action
  - evidence-2
  - justification
- id: um-verifier
  call: '0x9a59b249b6ea7aad4a51dca08406ce0a1d6f3b01'
  fn: updateVerifier()(address)
  is: '0xbcba1f21ca212f63f71536128d9e574dc3ae28d9'
  says: the update manager checks its updates with this registry
  for:
  - action
  - what
- id: um-verify
  source: '0x9a59b249b6ea7aad4a51dca08406ce0a1d6f3b01'
  file: contracts/UpdateManager.sol
  line: 52
  has: updateVerifier.verifyUpdate(blockNum, stateRoot, _chainId, newValidators, _proofVerifier, _updateVerifier,
    _exitAdmin, signatures);
  says: every update is verified by the registry's signature check before it takes effect
  for:
  - evidence-2
  - what
- id: um-update
  source: '0x9a59b249b6ea7aad4a51dca08406ce0a1d6f3b01'
  file: contracts/UpdateManager.sol
  lines:
  - 67
  - 69
  has: updateVerifier.setValidators(newValidators);
  says: a verified update can install new validators
  for:
  - action
  - evidence-2
  - justification
- id: oracle-time
  call: '0xb1703ad070241c862be4053dd9c8440e689c5df9'
  fn: lastUpdateTime()(uint256)
  is: '1776047459'
  says: the state oracle these updates write was last updated on 2026-04-13
  for:
  - what
- id: bridge-oracle
  call: '0xb903716b3dd10b0115e93eb29d8eb99e23336387'
  fn: stateOracle()(address)
  is: '0xb1703ad070241c862be4053dd9c8440e689c5df9'
  says: the bridge reads the state oracle the update manager writes
  for:
  - evidence-3
  - what
  - whose
- id: bridge-claim
  source: '0xb903716b3dd10b0115e93eb29d8eb99e23336387'
  file: contracts/TokenDeposit.sol
  lines:
  - 71
  - 79
  has: IERC20(token).safeTransfer(msg.sender, amount);
  says: the bridge pays users' claims proven against the oracle's state
  for:
  - evidence-3
  - whose
- id: bridge-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb903716b3dd10b0115e93eb29d8eb99e23336387'
  is: '468550000000999900'
  says: the bridge holds 0.468 WETH
  for:
  - evidence-3
  - whose
- id: v-count
  call: '0xbcba1f21ca212f63f71536128d9e574dc3ae28d9'
  fn: lastValidatorId()(uint256)
  is: '10'
  says: ten validator ids are registered
  for:
  - notes
- id: v1-weight
  call: '0xbcba1f21ca212f63f71536128d9e574dc3ae28d9'
  fn: validatorWeight(address)(uint256)
  args:
  - '0xfc585f049f5b43a213785590fd8a995e7d3a3c3c'
  is: '5000000000000000000000000'
  says: validator 1 holds a weight of 5e24
  for:
  - notes
- id: v1-code
  code: '0xfc585f049f5b43a213785590fd8a995e7d3a3c3c'
  is: empty
  says: validator 1 has no code at the block
  for:
  - notes
- id: dead
  call: '0xb903716b3dd10b0115e93eb29d8eb99e23336387'
  fn: deadState()(bytes32)
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the bridge has not been declared dead at the block
  for:
  - notes
- id: copy
  call: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  fn: updateVerifier()(address)
  is: '0x72965045a6691e5a74299d1e878f303264d4d910'
  says: the current update manager uses the other copy of this code
  for:
  - notes
- id: team
  source: '0xbcba1f21ca212f63f71536128d9e574dc3ae28d9'
  file: contracts/ValidatorsRegistry.sol
  line: 11
  has: /// @custom:security-contact security@fantom.foundation
  says: the source names the Fantom Foundation as its security contact
  for:
  - project
- id: "dead-time"
  source: "0xb903716b3dd10b0115e93eb29d8eb99e23336387"
  file: "contracts/TokenDeposit.sol"
  line: 32
  has: "TIME_UNTIL_DEAD = 200 days;"
  says: "the bridge counts as dead after 200 days without an update"
  for:
  - what
  - justification
  - notes
- id: "exit-admin"
  call: "0xb903716b3dd10b0115e93eb29d8eb99e23336387"
  fn: "exitAdministrator()(address)"
  is: "0x9cbcb6e26bf13b31cbd6887a25e5671a7c06bc6c"
  says: "at the block the bridge names an exit contract"
  for:
  - what
  - justification
  - notes
- id: "exit-own"
  source: "0x9cbcb6e26bf13b31cbd6887a25e5671a7c06bc6c"
  file: "contracts/DirectExitAdministrator.sol"
  lines: [21, 39]
  has: "deposit.withdrawWhileDead(msg.sender, token, amount);"
  says: "once it is dead, a user takes its own balance out on a proof, without any signature"
  for:
  - what
  - justification
  - notes
- id: "dead-now"
  call: "0xb903716b3dd10b0115e93eb29d8eb99e23336387"
  fn: "fetchDeadStatus()(bool)"
  is: true
  says: "the bridge counts as dead at the block"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bcba1f21, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Fantom bridge ValidatorsRegistry (older copy): updates need ECDSA signatures from 10 validators
    (no ERC-1271), and the keys change only through updates the validators sign via the update manager. Dormant
    (oracle last updated 2026-04-13) but not closed. Migration notice: INFORMATIONAL PQ-17 (re-rated from LOW).
    The copy in use 0x72965045 was added as its own row. Author and refuter agree.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover, weight and quorum (ValidatorsRegistry.sol:82-98) count only stored validators; um-update shows a signed update can replace them"
  claims: "59399a1ca918bb862461df3018aae3c6954fd49c609b9689bc8a81e1a2d3ceb1"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Updates already stopped (last 2026-04-13); the bridge counts as dead (dead-now) and users exit by proof without a signature (exit-own), so no funds sit behind the signature."
  claims: "45d247c014d7d8e5c6d9f83763abbb9e951657d0e3dbd2dc52d3fa03a021b573"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only reader is the dead bridge's UpdateManager; fetchDeadStatus is permissionless and users withdraw on a proof alone (DirectExitAdministrator); holds 0.47 WETH; checks ok"
  claims: "4e4c05cf1fe22ea8282728c1255d7b06aaca9d851751631f6c91c31d07a7944b"
related: []
---

## What happens

This registry approves state updates for an older bridge when validators with enough weight sign with ECDSA. If too many take real code, updates stop, and users can't make one vouch. The last update was on 2026-04-13, so the bridge counts as dead and users can take balances out by proof alone.

## Evidence

- [verifyUpdate](https://etherscan.io/address/0xbcba1f21ca212f63f71536128d9e574dc3ae28d9#code) recovers each signature with ECDSA and needs more than two thirds of the weight, or less once updates stop.
- [update](https://etherscan.io/address/0x9a59b249b6ea7aad4a51dca08406ce0a1d6f3b01#code), on the registry's owner, installs new validators only after the current ones sign the update.
- [The bridge](https://etherscan.io/address/0xb903716b3dd10b0115e93eb29d8eb99e23336387#code) these updates serve pays claims against their state and holds 0.47 WETH.

## Reviewer notes

### Mechanism

verifyUpdate (lines 74-99) hashes the update with msg.sender, recovers each signature with ECDSA.recover (line 82), requires a stored weight above zero (lines 83-84) and ascending signers, and accepts when the weight exceeds two thirds of totalWeight (line 91) or getQuorum (line 95), which falls to one third after 189 days without an oracle update. The caller is the owner, UpdateManager 0x9a59 (owner() at the block), whose update (lines 49-72) calls verifyUpdate (line 52), writes the state oracle 0xb170, may set the bridge's proof verifier and exit administrator, may replace the verifier, and passes newValidators to setValidators (lines 67-69). setValidators (lines 29-64) is onlyOwner and replaces a validator's address by id. So a key is rotated only by an update the current validators sign. At the block there are 10 validators of weight 5e24 each (totalWeight 5e25); the oracle was last updated at 1776047459 (2026-04-13), so getQuorum returns one third and four validators can sign an update. The bridge 0xb903 (TokenDeposit) reads that oracle, is owned by the manager and holds 0.468 WETH. A relayer brings the signatures and users wait. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Their way out needs no validator: the exit contract.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): UpdateManager 0x9a59b249, for the bridge 0xb903716b; the bridge counts as dead and users take their balances out by proof alone. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for validators with code: verifyUpdate has none (lines 81-89).
- Ruled out: a direct path: the registry's owner is UpdateManager 0x9a59, whose only call to setValidators is inside update after verifyUpdate (lines 49-72); its AccessControl roles only set heartbeat, fees and the monitor (lines 99-125).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
