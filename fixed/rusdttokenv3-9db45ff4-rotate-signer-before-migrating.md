---
id: rusdttokenv3-9db45ff4-rotate-signer-before-migrating
format: 2
title: 'RUSDTTokenV3: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Supply equals the certified reserve at the block. If the attestor raises it, a signer with real code breaks minting.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9db45ff45713084fd91916923ec4408cb908cc74'
  name: RUSDTTokenV3
  code: verified
  code_url: https://etherscan.io/address/0x9db45ff45713084fd91916923ec4408cb908cc74#code
  copies: 2
  family: 516a78c48af4b185fe5f664889f80335
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x9db45ff45713084fd91916923ec4408cb908cc74'
  file: src/RUSDTTokenV3.sol
  line: 277
  has: address signer = ECDSA.recover(digest, signature);
  says: mintAgainstDesignatedVault recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9db45ff45713084fd91916923ec4408cb908cc74'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9db45ff45713084fd91916923ec4408cb908cc74'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x9db45ff45713084fd91916923ec4408cb908cc74'
  file: src/RUSDTTokenV3.sol
  line: 278
  has: if (!hasRole(MINTER_ROLE, signer)) revert InvalidSignature();
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x9db45ff45713084fd91916923ec4408cb908cc74'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-role
  call: '0x9db45ff45713084fd91916923ec4408cb908cc74'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6', '0x322ae5a09beccb92cf8ef867ca5bd469c3873baa']
  is: true
  says: '0x322a…3baa holds MINTER_ROLE, the signing role, at the block'
  for: [evidence-2, notes]
- id: admin-role
  call: '0x9db45ff45713084fd91916923ec4408cb908cc74'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0x322ae5a09beccb92cf8ef867ca5bd469c3873baa']
  is: true
  says: '0x322a…3baa also holds DEFAULT_ADMIN_ROLE, so it can call grantRole for another signer'
  for: [action, evidence-2, notes]
- id: signer-code
  code: '0x322ae5a09beccb92cf8ef867ca5bd469c3873baa'
  is: empty
  says: the signing-role holder 0x322a…3baa has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0x56ac3128709d0c35e7ba11966e582ff4377e081fc3fa1945bd082a52a0e1ce50'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: shut-condition
  source: '0x9db45ff45713084fd91916923ec4408cb908cc74'
  file: src/RUSDTTokenV3.sol
  line: 272
  has: 'if (totalSupply() + authorization.amount > certifiedReserve) revert InsufficientCertifiedReserve();'
  says: 'mintAgainstDesignatedVault reverts when the mint would take supply above the certified reserve'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x9db45ff45713084fd91916923ec4408cb908cc74'
  fn: 'remainingMintable()(uint256)'
  is: 0
  says: 'nothing is left to mint at the block: supply equals the certified reserve, so any mint of more than zero is shut'
  for: [what, evidence-2, justification, notes]
- id: shut-flag-reserve
  call: '0x9db45ff45713084fd91916923ec4408cb908cc74'
  fn: 'certifiedReserve()(uint256)'
  is: 49000304000000
  says: 'the certified reserve at the block'
  for: [what, notes]
- id: shut-flag-supply
  call: '0x9db45ff45713084fd91916923ec4408cb908cc74'
  fn: 'totalSupply()(uint256)'
  is: 49000304000000
  says: 'the supply at the block equals the certified reserve'
  for: [what, notes]
- id: shut-setter
  source: '0x9db45ff45713084fd91916923ec4408cb908cc74'
  file: src/RUSDTTokenV3.sol
  lines: [202, 219]
  has: 'onlyRole(VAULT_RESERVE_ATTESTOR_ROLE)'
  says: 'attestDesignatedVaultReserve adds a new active attestation and sets certifiedReserve; only the reserve attestor role may call it'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x9db45ff45713084fd91916923ec4408cb908cc74'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x1e64bb9c121dd04256e4141b94447f683bc71dc372e72abfd6ae43dbb34bfdea', '0x322ae5a09beccb92cf8ef867ca5bd469c3873baa']
  is: true
  says: '0x322ae5a09beccb92cf8ef867ca5bd469c3873baa holds the reserve attestor role at the block'
  for: [what, evidence-2, notes]
- id: shut-owner-role
  call: '0x9db45ff45713084fd91916923ec4408cb908cc74'
  fn: 'VAULT_RESERVE_ATTESTOR_ROLE()(bytes32)'
  is: '0x1e64bb9c121dd04256e4141b94447f683bc71dc372e72abfd6ae43dbb34bfdea'
  says: 'the reserve attestor role id'
  for: [what, notes]
- id: shut-owner-nonce
  nonce: '0x322ae5a09beccb92cf8ef867ca5bd469c3873baa'
  min: 1
  says: 'the attestor has sent transactions; signer-code shows it has no code'
  for: [what, notes]
- id: shut-not-paused
  call: '0x9db45ff45713084fd91916923ec4408cb908cc74'
  fn: 'paused()(bool)'
  is: false
  says: 'not paused at the block: neither minting nor a new attestation is stopped by the pause'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintAgainstDesignatedVault checks only ECDSA vs MINTER_ROLE (src/RUSDTTokenV3.sol:277-278), no 1271; grantRole present; shut at supply=reserve but live attestor 0x322a\u20263baa can reopen"
  claims: "ac533b712f71f3a26bcaf6793480a13e25293f1d15c8907ede65c2e6f28743af"
related: []
---

## What happens

RUSDTTokenV3's mintAgainstDesignatedVault checks a role holder's ECDSA signature, and at the block it is shut: supply has reached the certified reserve. The attestor can raise the reserve; then a signer that takes real code breaks minting. EIP-7702 delegations still work. Add a new signer first.

## Evidence

- [mintAgainstDesignatedVault](https://etherscan.io/address/0x9db45ff45713084fd91916923ec4408cb908cc74#code) recovers the signature with ECDSA and accepts only a holder of its signing role; the code never asks that account.
- [grantRole](https://etherscan.io/address/0x9db45ff45713084fd91916923ec4408cb908cc74#code) changes who may sign. Supply equals the certified reserve at the block; the attestor can raise it with [attestDesignatedVaultReserve](https://etherscan.io/address/0x9db45ff45713084fd91916923ec4408cb908cc74#code).
- [0x322a…3baa](https://etherscan.io/address/0x322ae5a09beccb92cf8ef867ca5bd469c3873baa), an account without code, holds the signing role (MINTER_ROLE) and the admin role at the block, so it can grant the signing role to another key; a [transaction](https://etherscan.io/tx/0x56ac3128709d0c35e7ba11966e582ff4377e081fc3fa1945bd082a52a0e1ce50) to the contract succeeded.

## Reviewer notes

### Mechanism

mintAgainstDesignatedVault (src/RUSDTTokenV3.sol, line 257) recovers a signer on line 277 and tests it on line 278 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalSupply equals certifiedReserve (49,000,304 at 6 decimals) at the block, so any mint reverts (line 272). The reserve attestor 0x322a…3baa, an account without code that has sent transactions, can raise the reserve with attestDesignatedVaultReserve (lines 202-219); the contract is not paused, and the path is not closed for good. It last recovered a signature on record on 2026-09-25, recovering 0x322a…3baa; 2 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#513) states the shut signed path and how it reopens; migration notice and rating stand.
