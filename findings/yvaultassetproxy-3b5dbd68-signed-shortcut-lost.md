---
id: yvaultassetproxy-3b5dbd68-signed-shortcut-lost
format: 2
title: Element yvCurve-alUSD permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move their accounts to real code lose permit; they can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b5dbd685c7ad66f8d3a82e2134320ed74da4af2'
  name: YVaultAssetProxy
  project: element-finance
  code: verified
  code_url: https://etherscan.io/address/0x3b5dbd685c7ad66f8d3a82e2134320ed74da4af2#code
  copies: 5
  family: af67c58fc583056ecc16e75fa5efa0bd
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Use a direct approve call instead of a permit signature for any holder whose account takes real code.
evidence_level: source
checks:
- id: permit
  source: '0x3b5dbd685c7ad66f8d3a82e2134320ed74da4af2'
  file: contracts/libraries/ERC20Permit.sol
  line: 216
  has: 'require(owner == ecrecover(digest, v, r, s), "ERC20: invalid-permit");'
  says: permit accepts only an ECDSA signature that recovers the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x3b5dbd685c7ad66f8d3a82e2134320ed74da4af2'
  file: contracts/libraries/ERC20Permit.sol
  lines:
  - 162
  - 173
  has: allowance[msg.sender][account] = amount;
  says: approve sets the caller's own allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x3b5dbd685c7ad66f8d3a82e2134320ed74da4af2'
  file: contracts/WrappedPosition.sol
  line: 90
  has: _mint(_destination, shares);
  says: deposits mint tokens to the depositor's destination
  for:
  - whose
- id: burn
  source: '0x3b5dbd685c7ad66f8d3a82e2134320ed74da4af2'
  file: contracts/WrappedPosition.sol
  line: 173
  has: _burn(msg.sender, _shares);
  says: withdrawals burn the holder's tokens to pay out vault shares
  for:
  - whose
- id: shares
  call: '0xa74d4b67b3368e83797a35382afb776baae4f5c8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3b5dbd685c7ad66f8d3a82e2134320ed74da4af2'
  is: '3807405950370416356481'
  says: the address holds Yearn vault shares that back its holders' tokens
  for:
  - what
  - whose
- id: vault
  call: '0x3b5dbd685c7ad66f8d3a82e2134320ed74da4af2'
  fn: vault()(address)
  is: '0xA74d4B67b3368E83797a35382AFB776bAAE4F5C8'
  says: the vault this token wraps
  for:
  - what
  - whose
- id: team
  source: '0x3b5dbd685c7ad66f8d3a82e2134320ed74da4af2'
  file: contracts/YVaultAssetProxy.sol
  line: 10
  has: /// @author Element Finance
  says: the verified source names Element Finance as its author
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3b5dbd68, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Element yvCurve-alUSD (YVaultAssetProxy, verified): permit checks ecrecover only (ERC20Permit.sol
    216), no ERC-1271; direct approve stays open; holds about 3,807 Yearn vault shares for holders (users). PQ-19,
    INFORMATIONAL (re-rated from LOW), confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs owner == ecrecover (ERC20Permit.sol:216), with no ERC-1271 path; approve (162-173) stays open by direct call; name() at the block is 'element yvCurve-alUSD'"
  claims: "90fadbb2d7f07711bbb1dc2d212a6b472471d33cc500012d12cf1ca8ed8c76cc"
related: []
---

## What happens

This Element token wraps a Yearn vault position. Its permit sets an allowance only when an ECDSA signature recovers the holder's address. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x3b5dbd685c7ad66f8d3a82e2134320ed74da4af2#code) requires the owner to equal the address ecrecover returns, with no other way to sign.
- [approve](https://etherscan.io/address/0x3b5dbd685c7ad66f8d3a82e2134320ed74da4af2#code) sets the caller's allowance by a direct call, with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 187-234) builds the EIP-712 digest with the owner's nonce, requires owner != 0 and owner == ecrecover(digest, v, r, s) (line 216), then sets allowance[owner][spender]. There is no ERC-1271 branch and no code-size check. approve (lines 162-173) sets allowance[msg.sender][account] for the caller directly. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner; approve still works. deposit (WrappedPosition.sol line 90) mints tokens to the depositor's destination and _positionWithdraw (line 173) burns the caller's tokens to pay out vault shares, so the vault shares this address holds back its holders' tokens. The contract is not a proxy; no setter changes the permit logic.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 187-234).
- Ruled out: a rated issue: no gas amount is fixed for the recovery (Solidity ecrecover forwards all gas) and no signature already acted on is checked again later; the dossier lists no replays.
- Ruled out: copies: the dossier names four more addresses with this code but lists none; each would be its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
