---
id: contract-0f38f1ce-signed-shortcut-lost
format: 2
title: TLO vault share holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f38f1ce62776d4a0038bc6cac66877a5687383b'
  code: bytecode
  code_url: https://etherscan.io/address/0x0f38f1ce62776d4a0038bc6cac66877a5687383b#code
  proxy_of: '0x0d53c7eb325506c929f9d2418ad5d8a5b37c20a0'
  copies: 1
  upgradeable: 'yes'
  admin: '0x54e7b070dd81ed3ae1a8a69d3683a1f9b2e6cb79'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell TLO holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x0f38f1ce62776d4a0038bc6cac66877a5687383b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000d53c7eb325506c929f9d2418ad5d8a5b37c20a0'
  says: the proxy runs the token code at 0x0d53c7eb
  for:
  - what
- id: name
  call: '0x0f38f1ce62776d4a0038bc6cac66877a5687383b'
  fn: name()(string)
  is: TAU Lending Optimizer
  says: the token's name is TAU Lending Optimizer
  for:
  - what
- id: symbol
  call: '0x0f38f1ce62776d4a0038bc6cac66877a5687383b'
  fn: symbol()(string)
  is: TLO
  says: the token's symbol is TLO
  for:
  - what
- id: supply
  call: '0x0f38f1ce62776d4a0038bc6cac66877a5687383b'
  fn: totalSupply()(uint256)
  is: 329782564585909
  says: 3,297,825.64585909 TLO (8 decimals) are in supply
  for:
  - evidence-2
- id: vault
  call: '0x0f38f1ce62776d4a0038bc6cac66877a5687383b'
  fn: vault()(address)
  is: '0x5fe86b1adee4b18f6a8c55ea0bdbb55e2e445159'
  says: the token names 0x5fe86b1a as its vault
  for:
  - evidence-2
  - what
- id: share-token
  call: '0x5fe86b1adee4b18f6a8c55ea0bdbb55e2e445159'
  fn: shareToken()(address)
  is: '0x0f38f1ce62776d4a0038bc6cac66877a5687383b'
  says: the vault names this proxy as its share token
  for:
  - evidence-2
  - what
- id: asset
  call: '0x5fe86b1adee4b18f6a8c55ea0bdbb55e2e445159'
  fn: asset()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the vault's asset is USDC
  for:
  - evidence-2
  - what
- id: assets
  call: '0x5fe86b1adee4b18f6a8c55ea0bdbb55e2e445159'
  fn: totalAssets()(uint256)
  is: 3396234832988
  says: the vault reports 3,396,234.832988 USDC of assets
  for:
  - evidence-2
- id: rec
  bytecode: '0x0d53c7eb325506c929f9d2418ad5d8a5b37c20a0'
  has: 855afa158015611564573d5f5f3e3d5ffd
  says: the recovery is a STATICCALL given all remaining gas; a failed call reverts
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0x0f38f1ce62776d4a0038bc6cac66877a5687383b'
  data: '0xd505accf0000000000000000000000008fd379246834eac74b8419ffda202cf8051f7a0300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c666d85bd66d71f8d28519ef38e4848f2d9740dc591ab1f8a6762238ca783f5a95201f12d311cdeaf8419781f51d83c3812e637ee9799de271daff2a48876f529'
  from: '0x2222222222222222222222222222222222222222'
  is: 0x
  says: 'a permit signed with ECDSA by the owner''s key succeeds when an unrelated account submits it: the signed
    path is open'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-wrong-owner
  call: '0x0f38f1ce62776d4a0038bc6cac66877a5687383b'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c666d85bd66d71f8d28519ef38e4848f2d9740dc591ab1f8a6762238ca783f5a95201f12d311cdeaf8419781f51d83c3812e637ee9799de271daff2a48876f529'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x4b800e460000000000000000000000000a54c7bd0ff01d45eeac9e5fc3893aee51fdcb700000000000000000000000001111111111111111111111111111111111111111'
  says: a permit whose signature recovers to another address than the owner reverts with ERC2612InvalidSigner(recovered,
    owner)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x0f38f1ce62776d4a0038bc6cac66877a5687383b'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: any holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0d53c7eb325506c929f9d2418ad5d8a5b37c20a0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x0d53c7eb325506c929f9d2418ad5d8a5b37c20a0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: authority
  call: '0x0f38f1ce62776d4a0038bc6cac66877a5687383b'
  fn: authority()(address)
  is: '0x54e7b070dd81ed3ae1a8a69d3683a1f9b2e6cb79'
  says: the token's access manager is 0x54e7b070
  for:
  - admin
- id: upgrade-role
  call: '0x54e7b070dd81ed3ae1a8a69d3683a1f9b2e6cb79'
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args:
  - '0x0f38f1ce62776d4a0038bc6cac66877a5687383b'
  - '0x4f1ef286'
  is: 1
  says: the access manager gives upgradeToAndCall on this token to role 1
  for:
  - admin
- id: permit-role
  call: '0x54e7b070dd81ed3ae1a8a69d3683a1f9b2e6cb79'
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args:
  - '0x0f38f1ce62776d4a0038bc6cac66877a5687383b'
  - '0xd505accf'
  is: 0
  says: permit's role on the manager is the admin role, yet an unrelated caller succeeds, so permit does not ask
    the manager
  for:
  - notes
- id: not-closed
  call: '0x54e7b070dd81ed3ae1a8a69d3683a1f9b2e6cb79'
  fn: isTargetClosed(address)(bool)
  args:
  - '0x0f38f1ce62776d4a0038bc6cac66877a5687383b'
  is: false
  says: the access manager has not closed this token
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0f38f1ce62776d4a0038bc6cac66877a5687383b'
  is: '0'
  says: the token proxy holds no ETH
  for:
  - notes
- id: vault-usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fe86b1adee4b18f6a8c55ea0bdbb55e2e445159'
  is: 623517703
  says: the vault itself holds 623.52 USDC
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0f38f1ce, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-59, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice from bytecode: TLO''s permit is ECDSA only, no ERC-1271 path; approve stays
    open. Live at the block: a permit sent by an unrelated account succeeds; the access manager never gates permit.
    LOW to INFORMATIONAL, candidate. Refuter''s point taken: evidence-2 now says the vault reports about 3,396,235
    USDC of assets but itself holds about 624 USDC.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode permit by ECDSA via precompile, no 1271, approve direct; step 6: live, a permit from an unrelated sender succeeds at the block"
  claims: "dfde331e241be32321493482d56535122af3498a458fac810947d7f07e906104"
related: []
---

## What happens

TLO is the share token of a USDC vault. Its permit sets an allowance only when an ECDSA signature recovers to the owner named in the call, and it is open at the block. An owner whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve.

## Evidence

- [Runtime code](https://etherscan.io/address/0x0d53c7eb325506c929f9d2418ad5d8a5b37c20a0#code): permit recovers the signer with ECDSA and rejects any signer other than the owner; approve needs no signature.
- [The vault](https://etherscan.io/address/0x5fe86b1adee4b18f6a8c55ea0bdbb55e2e445159) names this token its share token; it reports about 3,396,235 USDC of assets and itself holds about 624 USDC.

## Reviewer notes

### Mechanism

The address is an ERC1967 proxy whose implementation slot holds 0x0d53c7eb (unverified code: an upgradeable ERC20 with EIP-712 permit, name TAU Lending Optimizer, symbol TLO, 8 decimals, managed by an OpenZeppelin AccessManager). permit (0xd505accf) checks the deadline, builds the EIP-712 digest with the per-owner nonce, recovers it with a STATICCALL to the precompile given all remaining gas (a failed call reverts), and reverts with ERC2612InvalidSigner(recovered, owner) unless the recovered address is the owner. A permit signed by a test key for its own address succeeds as an eth_call from an unrelated sender, so permit is not gated by the access manager. approve (0x095ea7b3) sets the caller's own allowance with no signature. Neither ERC-1271 selector is in the code. The vault 0x5fe86b1a (asset USDC, totalAssets 3,396,234.83 USDC) names this proxy its shareToken; mint reverts for other callers. Upgrades go through upgradeToAndCall, which the access manager 0x54e7b070 assigns to role 1.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a closed or dormant signed path: the implementation has no pause selector; a valid permit from an unrelated sender succeeds at the block, and isTargetClosed for this token is false; only the deadline and the per-owner nonce guard it, so the path is open. The access manager cannot close permit by role, because permit does not ask it (its function role is the admin role 0, yet an unrelated caller succeeds); only an upgrade through role 1 could change permit.
- Ruled out: an ERC-1271 route for holders with real code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: a failure with nobody migrating: the recovery gets all remaining gas, not a fixed amount.
- Ruled out: a stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can approve directly, so this is the signed-shortcut notice.
- Ruled out: the old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: the implementation 0x0d53c7eb as the card's address: it is the code this proxy runs; the proxy holds the token's state and supply.
- Ruled out: a project slug: the proxy's verified source says only that 'some linked contracts are developed by Project 3AM', which does not name the developer of this token, so project is left empty.

### Questions

- Who holds the 3,297,825.64585909 TLO in supply, and who holds role 1 (upgradeToAndCall) and the admin role on the access manager 0x54e7b070? Both need event logs from the token's and the manager's creation, which I could not scan; they would settle whose (users, operator or mixed) and who can change permit by upgrade.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
