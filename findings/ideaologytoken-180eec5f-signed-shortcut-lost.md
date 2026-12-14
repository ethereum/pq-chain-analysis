---
id: ideaologytoken-180eec5f-signed-shortcut-lost
format: 2
title: IDEA holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve stays open to that holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x180eec5f436bd8008d998d7deab6f226cec4fada'
  name: IDEAologyToken
  code: verified
  code_url: https://etherscan.io/address/0x180eec5f436bd8008d998d7deab6f226cec4fada#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve instead of permit once their accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0x180eec5f436bd8008d998d7deab6f226cec4fada'
  fn: name()(string)
  is: IDEAology
  says: the token's name is IDEAology
  for:
  - what
- id: symbol
  call: '0x180eec5f436bd8008d998d7deab6f226cec4fada'
  fn: symbol()(string)
  is: IDEA
  says: the token's symbol is IDEA
  for:
  - what
- id: supply
  call: '0x180eec5f436bd8008d998d7deab6f226cec4fada'
  fn: totalSupply()(uint256)
  is: '500000000000000000000000'
  says: the supply is 500,000 IDEA at the block
  for:
  - evidence-3
  - what
  - whose
- id: deployer-bal
  call: '0x180eec5f436bd8008d998d7deab6f226cec4fada'
  fn: balanceOf(address)(uint256)
  args:
  - '0x46181dd28d421a45a7028b46d80c29f0b3129351'
  is: '500000000000000000000000'
  says: 0x46181dd2 holds the whole supply at the block
  for:
  - evidence-3
  - what
  - whose
- id: paused
  call: '0x180eec5f436bd8008d998d7deab6f226cec4fada'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-3
- id: admin-role
  call: '0x180eec5f436bd8008d998d7deab6f226cec4fada'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x46181dd28d421a45a7028b46d80c29f0b3129351'
  is: true
  says: 0x46181dd2 holds the default admin role at the block
  for:
  - evidence-3
  - what
  - whose
- id: minter-role
  call: '0x180eec5f436bd8008d998d7deab6f226cec4fada'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x46181dd28d421a45a7028b46d80c29f0b3129351'
  is: true
  says: 0x46181dd2 holds the minter role at the block
  for:
  - evidence-3
- id: pauser-role
  call: '0x180eec5f436bd8008d998d7deab6f226cec4fada'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  - '0x46181dd28d421a45a7028b46d80c29f0b3129351'
  is: true
  says: 0x46181dd2 holds the pauser role at the block
  for:
  - evidence-3
- id: admin-eoa
  code: '0x46181dd28d421a45a7028b46d80c29f0b3129351'
  is: empty
  says: 0x46181dd2 has no code at the block
  for:
  - notes
- id: permit-recover
  source: '0x180eec5f436bd8008d998d7deab6f226cec4fada'
  file: IDEAologyToken.sol
  line: 2149
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x180eec5f436bd8008d998d7deab6f226cec4fada'
  file: IDEAologyToken.sol
  lines:
  - 2150
  - 2154
  has: _approve(owner, spender, value);
  says: permit reverts unless the recovered address is the named owner, then sets that owner's allowance
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0x180eec5f436bd8008d998d7deab6f226cec4fada'
  file: IDEAologyToken.sol
  lines:
  - 901
  - 903
  has: if (signer == address(0)) {
  says: the library calls ecrecover and flags a zero result as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-throw
  source: '0x180eec5f436bd8008d998d7deab6f226cec4fada'
  file: IDEAologyToken.sol
  line: 926
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature() on that error
  for:
  - evidence-1
  - justification
  - what
- id: zero-permit
  call: '0x180eec5f436bd8008d998d7deab6f226cec4fada'
  data: '0xd505accf000000000000000000000000367e7b6ea2729a9797f6f8fb7c42d27e4ba17c12000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a permit whose signature recovers to zero reverts with ECDSAInvalidSignature() at the block
  for:
  - action
  - evidence-1
  - what
- id: permit-ok
  call: '0x180eec5f436bd8008d998d7deab6f226cec4fada'
  data: '0xd505accf000000000000000000000000367e7b6ea2729a9797f6f8fb7c42d27e4ba17c12000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bdf523b92c5090ebf8ddf4a946ae5549713b0d9cf90d647dd78d800ebcea10f4a43f3c566eaeb90a7a2637e93865c005834e4600bac005273c128f59c3b93f273'
  is: 0x
  says: 'a permit a fresh key signed for its own address is accepted at the block: the signed path is open'
  for:
  - evidence-1
- id: no1271-sel
  bytecode: '0x180eec5f436bd8008d998d7deab6f226cec4fada'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector, so it never asks a holder's account
  for:
  - evidence-1
  - what
- id: approve
  source: '0x180eec5f436bd8008d998d7deab6f226cec4fada'
  file: IDEAologyToken.sol
  lines:
  - 438
  - 442
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender
  source: '0x180eec5f436bd8008d998d7deab6f226cec4fada'
  file: IDEAologyToken.sol
  line: 130
  has: return msg.sender;
  says: the caller is msg.sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  call: '0x180eec5f436bd8008d998d7deab6f226cec4fada'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x367e7b6Ea2729a9797f6f8fb7C42D27E4bA17C12'
  is: true
  says: an account approves a spender by a direct call at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-proxy
  storage: '0x180eec5f436bd8008d998d7deab6f226cec4fada'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot of this address is empty
  for:
  - notes
- id: deploy-tx
  tx: '0x62650ec1aa2e81ad13c49d54ba2b240925daa754075e228907f0ccd7bbcea0ed'
  ok: true
  says: 0x46181dd2's transaction at block 23,381,254 created this token
  for:
  - notes
- id: deploy-before
  code: '0x180eec5f436bd8008d998d7deab6f226cec4fada'
  at: 23381253
  is: empty
  says: no code at the address at block 23,381,253
  for:
  - notes
- id: deploy-at
  code: '0x180eec5f436bd8008d998d7deab6f226cec4fada'
  at: 23381254
  is: contract
  says: the code is there from block 23,381,254
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-180eec5f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IDEAologyToken (IDEA) 0x180eec5f, OZ 5.0.2 ERC20Permit: permit recovers the signer with ECDSA.recover
    and reverts unless it equals the owner; a zero recovery reverts ECDSAInvalidSignature. No ERC-1271 selector
    in the code. approve sets the caller''s allowance directly, so a holder whose account takes real code loses
    permit only. Standalone token created at block 23,381,254 by EOA 0x46181dd2, which holds the default admin,
    minter and pauser roles and all 500,000 IDEA at block 26,438,999. The token is not paused, and a fresh-key permit
    succeeds at that block, so the token is live. Rated INFORMATIONAL, PQ-19 signed-shortcut-lost; whose=operator.
    The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned-block checks confirm live ECDSA-only permit, zero-recovery rejection and surviving direct approve, matching PQ-19; supply, roles and cap are supported, with no duplicate."
  claims: "d9c9ed52e83a69816e3e1fe1ea20789e093d3eaf69ce3dc35c36d4e0e1111ea9"
related: []
---

## What happens

The IDEAology (IDEA) token lets a holder approve a spender by an ECDSA-signed permit or by calling approve; all 500,000 IDEA sit with its admin 0x46181dd2. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x180eec5f436bd8008d998d7deab6f226cec4fada#code) accepts only an ECDSA signature of the named holder; a zero recovery reverts.
- [approve](https://etherscan.io/address/0x180eec5f436bd8008d998d7deab6f226cec4fada#code) sets the caller's allowance with no signature.
- [The token](https://etherscan.io/address/0x180eec5f436bd8008d998d7deab6f226cec4fada#readContract) is not paused; 0x46181dd2 holds the admin, minter and pauser roles and the whole supply.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 2132-2155) builds the EIP-712 digest with the holder's nonce, recovers the signer with OpenZeppelin 5.0.2 ECDSA.recover (line 2149) and reverts unless it equals the named owner (lines 2150-2152), then sets the allowance (line 2154). ECDSA.recover calls ecrecover with all remaining gas; a zero result becomes InvalidSignature (lines 901-903) and recover reverts with ECDSAInvalidSignature() (lines 913-916, 926). Under EIP-8151 ecrecover returns zero for a holder whose account has real code, so that holder's permits revert. approve (lines 438-442) sets the caller's own allowance with no signature, so the holder keeps the same act by a direct call. The contract is a standalone token created at block 23,381,254 by 0x46181dd2, which holds the default admin, minter and pauser roles and the whole 500,000 IDEA supply at block 26,438,999; it is not paused and the cap is 5,000,000 IDEA.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code holds no ERC-1271 isValidSignature selector, so permit never asks a holder's account.
- Ruled out: a closed path: a permit a fresh key signed for its own address succeeds in an eth_call at the block, and the token is not paused.
- Ruled out: an unused implementation: this address is not a proxy; its constructor set its roles and minted its supply, so it is a standalone token.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas, and a holder can always replace a permit's allowance with approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
