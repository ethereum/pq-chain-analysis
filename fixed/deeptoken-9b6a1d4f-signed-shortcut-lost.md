---
id: deeptoken-9b6a1d4f-signed-shortcut-lost
format: 2
title: DeepNode (DN) holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b6a1d4fa5d90e5f2d34130053978d14cd301d58'
  name: DeepToken
  project: deepnode
  code: verified
  code_url: https://etherscan.io/address/0x563fe7f145f39e31cd7138193df6fe03f5b14253#code
  proxy_of: '0x563fe7f145f39e31cd7138193df6fe03f5b14253'
  copies: 1
  upgradeable: 'yes'
  admin: '0xcc1c3381fde6bc19596f7f6119fc4a44c5a3d636'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell DN holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: symbol
  call: '0x9b6a1d4fa5d90e5f2d34130053978d14cd301d58'
  fn: symbol()(string)
  is: DN
  says: the token's symbol at this address is DN
  for:
  - what
- id: supply
  call: '0x9b6a1d4fa5d90e5f2d34130053978d14cd301d58'
  fn: totalSupply()(uint256)
  is: '62000000000000000000000000'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: paused
  call: '0x9b6a1d4fa5d90e5f2d34130053978d14cd301d58'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-3
  - what
- id: permit-fn
  selector: '0x563fe7f145f39e31cd7138193df6fe03f5b14253'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x563fe7f145f39e31cd7138193df6fe03f5b14253'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x563fe7f145f39e31cd7138193df6fe03f5b14253'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x563fe7f145f39e31cd7138193df6fe03f5b14253'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: recover
  source: '0x563fe7f145f39e31cd7138193df6fe03f5b14253'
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
  source: '0x563fe7f145f39e31cd7138193df6fe03f5b14253'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve-on-owner
  source: '0x563fe7f145f39e31cd7138193df6fe03f5b14253'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 69
  has: _approve(owner, spender, value);
  says: permit sets an allowance on the holder's own tokens
  for:
  - whose
- id: approve-body
  source: '0x563fe7f145f39e31cd7138193df6fe03f5b14253'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-paused
  source: '0x563fe7f145f39e31cd7138193df6fe03f5b14253'
  file: contracts/base/ERC20ControlUpgradeable.sol
  line: 84
  has: whenNotPaused
  says: every allowance change, by permit or approve, is blocked while paused
  for:
  - evidence-3
  - what
- id: pause-fn
  source: '0x563fe7f145f39e31cd7138193df6fe03f5b14253'
  file: contracts/base/GuardControlUpgradeable.sol
  line: 37
  has: function pause() external virtual onlyRole(GUARDIAN_ROLE) {
  says: the guardian role can pause the token
  for:
  - evidence-3
  - what
- id: unpause-fn
  source: '0x563fe7f145f39e31cd7138193df6fe03f5b14253'
  file: contracts/base/GuardControlUpgradeable.sol
  line: 45
  has: function unpause() external virtual onlyRole(GUARDIAN_ROLE) {
  says: the guardian role can unpause the token
  for:
  - what
- id: team
  source: '0x563fe7f145f39e31cd7138193df6fe03f5b14253'
  file: contracts/DeepToken.sol
  line: 11
  has: ERC-20 token contract for the DeepNode protocol.
  says: the verified source names the DeepNode protocol as the token's
  for:
  - project
- id: holder-eoa-1
  call: '0x9b6a1d4fa5d90e5f2d34130053978d14cd301d58'
  fn: balanceOf(address)(uint256)
  args:
  - '0x70cb21f32f5065fd5a90325868cf878b5592f9b9'
  is: '876123705528572935433'
  says: an account holds DN at the block
  for:
  - whose
- id: holder-eoa-1-code
  code: '0x70cb21f32f5065fd5a90325868cf878b5592f9b9'
  is: empty
  says: that holder is an account with no code, a user who can sign permits
  for:
  - whose
- id: holder-eoa-2
  call: '0x9b6a1d4fa5d90e5f2d34130053978d14cd301d58'
  fn: balanceOf(address)(uint256)
  args:
  - '0xec4561b40b532edf1b67562c854c4d90f663bea4'
  is: '598786599722286289765'
  says: a second account holds DN at the block
  for:
  - whose
- id: holder-eoa-2-code
  code: '0xec4561b40b532edf1b67562c854c4d90f663bea4'
  is: empty
  says: that holder is an account with no code
  for:
  - whose
- id: holder-eoa-3
  call: '0x9b6a1d4fa5d90e5f2d34130053978d14cd301d58'
  fn: balanceOf(address)(uint256)
  args:
  - '0x34654f29335271c1b1b986002f6f8615b28bb6c3'
  is: '173597021000000000000'
  says: a third account holds DN at the block
  for:
  - whose
- id: holder-eoa-3-code
  code: '0x34654f29335271c1b1b986002f6f8615b28bb6c3'
  is: empty
  says: that holder is an account with no code
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9b6a1d4f, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DeepNode (DN) token proxy running DeepToken 0x563fe7f1: permit checks ECDSA only, with no ERC-1271
    path, and approve still works directly. Confirmed INFORMATIONAL PQ-19, live: not paused; only the guardian role
    can pause, which would close the path. whose users: holders'' own tokens; the proxy holds 0 ETH and 0 DN. Project
    deepnode from the verified source''s NatSpec. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires owner (ERC20PermitUpgradeable.sol:64-65), approve sets own allowance (:143); both hit _approve whenNotPaused, paused() false: live"
  claims: "f9336cb31630c073edea20e943a6813e101e60462f1e66b2e4cd41085de3e52e"
related: []
---

## What happens

The DeepNode (DN) token sets allowances by an ECDSA-signed permit or a direct approve. Both are live: the token is not paused, though its guardian role can pause and unpause them. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x563fe7f145f39e31cd7138193df6fe03f5b14253#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x563fe7f145f39e31cd7138193df6fe03f5b14253#code) sets the caller's own allowance and takes no signature.
- [pause](https://etherscan.io/address/0x563fe7f145f39e31cd7138193df6fe03f5b14253#code) is open to the guardian role and blocks permit and approve alike; the token is not paused.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable, lines 47-70) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA (line 64), requires it to equal the holder (line 65) and sets the holder's allowance (line 69). approve (ERC20Upgradeable, line 143) sets the caller's own allowance. Both reach _approve, which DeepToken overrides with whenNotPaused (ERC20ControlUpgradeable, line 84); the banlist is not checked there. pause and unpause (GuardControlUpgradeable, lines 37 and 45) are open to GUARDIAN_ROLE; paused() is false at the block. Nothing asks the holder's account: neither isValidSignature selector is in the implementation. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; an EIP-7702 delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code, and permit has no such branch.
- Ruled out: another signed function: the only ECDSA recovery in the verified source is in permit (line 64).
- Ruled out: an unused address: totalSupply() at this proxy is 62,000,000 DN, and EOAs with no code hold DN at the block.
- Ruled out: a pause that closes the path: paused() is false; the guardian role can pause, which stops approve as well, so it does not single out permit.
- Ruled out: most of the supply sits in two bridge contracts (an OP-stack L1StandardBridge proxy and a DeepTokenOFTAdapter proxy, per Etherscan); contracts do not sign permits, so they are not affected and were not used to back whose.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
