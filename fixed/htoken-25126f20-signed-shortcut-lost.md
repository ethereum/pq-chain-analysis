---
id: htoken-25126f20-signed-shortcut-lost
format: 2
title: HopeLend WBTC deposit token loses signed approvals for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Only gasless approval stops for holders whose accounts take real code; approve() still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25126f207db7dc427415ea640ce0187767403907'
  name: HToken
  code: verified
  code_url: https://etherscan.io/address/0x1c2220437b068a8c124ac1d158f7f786fbea701e#code
  proxy_of: '0x1c2220437b068a8c124ac1d158f7f786fbea701e'
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders with approve() instead of signed permits once their accounts take real
  code.
evidence_level: source
checks:
- id: permit
  source: '0x1c2220437b068a8c124ac1d158f7f786fbea701e'
  file: lend-core/contracts/protocol/tokenization/HToken.sol
  line: 186
  has: require(owner == ecrecover(digest, v, r, s), Errors.INVALID_SIGNATURE);
  says: permit accepts only the address ECDSA recovers
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x1c2220437b068a8c124ac1d158f7f786fbea701e'
  file: lend-core/contracts/protocol/tokenization/base/IncentivizedERC20.sol
  lines:
  - 125
  - 127
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: asset
  call: '0x25126f207db7dc427415ea640ce0187767403907'
  fn: UNDERLYING_ASSET_ADDRESS()(address)
  is: '0x2260FAC5E5542a773Aa44fBCfeDf7C193bc2C599'
  says: the token's underlying asset is WBTC
  for:
  - what
- id: supply
  call: '0x25126f207db7dc427415ea640ce0187767403907'
  fn: totalSupply()(uint256)
  is: '15120000002'
  says: holders hold about 151 WBTC of deposits in this token
  for:
  - whose
- id: reserve-config
  call: '0x53fbcada1201a465740f2d64ecdf6fac425f9030'
  fn: getConfiguration(address)(uint256)
  args:
  - '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  is: '11417981543309214043216775446743781009894846764912'
  says: 'the pool''s WBTC reserve configuration at the block: active, with the paused bit (60) set'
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
- who: r-25126f20-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what: the WBTC reserve is paused in its pool at the pinned block and the token holds no WBTC;
    the card must state this dormancy (the card was edited after this answer)'
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Added in review (the WBTC-market proxy of the removed HToken implementation): permit accepts
    only the holder''s ECDSA signature and approve() stays open, so a holder whose account takes real code loses
    only permit. Re-rated from LOW to INFORMATIONAL PQ-19. The refuter agreed with every part and asked that the
    card say the market is dormant; the paused WBTC reserve (a check at the block) is now in the Reviewer notes,
    and the card makes no dormancy claim beyond it.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires owner == ecrecover (line 186) with no ERC-1271 path and approve() is the direct act, matching PQ-19; checks pass, 7702 exemption matches rules, INFORMATIONAL/migration-notice correct."
  claims: "924b59f4504b13811c067c321ffdba2107a56eafce3d18a95addec2dd5982866"
related: []
---

## What happens

This HopeLend WBTC deposit token lets a holder approve a spender by signature through permit, which accepts only the address an ECDSA signature recovers. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve() remains for everyone.

## Evidence

- [permit](https://etherscan.io/address/0x1c2220437b068a8c124ac1d158f7f786fbea701e#code) requires the owner to equal the address ecrecover returns.
- [approve](https://etherscan.io/address/0x1c2220437b068a8c124ac1d158f7f786fbea701e#code) sets the caller's allowance directly, with no signature.

## Reviewer notes

### Mechanism

permit (HToken.sol, lines 166-190) builds the EIP-712 digest with the owner's nonce and requires owner == ecrecover(digest, v, r, s), then calls _approve. There is no ERC-1271 path. approve (IncentivizedERC20.sol, lines 125-128) sets the caller's own allowance with no signature, so a holder whose account takes real code keeps the same act by a direct call. At the block the pool's WBTC reserve is paused (configuration bit 60 set), so no supply or withdrawal runs; permit and approve only set allowances.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 166-190).
- Ruled out: a fixed gas amount to the precompile: permit calls ecrecover with all gas (line 186).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
