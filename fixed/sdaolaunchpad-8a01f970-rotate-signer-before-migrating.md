---
id: sdaolaunchpad-8a01f970-rotate-signer-before-migrating
format: 2
title: Deposits stop if the launchpad signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Every deposit needs the stored signer's ECDSA signature; deposits are closed today and the owner
  can rotate the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a01f9708b3e10b79863def4ee13f06636852211'
  name: SDAOLaunchpad
  code: verified
  code_url: https://etherscan.io/address/0x8a01f9708b3e10b79863def4ee13f06636852211#code
  copies: 5
  family: 35f142605be4c1e04f8746d8d580d8d4
  upgradeable: 'no'
  admin: '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8a01f9708b3e10b79863def4ee13f06636852211'
  file: contracts/WhitelistedPoolVerifier.sol
  lines:
  - 18
  - 22
  has: .recover(_signature) == _signer;
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: usage
  source: '0x8a01f9708b3e10b79863def4ee13f06636852211'
  file: contracts/SDAOLaunchpad.sol
  line: 316
  has: require(isValidSignature(_salt, block.chainid, _pid, _to, _signature), "ERR_WHITELIST");
  says: a whitelisted join is the entry point that reads the signature
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8a01f9708b3e10b79863def4ee13f06636852211'
  file: contracts/SDAOLaunchpad.sol
  lines:
  - 224
  - 227
  has: function setSigner(address signer) external onlyOwner {
  says: the owner replaces the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-now
  call: '0x8a01f9708b3e10b79863def4ee13f06636852211'
  fn: getSigner()(address)
  is: '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  says: the signer set at the block
  for:
  - evidence-2
- id: owner
  call: '0x8a01f9708b3e10b79863def4ee13f06636852211'
  fn: owner()(address)
  is: '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  says: the owner that can rotate the signer
  for:
  - action
  - justification
- id: window-closed
  call: '0x8a01f9708b3e10b79863def4ee13f06636852211'
  fn: depositFor(uint256,uint256,address,string,bytes)
  args:
  - 4
  - 1
  - '0x000000000000000000000000000000000000dead'
  - ''
  - 0x
  reverts_with: ERR_AFTER_DEPOSITS_END
  says: the last pool's deposit window has closed at the block
  for:
  - what
- id: create-pool
  source: '0x8a01f9708b3e10b79863def4ee13f06636852211'
  file: contracts/SDAOLaunchpad.sol
  lines:
  - 105
  - 106
  has: function createPool(
  says: the owner can open a new pool with its own deposit window
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8a01f970, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification / what-2: the card speaks as if whitelisted joins are running, but the deposit
    path is dormant: all five pools'' windows ran 2024-08-20 to 2024-08-25, every pool holds nothing, the contract
    holds no launch token and had no calls in 90 days at block time 2026-11-18; it should say deposits are closed
    until the owner opens a new pool with createPool (owner-only, 5 of 51 used) and funds the launch token, so the
    path is dormant, not closed.; title: ''whitelisted pool joins'' reads as a sub (the card was edited after this
    answer)'
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Every deposit into SDAOLaunchpad checks a signature over the pool, the chain and the depositor
    against the stored signer, which setSigner replaces under onlyOwner. PQ-17 migration notice, severity moved
    from the study''s LOW to INFORMATIONAL. Correction from the refuter: every deposit needs the signature (there
    is no per-pool whitelist flag) and every pool''s deposit window has closed at the block; the card now says the
    path is dormant, carries a call check that a deposit reverts ERR_AFTER_DEPOSITS_END, and names createPool as
    the reopening path.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the deposit signature must recover to the stored signer and setSigner rotates it under a live owner; the card states that all deposit windows are closed"
  claims: "485b47b712d8f9b3c474e2d6c721a397cb1eec3556a0fd2c00e1db13ce2f3672"
related: []
---

## What happens

Every deposit needs a signature over the pool, the chain and the depositor that recovers to the stored signer. If that key takes real code, every deposit is refused until the owner sets a new signer. All deposit windows are closed, so nothing runs at the block; the owner can open a new pool.

## Evidence

- [depositFor](https://etherscan.io/address/0x8a01f9708b3e10b79863def4ee13f06636852211#code) requires a signature that recovers to the stored signer for every deposit.
- [setSigner](https://etherscan.io/address/0x8a01f9708b3e10b79863def4ee13f06636852211#code) lets the owner replace the key; at the block the signer is 0xcd23…b8db.

## Reviewer notes

### Mechanism

SDAOLaunchpad inherits WhitelistedPoolVerifier, whose isValidSignature (lines 18-22) hashes the salt, chain id, pool id and wallet, converts the hash to the signed-message digest and requires recover(signature) == _signer. The launchpad calls it at line 316 when a depositor joins a whitelisted pool. _signer is a private storage address (WhitelistedPoolVerifier.sol line 9), set in the launchpad's constructor (SDAOLaunchpad.sol line 98) and replaced by setSigner under onlyOwner (SDAOLaunchpad.sol lines 224-227).

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path: the check compares ECDSA recovery with the stored address and asks no signature check on that address.
- Ruled out: no way to rotate: setSigner (lines 224-227) writes it under onlyOwner, and owner() is a live address at the block.
- Ruled out: a closed path: every deposit window has ended (a deposit reverts ERR_AFTER_DEPOSITS_END), but the owner can open a new pool with createPool and set a new signer, so the path is dormant, not closed.
- Ruled out: a proxy or a retired copy: the address runs its own verified code; the dossier lists four more addresses of the same code, each its own row.
- Ruled out: a fault usable today: the signer is a plain account at the block, so nothing breaks before a migration.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
