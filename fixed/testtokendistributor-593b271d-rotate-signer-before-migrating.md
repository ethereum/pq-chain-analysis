---
id: testtokendistributor-593b271d-rotate-signer-before-migrating
format: 2
title: 'TestTokenDistributor: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "Claims are off: it lacks its token's minter role. If the token admin grants it, a signer with real code breaks claims."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x593b271deccdd966af735e3beaa0948032fc1245'
  name: TestTokenDistributor
  code: verified
  code_url: https://etherscan.io/address/0x593b271deccdd966af735e3beaa0948032fc1245#code
  copies: 3
  family: 49c66a04ad203f6b84419db273066d8b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setTrustedSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x593b271deccdd966af735e3beaa0948032fc1245'
  file: contracts/Aurtusd/TestTokenDistributor.sol
  line: 85
  has: if (ECDSA.recover(digest, v.signature) != trustedSigner) revert InvalidSignature();
  says: _processClaim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x593b271deccdd966af735e3beaa0948032fc1245'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x593b271deccdd966af735e3beaa0948032fc1245'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x593b271deccdd966af735e3beaa0948032fc1245'
  file: contracts/Aurtusd/TestTokenDistributor.sol
  line: 106
  has: function setTrustedSigner
  says: setTrustedSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x593b271deccdd966af735e3beaa0948032fc1245'
  fn: trustedSigner()(address)
  is: '0xeeae344bd230d5e2e25fe4fb33eb45f9dad96e1b'
  says: The signer it keeps in storage is 0xeeae344bd230d5e2e25fe4fb33eb45f9dad96e1b at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xeeae344bd230d5e2e25fe4fb33eb45f9dad96e1b'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: 'the signer''s account holds an EIP-7702 delegation: an ECDSA key still controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x593b271deccdd966af735e3beaa0948032fc1245'
  file: contracts/Aurtusd/TestTokenDistributor.sol
  line: 93
  has: token.mint(v.claimer, payout);
  says: after the signature check, every claim mints its payout through the token
  for:
  - what
  - justification
  - notes
- id: guard-nonzero
  source: '0x593b271deccdd966af735e3beaa0948032fc1245'
  file: contracts/Aurtusd/TestTokenDistributor.sol
  line: 88
  has: if (v.cumulativeAmount <= alreadyClaimed) revert NothingToClaim();
  says: a claim with nothing to pay reverts, so every claim that gets through mints a nonzero payout
  for:
  - what
  - notes
- id: token
  call: '0x593b271deccdd966af735e3beaa0948032fc1245'
  fn: token()(address)
  is: '0xe3cde09a7b6d612049c85a862f5570ac09a902cb'
  says: the token it mints through is 0xe3cde09a7b6d612049c85a862f5570ac09a902cb
  for:
  - what
  - evidence-2
  - notes
- id: guard-minter
  source: '0xe3cde09a7b6d612049c85a862f5570ac09a902cb'
  file: contracts/Aurtusd/AuroraTestToken.sol
  line: 41
  has: 'function mint(address to, uint256 amount) external onlyRole(MINTER_ROLE) {'
  says: the token mints only for a holder of MINTER_ROLE
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xe3cde09a7b6d612049c85a862f5570ac09a902cb'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x593b271deccdd966af735e3beaa0948032fc1245'
  is: false
  says: at the block the distributor does not hold the token's MINTER_ROLE, so every claim reverts at the mint
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-setter
  source: '0xe3cde09a7b6d612049c85a862f5570ac09a902cb'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 120
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: grantRole gives a role; only a holder of that role's admin role can call it
  for:
  - what
  - evidence-2
  - notes
- id: minter-admin-role
  call: '0xe3cde09a7b6d612049c85a862f5570ac09a902cb'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: MINTER_ROLE's admin role is DEFAULT_ADMIN_ROLE
  for:
  - what
  - evidence-2
  - notes
- id: admin
  call: '0xe3cde09a7b6d612049c85a862f5570ac09a902cb'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xeeae344bd230d5e2e25fe4fb33eb45f9dad96e1b'
  is: true
  says: 0xeeae344bd230d5e2e25fe4fb33eb45f9dad96e1b holds the token's DEFAULT_ADMIN_ROLE, so it can grant MINTER_ROLE
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: admin-code
  code: '0xeeae344bd230d5e2e25fe4fb33eb45f9dad96e1b'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the token admin is an account with an EIP-7702 delegation, which its key controls
  for:
  - evidence-2
  - notes
- id: batch-skips
  source: '0x593b271deccdd966af735e3beaa0948032fc1245'
  file: contracts/Aurtusd/TestTokenDistributor.sol
  line: 69
  has: emit ClaimSkipped(vouchers[i].claimer, reason);
  says: batchClaim catches a claim that reverts and skips it
  for:
  - notes
- id: admin-live
  nonce: '0xeeae344bd230d5e2e25fe4fb33eb45f9dad96e1b'
  is: 68
  says: the token admin has sent 68 transactions, so it can act
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _processClaim (line 85) checks ECDSA.recover against trustedSigner; every claim mints via token.mint, gated by MINTER_ROLE that the distributor lacks and the live DEFAULT_ADMIN can grant"
  claims: "140c56df1135ffca5fc0f0bbeb88d97ff0efb8731459ec5c463239a360a93ace"
related: []
---

## What happens

TestTokenDistributor checks the signer's ECDSA signature for claims, but claims are off: it lacks its token's minter role. The token's admin can grant it; then a signer that takes real code breaks claims. EIP-7702 delegations still work. setTrustedSigner changes the signer.

## Evidence

- [_processClaim](https://etherscan.io/address/0x593b271deccdd966af735e3beaa0948032fc1245#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setTrustedSigner](https://etherscan.io/address/0x593b271deccdd966af735e3beaa0948032fc1245#code) changes the signer; the [token](https://etherscan.io/address/0xe3cde09a7b6d612049c85a862f5570ac09a902cb#code) admin can grant the minter role it lacks, so claims are off.
- The signer at the block is [0xeeae…6e1b](https://etherscan.io/address/0xeeae344bd230d5e2e25fe4fb33eb45f9dad96e1b), an account with an EIP-7702 delegation, which keeps working.

## Reviewer notes

### Mechanism

_processClaim (contracts/Aurtusd/TestTokenDistributor.sol, line 79) recovers a signer on line 85 and tests it on line 85 against the signer it keeps in storage (trustedSigner() returns 0xeeae344bd230d5e2e25fe4fb33eb45f9dad96e1b). Neither isValidSignature selector is in the code, so that account is never asked. setTrustedSigner (contracts/Aurtusd/TestTokenDistributor.sol, line 106) writes it. The signer's account holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: after the signature check _processClaim mints a nonzero payout through token.mint (line 93; a zero payout reverts at line 88), and the token 0xe3cde09a7b6d612049c85a862f5570ac09a902cb mints only for MINTER_ROLE (AuroraTestToken.sol, line 41), which the distributor lacks at the block; batchClaim skips each such claim. The token's DEFAULT_ADMIN_ROLE, MINTER_ROLE's admin, is held by 0xeeae344bd230d5e2e25fe4fb33eb45f9dad96e1b, an EIP-7702-delegated account with nonce 68, which can grant the role with grantRole (AccessControl.sol, line 120). The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
