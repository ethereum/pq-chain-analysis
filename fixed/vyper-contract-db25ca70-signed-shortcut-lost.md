---
id: vyper-contract-db25ca70-signed-shortcut-lost
format: 2
title: YFI yVault holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Permit stops working only for a holder who moves to real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb25ca703181e7484a155dd612b06f57e12be5f0'
  name: Vyper_contract
  project: yearn-finance
  code: verified
  code_url: https://etherscan.io/address/0x9c13e225ae007731caa49fd17a41379ab1a489f4#code
  proxy_of: '0x9c13e225ae007731caa49fd17a41379ab1a489f4'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders whose accounts take real code to call approve instead of signing a permit.
evidence_level: source
checks:
- id: clone
  bytecode: '0xdb25ca703181e7484a155dd612b06f57e12be5f0'
  has: 363d3d373d3d3d363d739c13e225ae007731caa49fd17a41379ab1a489f45af4
  says: this address is a minimal proxy of the vault code at 0x9c13e225...89f4
  for:
  - evidence-1
  - evidence-2
- id: permit-ec
  source: '0x9c13e225ae007731caa49fd17a41379ab1a489f4'
  file: Vyper_contract.vy
  line: 765
  has: assert ecrecover(digest, v, r, s) == owner
  says: permit accepts only an ECDSA signature that recovers the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x9c13e225ae007731caa49fd17a41379ab1a489f4'
  file: Vyper_contract.vy
  line: 766
  has: self.allowance[owner][spender] = amount
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve
  source: '0x9c13e225ae007731caa49fd17a41379ab1a489f4'
  file: Vyper_contract.vy
  lines:
  - 684
  - 695
  has: self.allowance[msg.sender][spender] = amount
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shares
  source: '0x9c13e225ae007731caa49fd17a41379ab1a489f4'
  file: Vyper_contract.vy
  line: 894
  has: 'shares: uint256 = self._issueSharesForAmount(recipient, amount)'
  says: deposits issue shares to the depositor, so the vault's assets belong to its users
  for:
  - what
  - whose
- id: symbol
  call: '0xdb25ca703181e7484a155dd612b06f57e12be5f0'
  fn: symbol()(string)
  is: yvYFI
  says: the vault's symbol is yvYFI
  for:
  - what
- id: token
  call: '0xdb25ca703181e7484a155dd612b06f57e12be5f0'
  fn: token()(address)
  is: '0x0bc529c00c6401aef6d220be8c6ea1667f6ad93e'
  says: the vault's token is YFI
  for:
  - what
- id: yfi-held
  call: '0x0bc529c00c6401aef6d220be8c6ea1667f6ad93e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdb25ca703181e7484a155dd612b06f57e12be5f0'
  is: '145646047584029725393'
  says: the vault holds 145.65 YFI at its own address
  for:
  - what
- id: supply
  call: '0xdb25ca703181e7484a155dd612b06f57e12be5f0'
  fn: totalSupply()(uint256)
  is: '143744579320289884304'
  says: 143.74 vault shares are outstanding at the block
  for:
  - what
- id: supply-before
  call: '0xdb25ca703181e7484a155dd612b06f57e12be5f0'
  fn: totalSupply()(uint256)
  at: 26238999
  is: '143936533079701963124'
  says: the supply was 143.94 shares at block 26,238,999, so shares moved before the block
  for:
  - notes
- id: debt
  call: '0xdb25ca703181e7484a155dd612b06f57e12be5f0'
  fn: totalDebt()(uint256)
  is: '0'
  says: no strategy holds the vault's assets
  for:
  - notes
- id: limit
  call: '0xdb25ca703181e7484a155dd612b06f57e12be5f0'
  fn: depositLimit()(uint256)
  is: '36666000000000000000000'
  says: deposits are open up to 36,666 YFI
  for:
  - notes
- id: shutdown
  call: '0xdb25ca703181e7484a155dd612b06f57e12be5f0'
  fn: emergencyShutdown()(bool)
  is: 'false'
  says: the vault is not in emergency shutdown
  for:
  - notes
- id: full-gas
  bytecode: '0x9c13e225ae007731caa49fd17a41379ab1a489f4'
  has: 60015afa
  says: the precompile is called with all remaining gas
  for:
  - notes
- id: team
  source: '0x9c13e225ae007731caa49fd17a41379ab1a489f4'
  file: Vyper_contract.vy
  line: 5
  has: '@author yearn.finance'
  says: 'the verified source names the team: @author yearn.finance'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-db25ca70, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (yvYFI, the richest in-use copy by value held of the retired Curve EURT-USD
    yVault). permit requires ecrecover == owner (no ERC-1271) beside approve; 145.65 YFI held, 143.74 shares, ~97%
    with users; open. INFORMATIONAL PQ-19, liveness, users. Refuter agreed with no objection.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team yearn-finance rests on `team`: Vyper_contract.vy lines 5-5: @author yearn.finance"
  claims: "dc0d715bd250b807097ee90dbf6a1ef81fa6578b62d0eaa8bdddde9ec587339a"
related: []
---

## What happens

This Yearn vault holds 145.65 YFI deposited for its 143.74 shares and lets a share holder approve a spender by calling approve or by signing a permit. A holder whose account takes real code can no longer use permit; approve still works, and so does an EIP-7702 delegation.

## Evidence

- [permit](https://etherscan.io/address/0x9c13e225ae007731caa49fd17a41379ab1a489f4#code) requires `ecrecover(digest, v, r, s) == owner`, with no other check for the owner.
- [approve](https://etherscan.io/address/0x9c13e225ae007731caa49fd17a41379ab1a489f4#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is a minimal clone of the Yearn Token Vault 0x9c13e225ae007731caa49fd17a41379ab1a489f4 (API version 0.4.3, Vyper 0.2.12), named YFI yVault, symbol yvYFI, token YFI. permit (lines 729-769) builds the EIP-712 Permit digest with the owner's nonce, unpacks r, s, v and asserts ecrecover(digest, v, r, s) == owner (line 765); it then sets allowance[owner][spender] (line 766) and bumps the nonce. approve (lines 684-695), increaseAllowance and decreaseAllowance set allowance[msg.sender][spender] with no signature, so a holder with real code keeps the same act by a direct call. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. At the block the vault has 143.74 shares outstanding and holds 145.65 YFI itself (total debt 0, so all its assets sit idle at the address); deposits are open up to 36,666 YFI and the share supply changed in the month before the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the source has no isValidSignature, and permit's only owner check is line 765.
- Ruled out: a break with nobody migrating: the implementation calls the precompile with all remaining gas (its bytecode has PUSH1 1, GAS, STATICCALL), not a fixed 3,000.
- Ruled out: signature checked again later: a permit only sets an allowance in the same call; nobody relies on it afterwards.
- Ruled out: path closed or address unused: emergencyShutdown() is false, permit is not gated by it, and the share supply moved from 143.94 at block 26,238,999 to 143.74 at the block.
- Ruled out: consistency: the filed LINK yVault card (vyper-contract-671a912c-signed-shortcut-lost) treats the same permit beside approve the same way; this row was added when the retired copy 0xbcbb5b54fa51e7b7dc920340043b203447842a6b was removed, naming this vault as the family's richest copy by value held at the address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
