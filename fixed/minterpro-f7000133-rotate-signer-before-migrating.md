---
id: minterpro-f7000133-rotate-signer-before-migrating
format: 2
title: 'MinterPro: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Minting is paused at the block. If the manager reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf700013344d33a24c5d7907969b84cba9c6468f0'
  name: MinterPro
  code: verified
  code_url: https://etherscan.io/address/0xf700013344d33a24c5d7907969b84cba9c6468f0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf700013344d33a24c5d7907969b84cba9c6468f0'
  file: contracts/MinterPro.sol
  line: 176
  has: address signer_ = _recoverSigner(ethSignedMessageHash, signature);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf700013344d33a24c5d7907969b84cba9c6468f0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf700013344d33a24c5d7907969b84cba9c6468f0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xf700013344d33a24c5d7907969b84cba9c6468f0'
  file: contracts/MinterPro.sol
  line: 177
  has: return (signer_ == _signer && signer_ != address(0));
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf700013344d33a24c5d7907969b84cba9c6468f0'
  file: contracts/MinterPro.sol
  line: 298
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf700013344d33a24c5d7907969b84cba9c6468f0'
  fn: getSigner()(address)
  is: '0x5a0c717085ff891ad0940612b403035d425ba83f'
  says: The signer it keeps in storage is 0x5a0c717085ff891ad0940612b403035d425ba83f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x5a0c717085ff891ad0940612b403035d425ba83f'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xf700013344d33a24c5d7907969b84cba9c6468f0'
  file: 'MinterPro.sol'
  line: 102
  has: ') external payable whenPaid(msg.value) whenNotExpired(expiry) nonZeroAddress(to) whenNotPaused {'
  says: 'mintPro reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xf700013344d33a24c5d7907969b84cba9c6468f0'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: mintPro is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xf700013344d33a24c5d7907969b84cba9c6468f0'
  file: 'MinterPro.sol'
  lines: [327, 328]
  has: 'function unpause() external onlyRole(MANAGER_ROLE) { _unpause();'
  says: 'the manager can unpause it with unpause'
  for: [what, evidence-2, notes]
- id: shut-manager
  call: '0xf700013344d33a24c5d7907969b84cba9c6468f0'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08', '0xd2a3d88f31315ea9442d7d25cd30871bed0044ff']
  is: true
  says: '0xd2a3…44ff holds MANAGER_ROLE'
  for: [what, notes]
- id: shut-manager-threshold
  call: '0xd2a3d88f31315ea9442d7d25cd30871bed0044ff'
  fn: 'getThreshold()(uint256)'
  is: 2
  says: 'the manager is a Safe with a threshold of 2'
  for: [what, notes]
- id: shut-manager-unpause
  call: '0xf700013344d33a24c5d7907969b84cba9c6468f0'
  data: '0x3f4ba83a'
  from: '0xd2a3d88f31315ea9442d7d25cd30871bed0044ff'
  is: '0x'
  says: 'unpause succeeds from the manager'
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (MinterPro.sol:176-177) compares ecrecover's result with stored _signer and has no 1271 path; setSigner (line 298) replaces it; the signer 0x5a0c\u2026a83f has no code."
  claims: "4d6a8502f7271ed17c1b3101660dc001817aab38f5b9697fad12a7c4ba814058"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPro is shut at the block (paused() read; MinterPro.sol:102); the manager can reopen it with unpause (line 327); recovery against the signer, no 1271 selector."
  claims: "404b028d189a25f76d6d676b2c9638baa24768a66764d0d914c9666057167576"
related: []
---

## What happens

MinterPro's mintPro checks the stored signer's ECDSA signature, and at the block mintPro is shut: minting is paused. The manager can unpause it; then a signer that takes real code breaks mintPro. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verify](https://etherscan.io/address/0xf700013344d33a24c5d7907969b84cba9c6468f0#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and unpause](https://etherscan.io/address/0xf700013344d33a24c5d7907969b84cba9c6468f0#code) change the signer and unpause mintPro, which is shut at the block; only the manager can call them.
- The signer at the block is [0x5a0c…a83f](https://etherscan.io/address/0x5a0c717085ff891ad0940612b403035d425ba83f), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/MinterPro.sol, line 175) recovers a signer on line 176 and tests it on line 177 against the signer it keeps in storage (getSigner() returns 0x5a0c717085ff891ad0940612b403035d425ba83f). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/MinterPro.sol, line 298) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so mintPro, which is whenNotPaused (line 102), reverts. The manager, a Safe with a threshold of 2, can unpause it (line 327); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#588) states the shut signed path and how it reopens; migration notice and rating stand.
