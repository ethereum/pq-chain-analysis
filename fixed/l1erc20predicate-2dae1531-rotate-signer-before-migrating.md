---
id: l1erc20predicate-2dae1531-rotate-signer-before-migrating
format: 2
title: Token bridge's only validator must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: A validator on real code stops counting; the registry's admin key, named multisig in code, can replace
  it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2dae1531a709bdf1b1912831864790998589f830'
  name: L1ERC20Predicate
  code: verified
  code_url: https://etherscan.io/address/0x1a41f2e08d99e28b48667ca81c3470a42e13133f#code
  proxy_of: '0x1a41f2e08d99e28b48667ca81c3470a42e13133f'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 2
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the validator in the registry (modifyValidators, removeValidators) before its account takes real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1a41f2e08d99e28b48667ca81c3470a42e13133f'
  file: contracts/bridge/L1/predicates/L1ERC20Predicate.sol
  line: 182
  has: address signer = _messageHash.toEthSignedMessageHash().recover(_signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: listed
  source: '0x1a41f2e08d99e28b48667ca81c3470a42e13133f'
  file: contracts/bridge/L1/predicates/L1ERC20Predicate.sol
  lines:
  - 183
  - 184
  has: validValidator(signer)
  says: the recovered address must match the listed validator and be registered
  for:
  - evidence-1
  - justification
  - what
- id: power
  source: '0x1a41f2e08d99e28b48667ca81c3470a42e13133f'
  file: contracts/bridge/L1/predicates/L1ERC20Predicate.sol
  line: 200
  has: require(cumulativePower >= _powerThreshold
  says: the summed power must reach the threshold
  for:
  - what
- id: release
  source: '0x1a41f2e08d99e28b48667ca81c3470a42e13133f'
  file: contracts/bridge/L1/predicates/L1ERC20Predicate.sol
  line: 98
  has: IERC20(l1Token).safeTransfer(to, amount);
  says: after the signature check, syncWithdraw sends the tokens to the recipient
  for:
  - what
  - whose
- id: deposit
  source: '0x1a41f2e08d99e28b48667ca81c3470a42e13133f'
  file: contracts/bridge/L1/predicates/L1ERC20Predicate.sol
  line: 163
  has: IERC20(_l1Token).safeTransferFrom(_from, address(this), _amount);
  says: the bridge holds tokens that users deposit
  for:
  - whose
- id: threshold
  call: '0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2'
  fn: consensusPowerThreshold()(uint256)
  is: 80
  says: the registry's threshold is 80
  for:
  - what
- id: validators
  call: '0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2'
  fn: getValidators()((address,uint256)[])
  is:
  - - '0xb1c20e3d123e5e58e80e3256eba28c3369afbeb5'
    - 80
  says: one validator holds power 80
  for:
  - what
- id: val1
  code: '0xb1c20e3d123e5e58e80e3256eba28c3369afbeb5'
  is: empty
  says: the validator has no code
  for:
  - what
- id: paused
  call: '0x2dae1531a709bdf1b1912831864790998589f830'
  fn: isPaused()(bool)
  is: false
  says: the bridge is not paused
  for:
  - what
- id: registry
  call: '0x2dae1531a709bdf1b1912831864790998589f830'
  fn: bridgeRegistry()(address)
  is: '0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2'
  says: the bridge reads its validators from this registry
  for:
  - evidence-2
- id: registry-impl
  storage: '0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000eb78c616251e9978bdad2263cda9565042145f8f'
  says: the registry runs the L1BridgeRegistry code at 0xeb78c616
  for:
  - evidence-2
- id: rotate-modify
  source: '0xeb78c616251e9978bdad2263cda9565042145f8f'
  file: contracts/bridge/L1/L1BridgeRegistry.sol
  lines:
  - 55
  - 58
  has: function modifyValidators(address[] memory _validators, uint256[] memory _powers) public onlyMultisig
  says: modifyValidators adds a validator or changes its power, for the multisig
  for:
  - action
  - evidence-2
  - justification
- id: rotate-remove
  source: '0xeb78c616251e9978bdad2263cda9565042145f8f'
  file: contracts/bridge/L1/L1BridgeRegistry.sol
  lines:
  - 64
  - 67
  has: function removeValidators(address[] memory _accounts) public onlyMultisig
  says: removeValidators removes validators, for the multisig
  for:
  - action
  - evidence-2
  - justification
- id: gate
  call: '0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2'
  fn: removeValidators(address[])()
  args:
  - []
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Multisig required
  says: another caller is refused
  for:
  - action
  - evidence-2
  - justification
- id: multisig
  call: '0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2'
  fn: getMultisig()(address)
  is: '0xce68a565c0f46c99ba5596cf369ddea741b677a5'
  says: the registry's multisig address
  for:
  - action
  - evidence-2
- id: multisig-ok
  call: '0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2'
  data: '0x761c91c10000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xce68a565c0f46c99ba5596cf369ddea741b677a5'
  is: 0x
  says: a call to modifyValidators from the registry's multisig is accepted
  for:
  - action
  - justification
- id: multisig-live
  nonce: '0xce68a565c0f46c99ba5596cf369ddea741b677a5'
  is: 21
  says: the multisig address has sent 21 transactions
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-2dae1531, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2 and justification: the registry''s ''multisig'' (getMultisig 0xce68a565…77a5) has
    no code; it is one externally owned key, and the card should say a single admin key (named multisig in the code)
    can replace the validator (the card was edited after this answer)'
- who: reader-51, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a PQ-17 migration notice, INFORMATIONAL, with the reader''s correction. The bridge proxy
    0x2dae1531 (implementation 0x1a41f2e0, added as a row in this lane) is not paused and releases tokens only when
    registered validators holding 80 power sign with ECDSA; its one validator 0xb1c2..beb5 (no code) holds all 80,
    so withdrawals stop if that account takes real code. The registry''s admin 0xce68..77a5 (no code, 21 transactions)
    can replace it with modifyValidators or removeValidators. The refuter objected that this admin, called multisig
    in the code, has no code and is one key, not a multisig wallet; the reader reworded the justification and the
    second evidence bullet to say so. Project left empty (four parties in the source header).'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: syncWithdraw needs ECDSA signatures of registered validators reaching threshold 80 (L1ERC20Predicate.sol:182-200); one validator holds 80; onlyMultisig modifyValidators/removeValidators can rotate it"
  claims: "258b4bab9f19a54e81fd6d3adc4a376b2ed9a9918c361210465684b771dacbe0"
related: []
---

## What happens

The bridge releases deposited tokens when registered validators holding 80 power sign with ECDSA; its one validator holds all 80. If that validator's account moves to real code, withdrawals stop; an EIP-7702 delegation keeps working. The bridge is not paused.

## Evidence

- [The signature check](https://etherscan.io/address/0x1a41f2e08d99e28b48667ca81c3470a42e13133f#code) recovers each signer with ECDSA and requires a registered validator.
- [The registry](https://etherscan.io/address/0xeb78c616251e9978bdad2263cda9565042145f8f#code) lets its admin, a single key it calls multisig, replace validators with modifyValidators and removeValidators.

## Reviewer notes

### Mechanism

syncWithdraw (L1ERC20Predicate.sol, lines 71-101) decodes the order, requires it unexecuted, and calls _checkValidatorSignatures (171-202) with the registry's consensusPowerThreshold (line 93). Each signature is recovered with ECDSA over the eth-signed message hash (line 182), must equal the validator given at the same place (183) and be registered in the bridge registry (184); the registry's power is summed and must reach the threshold (200). Then the tokens go to the recipient (98). The registry (proxy 0x3b6ccb19..84f2, implementation 0xeb78c616..5f8f, L1BridgeRegistry.sol) stores the validator set: modifyValidators (55-61) adds a validator or changes its power, removeValidators (64-70) removes one, both onlyMultisig. At the block the set is one validator, 0xb1c2..beb5 (no code), with power 80 equal to the threshold 80. The multisig address 0xce68..77a5 is a plain account (no code, nonce 21); a call to modifyValidators from it is accepted, from another address refused. The same multisig pauses the bridge, upgrades it and can sweep tokens with recovery() (lines 52-60).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators with code: _checkValidatorSignatures (lines 171-202) only recovers and compares; no branch on the signer's code.
- Ruled out: a gas amount fixed in the code: the recovery goes through OpenZeppelin's ECDSA library, which gives the precompile all gas; no fixed-gas or sender-gas issue found.
- Ruled out: an unused implementation: this address is the proxy in use; its own state is set (registry 0x3b6ccb19..84f2, L2 predicate 0xceb577f3..b8cf, isPaused false).
- Ruled out: a way to release tokens without validator signatures other than the multisig's recovery() (lines 52-60), which sweeps whole balances to an address the multisig picks.
- Ruled out: the project slug: the proxy's source header (NormalProxy.sol line 7) reads 'ADOT + VUCA + LightLink + Pellar 2023', naming four parties, so no single team is set; who holds the validator key and the multisig key is not read here.
- Ruled out: activity: the dossier has no use data for this row added in review; the card states no transaction count.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
