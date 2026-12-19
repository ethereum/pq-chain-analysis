---
id: token-157a0adb-signed-shortcut-lost
format: 2
title: Token holders lose signed shortcuts when taking real code
status: confirmed
severity: INFORMATIONAL
justification: Migrating holders lose signed approvals and delegation; direct approve and delegate remain available.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x157a0adbc19bedf5c7b2e1f14d71f781267e6821'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0xa493ea495f758cb785d62fa050b64103501f278e#code
  proxy_of: '0xa493ea495f758cb785d62fa050b64103501f278e'
  copies: 2
  family: 847bc6a5919dd5d1e0d6ef5c0c3251cc
  upgradeable: 'yes'
  admin: '0x0562a70a3148aad4c14e8d4c99b83e4f0b19e0df'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to prepare direct approve and delegate calls before moving their accounts to real code.
evidence_level: source
checks:
- id: concrete-token
  source: '0xa493ea495f758cb785d62fa050b64103501f278e'
  file: contracts/Token.sol
  lines:
  - 10
  - 58
  has: ERC20VotesUpgradeable
  says: Token inherits permit and votes and overrides only token-transfer, mint and burn hooks.
  for:
  - notes
- id: direct-approval
  call: '0x157a0adbc19bedf5c7b2e1f14d71f781267e6821'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x0000000000000000000000000000000000000002'
  is: true
  says: Direct approval succeeds in a read-only call.
  for:
  - notes
- id: direct-delegation
  call: '0x157a0adbc19bedf5c7b2e1f14d71f781267e6821'
  fn: delegate(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  is: null
  says: Direct delegation succeeds in a read-only call.
  for:
  - notes
- id: implementation
  storage: '0x157a0adbc19bedf5c7b2e1f14d71f781267e6821'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a493ea495f758cb785d62fa050b64103501f278e'
  says: The proxy runs the reviewed implementation.
  for:
  - what
- id: supply
  call: '0x157a0adbc19bedf5c7b2e1f14d71f781267e6821'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000000000
  says: The proxy has issued token supply at the block.
  for:
  - what
- id: permit
  source: '0xa493ea495f758cb785d62fa050b64103501f278e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 56
  - 75
  has: require(signer == owner
  says: Permit checks deadline and owner nonce, recovers the holder and writes allowance.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: votes
  source: '0xa493ea495f758cb785d62fa050b64103501f278e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 173
  - 190
  has: _delegate(signer, delegatee);
  says: Signed delegation checks expiry and nonce and delegates for the recovered holder.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xa493ea495f758cb785d62fa050b64103501f278e'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 124
  - 155
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery rejects an empty recovery result with no contract-signature fallback.
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xa493ea495f758cb785d62fa050b64103501f278e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: _approve(owner, spender, amount);
  says: Direct approve sets allowance for the caller without recovery.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0xa493ea495f758cb785d62fa050b64103501f278e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 166
  - 168
  has: _delegate(_msgSender(), delegatee);
  says: Direct delegate uses the caller without recovery.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approval-state
  source: '0xa493ea495f758cb785d62fa050b64103501f278e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 313
  - 319
  has: _allowances[owner][spender] = amount;
  says: Both approval paths write the same allowance mapping.
  for:
  - evidence-2
- id: delegation-state
  source: '0xa493ea495f758cb785d62fa050b64103501f278e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 234
  - 276
  has: _delegates[delegator] = delegatee;
  says: Both delegation paths update the delegate and voting checkpoints.
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-157a0adb, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-150, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-19: holders migrating to real code lose signed shortcuts but retain the checked
    direct alternatives. Prepare direct calls before migrating. Reader checked concrete inheritance and shared state
    setters; supporting checks were completed where needed, with no change to the public migration conclusion.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checked proxy inherits ECDSA permit and signed delegation; direct approve and delegate share their setters and succeed in pinned read-only calls."
  claims: "758b0f09c86475a212b152f7fc731e78df44fd1a7671d4a77feb6fd52230cc60"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checked proxy inherits ECDSA permit and signed delegation; direct approve and delegate share their setters and succeed in pinned read-only calls."
  claims: "758b0f09c86475a212b152f7fc731e78df44fd1a7671d4a77feb6fd52230cc60"
related: []
---

## What happens

This token accepts signed approvals and vote delegation through ECDSA. Under EIP-8151, holders taking real code lose these shortcuts but retain direct approve and delegate calls. An EIP-7702 delegation keeps working.

## Evidence

- [Signed paths](https://etherscan.io/address/0xa493ea495f758cb785d62fa050b64103501f278e#code) recover the holder for permit and delegateBySig.
- [Direct paths](https://etherscan.io/address/0xa493ea495f758cb785d62fa050b64103501f278e#code) approve allowances and delegate votes for the caller.

## Reviewer notes

### Mechanism

The proxy points to Token, inheriting ERC20PermitUpgradeable and ERC20VotesUpgradeable without overriding the signed or direct entry points. permit checks its deadline, hashes owner, spender, value and the consumed owner nonce, recovers ECDSA and matches owner before _approve. delegateBySig checks expiry, recovers the typed delegation, consumes and matches the recovered holder's nonce, then calls _delegate. ECDSA recovery rejects an empty recovery result; neither path asks ERC-1271. approve and delegate use the caller instead. _approve writes the allowance; _delegate writes the delegate and moves voting checkpoints for the holder's balance. No pause, sale phase, role or allocation gate guards these entry points. Supply is 10000000000000000000000000000 base units at the block. Direct approval and delegation were also checked with read-only calls.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: The reviewed address is the proxy, not an unused implementation; its implementation slot and nonzero supply were read at the pinned block.
- Ruled out: The signed paths have no ERC-1271 alternative, but direct approve and delegate retain the same acts, deciding PQ-19 rather than an exit or fixed-signer notice.
- Ruled out: Expiry and nonce are per-signature constraints rather than a global closed path. The checked code has no pause or fixed sale window.
- Ruled out: The dossier supplies no replay; no executed fork result or sender-gas failure is claimed. Solidity ecrecover does not specify a fixed gas stipend here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
