---
id: godsofthesea-194b3ced-fixed-signer
format: 2
title: Gods of the Sea vouchers stop if the minter key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x194b3ced5726948a1d4dfe9c088510b5269ad492'
  name: GodsOfTheSea
  code: verified
  code_url: https://etherscan.io/address/0x194b3ced5726948a1d4dfe9c088510b5269ad492#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc8d93b9f3932d477816a00098ca7447df7fb5456'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: 'Keep the minter key''s account free of real code: no function can replace it. If it moves, mint with batchMint
  or whitelistMint.'
evidence_level: source
checks:
- id: ecdsa
  source: '0x194b3ced5726948a1d4dfe9c088510b5269ad492'
  file: contracts/GodsOfTheSea.sol
  line: 86
  has: return ECDSA.recover(digest, voucher.signature);
  says: the voucher's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x194b3ced5726948a1d4dfe9c088510b5269ad492'
  file: contracts/GodsOfTheSea.sol
  line: 49
  has: require(hasRole(MINTER_ROLE, signer), "Signature invalid or unauthorized");
  says: redeem mints only when the recovered signer holds the minter role
  for:
  - evidence-1
  - justification
  - what
- id: recipient
  source: '0x194b3ced5726948a1d4dfe9c088510b5269ad492'
  file: contracts/GodsOfTheSea.sol
  lines:
  - 50
  - 54
  has: _mint(redeemer, voucher.tokenId);
  says: the voucher's recipient calls redeem and the token is minted
  for:
  - what
- id: setup
  source: '0x194b3ced5726948a1d4dfe9c088510b5269ad492'
  file: contracts/GodsOfTheSea.sol
  line: 27
  has: _setupRole(MINTER_ROLE, minter);
  says: 'the only role grant in the contract, in the constructor: the minter role'
  for:
  - evidence-2
  - what
- id: grant
  source: '0x194b3ced5726948a1d4dfe9c088510b5269ad492'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 142
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: granting a role needs that role's admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-minter
  call: '0x194b3ced5726948a1d4dfe9c088510b5269ad492'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role's admin is the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: noadmin-owner
  call: '0x194b3ced5726948a1d4dfe9c088510b5269ad492'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xc8d93b9f3932d477816a00098ca7447df7fb5456'
  is: false
  says: the owner does not hold the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: noadmin-minter
  call: '0x194b3ced5726948a1d4dfe9c088510b5269ad492'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x8bbbcfa6eca70ef026ebd37efd07b7b226e76195'
  is: false
  says: the minter and deployer does not hold the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grants-log
  logs: '0x194b3ced5726948a1d4dfe9c088510b5269ad492'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 14891200
  to: 14891200
  count: 1
  says: the deployment block holds one RoleGranted event, the minter role's
  for:
  - action
  - evidence-2
  - what
- id: minter
  call: '0x194b3ced5726948a1d4dfe9c088510b5269ad492'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x8bbbcfa6eca70ef026ebd37efd07b7b226e76195'
  is: true
  says: 0x8bbb…6195 holds the minter role at the block
  for:
  - evidence-1
  - what
- id: minter-code
  code: '0x8bbbcfa6eca70ef026ebd37efd07b7b226e76195'
  is: empty
  says: the minter key's account has no code at the block, so its vouchers count today
  for:
  - evidence-1
- id: enabled
  call: '0x194b3ced5726948a1d4dfe9c088510b5269ad492'
  fn: vouchersEnabled()(bool)
  is: true
  says: voucher redemption is on at the block
  for:
  - what
- id: batchmint
  source: '0x194b3ced5726948a1d4dfe9c088510b5269ad492'
  file: contracts/GodsOfTheSea.sol
  line: 111
  has: function batchMint(uint256 [] calldata tokenIds, address [] calldata recipients) public onlyOwner
  says: the owner can mint any token to anyone without a signature
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x194b3ced5726948a1d4dfe9c088510b5269ad492'
  fn: owner()(address)
  is: '0xc8d93b9f3932d477816a00098ca7447df7fb5456'
  says: the owner who can call batchMint
  for:
  - action
  - justification
  - what
- id: whitelist
  source: '0x194b3ced5726948a1d4dfe9c088510b5269ad492'
  file: contracts/GodsOfTheSea.sol
  lines:
  - 119
  - 136
  has: function whitelistMint(uint256 [] calldata tokenIds) public {
  says: the owner whitelists addresses with batchAddWhitelist, and those addresses mint with whitelistMint without
    a signature
  for:
  - action
  - what
- id: who-sends
  source: '0x194b3ced5726948a1d4dfe9c088510b5269ad492'
  file: 'contracts/GodsOfTheSea.sol'
  line: 50
  has: 'require(voucher.recipient == msg.sender, "Voucher is for different caller");'
  says: 'the caller must be the one the signed data names'
  for:
  - what
  - justification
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
- who: r-194b3ced, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''only the owner''s batchMint mints'' is false; whitelistMint also mints without a signature
    for addresses the owner whitelists with batchAddWhitelist. The card should say the owner can still mint with
    batchMint or whitelist recipients for whitelistMint. (the card was edited after this answer)'
- who: reader-109, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Gods of the Sea NFT: redeem mints on a voucher signed with ECDSA by the minter key, and voucher
    minting is on. Moved from rotate-signer-before-migrating to fixed-signer (still PQ-17, INFORMATIONAL): no account
    holds the default admin role that administers the minter role, so no function can replace the key. Correction
    from the refuter''s objection: the owner can still mint with batchMint and also whitelist buyers who mint with
    whitelistMint without a signature; the second sentence and the action now say so, with a source check of those
    lines.'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem (GodsOfTheSea.sol:44-57) checks an ECDSA voucher signer against MINTER_ROLE, granted only at line 27; no account holds its admin role, and batchMint/whitelistMint remain for the owner."
  claims: "b14b7c6a7149980e6facf7e505cc78b30a0bf7da7f9de78f5f7623663a5132f5"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "894fd5ae4c7935c7778a90aa97373a9782e2f3f41179e3c72c09343f36ba7f52"
related: []
---

## What happens

Gods of the Sea mints an NFT to whoever holds a voucher signed with ECDSA by the minter key, and voucher minting is on. No function can replace that key. If its account takes real code, vouchers stop counting and their holders can't make it vouch; the owner can still use batchMint.

## Evidence

- [redeem](https://etherscan.io/address/0x194b3ced5726948a1d4dfe9c088510b5269ad492#code) recovers the voucher's signer with ECDSA and requires it to hold the minter role, which one key holds.
- The [deployment](https://etherscan.io/tx/0x6fff852a368078463a819f05aa266f47b3834d04cd08c156842dcc61419dd060) granted only the minter role; nobody holds the admin role that grantRole and revokeRole require.

## Reviewer notes

### Mechanism

redeem (GodsOfTheSea.sol 44-57) requires vouchersEnabled, recovers the EIP-712 voucher signer with ECDSA.recover (line 86), requires hasRole(MINTER_ROLE, signer) (line 49) and voucher.recipient == msg.sender, then mints. MINTER_ROLE is granted once, in the constructor (line 27, _setupRole), to 0x8bbbcfa6eca70ef026ebd37efd07b7b226e76195, the deployer, an account with no code at the block. The admin of MINTER_ROLE is DEFAULT_ADMIN_ROLE (getRoleAdmin returns 0x00), which the contract never grants: _setupRole appears only at line 27 and grantRole/revokeRole need the admin role (AccessControl.sol 142, 155), so no account can ever obtain it. The only change to the role is renounceRole by the minter itself. The owner (0xc8d93b9f..., an account with an EIP-7702 delegation) can toggle vouchers (setVouchersEnabled) and mint any token to anyone with batchMint (lines 111-117), so minting does not lock if the minter key takes real code; only voucher redemption stops. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: replaceable signer (the row's old root issue): grantRole and revokeRole need DEFAULT_ADMIN_ROLE, which neither the owner nor the minter holds and which no code path grants; the deployment emitted one RoleGranted, for MINTER_ROLE.
- Ruled out: a signature relied on before it is checked: redeem checks the voucher in the same call that mints, takes no price, and the owner can mint the same token with batchMint.
- Ruled out: an ERC-1271 path for a signer with code: redeem has none (lines 44-57, 84-87).
- Ruled out: a proxy or upgrade path: the code has no DELEGATECALL and no upgrade function.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA.recover, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
