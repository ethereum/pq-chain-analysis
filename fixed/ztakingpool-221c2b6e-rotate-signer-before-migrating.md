---
id: ztakingpool-221c2b6e-rotate-signer-before-migrating
format: 2
title: ZtakingPool's migration signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Migration works until the signer's account takes real code without ERC-1271; the owner can then set
  a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x221c2b6ee63dcede31ea703898ae15d889d881f0'
  name: ZtakingPool
  code: verified
  code_url: https://etherscan.io/address/0x221c2b6ee63dcede31ea703898ae15d889d881f0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe42a95c84f9dd116066effb733e8294931967a0d'
value:
  usd: 84
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setZircuitSigner, or give the new code ERC-1271, before the signer's account takes
  real code.
evidence_level: source
checks:
- id: sig
  source: '0x221c2b6ee63dcede31ea703898ae15d889d881f0'
  file: contracts/ZtakingPool.sol
  lines:
  - 106
  - 109
  has: SignatureChecker.isValidSignatureNow(zircuitSigner, constructedHash, _authorizationSignatureFromZircuit)
  says: migrate reverts unless the stored zircuitSigner signed the migration
  for:
  - evidence-1
  - justification
  - what
- id: lib
  source: '0x221c2b6ee63dcede31ea703898ae15d889d881f0'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 22
  - 27
  has: isValidERC1271SignatureNow(signer, hash, signature)
  says: the library tries ECDSA first and asks the signer through ERC-1271 only when that fails
  for:
  - action
  - justification
  - what
- id: rotate
  source: '0x221c2b6ee63dcede31ea703898ae15d889d881f0'
  file: contracts/ZtakingPool.sol
  lines:
  - 135
  - 141
  has: zircuitSigner = _signer;
  says: setZircuitSigner, onlyOwner, replaces the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0x221c2b6ee63dcede31ea703898ae15d889d881f0'
  file: contracts/ZtakingPool.sol
  lines:
  - 62
  - 70
  has: IERC20(_token).safeTransfer(msg.sender, _amount);
  says: withdraw returns a staker's tokens with no signature and no pause modifier
  for:
  - evidence-2
  - what
- id: no-pause
  source: '0x221c2b6ee63dcede31ea703898ae15d889d881f0'
  file: contracts/ZtakingPool.sol
  lines:
  - 72
  - 78
  has: bytes calldata _authorizationSignatureFromZircuit
  says: migrate is declared external with no whenNotPaused modifier
  for:
  - what
- id: paused
  call: '0x221c2b6ee63dcede31ea703898ae15d889d881f0'
  fn: paused()(bool)
  args: []
  is: false
  says: the pool is not paused
  for:
  - what
- id: signer
  call: '0x221c2b6ee63dcede31ea703898ae15d889d881f0'
  fn: zircuitSigner()(address)
  args: []
  is: '0xE42A95c84f9dd116066Effb733e8294931967a0d'
  says: the stored signer
  for:
  - action
  - what
- id: owner
  call: '0x221c2b6ee63dcede31ea703898ae15d889d881f0'
  fn: owner()(address)
  args: []
  is: '0xE42A95c84f9dd116066Effb733e8294931967a0d'
  says: the owner is the same account as the signer
  for:
  - action
  - justification
  - what
- id: signer-eoa
  code: '0xe42a95c84f9dd116066effb733e8294931967a0d'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - what
- id: owner-live
  nonce: '0xe42a95c84f9dd116066effb733e8294931967a0d'
  is: 573
  says: the owner and signer account has sent 573 transactions, so it can act
  for:
  - justification
- id: stake-user
  call: '0x221c2b6ee63dcede31ea703898ae15d889d881f0'
  fn: balance(address,address)(uint256)
  args:
  - '0xfae103dc9cf190ed75350761e95403b7b8afa6c0'
  - '0x9f90c1c2c1e0d1c0e520364706e199e3a4deeb55'
  is: 1000000000000000000
  says: a staker other than the owner has 1 rswETH staked
  for:
  - whose
- id: stake-owner
  call: '0x221c2b6ee63dcede31ea703898ae15d889d881f0'
  fn: balance(address,address)(uint256)
  args:
  - '0xfae103dc9cf190ed75350761e95403b7b8afa6c0'
  - '0xe42a95c84f9dd116066effb733e8294931967a0d'
  is: 0
  says: the owner has no rswETH staked
  for:
  - whose
- id: bal-rsweth
  call: '0xfae103dc9cf190ed75350761e95403b7b8afa6c0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x221c2b6ee63dcede31ea703898ae15d889d881f0'
  is: 1146105153420383004
  says: the pool holds 1.146105153420383004 rswETH
  for:
  - whose
- id: bal-ezeth
  call: '0xbf5495efe5db9ce00f80364c8b423567e58d2110'
  fn: balanceOf(address)(uint256)
  args:
  - '0x221c2b6ee63dcede31ea703898ae15d889d881f0'
  is: 43000000000000000
  says: the pool holds 0.043 ezETH
  for:
  - notes
- id: bal-rseth
  call: '0xa1290d69c65a6fe4df752f95823fae25cb99e5a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x221c2b6ee63dcede31ea703898ae15d889d881f0'
  is: 14000000000000000
  says: the pool holds 0.014 rsETH
  for:
  - notes
- id: bal-1155
  call: '0x0da6a03809408a9f58ffbb2964808b9a895498e6'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x221c2b6ee63dcede31ea703898ae15d889d881f0'
  - 0
  is: 0
  says: the pool holds none of the ERC-1155 it once received
  for:
  - notes
- id: bal-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x221c2b6ee63dcede31ea703898ae15d889d881f0'
  is: 0
  says: the pool holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-221c2b6e, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ZtakingPool 0x221c2b6e: migrate needs the stored zircuitSigner''s signature through OpenZeppelin
    SignatureChecker, ECDSA first and ERC-1271 second, so it stays affected; the signer is the owner''s plain account
    (573 transactions), which can replace it with setZircuitSigner (onlyOwner checks the caller, so it works after
    taking code). INFORMATIONAL PQ-17, impact liveness: withdraw needs no signature and no pause, so nothing locks.
    Path open: migrate has no pause modifier, the expiry is the caller''s. Holds stakers'' ezETH, rswETH and rsETH,
    each with a balance check. Refuter agreed; no corrections.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: migrate checks zircuitSigner via SignatureChecker ECDSA-first (ZtakingPool.sol:107, SignatureChecker.sol:22-27); setZircuitSigner (135-141) rotates; owner=signer EOA, nonce 573"
  claims: "4fc5eb451ab699d3486e6e4f5a912a891102df5587852487f1c0057ef6c93599"
related: []
---

## What happens

Stakers move their stake to a migrator only with the stored signer's signature, checked by ECDSA first, then ERC-1271. That signer is the owner's plain account; no pause applies to it. If it takes real code without ERC-1271, migrating stops until the owner sets a new signer; withdraw still works.

## Evidence

- [migrate](https://etherscan.io/address/0x221c2b6ee63dcede31ea703898ae15d889d881f0#code) requires the stored signer's signature; setZircuitSigner lets the owner replace that signer.
- [withdraw](https://etherscan.io/address/0x221c2b6ee63dcede31ea703898ae15d889d881f0#code) returns a staker's tokens with no signature and no pause check.

## Reviewer notes

### Mechanism

migrate (ZtakingPool.sol 72-127) reads the caller's stake for each token, rejects an expired signature, hashes the tokens, migrator, expiry, this address and chain id as an eth_sign message, and calls SignatureChecker.isValidSignatureNow(zircuitSigner, ...) (106-109). The library (22-27) tries ECDSA.tryRecover first and, when that does not match, asks the signer through ERC-1271. Under EIP-8151 a signer account with real code recovers nothing, so only an ERC-1271 answer from its new code keeps migration open; an EIP-7702 delegation keeps working. On success the stake is zeroed, approved to the migrator and handed to it. setZircuitSigner (135-141) is onlyOwner; the owner and the signer are the same plain account, which has sent 573 transactions, so it can rotate. withdraw (62-70) returns a staker's balance with no signature and no pause, so stakers keep a direct exit. migrate has no whenNotPaused modifier, and paused() is false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271-first checker: the library tries ECDSA before ERC-1271 (SignatureChecker.sol 22-27), so a signer with real code that does not answer ERC-1271 stops counting.
- Ruled out: a closed path: migrate has no pause guard and no expiry stored on chain; each signature carries its own expiry.
- Ruled out: locked funds: stakers withdraw directly (lines 62-70); the pool holds 0.043 ezETH, 1.146105153420383004 rswETH and 0.014 rsETH of stakes, no ETH, and none of a spam ERC-1155 it once received.
- Ruled out: a rated issue: nothing here uses a fixed gas amount, and no other party holds a signature checked later; the signature is checked in the same call that uses it.
- Ruled out: a team name: the source names a Zircuit signer, but who deployed this pool is not shown, so no project is set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
