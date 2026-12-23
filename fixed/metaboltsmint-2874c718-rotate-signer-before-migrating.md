---
id: metaboltsmint-2874c718-rotate-signer-before-migrating
format: 2
title: 'MetaboltsMint: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Deposits are closed. If the owner reopens them, a signer with real code breaks signed deposits.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2874c718d7426fe54ba5ffa12af3dca7b3f3ed7e'
  name: MetaboltsMint
  code: verified
  code_url: https://etherscan.io/address/0x2874c718d7426fe54ba5ffa12af3dca7b3f3ed7e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x029a891c5e67164dcb101c8b000c453c5a37f4fc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2874c718d7426fe54ba5ffa12af3dca7b3f3ed7e'
  file: mtbt-nft/MetaboltsMint.sol
  line: 83
  has: 'require(recoverSigner(message, _sig) == signVerifier, "MetaboltsMint: invalid signature");'
  says: depositAp recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2874c718d7426fe54ba5ffa12af3dca7b3f3ed7e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2874c718d7426fe54ba5ffa12af3dca7b3f3ed7e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2874c718d7426fe54ba5ffa12af3dca7b3f3ed7e'
  file: mtbt-nft/MetaboltsMint.sol
  line: 203
  has: function setSignVerifier
  says: setSignVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2874c718d7426fe54ba5ffa12af3dca7b3f3ed7e'
  fn: signVerifier()(address)
  is: '0xe90382e2c5df76013df8af89051797b3351da9ca'
  says: The signer it keeps in storage is 0xe90382e2c5df76013df8af89051797b3351da9ca at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xe90382e2c5df76013df8af89051797b3351da9ca'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x2874c718d7426fe54ba5ffa12af3dca7b3f3ed7e'
  file: 'mtbt-nft/MetaboltsMint.sol'
  line: 78
  has: 'require( isDeposit, "MetaboltsMint: deposit is not open");'
  says: 'depositAp, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x2874c718d7426fe54ba5ffa12af3dca7b3f3ed7e'
  fn: 'isDeposit()(bool)'
  is: false
  says: 'At the block isDeposit() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x2874c718d7426fe54ba5ffa12af3dca7b3f3ed7e'
  file: 'mtbt-nft/MetaboltsMint.sol'
  lines:
  - 194
  - 195
  has: 'function setStage(bool _isDeposit, bool _isPrivateMint, bool _isWhitelistMint, bool _isPublicMint) external onlyOwner {'
  says: 'The owner can reopen them with setStage'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x2874c718d7426fe54ba5ffa12af3dca7b3f3ed7e'
  fn: 'owner()(address)'
  is: '0x029a891c5e67164dcb101c8b000c453c5a37f4fc'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: depositAp line 83 checks ecrecover against stored signVerifier (codeless 0xe903\u2026), no 1271 selector; onlyOwner setSignVerifier (line 203) lets a live EOA owner rotate it."
  claims: "f18d258fd0973153f6255729254b2280d242172d45170d84ad933ec5cded127e"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require( isDeposit, \"MetaboltsMint: deposit is not open\");') that fails at the block ( fn: 'isDeposit()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setStage(bool _isDeposit, bool _isPrivateMint, bool _isWhitelistMint, boo). Every claim is backed by a check that passed on the node."
  claims: "13c0b0054835919e242295cdd63d60858bec80065fa8cd34675596fc937f418a"
related: []
---

## What happens

MetaboltsMint checks the signer's ECDSA signature for signed deposits, but deposits are closed. The owner can reopen them; then a signer that takes real code breaks signed deposits. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [depositAp](https://etherscan.io/address/0x2874c718d7426fe54ba5ffa12af3dca7b3f3ed7e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignVerifier and setStage](https://etherscan.io/address/0x2874c718d7426fe54ba5ffa12af3dca7b3f3ed7e#code) change the signer and reopen deposits, which are closed; only the owner can call them.
- The signer at the block is [0xe903…a9ca](https://etherscan.io/address/0xe90382e2c5df76013df8af89051797b3351da9ca), an account without code.

## Reviewer notes

### Mechanism

depositAp (mtbt-nft/MetaboltsMint.sol, line 73) recovers a signer on line 83 and tests it on line 83 against the signer it keeps in storage (signVerifier() returns 0xe90382e2c5df76013df8af89051797b3351da9ca). Neither isValidSignature selector is in the code, so that account is never asked. setSignVerifier (mtbt-nft/MetaboltsMint.sol, line 203) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isDeposit() is false, so depositAp, the signed entry, reverts at line 78. The owner, an account without code that has sent transactions, can reopen them with setStage (line 194); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
