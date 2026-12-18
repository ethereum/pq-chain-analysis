---
id: l1erc1155predicate-99c22d16-rotate-signer-before-migrating
format: 2
title: Bridge's only validator must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Withdrawals work until the one validator takes real code; the registry's multisig account can replace
  it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99c22d16d63eb27326a66a9b3137aa83b2ed057f'
  name: L1ERC1155Predicate
  code: verified
  code_url: https://etherscan.io/address/0xa484931797f2fb7093ba21042e1c23b3ea143f28#code
  proxy_of: '0xa484931797f2fb7093ba21042e1c23b3ea143f28'
  copies: 2
  family: d32f9a86700a844cb5a27ff1eebaa2e4
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the validator with modifyValidators and removeValidators before its account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa484931797f2fb7093ba21042e1c23b3ea143f28'
  file: contracts/bridge/L1/predicates/L1ERC1155Predicate.sol
  line: 176
  has: address signer = _messageHash.toEthSignedMessageHash().recover(_signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: valid
  source: '0xa484931797f2fb7093ba21042e1c23b3ea143f28'
  file: contracts/bridge/L1/predicates/L1ERC1155Predicate.sol
  lines:
  - 177
  - 178
  has: validValidator(signer)
  says: the signer must equal the listed validator and be a registry validator
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0xa484931797f2fb7093ba21042e1c23b3ea143f28'
  file: contracts/bridge/L1/predicates/L1ERC1155Predicate.sol
  line: 194
  has: require(cumulativePower >= _powerThreshold
  says: the summed power must reach the threshold
  for:
  - what
- id: deposit
  source: '0xa484931797f2fb7093ba21042e1c23b3ea143f28'
  file: contracts/bridge/L1/predicates/L1ERC1155Predicate.sol
  line: 156
  has: safeTransferFrom(_from, address(this)
  says: users' ERC-1155 tokens are deposited into this contract
  for:
  - notes
- id: replace
  source: '0xeb78c616251e9978bdad2263cda9565042145f8f'
  file: contracts/bridge/L1/L1BridgeRegistry.sol
  lines:
  - 55
  - 70
  has: function removeValidators(
  says: modifyValidators and removeValidators change the validator set
  for:
  - action
  - justification
- id: multisig-gate
  source: '0xeb78c616251e9978bdad2263cda9565042145f8f'
  file: contracts/prerequisite/Multisigable.sol
  lines:
  - 16
  - 19
  has: msg.sender == multisig
  says: those functions are callable only by the multisig address
  for:
  - action
  - justification
- id: registry
  call: '0x99c22d16d63eb27326a66a9b3137aa83b2ed057f'
  fn: bridgeRegistry()(address)
  is: '0x3B6CCb19e46c7A1D27f32c64bA746833e01b84F2'
  says: the predicate reads this registry
  for:
  - notes
- id: only-validator
  call: '0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2'
  fn: getValidators()((address,uint256)[])
  is:
  - - '0xb1c20e3d123e5e58e80e3256eba28c3369afbeb5'
    - 80
  says: the registry lists one validator
  for:
  - evidence-2
  - justification
  - what
- id: power
  call: '0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2'
  fn: getPower(address)(uint256)
  args:
  - '0xb1c20e3d123e5e58e80e3256eba28c3369afbeb5'
  is: '80'
  says: the validator has 80 power
  for:
  - evidence-2
  - justification
  - what
- id: threshold-value
  call: '0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2'
  fn: consensusPowerThreshold()(uint256)
  is: '80'
  says: the threshold is 80
  for:
  - evidence-2
  - what
- id: multisig
  call: '0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2'
  fn: getMultisig()(address)
  is: '0xce68A565C0f46c99BA5596CF369DDea741B677a5'
  says: the multisig address
  for:
  - action
  - justification
- id: multisig-eoa
  code: '0xce68a565c0f46c99ba5596cf369ddea741b677a5'
  is: empty
  says: 'the multisig address has no code: one account holds it'
  for:
  - action
  - justification
- id: validator-eoa
  code: '0xb1c20e3d123e5e58e80e3256eba28c3369afbeb5'
  is: empty
  says: the validator is an account without code at the block
  for:
  - what
- id: live-tx
  tx: '0x770916d31a38e6160f47478faa526ac7fa262dc8dca5d750c89c31a9592a20e8'
  to: '0x99c22d16d63eb27326a66a9b3137aa83b2ed057f'
  ok: true
  says: a withdrawal through this contract succeeded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-99c22d16, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Bridge''s only validator must rotate its key before its account takes real code. This bridge pays
    out ERC-1155 withdrawals when ECDSA signatures from registry validators reach the power threshold. One validator
    holds all the power, so if its account takes real code, withdrawals stop; an EIP-7702 delegation keeps working.
    Replace the validator with modifyValidators and removeValidators before its account takes real code. INFORMATIONAL
    PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule): whose set to null (no check
    shows whose money it is).'
related: []
---

## What happens

This bridge pays out ERC-1155 withdrawals when ECDSA signatures from registry validators reach the power threshold. One validator holds all the power, so if its account takes real code, withdrawals stop; an EIP-7702 delegation keeps working.

## Evidence

- [syncWithdraw](https://etherscan.io/address/0xa484931797f2fb7093ba21042e1c23b3ea143f28#code) recovers each signature with ECDSA and requires a registry validator.
- [Registry](https://etherscan.io/address/0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2#readProxyContract) gives its one validator 80 power, the whole threshold.

## Reviewer notes

### Mechanism

syncWithdraw (L1ERC1155Predicate.sol, lines 165-196) recovers each signature with ECDSA, requires the signer to equal the listed validator and to be a registry validator, and sums the registry's power until it reaches consensusPowerThreshold. The registry has one validator with power 80, equal to the threshold of 80. modifyValidators and removeValidators (L1BridgeRegistry.sol, lines 55-70) are onlyMultisig; the registry's multisig is an account without code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for validators with code: _checkValidatorSignatures has none (lines 175-191).
- Ruled out: a direct path without a signature: recovery() moves tokens only for the multisig; withdrawals need the signatures.
- Ruled out: not in use: the validator's signatures were accepted in a withdrawal at block 20,338,275; the predicate is not paused and the registry is set at the block.
- Ruled out: the other address running this code is the implementation, not a separate deployment in use.
- Ruled out: no breakage with nobody acting: nothing here uses a fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
