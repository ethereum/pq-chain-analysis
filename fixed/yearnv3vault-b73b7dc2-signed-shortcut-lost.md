---
id: yearnv3vault-b73b7dc2-signed-shortcut-lost
format: 2
title: Teller USDC vault permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb73b7dc2d967473ad669e35186efee3335e30eb9'
  name: YearnV3Vault
  code: verified
  code_url: https://etherscan.io/address/0xd8063123bba3b480569244ae66bfe72b6c84b00d#code
  proxy_of: '0xd8063123bba3b480569244ae66bfe72b6c84b00d'
  copies: 130
  family: d80a917371b4daca2cf5920033f1a77a
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 291
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-recover
  source: '0xd8063123bba3b480569244ae66bfe72b6c84b00d'
  file: YearnV3Vault.vy
  lines:
  - 385
  - 387
  has: ) == owner, "invalid signature"
  says: permit asserts that the ecrecover result equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0xd8063123bba3b480569244ae66bfe72b6c84b00d'
  file: YearnV3Vault.vy
  line: 389
  has: self.allowance[owner][spender] = amount
  says: a valid permit sets the owner's allowance for the spender
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0xd8063123bba3b480569244ae66bfe72b6c84b00d'
  file: YearnV3Vault.vy
  line: 1880
  has: return self._approve(msg.sender, spender, amount)
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: clone
  code: '0xb73b7dc2d967473ad669e35186efee3335e30eb9'
  is: contract
  bytes: 45
  says: the address is a 45-byte minimal clone
  for:
  - notes
- id: clone-target
  bytecode: '0xb73b7dc2d967473ad669e35186efee3335e30eb9'
  has: d8063123bba3b480569244ae66bfe72b6c84b00d
  says: the clone delegates to the Yearn V3 vault code at 0xd806...b00d
  for:
  - notes
- id: no-1271
  bytecode: '0xd8063123bba3b480569244ae66bfe72b6c84b00d'
  has: 1626ba7e
  absent: true
  says: the vault code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xd8063123bba3b480569244ae66bfe72b6c84b00d'
  has: 20c13b0b
  absent: true
  says: the vault code has no legacy ERC-1271 selector
  for:
  - notes
- id: permit-sel
  selector: '0xd8063123bba3b480569244ae66bfe72b6c84b00d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the vault code
  for:
  - notes
- id: name
  call: '0xb73b7dc2d967473ad669e35186efee3335e30eb9'
  fn: name()(string)
  is: Teller USDC
  says: the vault's name at the block
  for:
  - what
- id: asset
  call: '0xb73b7dc2d967473ad669e35186efee3335e30eb9'
  fn: asset()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the vault's asset is USDC
  for:
  - what
  - whose
- id: shares
  call: '0xb73b7dc2d967473ad669e35186efee3335e30eb9'
  fn: totalSupply()(uint256)
  is: '55189454586'
  says: 55,189 shares are outstanding
  for:
  - whose
- id: debt
  call: '0xb73b7dc2d967473ad669e35186efee3335e30eb9'
  fn: totalDebt()(uint256)
  is: '57948315778'
  says: 57,948 USDC are lent to the vault's strategies
  for:
  - what
  - whose
- id: idle
  call: '0xb73b7dc2d967473ad669e35186efee3335e30eb9'
  fn: totalIdle()(uint256)
  is: '0'
  says: no USDC sits idle in the vault
  for:
  - what
  - whose
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb73b7dc2d967473ad669e35186efee3335e30eb9'
  is: '840'
  says: the vault holds 0.00084 USDC itself
  for:
  - notes
- id: open-deposit
  call: '0xb73b7dc2d967473ad669e35186efee3335e30eb9'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  is: '999999942051684222'
  says: any address may deposit
  for:
  - whose
- id: not-shutdown
  call: '0xb73b7dc2d967473ad669e35186efee3335e30eb9'
  fn: isShutdown()(bool)
  is: 'false'
  says: the vault is not shut down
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
- who: r-b73b7dc2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Minimal clone of the Yearn V3 vault code 0xd806...b00d (v3.0.4), on chain ''Teller USDC'' (USDC
    asset, 57,948 USDC lent to strategies, ~0 held itself), not Curve scrvUSD as the explorer label of the family
    said; label left off. permit asserts ecrecover == owner with no ERC-1271 route (refuter: a contract owner''s
    permit reverts); approve stays open as a direct call. Re-rated LOW -> INFORMATIONAL PQ-19 migration notice.
    The real scrvUSD 0x0655...4367 is another copy; it has no row and is left to review.rows copies once this card
    is filed. Refuter agreed with no objection; reader read the sheet.'
related: []
---

## What happens

This Yearn V3 vault, Teller USDC, has lent its 57,948 USDC of deposits to its strategies; a holder approves a spender of its shares by ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xd8063123bba3b480569244ae66bfe72b6c84b00d#code) requires the ecrecover result to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is a minimal clone of the Yearn V3 vault code (3.0.4) at 0xd806...b00d, named Teller USDC (tUSDC), asset USDC. permit (YearnV3Vault.vy lines 1908-1928) calls _permit (lines 357-392): it rejects a zero owner and an expired deadline, hashes the EIP-2612 Permit struct with the owner's nonce under the vault's domain, asserts that ecrecover equals the owner (lines 385-387), then sets the allowance and bumps the nonce (lines 389-390). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; a 7702 delegation still recovers. approve (line 1880) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. At the block the vault has 55,189 shares outstanding against 57,948 USDC of assets, all lent to its strategies (total idle 0); it holds only 0.00084 USDC itself, so the tool's value is 0. Deposits are open: maxDeposit for an arbitrary address is about 1e12 USDC and no deposit limit module is set. It is not shut down.

### Checks

- Header facts: this address alone, at block 26,438,999; 130 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: _permit calls only ecrecover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the vault code.
- Ruled out: that this address is Curve's scrvUSD: an earlier label said so, but name() is Teller USDC and asset() is USDC; scrvUSD (0x0655977feb2f289a4ab78af67bab0d17aab84367) is another clone of the same code, with its own state, not described here.
- Ruled out: an address not in use: it had 291 transactions in the 90 days to the block and 55,189 shares outstanding.
- Ruled out: a fixed gas amount on the recovery: the scan of the vault code found no constant gas on the call to the precompile.
- Ruled out: an upgrade: the clone's 45-byte code fixes the implementation address it delegates to.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
