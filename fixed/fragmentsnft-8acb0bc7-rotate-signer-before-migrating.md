---
id: fragmentsnft-8acb0bc7-rotate-signer-before-migrating
format: 2
title: 'FragmentsNFT: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The signed mint is closed: its validator contract was never set. The admin sets one with adminSetValidatorContract.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8acb0bc7f6c77e4e2aef83ea928d5a6c2a0b7fcd'
  name: FragmentsNFT
  code: verified
  code_url: https://etherscan.io/address/0xf1e9bcbcdcf1435669c24397c5e8e40106bc5e5a#code
  proxy_of: '0xf1e9bcbcdcf1435669c24397c5e8e40106bc5e5a'
  copies: 2
  family: 6de2a713902b5f6e958e954bdeef0d17
  upgradeable: 'yes'
  admin: '0x1da7b13f42605fc501366ec62613ddb9570662c5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: If you set a validator contract, add only signers you can replace with adminAddValidator before their accounts move to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf1e9bcbcdcf1435669c24397c5e8e40106bc5e5a'
  file: ceres-contracts/contracts/Validator.sol
  line: 207
  has: address recovered = ecrecover(messageHash, v, r, s);
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xf1e9bcbcdcf1435669c24397c5e8e40106bc5e5a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0xf1e9bcbcdcf1435669c24397c5e8e40106bc5e5a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-2
  - what
- id: match
  source: '0xf1e9bcbcdcf1435669c24397c5e8e40106bc5e5a'
  file: ceres-contracts/contracts/Validator.sol
  line: 209
  has: if (_validators[recovered]) {
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-2
  - justification
  - what
- id: setter
  source: '0xf1e9bcbcdcf1435669c24397c5e8e40106bc5e5a'
  file: ceres-contracts/contracts/Validator.sol
  line: 144
  has: function adminAddValidator
  says: adminAddValidator changes who may sign on a validator contract
  for:
  - action
  - evidence-2
  - justification
  - what
- id: validator-call
  source: '0xf1e9bcbcdcf1435669c24397c5e8e40106bc5e5a'
  file: ceres-contracts/contracts/base/BaseCitiNFT.sol
  line: 411
  has: bool verified = _validator.verifySignature(abi.encodePacked(messageHash), signature);
  says: mintWithDetails hands the signature to the validator contract it names
  for:
  - what
  - justification
  - evidence-1
- id: setter-contract
  source: '0xf1e9bcbcdcf1435669c24397c5e8e40106bc5e5a'
  file: ceres-contracts/contracts/base/BaseCitiNFT.sol
  line: 349
  has: function adminSetValidatorContract(Validator validator)
  says: adminSetValidatorContract changes the validator contract the mint trusts
  for:
  - action
  - what
  - justification
  - evidence-1
- id: setter-zero
  source: '0xf1e9bcbcdcf1435669c24397c5e8e40106bc5e5a'
  file: ceres-contracts/contracts/base/BaseCitiNFT.sol
  line: 354
  has: require(validator != Validator(address(0)), "invalid validator contract");
  says: The setter refuses the zero address
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-1
  source: '0xf1e9bcbcdcf1435669c24397c5e8e40106bc5e5a'
  file: ceres-contracts/contracts/base/BaseCitiNFT.sol
  line: 562
  has: require(_validator != Validator(address(0)), "invalid validator contract");
  says: The signed paths revert while the validator contract reference is unset
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  call: '0x8acb0bc7f6c77e4e2aef83ea928d5a6c2a0b7fcd'
  fn: validatorContract()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: The validator contract reference is zero at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  call: '0x8acb0bc7f6c77e4e2aef83ea928d5a6c2a0b7fcd'
  fn: mintWithDetails(address,string,uint256,bytes)(uint256)
  args: ['0x0000000000000000000000000000000000000000', '', 0, '0x']
  reverts_with: invalid validator contract
  says: The signed mint reverts at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-4
  call: '0x8acb0bc7f6c77e4e2aef83ea928d5a6c2a0b7fcd'
  fn: upgradeWithDetails(uint256,string,uint256,uint256,bytes)()
  args: [0, '', 0, 0, '0x']
  reverts_with: invalid validator contract
  says: The signed upgrade reverts at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-5
  call: '0x8acb0bc7f6c77e4e2aef83ea928d5a6c2a0b7fcd'
  fn: paused()(bool)
  is: false
  says: The contract is not paused, so the validator gate is what reverts
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-6
  call: '0x8acb0bc7f6c77e4e2aef83ea928d5a6c2a0b7fcd'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0x556e943916a3a2048aa4aca205ff4a4e278f61e7']
  is: true
  says: The DEFAULT_ADMIN_ROLE holder at the block
  for:
  - action
  - what
  - justification
  - evidence-1
  - notes
- id: guard-7
  code: '0x556e943916a3a2048aa4aca205ff4a4e278f61e7'
  is: contract
  bytes: 171
  says: The role holder is a small proxy contract
  for:
  - action
  - notes
- id: guard-8
  call: '0x556e943916a3a2048aa4aca205ff4a4e278f61e7'
  fn: masterCopy()(address)
  is: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  says: The role holder is a Safe proxy
  for:
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b38-79e8, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: eth_calls on the proxy show both signed paths revert with 'invalid validator contract' at the block, validatorContract() is 0x0, paused() is false, and the source shows the whenHasValidator gate (BaseCitiNFT.sol:562) fires before any recover"
  claims: "98cdf3b32656b1c3ad51de8fb72d1e8b2c3d222cc310bca9cce8251c3936e39e"
related: []
---

## What happens

FragmentsNFT's mint and upgrade take an ECDSA signature that a validator contract they name checks. That name was never set, so both revert before any signature. The role holder reopens them with adminSetValidatorContract. A signer with real code then fails; an EIP-7702 delegation still works.

## Evidence

- [mintWithDetails](https://etherscan.io/address/0xf1e9bcbcdcf1435669c24397c5e8e40106bc5e5a#code) hands the signature to the validator contract it names and reverts while that name is unset; adminSetValidatorContract sets it.
- The validator contract's [verifySignature](https://etherscan.io/address/0xf1e9bcbcdcf1435669c24397c5e8e40106bc5e5a#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; [adminAddValidator](https://etherscan.io/address/0xf1e9bcbcdcf1435669c24397c5e8e40106bc5e5a#code) changes who may sign.

## Reviewer notes

### Mechanism

mintWithDetails (ceres-contracts/contracts/base/BaseCitiNFT.sol, line 433) and upgradeWithDetails (line 391) pass the signature to the validator contract they name (line 411, and line 453) after the whenHasValidator gate on line 562 requires that name to be set; it is zero at the block (validatorContract() returns 0x0), so both revert before any signature is seen, and the contract is not paused. The validator contract's verifySignature (ceres-contracts/contracts/Validator.sol, line 193), part of the same verified source, recovers a signer on line 207 and tests it on line 209 against its signer list; neither isValidSignature selector is in the NFT's code. adminSetValidatorContract (BaseCitiNFT.sol, line 349) writes the name and refuses zero; adminAddValidator (Validator.sol, line 144) writes the signer list. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Dormant: both signed paths revert at the block: the validator contract reference was never set (validatorContract() is 0x0), so the whenHasValidator gate (line 562) reverts "invalid validator contract" before any signature is seen; the contract is not paused. The DEFAULT_ADMIN_ROLE holder 0x556e…61e7 (a Safe proxy, masterCopy 0xd9db…9552) reopens them with adminSetValidatorContract (line 349), which refuses zero.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; 3 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: states the signed paths closed at the card block (the validator contract was never set) and their reopening condition; the checks now read the NFT's own code.
