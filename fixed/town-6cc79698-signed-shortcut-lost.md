---
id: town-6cc79698-signed-shortcut-lost
format: 2
title: TOWN token holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6cc79698338129b7544e6ff8259abff1b828cf57'
  name: Town
  project: townsquare
  code: verified
  code_url: https://etherscan.io/address/0x6cc79698338129b7544e6ff8259abff1b828cf57#code
  copies: 2
  family: 05d250a1cb40d75c67f027d9b0a12387
  upgradeable: 'no'
value:
  usd: 5
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that move their accounts to real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: inherits
  source: '0x6cc79698338129b7544e6ff8259abff1b828cf57'
  file: src/Town.sol
  line: 17
  has: contract Town is ITown, ERC20Permit, ERC20Capped, AccessControl, ERC20Burnable {
  says: the token inherits OpenZeppelin's ERC20Permit
  for:
  - what
- id: permit-recover
  source: '0x6cc79698338129b7544e6ff8259abff1b828cf57'
  file: lib/openzeppelin-contracts-5.1.0/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 61
  - 63
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x6cc79698338129b7544e6ff8259abff1b828cf57'
  file: lib/openzeppelin-contracts-5.1.0/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 66
  has: _approve(owner, spender, value);
  says: a valid permit sets an allowance over the owner's own tokens
  for:
  - what
  - whose
- id: approve
  source: '0x6cc79698338129b7544e6ff8259abff1b828cf57'
  file: lib/openzeppelin-contracts-5.1.0/contracts/token/ERC20/ERC20.sol
  lines:
  - 127
  - 131
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: supply
  call: '0x6cc79698338129b7544e6ff8259abff1b828cf57'
  fn: totalSupply()(uint256)
  is: '0'
  says: no TOWN tokens exist at the block
  for:
  - what
- id: admin-role
  call: '0x6cc79698338129b7544e6ff8259abff1b828cf57'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x10663338859fb17e3a608384f338a97a2f2d5370'
  is: 'true'
  says: 0x1066...5370 holds DEFAULT_ADMIN_ROLE
  for:
  - what
- id: admin-eoa
  code: '0x10663338859fb17e3a608384f338a97a2f2d5370'
  is: empty
  says: the admin is an account without code
  for:
  - what
- id: admin-nonce
  nonce: '0x10663338859fb17e3a608384f338a97a2f2d5370'
  min: 18
  says: the admin key has sent transactions
  for:
  - what
- id: grant
  source: '0x6cc79698338129b7544e6ff8259abff1b828cf57'
  file: src/Town.sol
  lines:
  - 72
  - 75
  has: grantRole(MINTER_ROLE, burnAndMinter);
  says: the admin can give an address the right to mint
  for:
  - what
- id: team
  source: '0x6cc79698338129b7544e6ff8259abff1b828cf57'
  file: src/Town.sol
  lines:
  - 13
  - 15
  has: /// @author TownSquare, Solidly
  says: the verified source names TownSquare as the token's author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6cc79698, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TOWN token (TownSquare, verified): OpenZeppelin 5.1 permit accepts only an ECDSA signature, no
    ERC-1271 path; approve stays direct: migration notice, INFORMATIONAL (PQ-19), down from the study''s LOW. No
    TOWN exists at the block, but the live admin can grant minting, so the path is dormant, not closed. The refuter
    agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA with no ERC-1271 branch (ERC20Permit.sol:61-63), approve needs none (ERC20.sol:127-131); supply 0 and live admin EOA can grant minting (Town.sol:72-75)."
  claims: "6ced6f16ab562c0a1dd02cac1ad8c7a997346180e20eae2737ed3dc6d4f65e85"
related: []
---

## What happens

TOWN lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account moves to real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. No tokens exist at this block; a live admin key can still grant minting.

## Evidence

- [permit](https://etherscan.io/address/0x6cc79698338129b7544e6ff8259abff1b828cf57#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes no signature.

## Reviewer notes

### Mechanism

Town (Town.sol line 17) inherits OpenZeppelin 5.1.0 ERC20Permit. permit (ERC20Permit.sol lines 44-67) builds the EIP-712 hash, recovers the signer with ECDSA.recover and reverts unless it equals owner, then calls _approve(owner, spender, value). There is no ERC-1271 branch. approve (ERC20.sol lines 127-131) sets the caller's allowance with no signature. Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts for that owner; approve still works. At block 26,438,999 totalSupply is 0. The DEFAULT_ADMIN_ROLE holder 0x1066...5370 (an account without code, nonce 18) can call grantMintAndBurnRoles (Town.sol lines 72-75) to let an address mint, so the token can still come into use.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (ERC20Permit.sol lines 57-66).
- Ruled out: path closed for good: supply is 0 at the block, but the admin key 0x1066...5370 holds DEFAULT_ADMIN_ROLE and can grant MINTER_ROLE, so minting can resume.
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA uses the precompile with all remaining gas; no failure under EIP-8151 with nobody migrating was found.
- Ruled out: the 5 USDC the address holds were sent to the token contract; the code has no function that moves them and they are unrelated to permit.
- Ruled out: one other address runs the same code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
