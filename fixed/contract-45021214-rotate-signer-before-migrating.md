---
id: contract-45021214-rotate-signer-before-migrating
format: 2
title: NFT sale signers must rotate their keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Signed mints fail only if a signer key moves to real code; an admin can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x450212141fb3f66cc61cafd372c847cbe1420edb'
  code: bytecode
  code_url: https://etherscan.io/address/0x450212141fb3f66cc61cafd372c847cbe1420edb#code
  proxy_of: '0xf93708689495cc445123a3ff9123c78606539e4f'
  copies: 2
  family: 6148bad01a1d6537593d84b0b6abde05
  upgradeable: 'no'
value:
  usd: 34
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the signer role to a new key and revoke the old one before moving a signer's account to real code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0xf93708689495cc445123a3ff9123c78606539e4f'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: role
  bytecode: '0xf93708689495cc445123a3ff9123c78606539e4f'
  has: 611e4b7f9c0216d63c69b849e4429e7dcadc07b867718eefd5e162f0472528af97c68c9282611036565b611e8b5760405162461bcd60e51b8152602060048201526011602482015270696e76616c6964207369676e6174757265
  says: the recovered address is looked up under role MINT_SIGNER; a miss reverts with 'invalid signature'
  for:
  - evidence-1
  - justification
  - what
- id: hasrole-fn
  bytecode: '0xf93708689495cc445123a3ff9123c78606539e4f'
  has: 5b60009182526065602090815260408084206001600160a01b0393909316845291905290205460ff16
  says: the lookup at 0x1036 reads AccessControl's role membership mapping at slot 0x65
  for:
  - evidence-1
  - what
- id: no1271a
  selector: '0xf93708689495cc445123a3ff9123c78606539e4f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271b
  selector: '0xf93708689495cc445123a3ff9123c78606539e4f'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a signer through legacy ERC-1271
  for:
  - evidence-1
  - what
- id: ended
  bytecode: '0xf93708689495cc445123a3ff9123c78606539e4f'
  has: 5b83604001514210611fc95760405162461bcd60e51b815260206004820152600e60248201526d1cd85b19481a185cc8195b991959
  says: a mint needs the block time below the sale's end time, else 'sale has ended'
  for:
  - evidence-3
  - what
- id: sale
  call: '0x450212141fb3f66cc61cafd372c847cbe1420edb'
  data: '0xa05d03fd'
  is: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000064750b510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000075a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000005f5e100'
  says: 'currentSale(): active, end time 1,685,392,209 (2023-05-29), 1,882 minted, signature-only'
  for:
  - evidence-3
  - what
- id: nft
  call: '0x450212141fb3f66cc61cafd372c847cbe1420edb'
  fn: storyNFT()(address)
  is: '0x14984da678d4efcc4d6204be9d296608243c8a2d'
  says: the NFT contract the sale mints on
  for:
  - what
- id: signer
  call: '0x450212141fb3f66cc61cafd372c847cbe1420edb'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9c0216d63c69b849e4429e7dcadc07b867718eefd5e162f0472528af97c68c92'
  - '0x82d10db060cdb602f3d06091f5b512451f0c4f0a'
  is: true
  says: 0x82d1…0f4a holds MINT_SIGNER
  for:
  - evidence-2
- id: signer2
  call: '0x450212141fb3f66cc61cafd372c847cbe1420edb'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9c0216d63c69b849e4429e7dcadc07b867718eefd5e162f0472528af97c68c92'
  - '0xb147382ea31bec025f1ae7bcc4bb78626a8f2143'
  is: true
  says: 0xb147…2143 holds MINT_SIGNER too
  for:
  - notes
- id: admin1
  call: '0x450212141fb3f66cc61cafd372c847cbe1420edb'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x82d10db060cdb602f3d06091f5b512451f0c4f0a'
  is: true
  says: 0x82d1…0f4a holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
- id: admin2
  call: '0x450212141fb3f66cc61cafd372c847cbe1420edb'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xb147382ea31bec025f1ae7bcc4bb78626a8f2143'
  is: true
  says: 0xb147…2143 holds DEFAULT_ADMIN_ROLE
  for:
  - action
- id: roleadmin
  call: '0x450212141fb3f66cc61cafd372c847cbe1420edb'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9c0216d63c69b849e4429e7dcadc07b867718eefd5e162f0472528af97c68c92'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers MINT_SIGNER
  for:
  - evidence-3
- id: eoa1
  code: '0x82d10db060cdb602f3d06091f5b512451f0c4f0a'
  is: empty
  says: the signer is a key account without code
  for:
  - evidence-2
- id: n1
  nonce: '0x82d10db060cdb602f3d06091f5b512451f0c4f0a'
  is: 62
  says: the signer key has sent 62 transactions
  for:
  - evidence-2
- id: eoa2
  code: '0xb147382ea31bec025f1ae7bcc4bb78626a8f2143'
  is: empty
  says: the other admin is a key account without code
  for:
  - notes
- id: reopen
  call: '0x450212141fb3f66cc61cafd372c847cbe1420edb'
  fn: updateSaleEndtime(uint256)()
  args:
  - 4000000000
  from: '0xb147382ea31bec025f1ae7bcc4bb78626a8f2143'
  is: []
  says: an admin can set a new end time for the current sale
  for:
  - evidence-3
  - what
- id: grant
  call: '0x450212141fb3f66cc61cafd372c847cbe1420edb'
  fn: grantRole(bytes32,address)()
  args:
  - '0x9c0216d63c69b849e4429e7dcadc07b867718eefd5e162f0472528af97c68c92'
  - '0x0000000000000000000000000000000000000003'
  from: '0xb147382ea31bec025f1ae7bcc4bb78626a8f2143'
  is: []
  says: an admin can grant the signer role to a new key
  for:
  - action
  - evidence-3
  - justification
- id: revoke
  call: '0x450212141fb3f66cc61cafd372c847cbe1420edb'
  fn: revokeRole(bytes32,address)()
  args:
  - '0x9c0216d63c69b849e4429e7dcadc07b867718eefd5e162f0472528af97c68c92'
  - '0x82d10db060cdb602f3d06091f5b512451f0c4f0a'
  from: '0xb147382ea31bec025f1ae7bcc4bb78626a8f2143'
  is: []
  says: an admin can revoke the signer role from the current key
  for:
  - action
  - evidence-3
  - justification
- id: withdraw
  call: '0x450212141fb3f66cc61cafd372c847cbe1420edb'
  fn: withdrawFunds(address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: is missing role 0x0000000000000000000000000000000000000000000000000000000000000000
  says: only DEFAULT_ADMIN_ROLE holders withdraw the ETH the sale holds
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x450212141fb3f66cc61cafd372c847cbe1420edb'
  is: 18857209284699345
  says: the sale holds about 0.0189 ETH
  for:
  - whose
- id: mint23
  tx: '0xf70acdcc21183837233be75c8cddd7c1cb3b627e1854e2c648b215258c962f0a'
  to: '0x450212141fb3f66cc61cafd372c847cbe1420edb'
  ok: true
  says: a signed mint (selector 0x07673572) succeeded in May 2023
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-45021214, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFT sale clone: MINT_SIGNER ECDSA, admins can rotate; PQ-17 INFORMATIONAL, dormant, candidate
    on bytecode. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: This clone's signed mint requires the ECDSA signer to hold MINT_SIGNER, with no ERC-1271; live admins can grant and revoke the role and extend the sale. PQ-17 INFORMATIONAL, dormant, a candidate on bytecode."
  claims: "14d864f4b8b8f413e7ca8ae5a8f007a271b260a6941503f37ee4e2e4e276dcf2"
related: []
---

## What happens

This sale mints NFTs to buyers who bring a request signed by a key holding its signer role, checked with ECDSA. A signer that moves its account to real code stops counting; an EIP-7702 delegation keeps working. The current sale ended on 2023-05-29; an admin can reopen it.

## Evidence

- The [sale code](https://etherscan.io/address/0xf93708689495cc445123a3ff9123c78606539e4f#code) recovers the signer with ECDSA, requires the signer role and has no ERC-1271 path.
- [0x82d1…0f4a](https://etherscan.io/address/0x82d10db060cdb602f3d06091f5b512451f0c4f0a), a key account with a nonce of 62, holds the signer and admin roles.
- The current sale ended on 2023-05-29; [admin 0xb147…2143](https://etherscan.io/address/0xb147382ea31bec025f1ae7bcc4bb78626a8f2143) can extend it and replace signers.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of unverified code at 0xf937…3e4f (13,227 bytes). The signed mint (selector 0x07673572, called in 2023 as in tx 0xf70a…0f2a) checks the request's validity window, marks its hash consumed (slot 0xc9, 'message already consumed'), hashes it with the eth_sign prefix and recovers the signer with OpenZeppelin 4.x ECDSA (its revert strings), which calls the precompile with all gas. The recovered address goes to the AccessControl role lookup (slot 0x65) with role MINT_SIGNER; a miss reverts 'invalid signature'. Then msg.sender must equal request.to, and the current sale (the last entry of the sales array, slot 0xcb, length 1) must be active, started and not ended, the payment must match, and per-wallet and supply caps apply before the NFT contract mints. The sale's end time is 1,685,392,209 (2023-05-29); the block's time is in November 2026, so the path is dormant. DEFAULT_ADMIN_ROLE is the admin of MINT_SIGNER and guards updateSaleEndtime, grantRole, revokeRole and withdrawFunds; both role holders checked are key accounts without code, and their calls to updateSaleEndtime, grantRole and revokeRole succeed at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path: neither isValidSignature selector is in the code, and the only code-size tests are the initializer's own and the one before the external mint call.
- Ruled out: A direct path for the same act (step 3 of choosing a pattern): the sale is set to signature-only mints, so mintTo refuses buyers; adminMintTo needs the admin role and is not the buyer's paid mint, so the signer key loses its role rather than a shortcut.
- Ruled out: A fixed gas amount: the recovery forwards all gas (GAS before STATICCALL), so nothing fails with nobody migrating.
- Ruled out: Closed for good: an admin can call updateSaleEndtime at the block, so the path is dormant, not closed.
- Ruled out: Copies: the row counts 2 addresses running this code; this card covers only this address's state.

### Questions

- Which other accounts hold the MINT_SIGNER and DEFAULT_ADMIN roles at block 26,438,999 (RoleGranted and RoleRevoked logs of this address)? Two holders were checked by call; others may exist.
- The code is unverified: does verified source or a second check confirm the reading of the signed mint from bytecode?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
