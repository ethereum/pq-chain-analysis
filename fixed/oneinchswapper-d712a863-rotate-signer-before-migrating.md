---
id: oneinchswapper-d712a863-rotate-signer-before-migrating
format: 2
title: 'OneInchSwapper: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Its vault does not let it swap at the block. If a Safe grants that again, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd712a863766de7e7ca13289a97997e01832a6571'
  name: OneInchSwapper
  code: verified
  code_url: https://etherscan.io/address/0xd712a863766de7e7ca13289a97997e01832a6571#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSwapSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd712a863766de7e7ca13289a97997e01832a6571'
  file: contracts/actions/swap/BaseSwapper.sol
  line: 116
  has: address signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(message), sig);
  says: _validateSig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd712a863766de7e7ca13289a97997e01832a6571'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd712a863766de7e7ca13289a97997e01832a6571'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd712a863766de7e7ca13289a97997e01832a6571'
  file: contracts/actions/swap/BaseSwapper.sol
  line: 117
  has: require(signer == swapSigner, 'SWAPPER_INVALID_SIGNATURE');
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd712a863766de7e7ca13289a97997e01832a6571'
  file: contracts/actions/swap/BaseSwapper.sol
  line: 67
  has: function setSwapSigner
  says: setSwapSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd712a863766de7e7ca13289a97997e01832a6571'
  fn: swapSigner()(address)
  is: '0x6278c27cf5534f07fa8f1ab6188a155cb8750ffa'
  says: The signer it keeps in storage is 0x6278c27cf5534f07fa8f1ab6188a155cb8750ffa at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x6278c27cf5534f07fa8f1ab6188a155cb8750ffa'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x3e88c9b0e3be6817973a6e629211e702d12c577f'
  file: 'contracts/SmartVault.sol'
  line: 477
  has: ') external override auth returns (uint256 amountOut) {'
  says: 'the smart vault''s swap, which call reaches, reverts unless its caller is authorized for it'
  for: [what, justification, notes]
- id: shut-condition-2
  source: '0xd712a863766de7e7ca13289a97997e01832a6571'
  file: 'contracts/actions/swap/OneInchSwapper.sol'
  line: 50
  has: 'smartVault.swap('
  says: 'call goes through the smart vault''s swap'
  for: [what, notes]
- id: shut-vault
  call: '0xd712a863766de7e7ca13289a97997e01832a6571'
  fn: 'smartVault()(address)'
  is: '0x94dd9c6152a2a0bbcb52d3297b723a6f01d5f9f7'
  says: 'the smart vault this contract acts for'
  for: [what, notes]
- id: shut-vault-code
  code: '0x94dd9c6152a2a0bbcb52d3297b723a6f01d5f9f7'
  is: contract
  bytes: 45
  says: 'the smart vault is a minimal proxy of the verified SmartVault implementation'
  for: [what, notes]
- id: shut-vault-impl
  bytecode: '0x94dd9c6152a2a0bbcb52d3297b723a6f01d5f9f7'
  has: '3e88c9b0e3be6817973a6e629211e702d12c577f'
  says: 'the proxy delegates to 0x3e88c9b0e3be6817973a6e629211e702d12c577f'
  for: [what, notes]
- id: shut-flag
  call: '0x94dd9c6152a2a0bbcb52d3297b723a6f01d5f9f7'
  fn: 'isAuthorized(address,bytes4)(bool)'
  args: ['0xd712a863766de7e7ca13289a97997e01832a6571', '0x37e0ac02']
  is: false
  says: 'the smart vault does not let this contract call swap at the block: call is shut'
  for: [what, evidence-2, notes]
- id: shut-also-1
  call: '0xd712a863766de7e7ca13289a97997e01832a6571'
  fn: 'isAuthorized(address,bytes4)(bool)'
  args: ['0xb3afb6db38a8e72905165c1fbb96772e63560790', '0x10d511e0']
  is: false
  says: 'the relayer authorized for call at deployment no longer is'
  for: [notes]
- id: shut-setter
  source: '0x3e88c9b0e3be6817973a6e629211e702d12c577f'
  file: '@mimic-fi/v2-helpers/contracts/auth/Authorizer.sol'
  line: 54
  has: 'function authorize(address who, bytes4 what) external override auth {'
  says: 'an authorized account can let this contract swap again with authorize'
  for: [what, evidence-2, notes]
- id: shut-setter-2
  source: '0x17b198f1ba26daa9d1fba35a51b807e091769af9'
  file: 'contracts/permissions/PermissionsManager.sol'
  line: 45
  has: 'function execute(PermissionChangeRequest[] memory requests) external auth {'
  says: 'the permissions manager grants permissions on other contracts through execute'
  for: [what, evidence-2, notes]
- id: shut-admin
  call: '0x94dd9c6152a2a0bbcb52d3297b723a6f01d5f9f7'
  fn: 'isAuthorized(address,bytes4)(bool)'
  args: ['0x17b198f1ba26daa9d1fba35a51b807e091769af9', '0x933f0f3c']
  is: true
  says: 'the permissions manager may call authorize on the smart vault'
  for: [what, evidence-2, notes]
- id: shut-admin-2
  call: '0xd712a863766de7e7ca13289a97997e01832a6571'
  fn: 'isAuthorized(address,bytes4)(bool)'
  args: ['0x17b198f1ba26daa9d1fba35a51b807e091769af9', '0x933f0f3c']
  is: true
  says: 'the permissions manager may call authorize on this contract'
  for: [notes]
- id: shut-owner
  call: '0x17b198f1ba26daa9d1fba35a51b807e091769af9'
  fn: 'isAuthorized(address,bytes4)(bool)'
  args: ['0xc38c5f97b34e175ffd35407fc91a937300e33860', '0xa207b336']
  is: true
  says: 'the Safe 0xc38c5f97b34e175ffd35407fc91a937300e33860 may call execute on the permissions manager'
  for: [what, evidence-2, notes]
- id: shut-owner-threshold
  call: '0xc38c5f97b34e175ffd35407fc91a937300e33860'
  fn: 'getThreshold()(uint256)'
  is: 1
  says: 'that Safe has a threshold of 1'
  for: [what, notes]
- id: shut-owner-nonce
  call: '0xc38c5f97b34e175ffd35407fc91a937300e33860'
  fn: 'nonce()(uint256)'
  is: 458
  says: 'that Safe has executed 458 transactions'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: BaseSwapper.sol:116-117 recovers with ECDSA and requires the stored swapSigner, which setSwapSigner (line 67) can replace; no 1271 selector; the signer 0x6278\u20260ffa has no code."
  claims: "3a3ca13638086b8ea1605c6ad0c2f2f8c97e7ba92006d68d581b84b9eb778ac5"
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BaseSwapper.sol:116-117 recovers and matches swapSigner (setSwapSigner :67); no 1271 selector; vault denies swap 0x37e0ac02 but the Safe can re-grant via PermissionsManager.execute"
  claims: "4e49e80f1a907908a66d55883210a55033bb5fa92ebaa15e09a7c9a4aa263964"
related: []
---

## What happens

OneInchSwapper's call checks the stored signer's ECDSA signature, and at the block call is shut: its smart vault does not let it swap. A Safe can grant that again; then a signer that takes real code breaks call. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_validateSig](https://etherscan.io/address/0xd712a863766de7e7ca13289a97997e01832a6571#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSwapSigner](https://etherscan.io/address/0xd712a863766de7e7ca13289a97997e01832a6571#code) changes the signer. Its vault does not let it swap at the block; a Safe can grant that again with [execute](https://etherscan.io/address/0x17b198f1ba26daa9d1fba35a51b807e091769af9#code).
- The signer at the block is [0x6278…0ffa](https://etherscan.io/address/0x6278c27cf5534f07fa8f1ab6188a155cb8750ffa), an account without code.

## Reviewer notes

### Mechanism

_validateSig (contracts/actions/swap/BaseSwapper.sol, line 106) recovers a signer on line 116 and tests it on line 117 against the signer it keeps in storage (swapSigner() returns 0x6278c27cf5534f07fa8f1ab6188a155cb8750ffa). Neither isValidSignature selector is in the code, so that account is never asked. setSwapSigner (contracts/actions/swap/BaseSwapper.sol, line 67) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: call ends in smartVault.swap (OneInchSwapper.sol line 50), and the smart vault 0x94dd…f9f7 does not authorize this contract for swap at the block (SmartVault.sol line 477), so call reverts; the relayer authorized for call at deployment no longer is. The permissions manager 0x17b1…9af9 may call authorize (Authorizer.sol line 54) on both contracts, and its execute (PermissionsManager.sol line 45) is open to the Safe 0xc38c…3860 (threshold 1, 458 transactions); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#510) states the shut signed path and how it reopens; migration notice and rating stand.
