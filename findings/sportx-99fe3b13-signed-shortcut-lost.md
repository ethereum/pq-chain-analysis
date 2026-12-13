---
id: sportx-99fe3b13-signed-shortcut-lost
format: 2
title: SportX token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99fe3b1391503a1bc1788051347a1324bff41452'
  name: SportX
  code: verified
  code_url: https://etherscan.io/address/0x99fe3b1391503a1bc1788051347a1324bff41452#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 28
impact: liveness
action: Tell holders to use approve instead of permit before they move their accounts to real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x99fe3b1391503a1bc1788051347a1324bff41452'
  file: /home/julian/betx/betx-contracts/mainchain_contracts/SportX.sol
  line: 67
  has: require(holder == ecrecover(digest, v, r, s), "SportX/invalid-permit");
  says: permit accepts only a signature whose ECDSA-recovered address is the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x99fe3b1391503a1bc1788051347a1324bff41452'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 139
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-own
  source: '0x99fe3b1391503a1bc1788051347a1324bff41452'
  file: /home/julian/betx/betx-contracts/mainchain_contracts/SportX.sol
  line: 70
  has: _approve(holder, spender, amount);
  says: permit grants an allowance over the holder's own tokens
  for:
  - action
  - evidence-1
  - what
  - whose
- id: permit-sel
  selector: '0x99fe3b1391503a1bc1788051347a1324bff41452'
  fn: permit(address,address,uint256,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - justification
  - what
- id: no1271
  bytecode: '0x99fe3b1391503a1bc1788051347a1324bff41452'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: no1271-oz
  bytecode: '0x99fe3b1391503a1bc1788051347a1324bff41452'
  has: 0b135d3f
  absent: true
  says: the code has no shifted ERC-1271 selector either
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-99fe3b13, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SportX (verified): permit''s only test is that ecrecover returns the holder (line 67); no ERC-1271
    selector in either form, no code-size branch, no fixed gas; OpenZeppelin approve stays direct. No owner, so
    telling holders is the team''s only lever. Migration notice under PQ-19, INFORMATIONAL (re-rated from the study''s
    LOW). The refuter agreed on every part.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SportX.sol:66-70 permit requires holder == ecrecover then _approve(holder); ERC20.sol:136-139 approve uses _msgSender directly; no 1271 selectors; no owner or proxy."
  claims: "b829ef7e88ef4586b93cabc879618366df306d4bbc3517d1fbf7917910024b67"
related: []
---

## What happens

The SportX (SX) token lets a holder approve a spender with an ECDSA-signed permit, or by calling approve directly. A holder whose account moves to real code can no longer use permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x99fe3b1391503a1bc1788051347a1324bff41452#code) requires the address recovered with ecrecover to equal the holder; approve sets the caller's allowance.

## Reviewer notes

### Mechanism

permit (SportX.sol, lines 38-71) builds an EIP-712 digest of holder, spender, nonce, expiry and amount, requires holder == ecrecover(digest, v, r, s) (line 67), checks expiry and the holder's nonce, then calls _approve(holder, spender, amount). There is no ERC-1271 branch, so under EIP-8151 a holder whose account has real code gets no recovered address and permit reverts. approve (ERC20.sol, lines 136-139) calls _approve(_msgSender(), spender, amount), so the same allowance stays open by a direct call from the holder. The contract has no owner, admin or upgrade path and is not a proxy; the full supply of 1,000,000,000 SX was minted in the constructor.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the runtime code has neither 0x1626ba7e nor the shifted 0x0b135d3f, and permit's lines 38-71 call ecrecover only.
- Ruled out: a proxy or upgrade: the EIP-1967 implementation slot is empty and the code has no upgradeTo selector.
- Ruled out: a rated issue: nothing here breaks under EIP-8151 with nobody migrating; ecrecover is called with all gas and no replay is listed for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
