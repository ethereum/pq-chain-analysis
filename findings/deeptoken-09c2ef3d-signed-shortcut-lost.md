---
id: deeptoken-09c2ef3d-signed-shortcut-lost
format: 2
title: DeepNode holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09c2ef3d63e3bfee9f90953cbeeb6d8940fc1dd2'
  name: DeepToken
  project: deepnode
  code: verified
  code_url: https://etherscan.io/address/0xebe5ff86a620041b46ebbe19989f15523d0261ec#code
  proxy_of: '0xebe5ff86a620041b46ebbe19989f15523d0261ec'
  copies: 2
  family: cc603ccc9a9ab3e6bb726ad1f8a5cc0c
  upgradeable: 'yes'
  admin: '0xca200dd0f4193538c8c2da6a4fccbbf1a569e53f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0xebe5ff86a620041b46ebbe19989f15523d0261ec'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xebe5ff86a620041b46ebbe19989f15523d0261ec'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xebe5ff86a620041b46ebbe19989f15523d0261ec'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 47
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xebe5ff86a620041b46ebbe19989f15523d0261ec'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xebe5ff86a620041b46ebbe19989f15523d0261ec'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xebe5ff86a620041b46ebbe19989f15523d0261ec'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 145
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xebe5ff86a620041b46ebbe19989f15523d0261ec'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xebe5ff86a620041b46ebbe19989f15523d0261ec'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x09c2ef3d63e3bfee9f90953cbeeb6d8940fc1dd2'
  fn: totalSupply()(uint256)
  is: 60000000000000000000000000
  says: the token has a supply of 60,000,000 at this address
  for:
  - what
- id: name
  call: '0x09c2ef3d63e3bfee9f90953cbeeb6d8940fc1dd2'
  fn: name()(string)
  is: DeepNode
  says: the token's name is DeepNode
  for:
  - what
- id: not-paused
  call: '0x09c2ef3d63e3bfee9f90953cbeeb6d8940fc1dd2'
  fn: paused()(bool)
  is: false
  says: approvals are not paused at the block
  for:
  - notes
- id: team
  source: '0xebe5ff86a620041b46ebbe19989f15523d0261ec'
  file: contracts/DeepToken.sol
  line: 11
  has: ERC-20 token contract for the DeepNode protocol.
  says: the verified source names the DeepNode protocol as the token's
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-09c2ef3d, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DeepToken ($DN) proxy of 0xebe5ff86: permit accepts only an ECDSA signature from the holder, with
    no ERC-1271 path, beside a direct approve: PQ-19, INFORMATIONAL. 60,000,000 tokens in supply and not paused
    at the block. Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's ECDSA.recover must equal owner (ERC20PermitUpgradeable.sol:64-65), approve sets caller's allowance (ERC20Upgradeable.sol:143-145), no 1271 selector, paused() false"
  claims: "62d099c4544eb717fecc8e9df6358e4e6c940dc561e4983f2ed519163809dd57"
related: []
---

## What happens

The DeepNode token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xebe5ff86a620041b46ebbe19989f15523d0261ec#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xebe5ff86a620041b46ebbe19989f15523d0261ec#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation is DeepToken. permit (ERC20PermitUpgradeable.sol, line 47) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover on line 64 and reverts on line 65 unless the recovered address equals the holder, then calls _approve. approve (ERC20Upgradeable.sol, line 143) sets the caller's own allowance through the same _approve. DeepToken overrides _approve only to add whenNotPaused (ERC20ControlUpgradeable.sol, line 84), which guards both paths alike; paused() is false at the block. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the implementation's code, and permit's source has no such branch.
- Ruled out: another signed function: no function in the implementation's source recovers a signature except permit and the ECDSA library it calls.
- Ruled out: an unused implementation: this address is the proxy, and totalSupply() through it is 60,000,000 $DN tokens (60,000,000 x 10^18 base units).
- Ruled out: a path closed today: paused() is false at the block; a guardian can pause, which stops permit and approve alike.
- Ruled out: a fixed gas amount: ECDSA.recover calls the precompile through Solidity's ecrecover, which forwards the available gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
