---
id: worldlibertyfinancialv4-da5e1988-sender-gas-limits
format: 2
title: WLFI vesting election fails under EIP-8151 at its sender's gas limit
status: candidate
severity: LOW
justification: 'A sender''s gas limit fixes it: the same call succeeds with more gas.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda5e1988097297dcdc1f90d4dfe7909e847cbef6'
  name: WorldLibertyFinancialV4
  project: world-liberty-financial
  code: verified
  code_url: https://etherscan.io/address/0x73fe14ff5a25e4363a72828cccd8444f0748fde7#code
  proxy_of: '0x73fe14ff5a25e4363a72828cccd8444f0748fde7'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7f533afa9e994b7e44673188034f9ce52886a0c0'
value:
  usd: 12222
  basis: held
activity: {}
impact: liveness
action: Re-estimate gas limits for voucher calls under EIP-8151; this election used 3,100 more gas, 1,192 above
  its limit.
evidence_level: executed
checks:
- id: c1
  source: '0x73fe14ff5a25e4363a72828cccd8444f0748fde7'
  file: contracts/libraries/oz-v5/immutable/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile with all gas
  for:
  - what
- id: elect
  source: '0x73fe14ff5a25e4363a72828cccd8444f0748fde7'
  file: contracts/wlfi/WorldLibertyFinancialV3.sol
  lines:
  - 66
  - 73
  has: if (authorizedSigner() != ECDSA.recover(hash, _signature)) {
  says: electVestingUpdate requires a voucher that recovers to authorizedSigner
  for:
  - what
- id: r-today
  replay: '0xffc19042fec1de01991478fce7ef4a598e8d3c7273cd6fafeb46b68b884e589a'
  run: today
  ok: true
  says: the real transaction succeeds on the fork as it did on chain
  for:
  - action
  - what
- id: r-8151
  replay: '0xffc19042fec1de01991478fce7ef4a598e8d3c7273cd6fafeb46b68b884e589a'
  run: eip8151
  ok: false
  says: under EIP-8151 with its own gas limit it reverts
  for:
  - evidence-1
  - justification
  - what
- id: r-more
  replay: '0xffc19042fec1de01991478fce7ef4a598e8d3c7273cd6fafeb46b68b884e589a'
  run: eip8151_more_gas
  ok: true
  says: under EIP-8151 with 300,000 more gas it succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx
  tx: '0xffc19042fec1de01991478fce7ef4a598e8d3c7273cd6fafeb46b68b884e589a'
  to: '0xda5e1988097297dcdc1f90d4dfe7909e847cbef6'
  ok: true
  says: the electVestingUpdate call was sent to the token and succeeded on chain
  for:
  - evidence-1
  - what
- id: team
  source: '0x73fe14ff5a25e4363a72828cccd8444f0748fde7'
  file: 'contracts/wlfi/WorldLibertyFinancialV4.sol'
  line: 12
  has: '@title WorldLibertyFinancialV4'
  says: 'the contract''s title is World Liberty Financial''s'
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: RefuterN2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: WLFI vesting election fails under EIP-8151 at its sender''s gas limit. The WLFI token accepts
    a holder''s vesting election only with a voucher that recovers by ECDSA to its authorized signer. Under EIP-8151
    a real election sent with today''s gas limit fails; the same call with more gas succeeds. Re-estimate gas limits
    for voucher calls under EIP-8151; this election used 3,100 more gas, 1,192 above LOW PQ-18 (confirmed), re-rated
    from the old unrated entry. Refuter agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team world-liberty-financial: WorldLibertyFinancialV4.sol line 12 of the verified source reads \"@title WorldLibertyFinancialV4\"; the card's other checks still hold on the node."
  claims: "8d143522f15901eefeb9a563e70f0a0f8df2005c7a9573f1f4bba9adb4bb4ef0"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: World Liberty Financial's own site, worldlibertyfinancial.com, lists WLFI at this address in its app code (rea"
  claims: "77d98b5051cccccf11b1402c2512a2a937fca0da86984cadc23fe70ed3125807"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: world-liberty-financial: WorldLibertyFinancialV4.sol:12 reads \"@title WorldLibertyFinancialV4\"; 4 checks and the header facts hold on the node, 3 replays or refs not re-run here"
  claims: "f9fd2a108885babf115d4fce0c2dab7e473f4acf4e4b53737c3b663bde524e72"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: candidate: every stated claim holds; value.whose could not be established from the code and the chain, so it is empty and the open question records what is missing."
  claims: "51c8868830d293c84e7430e25e6c5528d8cd60d0e5d64423ea7226a2437edb3f"
related: []
---

## What happens

The WLFI token accepts a holder's vesting election only with a voucher that recovers by ECDSA to its authorized signer. Under EIP-8151 a real election sent with today's gas limit fails; the same call with more gas succeeds.

## Evidence

- A real [vesting election](https://etherscan.io/tx/0xffc19042fec1de01991478fce7ef4a598e8d3c7273cd6fafeb46b68b884e589a) reverts under EIP-8151 at its gas limit and succeeds with 300,000 more gas.

## Reviewer notes

### Mechanism

electVestingUpdate (WorldLibertyFinancialV3.sol lines 66-73) hashes the election and requires ECDSA.recover to equal authorizedSigner(); tryRecover calls ecrecover with all remaining gas. Replay of 0xffc19042 (selector 0xdd1d1d9e): 93,372 gas today; reverts under EIP-8151 at its 95,280 limit; 96,472 with 300,000 more.

### Checks

- Team: line 12 of contracts/wlfi/WorldLibertyFinancialV4.sol in the verified source reads "@title WorldLibertyFinancialV4".
- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery forwards all remaining gas.
- Ruled out: the authorized signer's own migration: that is the token's separate signer notice.
- Team: World Liberty Financial's own site, worldlibertyfinancial.com, lists WLFI at this address in its app code (read 2026-12-09).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
- 2026-12-13: back to candidate: whose not established (task #2283).

### Questions

- Whose money does the header's value describe? No ETH or priced-token balance is found at this address at the block, and no check shows a deposit or payout, so whose it is cannot be established.
