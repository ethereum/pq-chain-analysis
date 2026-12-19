---
id: mapstonecore-065918dc-rotate-signer-before-migrating
format: 2
title: 'MapstoneCore: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The contract is paused. If the owner unpauses it, a signer with real code breaks signed mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x065918dc56567139c7c85c290d42ce29cc36dbe5'
  name: MapstoneCore
  code: verified
  code_url: https://etherscan.io/address/0x065918dc56567139c7c85c290d42ce29cc36dbe5#code
  copies: 4
  family: 4b29e367425813fc5fb87a65a0e422d4
  upgradeable: 'no'
  admin: '0x5df66d0de7742deb32868916cfe08f39518d5e6e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setMintAuthorizationSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x065918dc56567139c7c85c290d42ce29cc36dbe5'
  file: contracts/MapstoneCore.sol
  line: 736
  has: address recovered = _recoverSigner(
  says: _verifyAndConsumeMintAuthorization recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x065918dc56567139c7c85c290d42ce29cc36dbe5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x065918dc56567139c7c85c290d42ce29cc36dbe5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x065918dc56567139c7c85c290d42ce29cc36dbe5'
  file: contracts/MapstoneCore.sol
  line: 740
  has: if (recovered != mintAuthorizationSigner) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x065918dc56567139c7c85c290d42ce29cc36dbe5'
  file: contracts/MapstoneCore.sol
  line: 593
  has: function setMintAuthorizationSigner
  says: setMintAuthorizationSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x065918dc56567139c7c85c290d42ce29cc36dbe5'
  fn: mintAuthorizationSigner()(address)
  is: '0x9378e4e12ae3fc5c8f86a1aafab947fa69254c06'
  says: The signer it keeps in storage is 0x9378e4e12ae3fc5c8f86a1aafab947fa69254c06 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x9378e4e12ae3fc5c8f86a1aafab947fa69254c06'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x065918dc56567139c7c85c290d42ce29cc36dbe5'
  file: 'contracts/MapstoneCore.sol'
  line: 758
  has: 'require(!pause, "Contract paused");'
  says: 'createToken, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x065918dc56567139c7c85c290d42ce29cc36dbe5'
  fn: 'pause()(bool)'
  is: true
  says: 'At the block pause() is true, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x065918dc56567139c7c85c290d42ce29cc36dbe5'
  file: 'contracts/MapstoneCore.sol'
  lines:
  - 1042
  - 1043
  has: 'function setPaused(bool _paused) external onlyOwner {'
  says: 'The owner can unpause it with setPaused'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x065918dc56567139c7c85c290d42ce29cc36dbe5'
  fn: 'owner()(address)'
  is: '0x5df66d0de7742deb32868916cfe08f39518d5e6e'
  says: 'The owner is a Safe multisig that can unpause it'
  for:
  - what
  - evidence-2
  - notes
- id: owner-safe
  bytecode: '0x5df66d0de7742deb32868916cfe08f39518d5e6e'
  has: 'a619486e'
  says: 'The owner''s code is a Safe proxy: it answers masterCopy()'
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
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: createToken requires !pause (line 758), and pause() is true at the block; the owner, a Safe proxy (code with masterCopy), can clear it with setPaused (line 1042). Every claim is backed by a check that passed on the node."
  claims: "17c41effc546ef42712eec437dd4f56b0e8daae6bf98195b1c9030ae646ded4a"
related: []
---

## What happens

MapstoneCore checks the signer's ECDSA signature for signed mints, but the contract is paused. The owner can unpause it; then a signer that takes real code breaks signed mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifyAndConsumeMintAuthorization](https://etherscan.io/address/0x065918dc56567139c7c85c290d42ce29cc36dbe5#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMintAuthorizationSigner and setPaused](https://etherscan.io/address/0x065918dc56567139c7c85c290d42ce29cc36dbe5#code) change the signer and unpause the contract, which is paused; only the owner can call them.
- The signer at the block is [0x9378…4c06](https://etherscan.io/address/0x9378e4e12ae3fc5c8f86a1aafab947fa69254c06), an account without code.

## Reviewer notes

### Mechanism

_verifyAndConsumeMintAuthorization (contracts/MapstoneCore.sol, line 722) recovers a signer on line 736 and tests it on line 740 against the signer it keeps in storage (mintAuthorizationSigner() returns 0x9378e4e12ae3fc5c8f86a1aafab947fa69254c06). Neither isValidSignature selector is in the code, so that account is never asked. setMintAuthorizationSigner (contracts/MapstoneCore.sol, line 593) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: pause() is true, so createToken, the signed entry, reverts at line 758. The owner, a Safe multisig, can unpause it with setPaused (line 1042); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
