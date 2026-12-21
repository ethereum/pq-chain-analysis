---
id: heroesofvaldir-97a2bfa9-rotate-signer-before-migrating
format: 2
title: Heroes of Valdir mints refuse a backend key whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a backend-role key moves its account to real code; the admin can grant the role to
  another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97a2bfa934741355dfe854ec116c278754802655'
  name: HeroesOfValdir
  code: verified
  code_url: https://etherscan.io/address/0x97a2bfa934741355dfe854ec116c278754802655#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant BACKEND_ROLE to a key without real code with grantRole before a backend key's account moves to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x97a2bfa934741355dfe854ec116c278754802655'
  file: src/HeroesOfValdir.sol
  line: 334
  has: address recovered = digest.recover(r, vs);
  says: _consumeSignature recovers the signer with OpenZeppelin ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x97a2bfa934741355dfe854ec116c278754802655'
  file: src/HeroesOfValdir.sol
  line: 335
  has: if (!hasRole(BACKEND_ROLE, recovered)) revert InvalidSignature();
  says: the recovered address must hold BACKEND_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: g1
  source: '0x97a2bfa934741355dfe854ec116c278754802655'
  file: src/HeroesOfValdir.sol
  line: 163
  has: _consumeSignature(structHash, nonce, deadline, r, vs);
  says: mintLegendary requires the backend signature
  for:
  - what
- id: g2
  source: '0x97a2bfa934741355dfe854ec116c278754802655'
  file: src/HeroesOfValdir.sol
  line: 226
  has: _consumeSignature(structHash, nonce, deadline, r, vs);
  says: mergeToMythical requires the backend signature
  for:
  - what
- id: g3
  source: '0x97a2bfa934741355dfe854ec116c278754802655'
  file: src/HeroesOfValdir.sol
  line: 267
  has: _consumeSignature(structHash, nonce, deadline, r, vs);
  says: mergeToUnique requires the backend signature
  for:
  - what
- id: g4
  source: '0x97a2bfa934741355dfe854ec116c278754802655'
  file: src/HeroesOfValdir.sol
  line: 303
  has: _consumeSignature(
  says: mergeToUniqueTop10 requires the backend signature
  for:
  - what
- id: ecr
  source: '0x97a2bfa934741355dfe854ec116c278754802655'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA uses the ecrecover precompile
  for:
  - what
- id: ecrzero
  source: '0x97a2bfa934741355dfe854ec116c278754802655'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 149
  - 151
  has: if (signer == address(0)) {
  says: a zero recovery is an InvalidSignature error
  for:
  - what
- id: throw
  source: '0x97a2bfa934741355dfe854ec116c278754802655'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts on that error
  for:
  - what
- id: zero
  call: '0x97a2bfa934741355dfe854ec116c278754802655'
  data: '0x31c7feb900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x97a2bfa934741355dfe854ec116c278754802655':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x00000000000000000000000000000000000000000000ffffffffff0000000001'
  reverts_with: '0xf645eedf'
  says: with the mint window forced open, a signature that recovers zero makes mintLegendary revert ECDSAInvalidSignature()
  for:
  - what
- id: no1271
  selector: '0x97a2bfa934741355dfe854ec116c278754802655'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: backend
  call: '0x97a2bfa934741355dfe854ec116c278754802655'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x25cf2b509f2a7f322675b2a5322b182f44ad2c03ac941a0af17c9b178f5d5d5f'
  - '0x165576822b178b40d615f69d965ef45c25e23ef9'
  is: true
  says: 0x1655…3ef9 holds BACKEND_ROLE
  for:
  - evidence-2
  - what
- id: admin
  call: '0x97a2bfa934741355dfe854ec116c278754802655'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x165576822b178b40d615f69d965ef45c25e23ef9'
  is: true
  says: 0x1655…3ef9 holds ADMIN_ROLE
  for:
  - evidence-2
  - what
- id: default
  call: '0x97a2bfa934741355dfe854ec116c278754802655'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x165576822b178b40d615f69d965ef45c25e23ef9'
  is: true
  says: 0x1655…3ef9 holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: roleadmin
  call: '0x97a2bfa934741355dfe854ec116c278754802655'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x25cf2b509f2a7f322675b2a5322b182f44ad2c03ac941a0af17c9b178f5d5d5f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers BACKEND_ROLE
  for:
  - action
  - justification
  - what
- id: grant
  source: '0x97a2bfa934741355dfe854ec116c278754802655'
  file: node_modules/@openzeppelin/contracts/access/AccessControl.sol
  line: 122
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: a role's admin grants it by a direct call
  for:
  - action
  - justification
  - what
- id: signercode
  code: '0x165576822b178b40d615f69d965ef45c25e23ef9'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: 0x1655…3ef9 is an account with an EIP-7702 delegation
  for:
  - notes
- id: signernonce
  nonce: '0x165576822b178b40d615f69d965ef45c25e23ef9'
  is: 209
  says: 0x1655…3ef9 has sent 209 transactions, so it is live
  for:
  - what
- id: launch
  call: '0x97a2bfa934741355dfe854ec116c278754802655'
  fn: launchAt()(uint40)
  is: 0
  says: no mint window start is set
  for:
  - evidence-3
  - what
- id: end
  call: '0x97a2bfa934741355dfe854ec116c278754802655'
  fn: endAt()(uint40)
  is: 0
  says: no mint window end is set
  for:
  - evidence-3
  - what
- id: ended
  call: '0x97a2bfa934741355dfe854ec116c278754802655'
  data: '0x31c7feb900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x206422d50000000000000000000000000000000000000000000000000000000000000000'
  says: mintLegendary reverts MintEnded(0) at the block
  for:
  - evidence-3
  - what
- id: window
  source: '0x97a2bfa934741355dfe854ec116c278754802655'
  file: src/HeroesOfValdir.sol
  line: 438
  has: function setMintWindow(uint40 newLaunchAt, uint40 newEndAt) external onlyRole(ADMIN_ROLE) {
  says: ADMIN_ROLE sets the mint window
  for:
  - what
- id: legsupply
  call: '0x97a2bfa934741355dfe854ec116c278754802655'
  fn: legendarySupply()(uint32)
  is: 0
  says: no Legendary token has been minted
  for:
  - evidence-3
  - what
- id: mythsupply
  call: '0x97a2bfa934741355dfe854ec116c278754802655'
  fn: mythicalSupply()(uint32)
  is: 0
  says: no Mythical token has been minted
  for:
  - evidence-3
- id: uniqsupply
  call: '0x97a2bfa934741355dfe854ec116c278754802655'
  fn: uniqueSupply()(uint32)
  is: 0
  says: no Unique token has been minted
  for:
  - evidence-3
- id: paused
  call: '0x97a2bfa934741355dfe854ec116c278754802655'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x97a2bfa934741355dfe854ec116c278754802655'
  is: 0
  says: the contract holds no ETH
  for:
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
- who: r-97a2bfa9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HeroesOfValdir 0x97a2bfa9 (standalone, not a proxy) gates mintLegendary and all three merges
    on _consumeSignature. That function recovers an EIP-712 signature with OpenZeppelin ECDSA 5.1, which reverts
    when the recovery is zero, and requires the recovered address to hold BACKEND_ROLE. It has no ERC-1271 path.
    At block 26438999 account 0x1655…3ef9 (209 txs, EIP-7702 delegation to 0x63c0…e32b) holds BACKEND_ROLE, ADMIN_ROLE
    and DEFAULT_ADMIN_ROLE. DEFAULT_ADMIN_ROLE can grant BACKEND_ROLE to a new key by a direct call. The contract
    is dormant: launchAt and endAt are 0, so mintLegendary reverts MintEnded(0). All three supplies are 0, it holds
    0 ETH and it is not paused. ADMIN_ROLE can open a mint window with setMintWindow. Rated INFORMATIONAL as a migration
    notice, PQ-17 rotate-signer-before-migrating. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm backend-only ECDSA mint/merge authorization, a dormant path the admin can reopen, and signer rotation via grantRole; no duplicate exists."
  claims: "e5b94fc0817940b3a3721f85d2fd35d4174ce7c8502b4a8b29d0e619d983d1ca"
related: []
---

## What happens

Mints and merges need an ECDSA signature from a backend-role key; account 0x1655…3ef9 holds that role. No mint window is set, so nothing mints yet; the admin can open one. A backend key whose account takes real code stops counting until the admin grants the role to another key.

## Evidence

- [_consumeSignature](https://etherscan.io/address/0x97a2bfa934741355dfe854ec116c278754802655#code) recovers the signature with ECDSA and requires the recovered key to hold BACKEND_ROLE; it never asks ERC-1271.
- [0x1655…3ef9](https://etherscan.io/address/0x165576822b178b40d615f69d965ef45c25e23ef9) holds BACKEND_ROLE, ADMIN_ROLE and DEFAULT_ADMIN_ROLE at block 26,438,999.
- At block 26,438,999 [the contract](https://etherscan.io/address/0x97a2bfa934741355dfe854ec116c278754802655#code) has launchAt and endAt 0, so mintLegendary reverts MintEnded, and no token has been minted.

## Reviewer notes

### Mechanism

mintLegendary, mergeToMythical, mergeToUnique and mergeToUniqueTop10 each call _consumeSignature (lines 328-338): it checks the deadline and the single-use nonce, recovers the EIP-712 digest with OpenZeppelin ECDSA (r, vs short form) and reverts InvalidSignature unless the recovered address holds BACKEND_ROLE. ECDSA reverts ECDSAInvalidSignature when ecrecover returns zero, so under EIP-8151 a backend key whose account has real code cannot sign; an EIP-7702 delegation still recovers. There is no ERC-1271 path. BACKEND_ROLE's admin role is DEFAULT_ADMIN_ROLE, so its holder can grantRole a new backend key by a direct call, which EIP-8151 does not touch. At block 26,438,999 account 0x1655…3ef9, which has sent 209 transactions and holds an EIP-7702 delegation to 0x63c0…e32b, holds BACKEND_ROLE, ADMIN_ROLE and DEFAULT_ADMIN_ROLE. launchAt and endAt are 0, so mintLegendary reverts MintEnded(0); legendary, mythical and unique supplies are 0, so merges have nothing to burn. ADMIN_ROLE can open a window with setMintWindow. The contract holds no ETH and is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a backend key with real code: the runtime code has no isValidSignature selector and _consumeSignature only recovers with ECDSA (lines 333-335).
- Ruled out: a contract nobody can start: 0x1655…3ef9 holds ADMIN_ROLE, has sent 209 transactions, and setMintWindow is callable by ADMIN_ROLE.
- Ruled out: a zero recovery passing the role check: with a mint window forced open, a signature that recovers zero reverts ECDSAInvalidSignature before the role check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
