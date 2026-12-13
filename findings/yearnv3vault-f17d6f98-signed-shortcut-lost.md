---
id: yearnv3vault-f17d6f98-signed-shortcut-lost
format: 2
title: Savings USG vault permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf17d6f98a5c6eaa99d149079984119e0a4ef6900'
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
activity: {}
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
  code: '0xf17d6f98a5c6eaa99d149079984119e0a4ef6900'
  is: contract
  bytes: 45
  says: the address is a 45-byte minimal clone
  for:
  - notes
- id: clone-target
  bytecode: '0xf17d6f98a5c6eaa99d149079984119e0a4ef6900'
  has: d8063123bba3b480569244ae66bfe72b6c84b00d
  says: the clone delegates to the Yearn V3 vault code at 0xd806...b00d
  for:
  - notes
- id: name
  call: '0xf17d6f98a5c6eaa99d149079984119e0a4ef6900'
  fn: name()(string)
  is: Savings USG
  says: the vault's name at the block
  for:
  - what
- id: asset
  call: '0xf17d6f98a5c6eaa99d149079984119e0a4ef6900'
  fn: asset()(address)
  is: '0xb1c2db5d6ca03fce73dbd304d320bf76c55ae1b1'
  says: the vault's asset is the USG token
  for:
  - what
- id: shares
  call: '0xf17d6f98a5c6eaa99d149079984119e0a4ef6900'
  fn: totalSupply()(uint256)
  is: '1080349916604927835297800'
  says: shares are outstanding
  for:
  - what
  - whose
- id: usg-held
  call: '0xb1c2db5d6ca03fce73dbd304d320bf76c55ae1b1'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf17d6f98a5c6eaa99d149079984119e0a4ef6900'
  is: '1142495113013309614704333'
  says: the vault holds USG itself
  for:
  - what
  - whose
- id: open-deposit
  call: '0xf17d6f98a5c6eaa99d149079984119e0a4ef6900'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: any address may deposit
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == owner (YearnV3Vault.vy:385-387) while approve (line 1880) needs no signature; no isValidSignature path; the other card is a different address."
  claims: "c96edb38477c551835b04769d0675e646b5006fe002d97cb2611f441876f8101"
related: []
---

## What happens

This Yearn V3 vault, Savings USG, holds USG for its depositors. A holder approves a spender of its shares by ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xd8063123bba3b480569244ae66bfe72b6c84b00d#code) requires the ecrecover result to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is a 45-byte minimal clone of the Yearn V3 vault code at 0xd806...b00d, named Savings USG (sUSG), asset USG (Tangent USD). _permit (YearnV3Vault.vy lines 357-392) asserts that ecrecover equals the owner (lines 385-387), then sets the allowance (line 389). Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts for that owner; a 7702 delegation still recovers. approve (line 1880) sets msg.sender's allowance with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 130 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the vault code.
- Ruled out: a different product from the parent card's Teller USDC vault: same code, but this address has its own name, asset and state.
- Ruled out: an upgrade: the clone's code fixes the implementation it delegates to.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
