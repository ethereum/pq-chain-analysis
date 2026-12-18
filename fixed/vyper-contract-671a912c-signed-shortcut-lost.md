---
id: vyper-contract-671a912c-signed-shortcut-lost
format: 2
title: LINK yVault holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Permit stops working only for a holder who moves to real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x671a912c10bba0cfa74cfc2d6fba9ba1ed9530b2'
  name: Vyper_contract
  project: yearn-finance
  code: verified
  code_url: https://etherscan.io/address/0x671a912c10bba0cfa74cfc2d6fba9ba1ed9530b2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 103118
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders whose accounts take real code to call approve instead of signing a permit.
evidence_level: source
checks:
- id: permit-ec
  source: '0x671a912c10bba0cfa74cfc2d6fba9ba1ed9530b2'
  file: Vyper_contract.vy
  line: 763
  has: assert ecrecover(digest, v, r, s) == owner
  says: permit accepts only an ECDSA signature that recovers the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x671a912c10bba0cfa74cfc2d6fba9ba1ed9530b2'
  file: Vyper_contract.vy
  line: 764
  has: self.allowance[owner][spender] = amount
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve
  source: '0x671a912c10bba0cfa74cfc2d6fba9ba1ed9530b2'
  file: Vyper_contract.vy
  lines:
  - 682
  - 693
  has: self.allowance[msg.sender][spender] = amount
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shares
  source: '0x671a912c10bba0cfa74cfc2d6fba9ba1ed9530b2'
  file: Vyper_contract.vy
  line: 888
  has: 'shares: uint256 = self._issueSharesForAmount(recipient, amount)'
  says: deposits issue shares to the depositor, so the vault's assets belong to its users
  for:
  - what
  - whose
- id: token
  call: '0x671a912c10bba0cfa74cfc2d6fba9ba1ed9530b2'
  fn: token()(address)
  is: '0x514910771af9ca656af840dff83e8264ecf986ca'
  says: the vault's token is LINK
  for:
  - what
- id: link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x671a912c10bba0cfa74cfc2d6fba9ba1ed9530b2'
  is: '11243602427666563717256'
  says: the vault holds 11,243.60 LINK at the block
  for:
  - what
- id: supply
  call: '0x671a912c10bba0cfa74cfc2d6fba9ba1ed9530b2'
  fn: totalSupply()(uint256)
  is: '10982684307959626804333'
  says: 10,982.68 vault shares are outstanding at the block
  for:
  - notes
- id: shutdown
  call: '0x671a912c10bba0cfa74cfc2d6fba9ba1ed9530b2'
  fn: emergencyShutdown()(bool)
  is: 'false'
  says: the vault is not in emergency shutdown
  for:
  - notes
- id: full-gas
  bytecode: '0x671a912c10bba0cfa74cfc2d6fba9ba1ed9530b2'
  has: 60015afa
  says: the precompile is called with all remaining gas
  for:
  - notes
- id: team
  source: '0x671a912c10bba0cfa74cfc2d6fba9ba1ed9530b2'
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
- who: r-671a912c, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: Yearn V2 ''LINK yVault'' (API 0.4.2, also the clone target of the removed
    yvCOMP). permit asserts ecrecover == owner (line 763), no ERC-1271; approve/increaseAllowance do the same act
    (simulated). Holds 11,243.60 LINK for 10,982.68 shares (users''). INFORMATIONAL PQ-19, liveness. Refuter agreed
    with no objection.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team yearn-finance rests on `team`: Vyper_contract.vy lines 5-5: @author yearn.finance"
  claims: "dda046264e70c010db5c3321e4b2c321da4bcab0fd66d4b686eb0ccd3c60d91f"
related: []
---

## What happens

This Yearn vault holds its users' LINK and lets a share holder approve a spender by calling approve or by signing a permit. A holder whose account takes real code can no longer use permit; approve still works, and so does an EIP-7702 delegation.

## Evidence

- [permit](https://etherscan.io/address/0x671a912c10bba0cfa74cfc2d6fba9ba1ed9530b2#code) requires `ecrecover(digest, v, r, s) == owner`, with no other check for the owner.
- [approve](https://etherscan.io/address/0x671a912c10bba0cfa74cfc2d6fba9ba1ed9530b2#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is the Yearn Token Vault (API version 0.4.2, Vyper 0.2.12) named LINK yVault, symbol yvLINK, with token LINK. permit (lines 727-767) builds the EIP-712 Permit digest with the owner's nonce, unpacks r, s, v and asserts ecrecover(digest, v, r, s) == owner (line 763); it then sets allowance[owner][spender] (line 764) and bumps the nonce. approve (lines 682-693), increaseAllowance and decreaseAllowance set allowance[msg.sender][spender] with no signature, so a holder with real code keeps the same act by a direct call. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. At the block the vault has 10,982.68 shares outstanding, totalAssets 11,243.60 LINK, all held idle in the vault (totalDebt 0), emergencyShutdown false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the source has no isValidSignature, and permit's only owner check is line 763.
- Ruled out: a break with nobody migrating: the vault calls the precompile with all remaining gas (bytecode has PUSH1 1, GAS, STATICCALL), not a fixed 3,000.
- Ruled out: signature checked again later: a permit only sets an allowance in the same call; nobody relies on it afterwards.
- Ruled out: path closed: emergencyShutdown() is false, and permit is not gated by it anyway.
- Ruled out: unused: unlike its unused clone yvCOMP 0xbd65955f752b2ef093b34b05e5ffb439ae8e5049 (removed for this issue), this vault has shares outstanding and holds LINK.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
