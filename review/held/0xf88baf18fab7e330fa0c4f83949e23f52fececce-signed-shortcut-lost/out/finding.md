---
id: grain-f88baf18-signed-shortcut-lost
format: 2
title: GRAIN holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf88baf18fab7e330fa0c4f83949e23f52fececce'
  name: Grain
  code: verified
  code_url: https://etherscan.io/address/0x12c26138b666360ab2b7a1b149df9cf6642cdfbf#code
  proxy_of: '0x12c26138b666360ab2b7a1b149df9cf6642cdfbf'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-sel
  selector: '0x12c26138b666360ab2b7a1b149df9cf6642cdfbf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code behind the token has the permit function
  for:
  - what
- id: approve-sel
  selector: '0x12c26138b666360ab2b7a1b149df9cf6642cdfbf'
  fn: approve(address,uint256)
  says: the deployed code behind the token has a direct approve
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x12c26138b666360ab2b7a1b149df9cf6642cdfbf'
  has: 1626ba7e
  absent: true
  says: the deployed code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x12c26138b666360ab2b7a1b149df9cf6642cdfbf'
  has: 20c13b0b
  absent: true
  says: the deployed code holds no legacy isValidSignature selector
  for:
  - what
- id: permit-typehash
  bytecode: '0x12c26138b666360ab2b7a1b149df9cf6642cdfbf'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the deployed code carries the Permit struct typehash the verified source declares
  for:
  - notes
- id: permit-def
  source: '0x12c26138b666360ab2b7a1b149df9cf6642cdfbf'
  file: draft-ERC20PermitUpgradeable.sol
  lines:
  - 56
  - 74
  has: function permit(
  says: 'the whole permit body: deadline, digest, recovery, holder check, allowance; no pause gate'
  for:
  - evidence-1
  - what
- id: recover
  source: '0x12c26138b666360ab2b7a1b149df9cf6642cdfbf'
  file: draft-ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x12c26138b666360ab2b7a1b149df9cf6642cdfbf'
  file: draft-ERC20PermitUpgradeable.sol
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: precompile
  source: '0x12c26138b666360ab2b7a1b149df9cf6642cdfbf'
  file: ECDSAUpgradeable.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - what
- id: approve-def
  source: '0x12c26138b666360ab2b7a1b149df9cf6642cdfbf'
  file: ERC20Upgradeable.sol
  lines:
  - 141
  - 145
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: domain
  call: '0xf88baf18fab7e330fa0c4f83949e23f52fececce'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xaec1194946950fcc91c4a96356c7d9baeae4de54ca152154fc8024ab60d68c5c'
  says: the permit domain separator read at this address at the block
  for:
  - what
- id: upgrade-only
  source: '0x12c26138b666360ab2b7a1b149df9cf6642cdfbf'
  file: Grain.sol
  line: 103
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE) {
  says: only the admin role can authorize the code change behind the token
  for:
  - what
- id: cooldown
  source: '0x12c26138b666360ab2b7a1b149df9cf6642cdfbf'
  file: Grain.sol
  lines:
  - 103
  - 105
  has: cooldown not initiated or still active
  says: the code change also waits a cooldown before it can run
  for:
  - what
- id: pause-fn
  source: '0x12c26138b666360ab2b7a1b149df9cf6642cdfbf'
  file: Grain.sol
  line: 43
  has: function pause() public onlyRole(PAUSER_ROLE) {
  says: the pause switch answers to the PAUSER_ROLE
  for:
  - what
- id: pause-hook
  source: '0x12c26138b666360ab2b7a1b149df9cf6642cdfbf'
  file: Grain.sol
  lines:
  - 60
  - 63
  has: whenNotPaused
  says: the pause gate sits on the transfer hook
  for:
  - what
- id: pause-state
  call: '0xf88baf18fab7e330fa0c4f83949e23f52fececce'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: supply
  call: '0xf88baf18fab7e330fa0c4f83949e23f52fececce'
  fn: totalSupply()(uint256)
  is: '44531223848418536886309338'
  says: '44,531,223.848418536886309338 GRAIN at 18 decimals: the token is live at this address'
  for:
  - notes
- id: decimals
  call: '0xf88baf18fab7e330fa0c4f83949e23f52fececce'
  fn: decimals()(uint8)
  is: 18
  says: the token's decimals, which put the supply read at 44,531,223.848 GRAIN
  for:
  - notes
- id: name
  call: '0xf88baf18fab7e330fa0c4f83949e23f52fececce'
  fn: name()(string)
  is: Granary Token
  says: the token's name as read at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f88baf18, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Granary Token proxy (verified source), the copy in use of the removed implementation 0x12c26138
    and the family''s PQ-19 permit card: the GRAIN proxy has a standard ERC-2612 permit whose recovered signer must
    equal the holder, so a holder whose account takes real code loses permit while a direct approve keeps working
    — PQ-19, INFORMATIONAL (the row was LOW): the migration-notice shape, nothing locked, all state read at block
    26,438,999. The domain separator read at the block (0xaec11949...) does not recompute from the stored name/version
    hashes (storage slots 302/303 hold keccak(''Granary Token'')/keccak(''1'')) — the card states the value as read
    and claims nothing about its composition; the DOMAIN_SEPARATOR call still answers, so the signed path is live,
    not closed. Who holds DEFAULT_ADMIN_ROLE and PAUSER_ROLE was not read (the code has no role enumeration) — the
    card claims only what the roles can do. The author agent recorded the row''s take step under reader-80 to make
    the same-day addition claimable — a mechanical step, no committed file changed. Refuter agreed with no objections
    (its own reads: the EIP-1967 slot naming the cited implementation, no ERC-1271 selector in 11,481 bytes, the
    approve selector present, and DOMAIN_SEPARATOR still answering); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires recovered signer==holder via ecrecover (permit lines 71-72, ECDSA:152), no isValidSignature in code or source, direct approve remains; checks ok at block; PQ-19 fits"
  claims: "d13582fc3b65214ee98f0c9f6e2364c0630790da8c4a4cf12661d0e1232bd265"
related: []
---

## What happens

The GRAIN token lets a holder approve a spender by ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Its permit domain has no setter; only an admin upgrade changes it, and pausing stops transfers, not permit.

## Evidence

- [permit](https://etherscan.io/address/0x12c26138b666360ab2b7a1b149df9cf6642cdfbf#code) recovers the signer and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x12c26138b666360ab2b7a1b149df9cf6642cdfbf#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (draft-ERC20PermitUpgradeable.sol, lines 56-74) checks the deadline, hashes the Permit struct over the token's domain separator and recovers the signer with ECDSAUpgradeable.recover (line 71), whose tryRecover calls the ecrecover precompile (ECDSAUpgradeable.sol, line 152); the recovered address must equal the holder (line 72) before the allowance is written. approve (ERC20Upgradeable.sol, lines 141-145) sets the caller's own allowance with no signature. The transfer hook carries whenNotPaused (Grain.sol, lines 60-63), so the pause switch (pause, Grain.sol line 43, PAUSER_ROLE) stops transfers but not permit or approve. The permit domain has no setter in the code; the code behind the token changes only through an upgrade that the admin role gates behind a 48-hour cooldown (Grain.sol, lines 22 and 103-105). At block 26,438,999 the token is not paused, its supply is 44,531,223.848418536886309338 GRAIN at 18 decimals, and DOMAIN_SEPARATOR() returns 0xaec1194946950fcc91c4a96356c7d9baeae4de54ca152154fc8024ab60d68c5c; the card states the separator as read and claims nothing about how it is composed. The deployed code carries the Permit typehash, the permit selector and both permit revert strings, and neither isValidSignature selector. Who holds the admin and pauser roles was not read: the code has no role enumeration, and reading it needs the grant logs.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the deployed code, and the permit body has no such branch.
- Ruled out: Another signed function: the only signature recovery in the contract's sources is the one inside the permit path's ECDSA library.
- Ruled out: An unused or dead address: the supply read at this address is 44,531,223.848418536886309338 GRAIN at 18 decimals, and the token is not paused.
- Ruled out: A permit-specific pause: the pause gate sits on the transfer hook only; permit and approve never read the paused flag.
- Ruled out: A real transaction or replay to cite: the dossier holds no replays and no recoveries for this address, so the card rests on the verified source and the state reads at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
