---
id: bridge-26f8cd47-rotate-signer-before-migrating
format: 2
title: DLS bridge validators must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a validator moves its account to real code; the role's admin can grant the
  role to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26f8cd47a562b0f4091b50c2bf52a532bf7d9bdb'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0x26f8cd47a562b0f4091b50c2bf52a532bf7d9bdb#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the validator role to a new key, and revoke the old one, before a validator's account moves to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x26f8cd47a562b0f4091b50c2bf52a532bf7d9bdb'
  file: contracts/Bridge.sol
  line: 261
  has: address validatorAddress_ = hash_.recover(_signature);
  says: redeem recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x26f8cd47a562b0f4091b50c2bf52a532bf7d9bdb'
  file: contracts/Bridge.sol
  lines:
  - 262
  - 265
  has: hasRole(VALIDATOR_ROLE, validatorAddress_)
  says: the recovered signer must hold the validator role
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x26f8cd47a562b0f4091b50c2bf52a532bf7d9bdb'
  file: contracts/Bridge.sol
  line: 273
  has: ITokenERC20(token.tokenAddress).mint(_recipient, _amount);
  says: redeem then mints the token to the recipient
  for:
  - evidence-1
  - what
- id: grant
  source: '0x26f8cd47a562b0f4091b50c2bf52a532bf7d9bdb'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 130
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can grant a role to a new key
  for:
  - action
  - justification
  - what
- id: revoke
  source: '0x26f8cd47a562b0f4091b50c2bf52a532bf7d9bdb'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 143
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can revoke a key's role
  for:
  - action
- id: roleadmin
  call: '0x26f8cd47a562b0f4091b50c2bf52a532bf7d9bdb'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the validator role's admin is DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
  - what
- id: tokens
  call: '0x26f8cd47a562b0f4091b50c2bf52a532bf7d9bdb'
  fn: tokenBySymbol(string)(address,string)
  args:
  - DLS
  is:
  - '0xCB551FE7Ab3a487F61Df94701dE641487c253201'
  - DLS
  says: the DLS token is listed for bridging
  for:
  - what
- id: chain56
  call: '0x26f8cd47a562b0f4091b50c2bf52a532bf7d9bdb'
  fn: isChainActiveById(uint256)(bool)
  args:
  - 56
  is: true
  says: transfers from chain 56 are enabled
  for:
  - what
- id: admin-holds
  call: '0x26f8cd47a562b0f4091b50c2bf52a532bf7d9bdb'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x671496edaa47c3dda49dfb7817ea81d22b7703f0'
  is: 'true'
  says: 0x671496ed holds the default admin role, which grants and revokes the validator role
  for:
  - action
  - justification
- id: admin-live
  nonce: '0x671496edaa47c3dda49dfb7817ea81d22b7703f0'
  is: 15
  says: the admin account has sent 15 transactions
  for:
  - action
  - justification
- id: admin-eoa
  code: '0x671496edaa47c3dda49dfb7817ea81d22b7703f0'
  is: empty
  says: the admin account has no code
  for:
  - justification
- id: validator-holds
  call: '0x26f8cd47a562b0f4091b50c2bf52a532bf7d9bdb'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - '0x1ff7d4423ff46db570c9747998ffcec7ee5fad75'
  is: 'true'
  says: 0x1ff7d442 holds the validator role
  for:
  - notes
- id: validator-eoa
  code: '0x1ff7d4423ff46db570c9747998ffcec7ee5fad75'
  is: empty
  says: the validator account has no code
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
- who: r-26f8cd47-b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DLS bridge: redeem mints only on an ECDSA signature by a validator-role holder; INFORMATIONAL
    notice. Correction: the first refuter was unsure only on who holds the roles; the role grants were read from
    a public explorer''s log index (three grants, no revokes) and confirmed at the block with hasRole: the default
    admin 0x671496ed, an account with no code and 15 transactions, and the validator 0x1ff7d442, with no code. Added
    those checks, dropped both open questions (the card claims nothing about use), and a fresh refuter agrees'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem recovers the signer with ECDSA and requires VALIDATOR_ROLE (Bridge.sol:261-265) before minting; the node shows DLS listed, chain 56 active and a live admin that can grant the role."
  claims: "fb5bd3e42388fc29c197180ce472774eb258c6e6d956b125775ca086afd587e3"
related: []
---

## What happens

This bridge mints DLS to a recipient when a key with its validator role signs the transfer with ECDSA; transfers from chain 56 are enabled. A validator whose account moves to real code stops counting until an admin grants the role to a new key; an EIP-7702 delegation keeps working.

## Evidence

- [redeem](https://etherscan.io/address/0x26f8cd47a562b0f4091b50c2bf52a532bf7d9bdb#code) recovers the signer with ECDSA and requires it to hold the validator role before minting.

## Reviewer notes

### Mechanism

redeem (Bridge.sol, lines 226-287) hashes recipient, amount, source chain, this chain, nonce and symbol, recovers the signer with OpenZeppelin ECDSA (line 261) and requires hasRole(VALIDATOR_ROLE, signer) (lines 262-265); it then mints the listed token to the recipient (line 273) and marks the hash redeemed. The validator set is an AccessControl role: grantRole and revokeRole (AccessControl.sol, lines 130 and 143) are callable by the role's admin, which for VALIDATOR_ROLE is DEFAULT_ADMIN_ROLE (getRoleAdmin returns 0x00 at the block). At the block the token list holds DLS at 0xcb551fe7ab3a487f61df94701de641487c253201 and chain 56 is active; the DLS token reports hasRole(MINTER_ROLE, bridge) true. At the block 0x671496edaa47c3dda49dfb7817ea81d22b7703f0, an account with no code that has sent 15 transactions, holds DEFAULT_ADMIN_ROLE, and 0x1ff7d4423ff46db570c9747998ffcec7ee5fad75, an account with no code, holds VALIDATOR_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: redeem calls only ECDSA.recover (line 261), which has none.
- Ruled out: a rated issue for signatures users already hold: the user burns on the other chain before asking for a signature, and any key holding the role can sign the same transfer again, so a migrated validator voids nothing that cannot be re-signed.
- Ruled out: a proxy or copy: the code's only account in the copies table is this address; the tool read no proxy slots.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
