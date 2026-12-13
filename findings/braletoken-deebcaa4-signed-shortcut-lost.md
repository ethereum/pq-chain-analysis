---
id: braletoken-deebcaa4-signed-shortcut-lost
format: 2
title: BWPCOIN holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a holder who moves its account to real code, and approve still works: a notice.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdeebcaa4aa6b5b81f3066a92d21c978f753a564c'
  name: BraleToken
  code: verified
  code_url: https://etherscan.io/address/0xe20b30dee41f87382d0af50350d30a5beaa745d7#code
  proxy_of: '0xe20b30dee41f87382d0af50350d30a5beaa745d7'
  copies: 61
  family: 05202c63bf602ea1dec29397b47d7de1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders who move their accounts to real code to call approve themselves; permit stops working for them.
evidence_level: source
checks:
- id: permit-entry
  source: '0xe20b30dee41f87382d0af50350d30a5beaa745d7'
  file: contracts/BraleToken.sol
  line: 219
  has: ) public override whenAllowed(owner) whenAllowed(spender) {
  says: permit checks the access list for the holder and the spender
  for:
  - evidence-2
  - what
- id: permit-super
  source: '0xe20b30dee41f87382d0af50350d30a5beaa745d7'
  file: contracts/BraleToken.sol
  line: 220
  has: return super.permit(owner, spender, value, deadline, v, r, s);
  says: permit then runs OpenZeppelin's ERC-2612 permit
  for:
  - what
- id: recover
  source: '0xe20b30dee41f87382d0af50350d30a5beaa745d7'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xe20b30dee41f87382d0af50350d30a5beaa745d7'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder whose allowance is set
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: ecrecover-zero
  source: '0xe20b30dee41f87382d0af50350d30a5beaa745d7'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 139
  - 141
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA calls ecrecover and treats a zero result as an invalid signature
  for:
  - what
- id: approve-twin
  source: '0xe20b30dee41f87382d0af50350d30a5beaa745d7'
  file: contracts/BraleToken.sol
  lines:
  - 155
  - 166
  has: return super.approve(spender, amount);
  says: approve checks the access list for caller and spender, then runs the base approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-base
  source: '0xe20b30dee41f87382d0af50350d30a5beaa745d7'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: address owner = _msgSender();
  says: the base approve sets the caller's own allowance, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: guard-mode
  source: '0xe20b30dee41f87382d0af50350d30a5beaa745d7'
  file: contracts/BraleToken.sol
  lines:
  - 233
  - 243
  has: '!hasRole(CONTROLLED_ACCESS_ROLE, account),'
  says: in Deny mode the access check refuses only accounts that hold the controlled-access role
  for:
  - what
- id: deny-role
  source: '0xe20b30dee41f87382d0af50350d30a5beaa745d7'
  file: contracts/BraleToken.sol
  lines:
  - 298
  - 300
  has: external onlyRole(MODERATOR_ROLE)
  says: deny, which changes the access list, needs the moderator role
  for:
  - what
- id: pause-transfers
  source: '0xe20b30dee41f87382d0af50350d30a5beaa745d7'
  file: contracts/BraleToken.sol
  line: 326
  has: internal override whenNotPaused whenAllowed(from) whenAllowed(to)
  says: pause stops transfers, mints and burns, not permit or approve
  for:
  - what
- id: mode
  storage: '0xdeebcaa4aa6b5b81f3066a92d21c978f753a564c'
  slot: '0x00000000000000000000000000000000000000000000000000000000000001f8'
  is: 0
  says: 'controlledAccessType (slot 504) is Deny: every account not denied may permit'
  for:
  - what
- id: mode-zero
  call: '0xdeebcaa4aa6b5b81f3066a92d21c978f753a564c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x122c3c5f9caf2fe2940018f2188acecda5c38f4da0bc5e215c7a38055432bb6a'
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address lacks the controlled-access role, which Allow mode grants it at setup
  for:
  - what
- id: moderator
  call: '0xdeebcaa4aa6b5b81f3066a92d21c978f753a564c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x71f3d55856e4058ed06ee057d79ada615f65cdf5f9ee88181b914225088f834f'
  - '0xb180f98037a63a3dca66b6b4ddbf250265b65110'
  is: true
  says: 0xb180…5110 holds the moderator role that edits the access list
  for:
  - what
- id: paused
  call: '0xdeebcaa4aa6b5b81f3066a92d21c978f753a564c'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
- id: supply
  call: '0xdeebcaa4aa6b5b81f3066a92d21c978f753a564c'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block
  for:
  - what
- id: name
  call: '0xdeebcaa4aa6b5b81f3066a92d21c978f753a564c'
  fn: name()(string)
  is: BWPCOIN
  says: the token's name on chain
  for:
  - what
- id: no-1271
  bytecode: '0xe20b30dee41f87382d0af50350d30a5beaa745d7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, plain or shifted
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe20b30dee41f87382d0af50350d30a5beaa745d7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-deebcaa4, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-75, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BWPCOIN (BraleToken behind an EIP-1967 proxy): permit recovers with ECDSA only and requires the holder,
    while approve does the same act directly, so a holder whose account takes real code loses permit and keeps approve;
    PQ-19 INFORMATIONAL. Live at block 26438999 (Deny access mode, not paused), with a supply of zero. Corrections:
    the project name and the team wording rested only on a source comment and were dropped; the evidence bullet
    and note about a 2025 permit transaction were dropped after the card check, since no check showed its function
    or parties. Refuter agreed; card check accepted.'
- who: "reader-75"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (ERC20PermitUpgradeable.sol:71-72), no 1271 selector; approve (BraleToken.sol:155-166) stays; slot 504 = 0 is Deny, unpaused"
  claims: "01622239a0b4aef162198b0ece2e34f60ab75375613cfac641c1a0f67e6aa032"
related: []
---

## What happens

The BWPCOIN token takes an ECDSA-signed permit or a direct approve to set an allowance. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit. At the block permit is open to accounts not denied, the token is unpaused and its supply is zero.

## Evidence

- [permit](https://etherscan.io/address/0xe20b30dee41f87382d0af50350d30a5beaa745d7#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xe20b30dee41f87382d0af50350d30a5beaa745d7#code) sets the caller's own allowance under the same access checks as permit.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running BraleToken (UUPS, OpenZeppelin upgradeable 4.9). permit (BraleToken.sol 211-221) applies whenAllowed to owner and spender, then calls ERC20PermitUpgradeable.permit (lines 56-75): deadline, nonce, EIP-712 digest, ECDSAUpgradeable.recover (line 71), require signer == owner (line 72), _approve. ECDSA 4.9 calls ecrecover and reverts on a zero result (lines 139-141), which is what a holder with real code gets under EIP-8151. approve (BraleToken.sol 155-166) has the same whenAllowed checks and sets the caller's allowance (ERC20Upgradeable 141-143). whenAllowed (232-245) reads controlledAccessType (slot 504): Deny mode refuses only accounts granted CONTROLLED_ACCESS_ROLE, which the MODERATOR_ROLE holder sets with deny and clears with allow (273-310). Pause gates transfers (_beforeTokenTransfer, line 326), not permit or approve.

### Checks

- Header facts: this address alone, at block 26,438,999; 61 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit uses ECDSAUpgradeable 4.9 only (ERC20PermitUpgradeable.sol 71-72), and the code has neither isValidSignature selector.
- Ruled out: another signed function: the only recovery in the source is permit's (ERC20PermitUpgradeable.sol line 71).
- Ruled out: a closed path: permit has no pause or phase; its only state guard is the access list, read at the block.
- Ruled out: other copies: 61 addresses run this code family; this card is this proxy's own, with state read through it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
