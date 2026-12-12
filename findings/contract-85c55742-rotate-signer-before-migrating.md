---
id: contract-85c55742-rotate-signer-before-migrating
format: 2
title: Reward vault signer key must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signing key's account takes real code; the administrator can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x85c557426be98bbdc6cad3bd96ba096ca4b230ec'
  code: bytecode
  code_url: https://etherscan.io/address/0x85c557426be98bbdc6cad3bd96ba096ca4b230ec#code
  proxy_of: '0xb74172d5ab803799449df4d0ddd9eb15c7a12a03'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3b1ea58f0126e4d5731e1d37f425d7f892867507'
value:
  usd: 3094
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the signer key with grantRole before moving that signer's account to real code.
evidence_level: bytecode
checks:
- id: paused
  call: '0x85c557426be98bbdc6cad3bd96ba096ca4b230ec'
  fn: paused()(bool)
  is: false
  says: the vault is running, not paused, at the block
  for:
  - notes
- id: signer-count
  call: '0x85c557426be98bbdc6cad3bd96ba096ca4b230ec'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  is: 1
  says: the signer role holds exactly one key
  for:
  - what
- id: signer-member
  call: '0x85c557426be98bbdc6cad3bd96ba096ca4b230ec'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  - 0
  is: '0x33792e7140a5162f0bd13f210d68358e49931a62'
  says: the stored signing key is this address
  for:
  - what
- id: signer-eoa
  code: '0x33792e7140a5162f0bd13f210d68358e49931a62'
  is: empty
  says: the signing key's account holds no code today
  for:
  - notes
- id: role-admin
  call: '0x85c557426be98bbdc6cad3bd96ba096ca4b230ec'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer key is replaced through the default admin role
  for:
  - action
  - what
- id: admin-member
  call: '0x85c557426be98bbdc6cad3bd96ba096ca4b230ec'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x3b1ea58f0126e4d5731e1d37f425d7f892867507'
  says: the administrator that can replace the signing key
  for:
  - admin
  - evidence-2
- id: rotator-denied
  call: '0x85c557426be98bbdc6cad3bd96ba096ca4b230ec'
  fn: grantRole(bytes32,address)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  - '0x00000000000000000000000000000000000a0aa0'
  from: '0x00000000000000000000000000000000000a0aa0'
  reverts_with: '0xe2517d3f00000000000000000000000000000000000000000000000000000000000a0aa00000000000000000000000000000000000000000000000000000000000000000'
  says: granting the signer role from any other address reverts
  for:
  - evidence-2
- id: rotator-admin
  call: '0x85c557426be98bbdc6cad3bd96ba096ca4b230ec'
  fn: grantRole(bytes32,address)()
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  - '0x00000000000000000000000000000000000a0aa0'
  from: '0x3b1ea58f0126e4d5731e1d37f425d7f892867507'
  is: 0x
  says: the administrator can replace the signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: held-usde
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x85c557426be98bbdc6cad3bd96ba096ca4b230ec'
  is: 2230527101760000000000
  says: the vault holds 2,230.53 USDe at the block
  for:
  - whose
- id: held-usds
  call: '0xdc035d45d973e3ec169d2276ddab16f1e407384f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x85c557426be98bbdc6cad3bd96ba096ca4b230ec'
  is: 864644008080000000000
  says: the vault holds 864.64 USDS at the block
  for:
  - whose
- id: excess-usde
  call: '0x85c557426be98bbdc6cad3bd96ba096ca4b230ec'
  fn: getExcess(address)(uint256)
  args:
  - '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  is: 0
  says: every USDe the vault holds is owed to tracked balances
  for:
  - whose
- id: excess-usds
  call: '0x85c557426be98bbdc6cad3bd96ba096ca4b230ec'
  fn: getExcess(address)(uint256)
  args:
  - '0xdc035d45d973e3ec169d2276ddab16f1e407384f'
  is: 100000000000000000
  says: only 0.1 USDS of the holding is untracked excess
  for:
  - whose
- id: ecrecover-gas
  bytecode: '0xb74172d5ab803799449df4d0ddd9eb15c7a12a03'
  has: '0x60015afa'
  says: the one signature-precompile call forwards all remaining gas, so no fixed 3,000-gas limit exists
  for:
  - evidence-1
  - what
- id: signer-compare
  bytecode: '0xb74172d5ab803799449df4d0ddd9eb15c7a12a03'
  has: '0x5b7f2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca405f525f8051602061389f8339815191528a528160405f2091165f528952610f6260ff60405f205416612add56'
  says: after recovering, the code reads the recovered address's membership of the stored signer role and reverts
    otherwise
  for:
  - evidence-1
  - justification
  - what
- id: deposit-from-caller
  bytecode: '0xb74172d5ab803799449df4d0ddd9eb15c7a12a03'
  has: '0x6323b872dd60e01b8d820152336024820152306044820152606480820188905281'
  says: the signed path pulls tokens from the caller into the vault with transferFrom
  for:
  - what
  - whose
- id: domain
  call: '0x85c557426be98bbdc6cad3bd96ba096ca4b230ec'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - reward sass vault
  - 0.1.0
  - 1
  - '0x85c557426be98bbdc6cad3bd96ba096ca4b230ec'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the signed path's EIP-712 domain is this vault on this chain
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
- who: r-85c55742, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified ''reward sass vault'' (proxy 0x85c55742 of implementation 0xb74172d5, no verified
    source anywhere; read from the 14,644-byte code): its one signed path pulls the caller''s tokens in after recovering
    an EIP-712 signature (domain ''reward sass vault'' 0.1.0, live) and requiring the recovered address to hold
    the stored signer role (OpenZeppelin AccessControl); no ERC-1271 selector in the code, and the recovery forwards
    all gas, so no fixed-gas issue. The signer role holds exactly one key, an EOA; the default admin that can grantRole
    a replacement is one EOA that has never transacted (presumed live), and grantRole from it succeeds in eth_call.
    Not paused at the block; the refuter''s live probe of the deposit path reverts INVALID_SIGNER at the role check,
    so the path is open today. The vault holds 2,230.53 USDe plus 864.64 USDS owed to tracked user balances (getExcess
    reads 0 and 0.1 USDS; withdrawals revert above the excess), so whose is users. Migration notice, PQ-17, INFORMATIONAL
    down from the study''s LOW: nothing breaks until the signer''s account takes real code, the admin can replace
    the key first, and an EIP-7702 delegation keeps working. Fix: grantRole a new key before moving the signer''s
    account to code. Corrections: none; the refuter agreed on every part and probed the path live. The two open
    questions (which team runs it, the path''s product-side name) keep the card a candidate.'
- who: "reader-30"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The one ecrecover site, the signer-role compare and the admin-only grantRole all re-ran live at the block, the recovery forwards all gas, and the refuter's probe hit the signer check."
  claims: "1ff0232c7fc26f67faaddc2254f8c8ed27e8e75c7281856bddd358736bb58360"
related: []
---

## What happens

The vault stores its signing key and accepts only that key's signature. A caller presents the key's signature and the vault pulls the caller's tokens in. If the key's account takes real code, its signature stops counting until the administrator replaces the key; a 7702 delegation still works.

## Evidence

- The [runtime code](https://eth.blockscout.com/address/0xb74172d5ab803799449df4d0ddd9eb15c7a12a03) recovers each signature with ECDSA and requires the recovered address to hold the stored signer role.
- Grant and revoke calls replace the signer list; [only the administrator may send them](https://eth.blockscout.com/address/0x85c557426be98bbdc6cad3bd96ba096ca4b230ec) — any other caller reverts.

## Reviewer notes

### Mechanism

The vault's logic runs at implementation 0xb74172d5ab803799449df4d0ddd9eb15c7a12a03 (EIP-1967 proxy; unverified, read from the bytecode). The runtime code contains one call to the signature precompile at address 0x01 (offset 0x35db), given all remaining gas (the 60015afa sequence). It sits in the shared ECDSA recover helper (0x358b) whose only entry is at 0x0f07 inside the function at 0x0de3, the vault's signed token-in path. That function requires the vault not paused, marks its request used, needs a future deadline, recovers the EIP-712 signature (domain 'reward sass vault' 0.1.0, live from eip712Domain), then pushes the signer-role constant at 0x0f15, derives the role's storage root from the AccessControl namespace constant (0x0f3d), reads the recovered address's membership (double keccak, SLOAD 0x0f5c) and reverts AccessControlUnauthorizedAccount otherwise (0x3333). On success it pulls the caller's tokens with transferFrom (from = caller, to = the vault, bytes 0x1274-0x1293) and updates balances. grantRole and revokeRole (plain OpenZeppelin AccessControl) are gated by the role's admin, the default admin role 0x00 (getRoleAdmin), whose one member is 0x3b1ea58f0126e4d5731e1d37f425d7f892867507, an EOA; the signer role's member is 0x33792e7140a5162f0bd13f210d68358e49931a62, an EOA. Every other guarded path checks msg.sender's role (pause: guardian; unpause, upgradeToAndCall and withdrawExcessTokens: the default admin; one operator path: operator) and recovers nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path for a signer with code: the runtime code contains neither the final isValidSignature selector 0x1626ba7e nor the legacy 0x20c13b0b.
- Ruled out: The row is the live proxy, not an uninitialized implementation: initialized, not paused, roles set, and 2,230.53 USDe plus 864.64 USDS held at the block.
- Ruled out: The key is set and live: the signer role holds exactly one member and it is an EOA at the block.
- Ruled out: The other token-moving paths check msg.sender's role (operator, default admin) and recover nothing, so they do not add an exposure of their own.
- Ruled out: A replay is not cited: the study's tables hold no replays for this family, so the card rests on the code and the state reads.

### Questions

- Who runs the vault: the project is not named in the code, the implementation has no verified source, and the three role-holder addresses (signer, operator and guardian, administrator) show no public tag, so the card names no team.
- What the signed path is called in the product: the code shows it pulling the caller's tokens in and updating balances, but its event names and purpose need the logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
