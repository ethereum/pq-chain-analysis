---
id: poolshares-e6a8332a-signed-shortcut-lost
format: 2
title: Craftt pool share permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe6a8332a527d3fd655c68b21da09aae429969262'
  name: PoolShares
  project: craftt
  code: verified
  code_url: https://etherscan.io/address/0x45dbb33fd070955ccc0ef725247a46175858b41b#code
  proxy_of: '0x45dbb33fd070955ccc0ef725247a46175858b41b'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc8209e37cc799f89d80ec8c5ca3ed6a87a6bc726'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders to approve spenders with a direct approve call once their accounts take real code; permit
  then fails.
evidence_level: source
checks:
- id: permit-recover
  source: '0x45dbb33fd070955ccc0ef725247a46175858b41b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x45dbb33fd070955ccc0ef725247a46175858b41b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 66
  has: if (signer != owner) {
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x45dbb33fd070955ccc0ef725247a46175858b41b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 69
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve
  source: '0x45dbb33fd070955ccc0ef725247a46175858b41b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x45dbb33fd070955ccc0ef725247a46175858b41b'
  file: contracts/pool/shares/PoolShares.sol
  lines:
  - 183
  - 188
  has: ) external onlyPool {
  says: only the owning pool mints shares
  for:
  - what
  - whose
- id: role
  source: '0x45dbb33fd070955ccc0ef725247a46175858b41b'
  file: contracts/pool/shares/PoolShares.sol
  lines:
  - 22
  - 23
  has: Single share token for the Craftt LendingPool
  says: the token is the share token of a Craftt lending pool, whose holders own a slice of the funded pool
  for:
  - what
  - whose
- id: team
  source: '0x45dbb33fd070955ccc0ef725247a46175858b41b'
  file: contracts/pool/shares/PoolShares.sol
  line: 22
  has: Craftt LendingPool
  says: the verified source names Craftt
  for:
  - project
  - what
- id: impl
  storage: '0xe6a8332a527d3fd655c68b21da09aae429969262'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000045dbb33fd070955ccc0ef725247a46175858b41b'
  says: the proxy runs the PoolShares implementation
  for:
  - evidence-1
  - what
- id: name
  call: '0xe6a8332a527d3fd655c68b21da09aae429969262'
  fn: name()(string)
  is: Craftt ABF Flagship Portfolio
  says: the proxy is initialized as the ABF Flagship Portfolio share token
  for:
  - what
- id: pool
  call: '0xe6a8332a527d3fd655c68b21da09aae429969262'
  fn: pool()(address)
  is: '0x2FEA639BD0C24d772CbFc818d78C308F9bae675b'
  says: the owning pool is set
  for:
  - what
  - whose
- id: supply
  call: '0xe6a8332a527d3fd655c68b21da09aae429969262'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares are outstanding at the block
  for:
  - evidence-3
  - what
- id: no1271
  bytecode: '0x45dbb33fd070955ccc0ef725247a46175858b41b'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: no1271-oz
  bytecode: '0x45dbb33fd070955ccc0ef725247a46175858b41b'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is not in the implementation either
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e6a8332a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Craftt PoolShares proxy (implementation 0x45dbb33f): permit accepts only the holder''s ECDSA
    signature, no ERC-1271 path; approve stays open; delegateBySig always reverts. INFORMATIONAL PQ-19 migration
    notice. totalSupply is 0 at the block but the pool can still mint. Calls relayed by the trusted forwarder are
    checked there and not judged here. Author, refuter and card check agree; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.recover and requires signer == owner (ERC20PermitUpgradeable:64-66); approve sets the caller's allowance directly; no 1626ba7e or 0b135d3f in the code"
  claims: "b476db4a1cf1e1c4b34cf7877a5be08d51aa4153b2674ba447cabfb15b4709cd"
related: []
---

## What happens

Craftt's ABF Flagship Portfolio pool mints these shares to depositors; none are outstanding at this date. Its permit sets an allowance when an ECDSA signature recovers the owner. A holder whose account takes real code loses permit but can still call approve; EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0x45dbb33fd070955ccc0ef725247a46175858b41b#code) recovers the signer with ECDSA and requires it to equal the owner before it approves the spender.
- [approve](https://etherscan.io/address/0x45dbb33fd070955ccc0ef725247a46175858b41b#code) sets the caller's own allowance with no signature.
- [totalSupply](https://etherscan.io/address/0xe6a8332a527d3fd655c68b21da09aae429969262#readProxyContract) reads zero: no shares are outstanding.

## Reviewer notes

### Mechanism

The proxy delegates to PoolShares 0x45dbb33f (EIP-1967 implementation slot read at the block); its name and pool are set, so it is initialized and in use. permit (OpenZeppelin ERC20PermitUpgradeable, lines 60-69) hashes the EIP-712 Permit with the owner's nonce, recovers the signer with ECDSA.recover (ecrecover, all gas forwarded) and requires signer == owner, then calls _approve. There is no ERC-1271 branch. approve (ERC20Upgradeable, lines 143-147) sets the allowance of _msgSender() with no signature. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner; approve and transfer stay open. delegateBySig always reverts (PoolShares lines 296-305), so it is no signed path. Shares are minted only by the pool (onlyPool, lines 183-188) to depositors. totalSupply is 0 at the block (read twice).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the implementation's code holds neither the selector 1626ba7e nor its shifted form 0b135d3f.
- Ruled out: an unused implementation: this address is the initialized proxy (name and pool set); the implementation 0x45dbb33f was settled separately as not used on its own.
- Ruled out: a second signed path in this contract: delegateBySig always reverts. Relayed calls through the trusted forwarder 0x6cd95680 are verified by that forwarder, not here; it is not judged on this card.
- Ruled out: a rated issue: no fixed gas amount (ECDSA.recover calls ecrecover with all gas), and no party holds a signature that is checked later.
- Ruled out: a closed path: totalSupply is 0, but the pool can mint shares again and permit then applies, so the card states the empty state instead of removing it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
