---
id: levelstakingpool-7fda203f-rotate-signer-before-migrating
format: 2
title: Level staking pool signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The stored Level signer stops counting if its account takes real code; the owner Safe can replace
  it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7fda203f6f77545548e984133be62693bcd61497'
  name: LevelStakingPool
  label: 'Level Money : Level Staking Pool'
  code: verified
  code_url: https://etherscan.io/address/0x7fda203f6f77545548e984133be62693bcd61497#code
  copies: 1
  upgradeable: 'no'
  admin: '0x343acce723339d5a417411d8ff57fde8886e91dc'
value:
  usd: 9574
  whose: users
  basis: held
activity:
  txs_90d: 21
impact: liveness
action: Have the owner Safe set a new Level signer with setLevelSigner before that signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x7fda203f6f77545548e984133be62693bcd61497'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 23
  has: ECDSA.tryRecover(hash, signature);
  says: the signature is first recovered with ECDSA
  for:
  - justification
  - what
- id: erc1271
  source: '0x7fda203f6f77545548e984133be62693bcd61497'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 41
  - 43
  has: signer.staticcall(
  says: if ECDSA does not match, the signer is asked through ERC-1271
  for:
  - justification
  - what
- id: migrate
  source: '0x7fda203f6f77545548e984133be62693bcd61497'
  file: contracts/LevelStakingPool.sol
  lines:
  - 201
  - 209
  has: levelSigner,
  says: migrate checks the authorisation signature against the stored levelSigner and reverts if invalid
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7fda203f6f77545548e984133be62693bcd61497'
  file: contracts/LevelStakingPool.sol
  lines:
  - 286
  - 292
  has: function setLevelSigner(address _signer) external onlyOwner
  says: setLevelSigner replaces the stored signer, for the owner only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x7fda203f6f77545548e984133be62693bcd61497'
  fn: owner()(address)
  is: '0x343ACce723339D5A417411D8Ff57fde8886E91dc'
  says: the owner is the Safe at 0x343a...
  for:
  - action
  - justification
  - what
- id: ownercode
  call: '0x343acce723339d5a417411d8ff57fde8886e91dc'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a live Safe contract (version 1.3.0)
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x7fda203f6f77545548e984133be62693bcd61497'
  fn: levelSigner()(address)
  is: '0x000000000000000000000000000000000000dEaD'
  says: the stored Level signer is the dead address
  for:
  - what
- id: signercode
  code: '0x000000000000000000000000000000000000dead'
  is: empty
  says: the dead address has no code
  for:
  - what
- id: balance
  source: '0x7fda203f6f77545548e984133be62693bcd61497'
  file: contracts/LevelStakingPool.sol
  line: 37
  has: mapping(address => mapping(address => uint256)) public balance;
  says: the pool tracks what each staker deposited, so what it holds is the stakers'
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7fda203f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Level staking pool (OpenZeppelin 5.0.0 SignatureChecker, ECDSA before ERC-1271): migrate trusts one
    stored levelSigner, a dead address at the block, so the path is dormant (stated); the owner Safe can reopen
    it with setLevelSigner. migrateWithSig (staker''s own signature, owner-only) is a different shape named in the
    notes. INFORMATIONAL PQ-17; refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LevelStakingPool.sol:201-209 checks levelSigner, setLevelSigner onlyOwner (Safe); card states the ERC-1271 fallback and dormant dEaD signer; all checks ok"
  claims: "b497a6eeb24cf1cbfeb35a2b77142fee8e0b14d6e27f18a28841526dcfc2a531"
related: []
---

## What happens

Stakers migrate with an authorisation signed by a stored Level signer, checked by ECDSA first. That signer is the dead address today, so the path is dormant; the owner Safe can set a new one. A new signer whose account takes real code stops counting unless its code answers ERC-1271; EIP-7702 works.

## Evidence

- [migrate](https://etherscan.io/address/0x7fda203f6f77545548e984133be62693bcd61497#code) checks the authorisation against the stored levelSigner, which setLevelSigner replaces.

## Reviewer notes

### Mechanism

migrate (LevelStakingPool.sol, lines 172-218) rebuilds an Ethereum-signed-message hash over the migrator contract, expiry, pool address and chain id and passes it with the caller's authorisation signature to SignatureChecker.isValidSignatureNow(levelSigner, ...). That helper (SignatureChecker.sol, lines 22-27) recovers with ECDSA, and only if the recovered address differs asks the signer through ERC-1271. levelSigner is a storage variable set in the constructor and replaced by setLevelSigner (lines 286-292, onlyOwner). At the block it is the dead address 0x...dEaD, which has no code and has sent nothing, so no authorisation is accepted now. The owner is a Safe (VERSION 1.3.0) and Ownable2Step cannot renounce, so the path can be restarted by setting a live signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A direct path for the same act: migrate has no owner or user call that skips the Level signature; the staker's own exit is withdraw (lines 113-120), a different act that never uses the signer.
- Ruled out: migrateWithSig (lines 125-167) checks the staker's own signature through the same helper, but only the owner can call it and the staker can withdraw directly; a different shape (a signed shortcut), not this signer.
- Ruled out: ERC-1271 for the signer: the signer is not a contract today; a plain account whose migration to real code would be asked through its new code.
- Ruled out: An implementation or proxy: the address runs its own code, upgradeable no, copies 1, 21 calls in 90 days to withdraw.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
