---
id: arc-81b2dfa0-signed-shortcut-lost
format: 2
title: ARC holders lose signed shortcuts after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Migrating holders lose signed approvals and delegation, but retain direct approve and delegate calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x81b2dfa0433fbed0ea8fe3d6dbc17469ebfb3d44'
  name: ARC
  code: verified
  code_url: https://etherscan.io/address/0x13a6b7bb088ce02ab36715734d0b330170c99cf0#code
  proxy_of: '0x13a6b7bb088ce02ab36715734d0b330170c99cf0'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to prepare direct approve and delegate calls before moving their accounts to real code.
evidence_level: source
checks:
- id: inherit
  source: '0x13a6b7bb088ce02ab36715734d0b330170c99cf0'
  file: contracts/ARC.sol
  lines:
  - 15
  - 60
  has: ERC20PermitUpgradeable, ERC20VotesUpgradeable
  says: ARC inherits permit and votes and does not override their signed or direct entry points
  for:
  - what
- id: proxy
  storage: '0x81b2dfa0433fbed0ea8fe3d6dbc17469ebfb3d44'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000013a6b7bb088ce02ab36715734d0b330170c99cf0'
  says: This proxy points to the reviewed ARC implementation
  for:
  - what
- id: supply
  call: '0x81b2dfa0433fbed0ea8fe3d6dbc17469ebfb3d44'
  fn: totalSupply()(uint256)
  is: 1030000000000000000000000000
  says: This proxy has issued ARC supply
  for:
  - what
- id: pause
  call: '0x81b2dfa0433fbed0ea8fe3d6dbc17469ebfb3d44'
  fn: paused()(bool)
  is: false
  says: The proxy is not paused at the pinned block
  for:
  - notes
- id: permit
  source: '0x13a6b7bb088ce02ab36715734d0b330170c99cf0'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 47
  - 70
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: Permit checks expiry and nonce, recovers the holder and sets allowance without a contract-signature fallback
  for:
  - evidence-1
  - justification
  - what
- id: votes
  source: '0x13a6b7bb088ce02ab36715734d0b330170c99cf0'
  file: node_modules/@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol
  lines:
  - 158
  - 199
  has: _delegate(signer, delegatee);
  says: Direct delegate and signed delegation reach the same delegate update; the signed path checks expiry and
    nonce and uses ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x13a6b7bb088ce02ab36715734d0b330170c99cf0'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: Direct approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance
  source: '0x13a6b7bb088ce02ab36715734d0b330170c99cf0'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 275
  - 309
  has: $._allowances[owner][spender] = value;
  says: The common approval implementation writes allowance without a pause or external-contract guard
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x13a6b7bb088ce02ab36715734d0b330170c99cf0'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 143
  - 178
  has: address signer = ecrecover(hash, v, r, s);
  says: The recovery helper invokes ecrecover and reverts on an invalid recovery rather than asking ERC-1271
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-81b2dfa0, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ARC proxy has supply and inherits signed permit and delegation beside direct approve and delegate.
    The checked inheritance and common writers leave these paths outside the transfer pause hook. INFORMATIONAL
    PQ-19; prepare direct calls before holder migration to real code. Author and refuter agree; no correction or
    replay claim.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned proxy target, supply and pause match ARC; inherited signed and direct approval and delegation paths share their updates without the transfer pause hook."
  claims: "7ad51722a53ffd4ac2b55d3a4fcdccf412a24c60b5b18ba561ea799986754801"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned proxy target, supply and pause match ARC; inherited signed and direct approval and delegation paths share their updates without the transfer pause hook."
  claims: "7ad51722a53ffd4ac2b55d3a4fcdccf412a24c60b5b18ba561ea799986754801"
related: []
---

## What happens

ARC uses ECDSA for permits and signed vote delegation. Under EIP-8151, holders moving to real code lose these shortcuts but retain direct approve and delegate calls. EIP-7702 delegations remain compatible.

## Evidence

- [Permit](https://etherscan.io/address/0x13a6b7bb088ce02ab36715734d0b330170c99cf0#code) recovers the holder's signature before setting an allowance.
- [Voting](https://etherscan.io/address/0x13a6b7bb088ce02ab36715734d0b330170c99cf0#code) offers delegateBySig and direct delegate; direct approve also remains available.

## Reviewer notes

### Mechanism

The proxy's implementation slot resolves to ARC. ARC inherits ERC20PermitUpgradeable and ERC20VotesUpgradeable without overriding their signed or direct entry points. Permit checks deadline, consumes the holder nonce, hashes the EIP-712 message, recovers the signer and checks equality with the holder before _approve. The allowance write checks the two addresses but has no pause gate. delegateBySig checks expiry, recovers the holder, checks the shared nonce and calls _delegate, which updates the delegate and moves votes derived from balanceOf. Direct approve and delegate reach the same state changes with _msgSender. ECDSA recovery rejects an empty recovery result; there is no ERC-1271 fallback. At the pinned block this proxy has issued supply and paused() is false. The notice concerns holders' keys, not an operator signing key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Wrong runner or unused implementation: the proxy implementation slot and its own totalSupply were read at the pinned block.
- Ruled out: Permanent closure: permit and delegation have per-message expiry and nonce guards, not a global closing window; neither depends on the transfer pause. The proxy is not paused.
- Ruled out: ERC-1271 fallback: neither signed entry point nor ECDSA.recover invokes it.
- Ruled out: Signature-only exit or irreversible third-party voucher: approve and delegate directly replace the corresponding state; these are holder-controlled shortcuts.
- Ruled out: Fixed recovery gas: the source uses Solidity ecrecover, not an explicit fixed-gas assembly call. No replay is provided or claimed.
- Ruled out: The scaffold's priced holdings are not a claim about all assets or the token's market capitalization; whose remains empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
