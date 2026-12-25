---
id: bridge-26f8cd47-signer-key
format: 2
title: "DLS bridge mints on one validator's ECDSA key"
status: confirmed
severity: MEDIUM
justification: "A forged validator key mints DLS; the admin can change the role but not the scheme."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x26f8cd47a562b0f4091b50c2bf52a532bf7d9bdb"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x26f8cd47a562b0f4091b50c2bf52a532bf7d9bdb#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Hand the minting right to a bridge that checks a post-quantum signature."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x26f8cd47a562b0f4091b50c2bf52a532bf7d9bdb"
  file: "contracts/Bridge.sol"
  line: 261
  has: "address validatorAddress_ = hash_.recover(_signature);"
  says: "redeem recovers the signer with ECDSA"
  for:
  - evidence-1
  - what
- id: "role"
  source: "0x26f8cd47a562b0f4091b50c2bf52a532bf7d9bdb"
  file: "contracts/Bridge.sol"
  lines: [262, 265]
  has: "hasRole(VALIDATOR_ROLE, validatorAddress_)"
  says: "the recovered signer must hold the validator role"
  for:
  - evidence-1
  - what
- id: "mint"
  source: "0x26f8cd47a562b0f4091b50c2bf52a532bf7d9bdb"
  file: "contracts/Bridge.sol"
  line: 273
  has: "ITokenERC20(token.tokenAddress).mint(_recipient, _amount);"
  says: "redeem then mints the token to the recipient"
  for:
  - evidence-1
  - what
- id: "tokens"
  call: "0x26f8cd47a562b0f4091b50c2bf52a532bf7d9bdb"
  fn: "tokenBySymbol(string)(address,string)"
  args: ["DLS"]
  is: ["0xCB551FE7Ab3a487F61Df94701dE641487c253201", "DLS"]
  says: "the DLS token is listed for bridging"
  for:
  - what
- id: "validator-holds"
  call: "0x26f8cd47a562b0f4091b50c2bf52a532bf7d9bdb"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926", "0x1ff7d4423ff46db570c9747998ffcec7ee5fad75"]
  is: "true"
  says: "0x1ff7d442 holds the validator role"
  for:
  - what
- id: "admin-holds"
  call: "0x26f8cd47a562b0f4091b50c2bf52a532bf7d9bdb"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x671496edaa47c3dda49dfb7817ea81d22b7703f0"]
  is: "true"
  says: "0x671496ed holds the default admin role, which grants and revokes the validator role"
  for:
  - justification
  - action
- id: "grant"
  source: "0x26f8cd47a562b0f4091b50c2bf52a532bf7d9bdb"
  file: "@openzeppelin/contracts/access/AccessControl.sol"
  line: 130
  has: "function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))"
  says: "the role's admin can grant a role to a new key"
  for:
  - justification
  - action
- id: "roleadmin"
  call: "0x26f8cd47a562b0f4091b50c2bf52a532bf7d9bdb"
  fn: "getRoleAdmin(bytes32)(bytes32)"
  args: ["0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the validator role's admin is DEFAULT_ADMIN_ROLE"
  for:
  - notes
  - justification
- id: "chain56"
  call: "0x26f8cd47a562b0f4091b50c2bf52a532bf7d9bdb"
  fn: "isChainActiveById(uint256)(bool)"
  args: [56]
  is: true
  says: "transfers from chain 56 are enabled"
  for:
  - notes
  - justification
- id: "admin-live"
  nonce: "0x671496edaa47c3dda49dfb7817ea81d22b7703f0"
  says: "the admin account has sent 15 transactions"
  for:
  - notes
  - justification
  min: 15
- id: "admin-eoa"
  code: "0x671496edaa47c3dda49dfb7817ea81d22b7703f0"
  is: "empty"
  says: "the admin account has no code"
  for:
  - notes
  - justification
- id: "validator-eoa"
  code: "0x1ff7d4423ff46db570c9747998ffcec7ee5fad75"
  is: "empty"
  says: "the validator account has no code"
  for:
  - notes
  - justification
- id: "mint-ok"
  call: "0xcb551fe7ab3a487f61df94701de641487c253201"
  fn: "mint(address,uint256)()"
  args: ["0x00000000000000000000000000000000000000aa", "1"]
  from: "0x26f8cd47a562b0f4091b50c2bf52a532bf7d9bdb"
  is: ""
  says: "DLS mints when the bridge calls it"
  for:
  - notes
  - what
- id: "mint-refused"
  call: "0xcb551fe7ab3a487f61df94701de641487c253201"
  fn: "mint(address,uint256)()"
  args: ["0x00000000000000000000000000000000000000aa", "1"]
  from: "0x00000000000000000000000000000000000000bb"
  reverts_with: "missing role"
  says: "DLS refuses a mint from another account"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem (Bridge.sol 226-273) needs a VALIDATOR_ROLE signer and mints DLS; chain 56 active, DLS mints for the bridge, codeless validator; no upgrade path"
  claims: "b40b177e9186da47256945116301e34f6f391380e2296decc4d40823c155daf3"
related:
- bridge-26f8cd47-rotate-signer-before-migrating
---

## What happens

This bridge mints DLS for a transfer from another chain when an account with the validator role has signed it with ECDSA. A quantum attacker who derives such a key can mint DLS with nothing behind it.

## Evidence

- [redeem](https://etherscan.io/address/0x26f8cd47a562b0f4091b50c2bf52a532bf7d9bdb#code) recovers the signer with ECDSA and requires it to hold the validator role before minting.

## Reviewer notes

### Mechanism

redeem (Bridge.sol, lines 226-287) hashes recipient, amount, source chain, this chain, nonce and symbol, recovers the signer with OpenZeppelin ECDSA (line 261) and requires hasRole(VALIDATOR_ROLE, signer) (lines 262-265); it then mints the listed token to the recipient (line 273) and marks the hash redeemed. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is a new bridge. The path is live at the block: redeem has no pause, transfers from chain 56 are enabled, the validator key has no code, and DLS mints when the bridge calls it. The admin, a key account with transactions, grants and revokes the validator role.

### Checks

- eth_getCode at block 26,700,000: 9,012 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x26f8cd47a562b0f4091b50c2bf52a532bf7d9bdb: verified, name Bridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the chain flag, the roles and the token's minter read at the block; the source has no delegatecall or upgrade function; MEDIUM kept (exposure rubric, step 3: a new bridge).