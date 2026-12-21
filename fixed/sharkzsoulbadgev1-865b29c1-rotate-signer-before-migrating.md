---
id: sharkzsoulbadgev1-865b29c1-rotate-signer-before-migrating
format: 2
title: Sharkz badge whitelist signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Whitelist mints stop if the signer key's account takes real code; either of two admins can replace
  the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x865b29c14096dcee8ce6f5b3a680e2be20ca04dd'
  name: SharkzSoulBadgeV1
  project: sharkz-entertainment
  code: verified
  code_url: https://etherscan.io/address/0x9064a84548981945da4268547181a1b567bd200b#code
  proxy_of: '0x9064a84548981945da4268547181a1b567bd200b'
  copies: 3
  family: 39bc12c3fc081f084f1040ecbc0c0a9e
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the whitelist signer with setSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: check
  source: '0x9064a84548981945da4268547181a1b567bd200b'
  file: contracts/lib-upgradeable/712/EIP712WhitelistUpgradeable.sol
  line: 66
  has: 'require(eip712Signer == _recoverSigner(_signature), "EIP712: Invalid Signature");'
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x9064a84548981945da4268547181a1b567bd200b'
  file: contracts/lib-upgradeable/712/EIP712WhitelistUpgradeable.sol
  line: 88
  has: return digest.recover(_signature);
  says: the signature is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x9064a84548981945da4268547181a1b567bd200b'
  file: contracts/lib-upgradeable/712/EIP712WhitelistUpgradeable.sol
  lines:
  - 59
  - 60
  has: function setSigner(address _addr) public onlyAdmin {
  says: an admin replaces the stored signer
  for:
  - action
  - evidence-1
  - justification
- id: wl
  source: '0x9064a84548981945da4268547181a1b567bd200b'
  file: contracts/sharkz-upgradeable/SharkzSoulBadge-v1.sol
  lines:
  - 237
  - 243
  has: checkWhitelist(_signature)
  says: whitelistMint checks the signature, requires the Soul owner as caller, and mints
  for:
  - what
- id: mode
  source: '0x9064a84548981945da4268547181a1b567bd200b'
  file: contracts/sharkz-upgradeable/SharkzSoulBadge-v1.sol
  line: 188
  has: require(config.mintMode > 0 || skipModeCheck, 'Minting disabled');
  says: minting through whitelistMint needs mintMode above 0
  for:
  - what
- id: config
  call: '0x865b29c14096dcee8ce6f5b3a680e2be20ca04dd'
  fn: mintConfig()(uint8,uint16,uint40,uint40,uint8,uint128)
  is:
  - 0
  - 10000
  - 0
  - 0
  - 1
  - 8
  says: mintMode is 0 (minting disabled); 8 badges minted of 10,000
  for:
  - what
- id: signer
  call: '0x865b29c14096dcee8ce6f5b3a680e2be20ca04dd'
  fn: eip712Signer()(address)
  is: '0x836909ce423fcc0020092fe7050d992fdf45c37e'
  says: the stored whitelist signer at the block
  for:
  - what
- id: signer-eoa
  code: '0x836909ce423fcc0020092fe7050d992fdf45c37e'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: signer-admin
  call: '0x865b29c14096dcee8ce6f5b3a680e2be20ca04dd'
  fn: isAdmin(address)(bool)
  args:
  - '0x836909ce423fcc0020092fe7050d992fdf45c37e'
  is: false
  says: the signer is not an admin
  for:
  - notes
- id: team
  source: '0x9064a84548981945da4268547181a1b567bd200b'
  file: contracts/sharkz-upgradeable/SharkzSoulBadge-v1.sol
  line: 15
  has: 'Creator: Sharkz Entertainment'
  says: the verified source names Sharkz Entertainment as its creator
  for:
  - project
- id: admin1
  call: '0x865b29c14096dcee8ce6f5b3a680e2be20ca04dd'
  fn: isAdmin(address)(bool)
  args:
  - '0x1ddf55d54c58fe239525bc3a3f65dc245a016c5b'
  is: true
  says: 0x1ddf55d5... holds the admin role at the block
  for:
  - action
  - justification
- id: admin2
  call: '0x865b29c14096dcee8ce6f5b3a680e2be20ca04dd'
  fn: isAdmin(address)(bool)
  args:
  - '0x64f67b9cb7b6a967cd22e85d3c6803c24725d56d'
  is: true
  says: 0x64f67b9c... holds the admin role at the block
  for:
  - action
  - justification
- id: admin1-code
  code: '0x1ddf55d54c58fe239525bc3a3f65dc245a016c5b'
  is: empty
  says: the first admin has no code
  for:
  - notes
- id: admin2-code
  code: '0x64f67b9cb7b6a967cd22e85d3c6803c24725d56d'
  is: empty
  says: the second admin has no code
  for:
  - notes
- id: admin1-nonce
  nonce: '0x1ddf55d54c58fe239525bc3a3f65dc245a016c5b'
  is: 36
  says: the first admin has sent 36 transactions
  for:
  - notes
- id: admin2-nonce
  nonce: '0x64f67b9cb7b6a967cd22e85d3c6803c24725d56d'
  is: 33
  says: the second admin has sent 33 transactions
  for:
  - notes
- id: signer-nonce
  nonce: '0x836909ce423fcc0020092fe7050d992fdf45c37e'
  is: 87
  says: the signer account has sent 87 transactions
  for:
  - notes
- id: rm-tx
  tx: '0xf1664b03e1580a970317e52783610b933657ac4df2f153f0f18b0bbfb1ab89f3'
  to: '0x865b29c14096dcee8ce6f5b3a680e2be20ca04dd'
  ok: true
  says: the transaction that removed the deployer as admin succeeded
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
- who: r-865b29c1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: SharkzSoulBadgeV1 whitelistMint checks plain ECDSA against the stored eip712Signer
    (no code), no ERC-1271; two live admins can replace it with setSigner; minting is off and an admin can turn
    it on. Author resolved the admin question; refuter agreed on the final text.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint requires eip712Signer == ECDSA recover (EIP712WhitelistUpgradeable.sol 66, 88), no ERC-1271; setSigner is onlyAdmin, two live admins; mintMode 0 stated"
  claims: "a67017c38814128e9f7654dcb86aaf86ce57d426490fe029ecba2141396cc203"
related: []
---

## What happens

This soulbound badge lets a Soul token owner mint on a whitelist signature, recovered with ECDSA and compared with one stored signer key. If that key's account takes real code, whitelist mints fail; an EIP-7702 delegation keeps working. Minting is turned off at this block.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x9064a84548981945da4268547181a1b567bd200b#code) requires that the ECDSA-recovered address equals the stored eip712Signer; setSigner replaces it.

## Reviewer notes

### Mechanism

The proxy runs SharkzSoulBadgeV1. whitelistMint (SharkzSoulBadge-v1.sol 237-244) applies checkWhitelist (EIP712WhitelistUpgradeable.sol 65-68), which requires eip712Signer == _recoverSigner(sig); _recoverSigner (75-89) builds the EIP-712 digest of Minter(msg.sender) and calls OpenZeppelin ECDSA recover, with no ERC-1271 branch. setSigner (59-63) is onlyAdmin and replaces the stored key. _runMint (182-200) then requires mintMode > 0 (line 188), the supply cap and per-Soul limit and the time window. At block 26,438,999 eip712Signer is 0x836909ce423fcc0020092fe7050d992fdf45c37e, an account with no code and nonce 87, which is not an admin; mintConfig has mintMode 0 (minting disabled), supply 10,000, 8 minted, no time window. An admin can reopen minting with setMintConfig (152-158). Two admins hold the role at the block: 0x1ddf55d54c58fe239525bc3a3f65dc245a016c5b (nonce 36) and 0x64f67b9cb7b6a967cd22e85d3c6803c24725d56d (nonce 33), both accounts without code; the deployer and signer 0x8369...c37e was removed as admin.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _recoverSigner calls ECDSA recover only (lines 75-89).
- Ruled out: a closed path: minting is disabled at the block (mintMode 0) but setMintConfig, an admin function, can turn it back on.
- Ruled out: a direct path: publicMint mints without a signature when mintMode is 1 and ownerMint lets an admin mint, so whitelisted users are not the only way to mint; in modes 2 and 3 the signature lets a Soul owner skip the token or vote restriction of publicMint.
- Ruled out: an effect without migration: the recovery is through OpenZeppelin ECDSA with all gas forwarded; no fixed gas amount.
- Ruled out: a path closed for good: isAdmin is true at the block for 0x1ddf55d5... and 0x64f67b9c..., both accounts without code that have sent transactions, so setSigner and setMintConfig can still be called (admins found from AdminCreated logs in txs 0xb331eb15... and 0xbb36a641...; the signer was removed by AdminRemoved in tx 0xf1664b03...).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
