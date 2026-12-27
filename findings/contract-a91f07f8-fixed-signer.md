---
id: contract-a91f07f8-fixed-signer
format: 2
title: Paymaster stops sponsoring gas if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Validation needs the fixed signer's signature; if that account takes real code, the paymaster stops
  sponsoring gas.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa91f07f8897755fa041ba2e850b17b1243e227ab'
  code: bytecode
  code_url: https://etherscan.io/address/0xa91f07f8897755fa041ba2e850b17b1243e227ab#code
  copies: 2
  family: '0xbd3365a0db2d3d37a1c50a77f04b071f4bb51a84f760fa7641c2e4b042f304cd'
  upgradeable: 'no'
  admin: '0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Keep the signer account free of real code, or deploy a new paymaster with a new signer, before the signer
  migrates.
evidence_level: bytecode
checks:
- id: signer-getter
  call: '0xa91f07f8897755fa041ba2e850b17b1243e227ab'
  fn: signer()(address)
  is: '0xec825984e53c966a99af8bb4b4fe39d84d851649'
  says: signer() returns 0xec825984
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-code
  code: '0xec825984e53c966a99af8bb4b4fe39d84d851649'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
- id: owner-getter
  call: '0xa91f07f8897755fa041ba2e850b17b1243e227ab'
  fn: owner()(address)
  is: '0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601'
  says: owner() returns 0x8c5ee3f9
  for:
  - evidence-2
- id: entry-point
  call: '0xa91f07f8897755fa041ba2e850b17b1243e227ab'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: entryPoint() is EntryPoint v0.8
  for:
  - notes
- id: validate-sel
  bytecode: '0xa91f07f8897755fa041ba2e850b17b1243e227ab'
  has: 6352b7512c14
  says: the dispatcher carries validatePaymasterUserOp 0x52b7512c
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xa91f07f8897755fa041ba2e850b17b1243e227ab'
  has: 6020604051602081039080840390855afa15
  says: the code calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: no-setter
  selector: '0xa91f07f8897755fa041ba2e850b17b1243e227ab'
  fn: setSigner(address)
  absent: true
  says: the paymaster has no setSigner function
  for:
  - action
  - evidence-1
  - justification
- id: no-upgrade
  selector: '0xa91f07f8897755fa041ba2e850b17b1243e227ab'
  fn: upgradeTo(address)
  absent: true
  says: the paymaster has no upgradeTo function
  for:
  - upgradeable
- id: no-1271
  selector: '0xa91f07f8897755fa041ba2e850b17b1243e227ab'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the paymaster has no ERC-1271 function
  for:
  - evidence-1
  - what
- id: withdraw-sel
  bytecode: '0xa91f07f8897755fa041ba2e850b17b1243e227ab'
  has: 63205c287814
  says: the owner can withdraw with withdrawTo(address,uint256) 0x205c2878
  for:
  - evidence-2
- id: deposit
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa91f07f8897755fa041ba2e850b17b1243e227ab'
  is: '72531007340659422'
  says: EntryPoint holds the paymaster's 0.0725 ETH deposit
  for:
  - evidence-2
- id: signer-embedded
  bytecode: '0xa91f07f8897755fa041ba2e850b17b1243e227ab'
  has: ec825984e53c966a99af8bb4b4fe39d84d851649
  says: the signer key is written into the runtime code, so no storage write replaces it
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a91f07f8, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified EntryPoint v0.8 verifying paymaster 0xa91f07f8 (4,377 bytes, not a proxy). signer() returns
    0xEC825984 (EOA, nonce 0, no code), owner() is 0x8c5EE3f9 (EOA, nonce 673), entryPoint() is EntryPoint v0.8
    0x4337084D9E255Ff0702461CF8895CE9E3b5Ff108. The dispatcher carries validatePaymasterUserOp 0x52b7512c and calls
    ecrecover; no setSigner, upgradeTo or ERC-1271 selector exists. EntryPoint holds the paymaster''s 72,531,007,340,659,422
    wei deposit; owner can withdraw via withdrawTo 0x205c2878; the paymaster holds 0 ETH itself. PQ-17 INFORMATIONAL
    migration notice, unfixed: no-vouch: validation runs in EntryPoint''s validation phase and the signer is not
    the sender, so its account code cannot run first to vouch. Impact liveness: sponsorship stops. Refuter r-a91f07f8
    agreed with no objection; no correction. Draft written by the reader session (subagent quota unavailable).'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm fixed signer 0xec825984, validatePaymasterUserOp with ecrecover, EntryPoint deposit, no setter/upgrade/ERC-1271; PQ-17 no-vouch fits."
  claims: "9ad303cad3cf9fc0c6f9897248f68d217a317d8b31538efb649d489ff9cbb409"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The paymaster recovers the operation's paymaster signature with ecrecover in validatePaymasterUserOp and requires the fixed signer 0xec825984, an account without code; signer() is pure and no setter, upgrade or ERC-1271 path exists. Validation runs inside a bundler's handleOps on EntryPoint v0.8, so the signer isn't the sender: by the owner's ruling of 2026-12-23 a paymaster's verifier is no-vouch. The owner withdraws the 0.0725 ETH deposit by a direct call, so nothing is locked: liveness, INFORMATIONAL. family 0xbd3365a0 and copies 2 match its list with contract-494ca978."
  claims: "318d2cb8eede8aa11bf4d3ff49ae4b36b790f81d068ee29ba12255e1b64b9bf5"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signer 0xec825984 is in the runtime code (signer-embedded ok; getter unchanged with storage emptied), no setSigner or upgrade, so unfixed no-vouch stands; owner only withdraws."
  claims: "9cd41a820deaf212aa4738626ee16f158cdebebea9c54e672bf7116405f220a1"
related: []
---

## What happens

This EntryPoint v0.8 paymaster validates userOps by recovering a signer with ecrecover and requiring the fixed signer 0xec825984. If that signer takes real code, ecrecover returns nothing and validation fails; the signer is not the sender and cannot vouch during validation.

## Evidence

- [The paymaster](https://etherscan.io/address/0xa91f07f8897755fa041ba2e850b17b1243e227ab#code) returns signer 0xec825984 and calls ecrecover in validatePaymasterUserOp; no signer setter or ERC-1271 path exists.
- [EntryPoint](https://etherscan.io/address/0x4337084d9e255ff0702461cf8895ce9e3b5ff108#code) holds the paymaster's 0.0725 ETH deposit; owner 0x8c5ee3f9 can withdraw it.

## Reviewer notes

### Mechanism

The 4,377-byte paymaster returns signer() 0xEC825984 and owner() 0x8c5EE3f9 (EOA, nonce 673) and entryPoint() 0x4337084D9E255Ff0702461CF8895CE9E3b5Ff108 (EntryPoint v0.8). Its dispatcher carries validatePaymasterUserOp 0x52b7512c and calls the ecrecover precompile; signer() is a pure function and no setSigner, upgradeTo or ERC-1271 selector exists. The signer is an EOA with nonce 0 and no code. The contract holds 0 ETH; EntryPoint holds its 72,531,007,340,659,422 wei deposit, withdrawable by owner via withdrawTo 0x205c2878.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no isValidSignature selector exists and the check calls ecrecover directly.
- Ruled out: A signer setter or upgrade: signer() is pure and setSigner/upgradeTo are absent.
- Ruled out: A closed path: EntryPoint holds a non-zero deposit and the owner is live; the validation selector is present.
- Ruled out: Locked funds: the paymaster holds no ETH itself and the owner can withdraw its EntryPoint deposit.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies set to 2 with family 0xbd3365a0db2d3d37a1c50a77f04b071f4bb51a84f760fa7641c2e4b042f304cd, the published list for #4991: contract-494ca978 runs the same code at the block.
- 2026-12-24: confirmed by the lead (#5035): its list with contract-494ca978 names it (family `0xbd3365a0…`, copies 2); a paymaster's verifier is `no-vouch` (the owner's ruling of 2026-12-23).
- 2026-12-27: sorted under the #5704 ruling (AGENTS.md 2026-12-23, ruling 1): the key is fixed in code and no direct call replaces it, so unfixed no-vouch stands.
