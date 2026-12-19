---
id: hemi-eb964a1a-signed-shortcut-lost
format: 2
title: HEMI holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb964a1a6fab73b8c72a0d15c7337fa4804f484d'
  name: Hemi
  code: verified
  code_url: https://etherscan.io/address/0xeb964a1a6fab73b8c72a0d15c7337fa4804f484d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x694fa0816999da16e8783c0f5cde68c13a33c4e6'
value:
  usd: 499
  basis: held
activity: {}
impact: liveness
action: Tell HEMI holders that permit and delegateBySig stop once their account takes real code; direct approve
  and delegate keep working.
evidence_level: source
checks:
- id: name
  call: '0xeb964a1a6fab73b8c72a0d15c7337fa4804f484d'
  fn: name()(string)
  is: Hemi
  says: the token's name is Hemi
  for:
  - what
- id: symbol
  call: '0xeb964a1a6fab73b8c72a0d15c7337fa4804f484d'
  fn: symbol()(string)
  is: HEMI
  says: the token's symbol is HEMI
  for:
  - what
- id: supply
  call: '0xeb964a1a6fab73b8c72a0d15c7337fa4804f484d'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000000'
  says: 10 billion HEMI are outstanding at the block
  for:
  - what
- id: permit-recover
  source: '0xeb964a1a6fab73b8c72a0d15c7337fa4804f484d'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xeb964a1a6fab73b8c72a0d15c7337fa4804f484d'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 62
  - 64
  has: revert ERC2612InvalidSigner(signer, owner);
  says: the recovered address must be the owner named in the call
  for:
  - action
  - evidence-1
  - what
- id: permit-set
  source: '0xeb964a1a6fab73b8c72a0d15c7337fa4804f484d'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 66
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance
  for:
  - what
- id: approve-direct
  source: '0xeb964a1a6fab73b8c72a0d15c7337fa4804f484d'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 126
  - 130
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - justification
  - what
- id: bysig-recover
  source: '0xeb964a1a6fab73b8c72a0d15c7337fa4804f484d'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 154
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0xeb964a1a6fab73b8c72a0d15c7337fa4804f484d'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 161
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - what
- id: delegate-direct
  source: '0xeb964a1a6fab73b8c72a0d15c7337fa4804f484d'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 135
  - 138
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - justification
  - what
- id: ecdsa-zero
  source: '0xeb964a1a6fab73b8c72a0d15c7337fa4804f484d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a recovery that returns no address is an error, which recover turns into a revert
  for:
  - evidence-2
  - what
- id: permit-ok
  call: '0xeb964a1a6fab73b8c72a0d15c7337fa4804f484d'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001cd47644539acec3da5e3ecf5fe8863c628a9c97e8b71e9ea9167a6f4f83c03c3233dc8526591113660fa42769f7ad4e111a2c0bf977e65f1a90d777135287d967'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a zero-allowance permit signed by the owner it names, with its ECDSA key, succeeds
  for:
  - what
- id: permit-wrong
  call: '0xeb964a1a6fab73b8c72a0d15c7337fa4804f484d'
  data: '0xd505accf00000000000000000000000055a7dcfbea1db7290093f57b7684494c0f8eba59000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001cd47644539acec3da5e3ecf5fe8863c628a9c97e8b71e9ea9167a6f4f83c03c3233dc8526591113660fa42769f7ad4e111a2c0bf977e65f1a90d777135287d967'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x4b800e46000000000000000000000000022860993a17bc0b69eafbacd9012ff46184d1fe00000000000000000000000055a7dcfbea1db7290093f57b7684494c0f8eba59'
  says: the same signature naming another owner reverts with ERC2612InvalidSigner
  for:
  - evidence-1
  - what
- id: approve-call
  call: '0xeb964a1a6fab73b8c72a0d15c7337fa4804f484d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - '1'
  from: '0x55a7dcfbea1db7290093f57b7684494c0f8eba59'
  is: true
  says: a holder sets an allowance by a direct call with no signature
  for:
  - justification
- id: delegate-call
  call: '0xeb964a1a6fab73b8c72a0d15c7337fa4804f484d'
  data: '0x5c19a95c0000000000000000000000000000000000000000000000000000000000001234'
  from: '0x55a7dcfbea1db7290093f57b7684494c0f8eba59'
  is: 0x
  says: a holder delegates its votes by a direct call with no signature
  for:
  - justification
- id: approve-tx
  tx: '0x72e82153e3ec0242df077ce7a6a6616996f2757cbcf1d103d44d441b3d000659'
  to: '0xeb964a1a6fab73b8c72a0d15c7337fa4804f484d'
  ok: true
  says: a holder called approve on the token directly on 2026-11-17
  for:
  - evidence-3
- id: approve-log
  logs: '0xeb964a1a6fab73b8c72a0d15c7337fa4804f484d'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  topics:
  - '0x00000000000000000000000064eac284be878ad740fbf5b0eb3827f49825951f'
  from: 26435493
  to: 26435493
  count: 1
  says: that call emitted an Approval for owner 0x64eac284 at block 26,435,493
  for:
  - evidence-3
- id: approve-code
  code: '0x64eac284be878ad740fbf5b0eb3827f49825951f'
  is: empty
  says: that holder is a plain account
  for:
  - evidence-3
- id: no-1271
  bytecode: '0xeb964a1a6fab73b8c72a0d15c7337fa4804f484d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xeb964a1a6fab73b8c72a0d15c7337fa4804f484d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eb964a1a, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (live Hemi token): OZ5 permit and delegateBySig ECDSA only (no ERC-1271)
    beside approve and delegate; whose unset (USDC stuck at the token address). INFORMATIONAL PQ-19, liveness. Refuter
    agreed with no objection.'
related: []
---

## What happens

The Hemi token (HEMI, 10 billion supply) lets holders approve a spender and delegate votes by ECDSA signature (permit, delegateBySig) or by direct approve and delegate calls. A holder whose account takes real code can no longer use the signed ways; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xeb964a1a6fab73b8c72a0d15c7337fa4804f484d#code) recovers the signer with ECDSA and reverts unless it is the owner named in the call; the code never asks the owner's account.
- [delegateBySig](https://etherscan.io/address/0xeb964a1a6fab73b8c72a0d15c7337fa4804f484d#code) recovers the signer with ECDSA, reverts on a zero result and delegates that signer's votes.
- A holder [approved a spender directly](https://etherscan.io/tx/0x72e82153e3ec0242df077ce7a6a6616996f2757cbcf1d103d44d441b3d000659) on 2026-11-17, without a signature.

## Reviewer notes

### Mechanism

Hemi (contracts/Hemi.sol) is OpenZeppelin 5 ERC20 with ERC20Permit, ERC20Votes and Ownable2Step; it overrides neither permit nor the votes functions (it adds emissions settings for its owner). permit (ERC20Permit.sol, lines 44-67) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover (line 61), reverts with ERC2612InvalidSigner unless it equals the owner named in the call (lines 62-64) and sets that owner's allowance (line 66). approve (ERC20.sol, lines 126-130) sets the caller's own allowance with no signature. delegateBySig (Votes.sol, lines 143-162) recovers the signer (line 154), checks the signer's nonce and delegates the signer's votes (line 161); delegate (lines 135-138) does the same for the caller. ECDSA.tryRecover calls the plain ecrecover builtin (no fixed gas amount) and recover reverts on a zero result (ECDSA.sol, lines 148-150). Under EIP-8151 a holder whose account has real code no longer recovers; an EIP-7702 delegation still recovers. A permit for a zero allowance signed with a test key (private key 1) succeeds at the block; the same signature naming the holder 0x55a7dcfb...ba59 reverts with ERC2612InvalidSigner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code; permit and delegateBySig have no such branch.
- Ruled out: another signed function: the source recovers a signature only in permit and delegateBySig; Hemi overrides neither.
- Ruled out: a fixed gas amount on the recovery: OpenZeppelin's ECDSA uses Solidity's plain ecrecover.
- Ruled out: something that breaks with nobody migrating: a row added in review, with no replay or traced recovery in the dossier.
- Ruled out: an unused address: 5 Transfer logs at block 26,438,900 (2026-11-18), from two transactions, and a direct approve at block 26,435,493.
- Ruled out: the $499 the token's own address holds: tokens sent to the token contract; its owner functions only set emissions, and EIP-8151 does not change that. Whose loss they were is not shown, so whose is left unset.
- Ruled out: the owner 0x694fa081...c4e6: it sets emissions only and has no power over permit or delegation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
