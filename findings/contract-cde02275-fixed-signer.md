---
id: contract-cde02275-fixed-signer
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
  address: '0xcde0227541e6585535c8cee8fb8e1349d3254d5f'
  code: bytecode
  code_url: https://etherscan.io/address/0xcde0227541e6585535c8cee8fb8e1349d3254d5f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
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
- id: verifying-signer
  call: '0xcde0227541e6585535c8cee8fb8e1349d3254d5f'
  fn: verifyingSigner()(address)
  is: '0x67575ef3737dd3e4921297ba04b4ee281e4b10be'
  says: verifyingSigner() returns 0x67575ef3
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-code
  code: '0x67575ef3737dd3e4921297ba04b4ee281e4b10be'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
- id: owner-getter
  call: '0xcde0227541e6585535c8cee8fb8e1349d3254d5f'
  fn: owner()(address)
  is: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
  says: owner() returns 0x4e59b448
  for:
  - notes
- id: entry-point
  call: '0xcde0227541e6585535c8cee8fb8e1349d3254d5f'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: entryPoint() is EntryPoint v0.6
  for:
  - evidence-2
- id: validate-sel
  bytecode: '0xcde0227541e6585535c8cee8fb8e1349d3254d5f'
  has: 63f465c77e14
  says: the dispatcher carries validatePaymasterUserOp 0xf465c77e
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xcde0227541e6585535c8cee8fb8e1349d3254d5f'
  has: 6020604051602081039080840390855afa15
  says: the code calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: constant
  bytecode: '0xcde0227541e6585535c8cee8fb8e1349d3254d5f'
  has: 67575ef3737dd3e4921297ba04b4ee281e4b10be
  says: the runtime code embeds signer 0x67575ef3
  for:
  - what
- id: no-setter
  selector: '0xcde0227541e6585535c8cee8fb8e1349d3254d5f'
  fn: setSigner(address)
  absent: true
  says: the paymaster has no setSigner function
  for:
  - action
  - evidence-1
  - justification
- id: no-upgrade
  selector: '0xcde0227541e6585535c8cee8fb8e1349d3254d5f'
  fn: upgradeTo(address)
  absent: true
  says: the paymaster has no upgradeTo function
  for:
  - upgradeable
- id: no-1271
  selector: '0xcde0227541e6585535c8cee8fb8e1349d3254d5f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the paymaster has no ERC-1271 function
  for:
  - evidence-1
  - what
- id: deposit
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcde0227541e6585535c8cee8fb8e1349d3254d5f'
  is: '2049128978720143'
  says: EntryPoint holds the paymaster's deposit
  for:
  - evidence-2
- id: no-set-verifying-signer
  selector: '0xcde0227541e6585535c8cee8fb8e1349d3254d5f'
  fn: setVerifyingSigner(address)
  absent: true
  says: no setVerifyingSigner function in the code
  for:
  - notes
- id: no-set-signer
  selector: '0xcde0227541e6585535c8cee8fb8e1349d3254d5f'
  fn: setSigner(address)
  absent: true
  says: no setSigner function in the code
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cde02275, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified EntryPoint v0.6 paymaster 0xcde02275 (6,459 bytes, not a proxy). verifyingSigner() returns
    0x67575eF3 (EOA, nonce 0, no code), owner() is 0x4e59b448 (a contract), entryPoint() is EntryPoint v0.6 0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789.
    The dispatcher carries validatePaymasterUserOp 0xf465c77e, the code embeds signer 0x67575ef3 and calls ecrecover;
    no setSigner, upgradeTo or ERC-1271 selector exists. EntryPoint balanceOf returns 2,049,128,978,720,143 wei;
    the paymaster holds 0 ETH. PQ-17 INFORMATIONAL migration notice, unfixed: no-vouch: validation runs in EntryPoint''s
    validation phase and the signer is not the sender, so its code cannot run first to vouch. Impact liveness: sponsorship
    stops. Refuter r-cde02275 agreed with no objection; no correction. Draft written by the reader session (subagent
    quota unavailable).'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm fixed signer 0x67575ef3, validatePaymasterUserOp with ecrecover, EntryPoint deposit, no setter/upgrade/ERC-1271; PQ-17 no-vouch fits."
  claims: "9241567a6a1a5f1b8d01ad5943b7d5639ad6ce848289df2211e8716fe78a6ef8"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer is an immutable/constant with no setter: no-set-verifying-signer and no-set-signer are absent (ok); only a new deployment replaces it; validation runs in the bundler, so no-vouch holds"
  claims: "e9e8716531722120ac8985b9676558e610995e848ece8f948748a6c96733d202"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the verifying signer is an immutable without code; no setter or upgrade; a user operation's sender isn't the signer, so nothing can vouch in validation."
  claims: "4041f3badc594f469c4d0291df74d6159fab07d7d76ddac585afab4f3abb21b8"
related: []
---

## What happens

This EntryPoint v0.6 paymaster validates userOps by recovering a signer with ecrecover and requiring the fixed signer 0x67575ef3. If that signer takes real code, ecrecover returns nothing and validation fails; the signer is not the sender and cannot vouch during validation.

## Evidence

- [The paymaster](https://etherscan.io/address/0xcde0227541e6585535c8cee8fb8e1349d3254d5f#code) returns signer 0x67575ef3 and calls ecrecover in validatePaymasterUserOp; no signer setter or ERC-1271 path exists.
- [EntryPoint](https://etherscan.io/address/0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789#code) holds the paymaster's 0.002 ETH deposit; entryPoint() returns EntryPoint v0.6.

## Reviewer notes

### Mechanism

The 6,459-byte paymaster returns verifyingSigner() 0x67575eF3 (EOA, nonce 0, no code), owner() 0x4e59b44847b379578588920cA78FbF26c0B4956C (a contract) and entryPoint() 0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789 (EntryPoint v0.6). Its dispatcher carries validatePaymasterUserOp 0xf465c77e, the runtime code embeds signer 0x67575ef3 and calls the ecrecover precompile; no setSigner, upgradeTo or ERC-1271 selector exists. The contract holds 0 ETH; EntryPoint balanceOf returns 2,049,128,978,720,143 wei. Validation runs in EntryPoint's validation phase, where the signer is not the sender and its account code cannot run first.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no isValidSignature selector exists and the check calls ecrecover directly.
- Ruled out: A signer setter or upgrade: the constant is in the runtime code and setSigner/upgradeTo are absent.
- Ruled out: A closed path: validatePaymasterUserOp is in the dispatcher and EntryPoint holds a non-zero deposit.
- Ruled out: Locked funds: the paymaster holds no ETH itself; its EntryPoint deposit is the operator's.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-27: stays no-vouch under the census ruling of #5704: key fixed in code, no direct-call setter behind an owner check.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
