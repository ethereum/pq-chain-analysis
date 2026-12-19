---
id: yearnv3vault-be53a109-signed-shortcut-lost
format: 2
title: USDC-1 yVault permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe53a109b494e5c9f97b9cd39fe969be68bf6204'
  name: YearnV3Vault
  code: verified
  code_url: https://etherscan.io/address/0x1ab62413e0cf2ebeb73da7d40c70e7202ae14467#code
  proxy_of: '0x1ab62413e0cf2ebeb73da7d40c70e7202ae14467'
  copies: 1
  upgradeable: 'no'
value:
  usd: 239
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-recover
  source: '0x1ab62413e0cf2ebeb73da7d40c70e7202ae14467'
  file: YearnV3Vault.vy
  lines:
  - 377
  - 379
  has: ) == owner, "invalid signature"
  says: permit asserts that the ecrecover result equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x1ab62413e0cf2ebeb73da7d40c70e7202ae14467'
  file: YearnV3Vault.vy
  line: 381
  has: self.allowance[owner][spender] = amount
  says: a valid permit sets the owner's allowance for the spender
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x1ab62413e0cf2ebeb73da7d40c70e7202ae14467'
  file: YearnV3Vault.vy
  line: 1838
  has: return self._approve(msg.sender, spender, amount)
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0xbe53a109b494e5c9f97b9cd39fe969be68bf6204'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a plain address approves a spender on the vault by a direct call
  for:
  - action
  - what
- id: clone
  code: '0xbe53a109b494e5c9f97b9cd39fe969be68bf6204'
  is: contract
  bytes: 45
  says: the address is a 45-byte minimal clone
  for:
  - notes
- id: clone-target
  bytecode: '0xbe53a109b494e5c9f97b9cd39fe969be68bf6204'
  has: 1ab62413e0cf2ebeb73da7d40c70e7202ae14467
  says: the clone delegates to the Yearn V3 vault code at 0x1ab62413...4467
  for:
  - evidence-1
- id: full-gas
  bytecode: '0x1ab62413e0cf2ebeb73da7d40c70e7202ae14467'
  has: 6102a060015afa
  says: the recovery calls precompile 1 with all remaining gas
  for:
  - notes
- id: no-1271
  bytecode: '0x1ab62413e0cf2ebeb73da7d40c70e7202ae14467'
  has: 1626ba7e
  absent: true
  says: the vault code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x1ab62413e0cf2ebeb73da7d40c70e7202ae14467'
  has: 20c13b0b
  absent: true
  says: the vault code has no legacy ERC-1271 selector
  for:
  - notes
- id: permit-sel
  selector: '0x1ab62413e0cf2ebeb73da7d40c70e7202ae14467'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the vault code
  for:
  - notes
- id: name
  call: '0xbe53a109b494e5c9f97b9cd39fe969be68bf6204'
  fn: name()(string)
  is: USDC-1 yVault
  says: the vault's name at the block
  for:
  - what
- id: asset
  call: '0xbe53a109b494e5c9f97b9cd39fe969be68bf6204'
  fn: asset()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the vault's asset is USDC
  for:
  - what
  - whose
- id: shares
  call: '0xbe53a109b494e5c9f97b9cd39fe969be68bf6204'
  fn: totalSupply()(uint256)
  is: '16167621311513'
  says: 16,167,621.311513 shares are outstanding
  for:
  - whose
- id: debt
  call: '0xbe53a109b494e5c9f97b9cd39fe969be68bf6204'
  fn: totalDebt()(uint256)
  is: '18204174842555'
  says: 18,204,174.842555 USDC are lent to the vault's strategies
  for:
  - what
  - whose
- id: top-holder
  call: '0xbe53a109b494e5c9f97b9cd39fe969be68bf6204'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd5aadcd054a00eff71bcb922cddc70752fa2bc68'
  is: '4165422102172'
  says: the largest holder has 4,165,422.102172 shares
  for:
  - whose
- id: open-deposit
  call: '0xbe53a109b494e5c9f97b9cd39fe969be68bf6204'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  is: '31795825155083'
  says: any address may deposit
  for:
  - whose
- id: not-shutdown
  call: '0xbe53a109b494e5c9f97b9cd39fe969be68bf6204'
  fn: isShutdown()(bool)
  is: 'false'
  says: the vault is not shut down
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-be53a109, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (Yearn V3 USDC-1 yVault, richest copy found in use of the removed clone
    0xb5bb...6a7f). permit requires ecrecover == owner (no ERC-1271; an empty recovery reverts) beside approve;
    18,204,174.84 USDC lent to strategies, 16.17M shares, 423 holders (users). INFORMATIONAL PQ-19, liveness. Refuter
    agreed with no objection.'
related: []
---

## What happens

This Yearn V3 vault, USDC-1 yVault, has lent 18,204,174.842555 USDC of deposits to its strategies; a holder approves a spender of its shares by ECDSA-signed permit or by approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0x1ab62413e0cf2ebeb73da7d40c70e7202ae14467#code) requires the ecrecover result to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is a 45-byte minimal clone of the Yearn V3 vault code (API 3.0.2) at 0x1ab62413e0cf2ebeb73da7d40c70e7202ae14467, named USDC-1 yVault, asset USDC. permit (YearnV3Vault.vy lines 1866-1886) calls _permit (lines 349-384): it rejects a zero owner and an expired deadline, hashes the EIP-2612 Permit struct with the owner's nonce under the vault's domain, asserts that ecrecover equals the owner (lines 377-379), then sets the allowance and bumps the nonce (lines 381-382). The compiled recovery calls the precompile with all remaining gas (PUSH1 1, GAS, STATICCALL). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (line 1838) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. At the block the vault has 16,167,621.311513 shares outstanding, reports 18,204,174.844917 USDC of total assets (18,204,174.842555 lent to strategies) and is not shut down; deposits are open. Share holders: Transfer logs of the vault from its creation (block 19,419,991) to block 26,438,999, read in 2,000-block ranges, leave 423 addresses holding shares besides the vault itself (which holds its locked profit shares); the largest, 0xd5aadcd054a00eff71bcb922cddc70752fa2bc68 (a contract), holds 4,165,422.102172. The last Transfer found is at block 26,438,306.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: _permit calls only ecrecover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the vault code.
- Ruled out: a fixed gas amount on the recovery: the compiled call to the precompile forwards all remaining gas (GAS before STATICCALL).
- Ruled out: an address not in use: the vault reports 18,204,174.844917 USDC of assets and 423 addresses hold its shares (Transfer logs to the block).
- Ruled out: an upgrade: the clone's 45-byte code fixes the implementation address it delegates to.
- Ruled out: the filed card yearnv3vault-b73b7dc2-signed-shortcut-lost describes the same permit and approve pair on another clone (code 3.0.4); this card is consistent with it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
