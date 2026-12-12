---
id: contract-f3419ea4-signed-shortcut-lost
format: 2
title: FDUSY vault holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks by itself; a holder that moves to real code loses only the signed approval and keeps
  approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3419ea4e30ef5ceb22ed48a6cbe26d297bbff69'
  code: bytecode
  code_url: https://etherscan.io/address/0xf3419ea4e30ef5ceb22ed48a6cbe26d297bbff69#code
  proxy_of: '0x504de11831a5afe4122402d71ce208a533a23c2e'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell whitelisted holders to call approve directly, not permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xf3419ea4e30ef5ceb22ed48a6cbe26d297bbff69'
  fn: symbol()(string)
  is: FDUSY
  says: the vault's symbol is FDUSY
  for:
  - what
- id: asset
  call: '0xf3419ea4e30ef5ceb22ed48a6cbe26d297bbff69'
  fn: asset()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the vault's asset is USDC
  for:
  - what
- id: permit-ecdsa
  call: '0xf3419ea4e30ef5ceb22ed48a6cbe26d297bbff69'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 99999999999
  - 27
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e4600000000000000000000000098f32ae2094bbebf7ac9a3594fd3d9ab2a3f00e60000000000000000000000001111111111111111111111111111111111111111'
  says: permit recovers an ECDSA signer and reverts ERC2612InvalidSigner(recovered, owner) when it is not the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  call: '0xf3419ea4e30ef5ceb22ed48a6cbe26d297bbff69'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 99999999999
  - 27
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x4b800e46'
  says: 'an owner with code that answers ERC-1271 with the magic value is still refused: permit never asks ERC-1271'
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0xf3419ea4e30ef5ceb22ed48a6cbe26d297bbff69'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b201b1a4efd768c2190e0766a3ec86a2533a5c5b55c5e24f8a6ab3613f6647ba30d1f6b6f8e0ee1671ecc9cf7959ec1d15b0715723be064f02de8114bad37b084'
  override:
    '0xa1a06e4e1c538e8bff01af1bfecbe55e9b76bb81':
      code: '0x600160005260206000f3'
  is: 0x
  says: a permit correctly signed by the owner's key succeeds when the whitelist accepts the owner
  for:
  - what
- id: permit-gate
  call: '0xf3419ea4e30ef5ceb22ed48a6cbe26d297bbff69'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b201b1a4efd768c2190e0766a3ec86a2533a5c5b55c5e24f8a6ab3613f6647ba30d1f6b6f8e0ee1671ecc9cf7959ec1d15b0715723be064f02de8114bad37b084'
  reverts_with: '0x0f19dca30000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: the same permit reverts NotOnWhitelist(owner) for an owner the real whitelist does not hold
  for:
  - what
- id: approve-direct
  call: '0xf3419ea4e30ef5ceb22ed48a6cbe26d297bbff69'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xa1a06e4e1c538e8bff01af1bfecbe55e9b76bb81':
      code: '0x600160005260206000f3'
  is: true
  says: a whitelisted holder approves directly by calling approve, with no signature
  for:
  - action
  - justification
  - what
- id: approve-gate
  call: '0xf3419ea4e30ef5ceb22ed48a6cbe26d297bbff69'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x0f19dca30000000000000000000000001111111111111111111111111111111111111111'
  says: approve reverts NotOnWhitelist(owner) for a holder the whitelist does not hold
  for:
  - what
- id: supply
  call: '0xf3419ea4e30ef5ceb22ed48a6cbe26d297bbff69'
  fn: totalSupply()(uint256)
  is: 0
  says: no FDUSY shares exist at the block
  for:
  - evidence-2
  - what
- id: assets
  call: '0xf3419ea4e30ef5ceb22ed48a6cbe26d297bbff69'
  fn: totalAssets()(uint256)
  is: 0
  says: the vault reports no assets
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf3419ea4e30ef5ceb22ed48a6cbe26d297bbff69'
  is: 0
  says: the vault holds no USDC
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf3419ea4e30ef5ceb22ed48a6cbe26d297bbff69'
  is: 0
  says: the vault holds no ETH
  for:
  - evidence-2
  - what
- id: price
  call: '0xf3419ea4e30ef5ceb22ed48a6cbe26d297bbff69'
  data: '0x6949faeb'
  is: '0x000000000000000000000000000000000000000000000000000000006af249d3'
  says: lastPriceUpdate() is 1794263507 (2026-11-09), shortly before the block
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
- who: r-f3419ea4, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FDUSY vault proxy (unverified implementation, judged from bytecode and calls): permit recovers
    with one full-gas ecrecover and has no ERC-1271 selector; approve works directly. LOW to INFORMATIONAL: a migration
    notice for whitelisted holders, a candidate on bytecode. The vault is empty and not paused. The refuter agreed;
    no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Calls at the block with code overrides show permit refusing an ERC-1271 owner stub and accepting a correct ECDSA signature, approve succeeding directly, and no ERC-1271 selector; the vault holds nothing. A candidate INFORMATIONAL notice fits bytecode evidence."
  claims: "2c32b5eb71d7edd69fb802a48db1155bfde1e88c7ae95c7788808ecfcbdc6770"
related: []
---

## What happens

This fund vault (FDUSY, on USDC) lets a whitelisted holder approve a spender by an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code loses the permit; approve still works. It holds nothing at the block.

## Evidence

- [permit](https://etherscan.io/address/0xf3419ea4e30ef5ceb22ed48a6cbe26d297bbff69#code) compares the signer it recovers with the owner and reverts on a mismatch; it never asks an owner with code through ERC-1271.
- The [vault](https://etherscan.io/address/0xf3419ea4e30ef5ceb22ed48a6cbe26d297bbff69#readProxyContract) has a total supply of 0 and holds no USDC and no ETH.

## Reviewer notes

### Mechanism

The address is an ERC1967Proxy whose implementation 0x504d…3c2e is unverified; it is an ERC-4626 vault with ERC20Permit, AccessControl, a whitelist contract (whitelist() = 0xa1a0…bb81), an ERC-2771 trusted forwarder and UUPS upgradeToAndCall. permit(owner,…) recovers the signer of the EIP-712 Permit digest and reverts with ERC2612InvalidSigner(recovered, owner) on a mismatch: an eth_call with a valid curve point as r recovers 0x98f3…00e6 and reverts so, also when the owner is given code that answers every ERC-1271 query with the magic value, so no ERC-1271 path exists. A correct signature by the key 0x…01 for owner 0x7e5f…5bdf succeeds when the whitelist is stubbed to answer true, and reverts NotOnWhitelist(owner) with the real whitelist: permit and approve are both whitelist-gated. approve from a stubbed-whitelisted owner returns true, so the direct call stays open. Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts for it, while an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: unused implementation: this address is the proxy, initialized with its own name, symbol, asset and EIP-712 domain; its implementation's own row was removed as never used alone.
- Ruled out: a rated issue: no real transaction or replay is on record for this address, and permit forwards gas normally in the eth_calls above; nothing fails with nobody migrating.
- Ruled out: relayed calls: the ERC-2771 forwarder 0xb4b1…590f verifies relayed requests in its own code, another contract, not this row.
- Ruled out: holdings: total supply and totalAssets are 0, the USDC and ETH balances are 0; lastPriceUpdate (1794263507) shows the operator set the price shortly before the block, so the vault is maintained though empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
