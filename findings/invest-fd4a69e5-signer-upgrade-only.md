---
id: invest-fd4a69e5-signer-upgrade-only
format: 2
title: "Bincentive followers' margin stays locked if their oracle moves to real code"
status: confirmed
severity: HIGH
justification: "A follower's margin would be locked: only the oracle's signature settles it, unless the platform upgrades the profiles."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfd4a69e5c19a5d3399c707a1724cd5d54f034a39'
  name: Invest
  project: bincentive
  code: verified
  code_url: https://etherscan.io/address/0x7c706dd94aeae7fdefff599ed74156da6f76fc74#code
  proxy_of: '0x7c706dd94aeae7fdefff599ed74156da6f76fc74'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1bf39a90dfb78b5dd4497fdb55a10b57be225349'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Upgrade the trade profiles so a follow settles without its oracle's signature, before an oracle account takes real code."
evidence_level: source
checks:
- id: clear-recover
  source: '0x7c706dd94aeae7fdefff599ed74156da6f76fc74'
  file: Invest.sol
  line: 588
  has: address from = ECRecovery.recover(hashedTx, _signature);
  says: the settlement call recovers the submitted signature with ECDSA
  for:
  - evidence-1
  - what
- id: clear-split
  source: '0x7c706dd94aeae7fdefff599ed74156da6f76fc74'
  file: Invest.sol
  lines:
  - 592
  - 594
  has: profile.clear(_follower, from, _profitAmount);
  says: the recovered address is passed as the oracle and the released margin is credited back to the trader's and
    follower's margin balances
  for:
  - evidence-1
  - what
- id: follow-flow
  source: '0x7c706dd94aeae7fdefff599ed74156da6f76fc74'
  file: Invest.sol
  lines:
  - 504
  - 507
  has: marginBalances[from] = marginBalances[from].sub(_marginAmount);
  says: a follow debits the recovered follower's own margin balance and hands the follow's chosen oracle to the
    profile
  for:
  - justification
  - what
- id: guard
  source: '0x7c706dd94aeae7fdefff599ed74156da6f76fc74'
  file: Invest.sol
  lines:
  - 573
  - 576
  has: require(profile.startTimeOf(_follower) + profile.periodLength() <= now);
  says: a sender other than the platform's key can settle only once the follow's period has ended
  for:
  - notes
- id: upgrade
  source: '0x7c706dd94aeae7fdefff599ed74156da6f76fc74'
  file: Invest.sol
  lines:
  - 330
  - 334
  has: tradeProfileImplementation = _newImplementation;
  says: the platform's key can point every profile proxy at a new implementation, the way to replace the oracle
    check
  for:
  - action
  - what
- id: team
  source: '0x7c706dd94aeae7fdefff599ed74156da6f76fc74'
  file: Invest.sol
  line: 943
  has: string public constant name = "Bincentive Token"
  says: the margin token is Bincentive's BCNT, naming the platform in the verified source
  for:
  - project
- id: withdraw
  source: '0x7c706dd94aeae7fdefff599ed74156da6f76fc74'
  file: Invest.sol
  lines:
  - 196
  - 197
  has: marginBalances[msg.sender] = marginBalances[msg.sender].sub(_value);
  says: margin tokens leave the contract through a withdrawal that debits the withdrawer's own margin balance
  for:
  - justification
- id: oracle-set
  source: '0x3826791310eb120011bd8053b5c9d2a5ca44f976'
  file: TradeProfile.sol
  lines:
  - 1193
  - 1195
  has: oracle[_follower] = _oracle;
  says: the profile stores the oracle only when the follower's start time is zero, its first follow
  for:
  - what
- id: oracle-check
  source: '0x3826791310eb120011bd8053b5c9d2a5ca44f976'
  file: TradeProfile.sol
  line: 1237
  has: require(_oracle == oracle[_follower]);
  says: the profile releases a follow only to the oracle stored for that follower
  for:
  - evidence-1
  - what
- id: impl-running
  call: '0xfd4a69e5c19a5d3399c707a1724cd5d54f034a39'
  fn: tradeProfileImplementation()(address)
  is: '0x3826791310Eb120011bD8053b5c9D2a5CA44F976'
  says: the profile proxies read their implementation from this contract, which holds the oracle check above
  for:
  - what
- id: platform-key
  call: '0xfd4a69e5c19a5d3399c707a1724cd5d54f034a39'
  fn: bincentive()(address)
  is: '0xBf7DDEb00De22d24795c48367E89aF1d2b5A70Ff'
  says: the platform key that may call the upgrade and settle at any time is set
  for:
  - action
  - project
- id: balance
  call: '0x9669890e48f330acd88b78d63e1a6b3482652cd9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfd4a69e5c19a5d3399c707a1724cd5d54f034a39'
  is: 0
  says: the proxy held no BCNT margin token at the block
  for:
  - justification
- id: profile-1
  code: '0x86e5270a45bac61b48a438dcbf13cb86733c105b'
  is: contract
  says: the first trade profile this proxy created holds code at the block
  for:
  - evidence-2
- id: profile-2
  code: '0xc78cd8432b8b9079dc4b9cdbd5e60928c8d677f0'
  is: contract
  says: the second trade profile this proxy created holds code at the block
  for:
  - evidence-2
- id: invest-1
  call: '0x86e5270a45bac61b48a438dcbf13cb86733c105b'
  fn: InvestContractAddress()(address)
  is: '0xfd4a69E5c19A5D3399C707a1724CD5D54F034a39'
  says: the first profile's governing contract is this proxy, which its constructor stored at creation
  for:
  - evidence-2
- id: invest-2
  call: '0xc78cd8432b8b9079dc4b9cdbd5e60928c8d677f0'
  fn: InvestContractAddress()(address)
  is: '0xfd4a69E5c19A5D3399C707a1724CD5D54F034a39'
  says: the second profile's governing contract is this proxy
  for:
  - evidence-2
- id: active-1
  call: '0x86e5270a45bac61b48a438dcbf13cb86733c105b'
  fn: isActive()(bool)
  is: true
  says: the first profile is active, so a follow can still open in it
  for:
  - evidence-2
- id: active-2
  call: '0xc78cd8432b8b9079dc4b9cdbd5e60928c8d677f0'
  fn: isActive()(bool)
  is: true
  says: the second profile is active, so a follow can still open in it
  for:
  - evidence-2
- id: period-1
  call: '0x86e5270a45bac61b48a438dcbf13cb86733c105b'
  fn: periodLength()(uint256)
  is: 1552294727
  says: the first profile's follow period is 1,552,294,727 seconds, about 49 years
  for:
  - notes
- id: period-2
  call: '0xc78cd8432b8b9079dc4b9cdbd5e60928c8d677f0'
  fn: periodLength()(uint256)
  is: 1552299686
  says: the second profile's follow period is 1,552,299,686 seconds, about 49 years
  for:
  - notes
- id: profiles-created
  nonce: '0xfd4a69e5c19a5d3399c707a1724cd5d54f034a39'
  is: 3
  says: 'the proxy''s nonce is 3: two profile creations since its own (contract accounts start at nonce 1)'
  for:
  - evidence-2
- id: register-event
  logs: '0xfd4a69e5c19a5d3399c707a1724cd5d54f034a39'
  topic: '0xa0349ed047776e393cbfd4e5bee2d85638668cc47893dabaad46bb4b7b00021a'
  from: 6866367
  to: 6866367
  has: 000000000000000000000000c78cd8432b8b9079dc4b9cdbd5e60928c8d677f0
  says: the proxy logged this profile's registration to its trader in block 6,866,367
  for:
  - evidence-2
- id: register-tx
  tx: '0xd1751d0aa9e8368523e2759db3a6b53183e1c903040abc2a9389a8c8168bb8ef'
  to: '0xfd4a69e5c19a5d3399c707a1724cd5d54f034a39'
  ok: true
  says: the registration ran as a successful transaction to this proxy
  for:
  - evidence-2
- id: platform-code
  code: '0xbf7ddeb00de22d24795c48367e89af1d2b5a70ff'
  is: empty
  says: "the platform's key is an account with no code"
  for: [justification, action, notes]
- id: platform-nonce
  nonce: '0xbf7ddeb00de22d24795c48367e89af1d2b5a70ff'
  is: 174
  says: "the platform's key has sent 174 transactions"
  for: [justification, action, notes]
- id: upgrade-runs
  call: '0xfd4a69e5c19a5d3399c707a1724cd5d54f034a39'
  data: '0x542157670000000000000000000000003826791310eb120011bd8053b5c9d2a5ca44f976'
  from: '0xbf7ddeb00de22d24795c48367e89af1d2b5a70ff'
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the platform's key can set the profiles' implementation"
  for: [justification, action, notes]
- id: upgrade-refused
  call: '0xfd4a69e5c19a5d3399c707a1724cd5d54f034a39'
  data: '0x542157670000000000000000000000003826791310eb120011bd8053b5c9d2a5ca44f976'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: "nobody else can"
  for: [justification, notes]
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fd4a69e5, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-180, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17 migration notice, INFORMATIONAL, impact liveness, unfixed third-party: Bincentive''s Invest
    proxy releases a follower''s margin in clearTrade only on a signature recovering to the oracle stored at that
    follower''s first follow on a trade profile, and no function replaces that oracle; the check runs in the platform''s
    own transaction (periodLength about 49 years leaves the platform key as the only practical caller), so the oracle''s
    code cannot run first and no vouch helps, and the follower, who loses, cannot warm the oracle or make it vouch.
    The census''s reading stands; the refuter agreed after re-running the profile resolution, the ERC-1271 absence
    and the holdings on chain, and added that the oracle binds at the profile''s first follow rather than at each
    top-up follow, which the card''s wording already covers. The fix is the platform''s implementation upgrade,
    whose key is live; a migrated oracle keeps working only while its account holds an EIP-7702 delegation.'
- who: "skylenet:T-01a2bfcb-33d5-7071-bccc-293bab2bfbad, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks settle the oracle-only clearTrade path, 49-year periods, zero BCNT margin, active profiles and the live bincentive upgrade (upgrade-runs ok, upgrade-refused reverts)."
  claims: "72cb8272e95a43d4757faaf9040a50697e817dab870998ef7bc21357d3a41f6e"
related: []
---

## What happens

A follower's margin comes back only against a signature of the oracle stored when the follow began, and no function replaces that oracle. If its account takes real code, the margin is locked until the platform's key upgrades the trade profiles. No margin was held at the block.

## Evidence

- The [verified source](https://etherscan.io/address/0x7c706dd94aeae7fdefff599ed74156da6f76fc74#code) recovers the settlement signature and passes the recovered address to the profile, which accepts only the oracle it stored.
- The platform registered two follow-trading profiles through this proxy, [one in block 6866367](https://etherscan.io/tx/0xd1751d0aa9e8368523e2759db3a6b53183e1c903040abc2a9389a8c8168bb8ef); both were still active at the finding's block.

## Reviewer notes

### Mechanism

followTrader recovers the follower's own signature (Invest.sol 504-507), debits that follower's margin balance and calls the profile, which stores the follow's chosen oracle only on the follower's first follow (TradeProfile.sol 1193-1195). The two profile proxies name this contract as their InvestContractAddress and read their implementation from its tradeProfileImplementation, 0x3826791310Eb120011bD8053b5c9D2a5CA44F976 at the block. clearTrade (Invest.sol 573-594) lets the platform's key call it at any time and anyone else only once the follow's period ends; both profiles hold periods of about 1.55 billion seconds (49 years), so only the platform's key can settle a real follow. It recovers the submitted signature and passes the recovered address to profile.clear, which requires it to equal the stored oracle, then splits the invested margin between the trader's and follower's margin balances. Clearing deletes the oracle, and a later follow would store a new one, so only an active follow is exposed. Tokens leave the contract only through withdrawMargin or its presigned variant, which debit the withdrawer's own margin balance, so margin inside a follow leaves only by a successful clear. At the block the proxy held no BCNT, so no follow was open; both profiles are active, so follows can open again. Under EIP-8151 an oracle account with real code recovers nothing; only the oracle's own code can vouch. The platform's key can point every profile proxy at a new implementation. An update exists, the live platform key's upgrade, and only it prevents the lock: HIGH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: none in either verified file; the profile only compares the recovered address with its stored oracle.
- Ruled out: a function that replaces the oracle: the verified source writes it only on the follower's first follow and deletes it in clear, which itself needs the current oracle's signature; only an upgrade of the code the profiles run can change the check.
- Ruled out: a direct settlement of a follow without the oracle's signature: none in either verified file.
- Ruled out: margin outside a follow: withdrawMargin and its presigned variant pay the holder without any signature, so only margin inside a follow is affected.
- Ruled out: other signed shortcuts of the same parties (a follower's presigned follow, a depositor's presigned deposit or withdrawal): the party that loses there is the party that signed, which the amended text covers; this card keeps only the oracle's failure.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: INFORMATIONAL to HIGH: a follower's margin waits on the oracle, and only the platform's upgrade frees it (the census's rule on #6055, #6070).
- 2026-12-29: the platform's key was read, and its upgrade call run (#6034).
