---
id: strsy-16f483d7-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost; approve still works for the holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16f483d7a46d8d74eb176cf43687dc9dc5f55460'
  name: sTRSY
  code: verified
  code_url: https://etherscan.io/address/0x16f483d7a46d8d74eb176cf43687dc9dc5f55460#code
  copies: 2
  family: d17d0d4ce73f69dfdce7092494d8a356
  upgradeable: 'no'
  admin: '0x1593eb12e0763531674a66304a01d185d5c4c7ef'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with approve, not permit, once the account holds real code.
evidence_level: source
checks:
- id: rec
  source: '0x16f483d7a46d8d74eb176cf43687dc9dc5f55460'
  file: src/yield/revenueDistributionToken/ERC20.sol
  line: 132
  has: address recoveredAddress = ecrecover(digest, v_, r_, s_);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: req
  source: '0x16f483d7a46d8d74eb176cf43687dc9dc5f55460'
  file: src/yield/revenueDistributionToken/ERC20.sol
  line: 134
  has: require(recoveredAddress == owner_ && owner_ != address(0), "ERC20:P:INVALID_SIGNATURE");
  says: the recovered address must equal the owner
  for:
  - evidence-1
  - what
- id: approvesrc
  source: '0x16f483d7a46d8d74eb176cf43687dc9dc5f55460'
  file: src/yield/revenueDistributionToken/ERC20.sol
  lines:
  - 77
  - 80
  has: function approve(address spender_, uint256 amount_)
  says: approve is a direct call by the holder
  for:
  - action
- id: supply
  call: '0x16f483d7a46d8d74eb176cf43687dc9dc5f55460'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0
  for:
  - what
- id: valid
  call: '0x16f483d7a46d8d74eb176cf43687dc9dc5f55460'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c9295edace1f20bac3ac19f1770fb313342da152ab10729fdc019c4d984be3d6e3e6715d4380f09fa652fd2a81923efccb0c0d3214cbbd93b19eddf0b6a421935'
  is: 0x
  says: a permit signed by the owner's key succeeds
  for:
  - notes
- id: bad
  call: '0x16f483d7a46d8d74eb176cf43687dc9dc5f55460'
  data: '0xd505accf00000000000000000000000022222222222222222222222222222222222222220000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c9295edace1f20bac3ac19f1770fb313342da152ab10729fdc019c4d984be3d6e3e6715d4380f09fa652fd2a81923efccb0c0d3214cbbd93b19eddf0b6a421935'
  reverts_with: ERC20:P:INVALID_SIGNATURE
  says: a permit whose signature is not the owner's reverts
  for:
  - what
- id: badstub
  call: '0x16f483d7a46d8d74eb176cf43687dc9dc5f55460'
  data: '0xd505accf00000000000000000000000022222222222222222222222222222222222222220000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c9295edace1f20bac3ac19f1770fb313342da152ab10729fdc019c4d984be3d6e3e6715d4380f09fa652fd2a81923efccb0c0d3214cbbd93b19eddf0b6a421935'
  reverts_with: ERC20:P:INVALID_SIGNATURE
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: same call with code that answers the ERC-1271 magic value at the owner still reverts
  for:
  - what
- id: direct
  call: '0x16f483d7a46d8d74eb176cf43687dc9dc5f55460'
  data: '0x095ea7b300000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the holder's own approve succeeds
  for:
  - action
  - justification
  - what
- id: distr
  call: '0x16f483d7a46d8d74eb176cf43687dc9dc5f55460'
  fn: distributor()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: the distributor address reads zero
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x16f483d7, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: say the token is dormant: distributor is unset so every mint/deposit reverts until the
    live owner sets it; the card states supply 0 without this guard (the card was edited after this answer)'
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit accepts only an ecrecover result equal to the owner, approve works;
    supply 0 and the distributor address reads zero; the refuter''s objection (the card did not say why no holder
    exists) was fixed by the author.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (ERC20.sol:132,134); badstub shows an ERC-1271 stub at the owner still reverts; approve works (direct); supply 0 and permit runs (valid)."
  claims: "4e2d46f1a335ab761425adbafb734fa1f71d1461aa4c6844eec4167cf6834ba8"
related: []
---

## What happens

The token's permit accepts a signature only if ecrecover returns the owner; it never asks the owner's account. A holder whose account takes real code can no longer sign a permit, but can still call approve. Total supply is 0 and no one holds a balance; the distributor address reads zero.

## Evidence

- [permit](https://etherscan.io/address/0x16f483d7a46d8d74eb176cf43687dc9dc5f55460#code) recovers the signer with ecrecover and requires it to equal the owner.

## Reviewer notes

### Mechanism

rec and req show permit compares the ecrecover result with the owner argument. valid shows a signature by the owner passes; bad and badstub show a wrong signature reverts the same with or without code at the owner that returns the ERC-1271 magic value. direct shows approve works from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 branch: badstub reverts although the owner's code answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
