---
id: yearnv3vault-2b40cc87-signed-shortcut-lost
format: 2
title: yAI USDC vault permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b40cc87a3d25432c3f60d26254f5137e62a5c97'
  name: YearnV3Vault
  code: verified
  code_url: https://etherscan.io/address/0xdd3fa86409658d207a9be0141ee560c8db557824#code
  proxy_of: '0xdd3fa86409658d207a9be0141ee560c8db557824'
  copies: 8
  family: a88af1fc250c39dd00fac8db304414bd
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-recover
  source: '0xdd3fa86409658d207a9be0141ee560c8db557824'
  file: YearnV3Vault.vy
  lines:
  - 394
  - 396
  has: ) == owner, "invalid signature"
  says: permit asserts that the ecrecover result equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0xdd3fa86409658d207a9be0141ee560c8db557824'
  file: YearnV3Vault.vy
  line: 398
  has: self.allowance[owner][spender] = amount
  says: a valid permit sets the owner's allowance for the spender
  for:
  - justification
  - what
- id: approve-direct
  source: '0xdd3fa86409658d207a9be0141ee560c8db557824'
  file: YearnV3Vault.vy
  line: 1923
  has: return self._approve(msg.sender, spender, amount)
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0xdd3fa86409658d207a9be0141ee560c8db557824'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the vault code has no ERC-1271 entry
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xdd3fa86409658d207a9be0141ee560c8db557824'
  has: 20c13b0b
  absent: true
  says: the vault code has no legacy ERC-1271 selector
  for:
  - notes
- id: clone
  code: '0x2b40cc87a3d25432c3f60d26254f5137e62a5c97'
  is: contract
  bytes: 45
  says: the address is a 45-byte minimal clone
  for:
  - notes
- id: clone-target
  bytecode: '0x2b40cc87a3d25432c3f60d26254f5137e62a5c97'
  has: dd3fa86409658d207a9be0141ee560c8db557824
  says: the clone delegates to the Yearn V3 vault code at 0xdd3f...7824
  for:
  - notes
- id: name
  call: '0x2b40cc87a3d25432c3f60d26254f5137e62a5c97'
  fn: name()(string)
  is: yAI USDC Vault
  says: the vault's name at the block
  for:
  - what
- id: asset
  call: '0x2b40cc87a3d25432c3f60d26254f5137e62a5c97'
  fn: asset()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the vault's asset is USDC
  for:
  - what
  - whose
- id: shares
  call: '0x2b40cc87a3d25432c3f60d26254f5137e62a5c97'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares are outstanding at the block
  for:
  - what
- id: assets
  call: '0x2b40cc87a3d25432c3f60d26254f5137e62a5c97'
  fn: totalAssets()(uint256)
  is: '0'
  says: the vault accounts no assets at the block
  for:
  - notes
- id: shutdown
  call: '0x2b40cc87a3d25432c3f60d26254f5137e62a5c97'
  fn: isShutdown()(bool)
  is: 'false'
  says: the vault is not shut down
  for:
  - what
- id: open-deposit
  call: '0x2b40cc87a3d25432c3f60d26254f5137e62a5c97'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: any address may deposit
  for:
  - what
  - whose
- id: usdc-bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2b40cc87a3d25432c3f60d26254f5137e62a5c97'
  is: '0'
  says: the vault holds no USDC
  for:
  - notes
- id: strat1-bal
  call: '0xf183e16c11526b2dad73a921ffe461c896a0602d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2b40cc87a3d25432c3f60d26254f5137e62a5c97'
  is: '0'
  says: the vault holds no shares of strategy 0xf183
  for:
  - notes
- id: strat2-bal
  call: '0x68f8dc08e8b645f24f0b1d4ed98d6dd56c59cf0e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2b40cc87a3d25432c3f60d26254f5137e62a5c97'
  is: '0'
  says: the vault holds no shares of strategy 0x68f8
  for:
  - notes
- id: strat3-bal
  call: '0xa15129b7b6d92c1e7ec9171b097341966651a968'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2b40cc87a3d25432c3f60d26254f5137e62a5c97'
  is: '1172354'
  says: the vault keeps 1,172,354 base units of strategy 0xa151's shares
  for:
  - notes
- id: strat3-value
  call: '0xa15129b7b6d92c1e7ec9171b097341966651a968'
  fn: convertToAssets(uint256)(uint256)
  args:
  - '1172354'
  is: '0'
  says: strategy 0xa151 converts those shares to zero USDC
  for:
  - notes
- id: self-bal
  call: '0x2b40cc87a3d25432c3f60d26254f5137e62a5c97'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2b40cc87a3d25432c3f60d26254f5137e62a5c97'
  is: '0'
  says: the vault holds none of its own shares
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2b40cc87a3d25432c3f60d26254f5137e62a5c97'
  is: '0'
  says: the vault holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2b40cc87, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: yAI USDC Vault, a 45-byte clone of Yearn V3 vault 3.1.0: permit requires ecrecover to return the
    owner, with no ERC-1271 path; approve still works directly. Confirmed INFORMATIONAL PQ-19, live: not shut down,
    deposits open; no shares exist yet. whose users: only depositors would put USDC in. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == owner (YearnV3Vault.vy:394-396) and approve (:1923) sets the caller's allowance directly; no guard but deadline, isShutdown false: live"
  claims: "8c61c18593bf64f589917f440713f02a53df4fc5f0fd93e54c98b2d0eb5d543a"
related: []
---

## What happens

This Yearn V3 vault, yAI USDC Vault, takes USDC deposits from anyone and has no shares outstanding. It is not shut down. Permit lets a holder approve a spender by ECDSA signature; approve does it directly. A holder whose account takes real code loses permit; approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xdd3fa86409658d207a9be0141ee560c8db557824#code) requires the ecrecover result to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is a 45-byte minimal clone of the Yearn V3 vault code (API 3.1.0) at 0xdd3f...7824, initialized as yAI USDC Vault with asset USDC and its own role manager. _permit (lines 366-401) checks that the owner is not zero, that the deadline has not passed and uses the owner's nonce, then asserts that ecrecover of the EIP-712 digest equals the owner (lines 394-396) and sets the allowance (line 398). No shutdown or pause flag guards permit, and isShutdown is false at the block. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (line 1923) sets msg.sender's allowance with no signature. Vyper's ecrecover forwards all gas. At the block the vault has zero shares, zero total assets and no USDC; its default queue holds three strategies and it keeps 1,172,354 base units of one strategy's shares, which that strategy converts to zero USDC.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither 0x1626ba7e nor 0x20c13b0b is in the vault code.
- Ruled out: an unused implementation: this address is an initialized clone with its own name, asset and role manager.
- Ruled out: an upgrade: the clone's code fixes the implementation it delegates to.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas and the dossier lists no replay.
- Ruled out: held tokens: Etherscan's token lists show USDC, three strategies' shares and the vault's own shares; balances read at the block are zero except 1,172,354 base units of strategy 0xa151...a968, worth zero USDC by its convertToAssets.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
