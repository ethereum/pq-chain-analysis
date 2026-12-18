---
id: chosenonesupgradeabletest-33087727-rotate-signer-before-migrating
format: 2
title: NFT mint stops if its voucher signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the voucher key's account takes real code; the admin can grant the signer role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33087727fddfc886aaf6b280caaa7a6863b0a4cc'
  name: ChosenOnesUpgradeableTest
  code: verified
  code_url: https://etherscan.io/address/0x33087727fddfc886aaf6b280caaa7a6863b0a4cc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the signer role to a new key and revoke it from 0x54b5…0646 before that key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x33087727fddfc886aaf6b280caaa7a6863b0a4cc'
  file: ChosenOnesUpgradeableTest.sol
  lines:
  - 171
  - 177
  has: ECDSAUpgradeable.recover(_hash(voucher), Signature)
  says: mint requires the ECDSA-recovered voucher signer to hold SIGNER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x33087727fddfc886aaf6b280caaa7a6863b0a4cc'
  file: BaseERC721Upgradeable.sol
  line: 1902
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: grant
  source: '0x33087727fddfc886aaf6b280caaa7a6863b0a4cc'
  file: BaseERC721Upgradeable.sol
  line: 1528
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can grant a role
  for:
  - action
  - justification
  - what
- id: revoke
  source: '0x33087727fddfc886aaf6b280caaa7a6863b0a4cc'
  file: BaseERC721Upgradeable.sol
  line: 1541
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can revoke a role
  for:
  - action
- id: roleadmin
  call: '0x33087727fddfc886aaf6b280caaa7a6863b0a4cc'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin of SIGNER_ROLE is DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admin
  call: '0x33087727fddfc886aaf6b280caaa7a6863b0a4cc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xb75ca0b5c76e1b090d6df5d64b12e7005f172189'
  is: true
  says: 0xb75c…2189 holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-3
  - justification
  - what
- id: eoa
  code: '0xb75ca0b5c76e1b090d6df5d64b12e7005f172189'
  is: empty
  says: the signing key's account has no code
  for:
  - notes
- id: supply
  call: '0x33087727fddfc886aaf6b280caaa7a6863b0a4cc'
  fn: totalSupply()(uint256)
  is: 1
  says: one token has been minted
  for:
  - what
- id: paused
  call: '0x33087727fddfc886aaf6b280caaa7a6863b0a4cc'
  fn: paused()(bool)
  is: false
  says: the mint is not paused
  for:
  - what
- id: nopause
  selector: '0x33087727fddfc886aaf6b280caaa7a6863b0a4cc'
  fn: pause()
  absent: true
  says: the contract has no pause function
  for:
  - what
- id: signer2
  call: '0x33087727fddfc886aaf6b280caaa7a6863b0a4cc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x54b517dd53b00f441cea9ba2a70c6ea3f4d70646'
  is: true
  says: 0x54b5…0646 holds SIGNER_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer2-eoa
  code: '0x54b517dd53b00f441cea9ba2a70c6ea3f4d70646'
  is: empty
  says: the voucher key's account has no code
  for:
  - evidence-2
- id: signer2-nonce
  nonce: '0x54b517dd53b00f441cea9ba2a70c6ea3f4d70646'
  is: 0
  says: the voucher key has never sent a transaction
  for:
  - evidence-2
- id: admin-nonce
  nonce: '0xb75ca0b5c76e1b090d6df5d64b12e7005f172189'
  min: 329
  says: the admin account is live
  for:
  - evidence-3
- id: grant2-log
  logs: '0x33087727fddfc886aaf6b280caaa7a6863b0a4cc'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 14392600
  to: 14392610
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x00000000000000000000000054b517dd53b00f441cea9ba2a70c6ea3f4d70646'
  - '0x000000000000000000000000b75ca0b5c76e1b090d6df5d64b12e7005f172189'
  count: 1
  says: RoleGranted(SIGNER_ROLE, 0x54b5…0646, sender 0xb75c…2189) at block 14,392,605
  for:
  - evidence-3
- id: grant2-tx
  tx: '0xae2e6070f9e8e6dc6ad98ab8bf9b03d6e642aa54eded32861a954ea0f94622d8'
  to: '0x33087727fddfc886aaf6b280caaa7a6863b0a4cc'
  ok: true
  says: 0xb75c…2189's grantRole(SIGNER_ROLE, 0x54b5…0646) succeeded
  for:
  - evidence-3
- id: mint-tx
  tx: '0x57109e796e20e1837e8fb86e2c423ddbe4fb4a0b968a9c6453387dd5e5ecf751'
  to: '0x33087727fddfc886aaf6b280caaa7a6863b0a4cc'
  ok: true
  says: a mint succeeded; its voucher's EIP-712 signature recovers to 0x54b5…0646
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-33087727, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/evidence-2/key-state: the voucher signer is 0x54b5...0646 (signed the only mint''s voucher,
    holds SIGNER_ROLE, no code, nonce 0); the card names only the admin 0xb75c...2189 as ''the key'' and should
    name 0x54b5...0646 as the key to rotate, 0xb75c...2189 as the admin that grants the role (the card was edited
    after this answer)'
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate (other role holders not established): ChosenOnes test NFT mint vouchers
    need a SIGNER_ROLE key; admin 0xb75c can grant the role. Corrected after a refuter: the card names the voucher
    key 0x54b5 and the admin separately. LOW -> INFORMATIONAL.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "be359f71f96a13bd27f02f647d34742eca4503fa30979703ff09db4f77e240dd"
related: []
---

## What happens

This test NFT mints only with a voucher whose ECDSA signer holds its signer role; one token is minted and the mint is not paused. Key 0x54b5…0646 signs the vouchers. If its account takes real code, they stop working until the admin grants the role to a new key. An EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x33087727fddfc886aaf6b280caaa7a6863b0a4cc#code) recovers the voucher's signer with ECDSA and requires it to hold the signer role.
- [A mint](https://etherscan.io/tx/0x57109e796e20e1837e8fb86e2c423ddbe4fb4a0b968a9c6453387dd5e5ecf751) used a voucher signed by 0x54b5…0646, a plain account that still holds the signer role.
- [The admin 0xb75c…2189](https://etherscan.io/tx/0xae2e6070f9e8e6dc6ad98ab8bf9b03d6e642aa54eded32861a954ea0f94622d8) granted that key the signer role and still holds the admin role that grants it.

## Reviewer notes

### Mechanism

mint (ChosenOnesUpgradeableTest.sol, lines 164-203) is whenNotPaused, requires count > 0, then requires hasRole(SIGNER_ROLE, ECDSAUpgradeable.recover(_hash(voucher), Signature)); _hash is the EIP-712 hash of the Voucher struct. ECDSAUpgradeable.recover calls ecrecover (BaseERC721Upgradeable.sol, line 1902), with no ERC-1271 branch. It then checks the supply cap (max 10,000, supply 1 at the block), the wallet limit and the price, and mints to the caller. No function of this contract calls _pause, so paused() stays false. getRoleAdmin(SIGNER_ROLE) is DEFAULT_ADMIN_ROLE, held by 0xb75c…2189 (nonce 329), an account without code that also holds SIGNER_ROLE; it can call grantRole and revokeRole directly (onlyRole on msg.sender), so a rotation needs no signature. The contract is not a proxy and has no upgrade path. The voucher key is 0x54b5…0646: 0xb75c…2189 granted it SIGNER_ROLE in tx 0xae2e…22d8 (block 14,392,605, RoleGranted log), and the mint in tx 0x5710…f751 (block 14,392,662, count 1, 0.0025 ETH) carries a voucher (everybody true, minter zero, wallet_limit 10, price 0.0025 ETH) whose EIP-712 digest (domain 'Chosen Ones Upgradeable Test', '1.0.0', chain 1, this address) recovers offline to 0x54b5…0646. That key has no code and nonce 0: it only signs.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: mint uses ECDSAUpgradeable.recover only (line 174).
- Ruled out: a paused or closed mint: paused() is false, the pause and unpause selectors are absent, and the supply (1) is below the cap (10,000).
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA calls ecrecover as a Solidity builtin, which forwards all gas.
- Ruled out: an unused implementation: the address is not a proxy target in the dossier, was initialized and has minted one token.

### Questions

- Are there holders of the signer role or the admin role other than 0x54b5…0646 and 0xb75c…2189? The roles are not enumerable; only a full read of the RoleGranted and RoleRevoked logs shows it, and only blocks 14,392,600 to 14,392,610 were read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
