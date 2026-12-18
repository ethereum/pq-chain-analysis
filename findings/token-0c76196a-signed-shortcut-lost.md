---
id: token-0c76196a-signed-shortcut-lost
format: 2
title: PNGN holders lose signed approvals after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: A holder moving to real code loses permit under EIP-8151, but can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c76196a98f8135acd4cffe0f17df9181c9c11a9'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x0c76196a98f8135acd4cffe0f17df9181c9c11a9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to arrange direct approve calls before moving their accounts to real code instead of relying
  on permit.
evidence_level: source
checks:
- id: token
  source: '0x0c76196a98f8135acd4cffe0f17df9181c9c11a9'
  file: contracts/src/Token.sol
  lines:
  - 21
  - 43
  has: _mint(supplyRecipient, COLONY_SUPPLY);
  says: Token inherits both approval implementations unchanged and mints its supply in the constructor
  for:
  - notes
- id: permit
  source: '0x0c76196a98f8135acd4cffe0f17df9181c9c11a9'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 42
  - 65
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit checks deadline and current nonce, requires the recovered holder and sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x0c76196a98f8135acd4cffe0f17df9181c9c11a9'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 185
  - 205
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA calls the precompile, rejects invalid recovery and propagates errors
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x0c76196a98f8135acd4cffe0f17df9181c9c11a9'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: _approve(owner, spender, value);
  says: approve writes an allowance for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance
  source: '0x0c76196a98f8135acd4cffe0f17df9181c9c11a9'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 273
  - 284
  has: _allowances[owner][spender] = value;
  says: the final allowance write has nonzero-party checks and no pause or phase guard
  for:
  - evidence-1
  - evidence-2
- id: context
  source: '0x0c76196a98f8135acd4cffe0f17df9181c9c11a9'
  file: '@openzeppelin/contracts/utils/Context.sol'
  lines:
  - 17
  - 19
  has: return msg.sender;
  says: the caller used by approve is msg.sender
  for:
  - evidence-2
- id: name
  call: '0x0c76196a98f8135acd4cffe0f17df9181c9c11a9'
  fn: name()(string)
  is: PNGN Colony
  says: the deployed token identifies itself as PNGN Colony
  for:
  - what
- id: supply
  call: '0x0c76196a98f8135acd4cffe0f17df9181c9c11a9'
  fn: totalSupply()(uint256)
  is: 100000000000000000000000000
  says: the deployed address has the constructor-minted token supply
  for:
  - notes
- id: approve-call
  call: '0x0c76196a98f8135acd4cffe0f17df9181c9c11a9'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: a direct approval succeeds in a read-only call at the pinned block
  for:
  - evidence-2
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
- who: r-0c76196a, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PNGN Colony permits ECDSA approvals beside direct approve. Source and pinned calls establish
    the deployed token supply and direct allowance path; no global activation guard applies. Re-rated from LOW to
    INFORMATIONAL PQ-19 because loss requires the holder to migrate to real code, while direct approve remains.
    Tell holders to arrange direct calls before migration. Author and refuter agree; no correction was required.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unmodified ERC20Permit checks ECDSA while direct approve writes the same allowance; source and pinned calls establish the deployed token and surviving path."
  claims: "7f2861cf2f93ff7cb2afe29b4f3648b97be1d3ff255083f556b882de7bb799bc"
related: []
---

## What happens

PNGN Colony accepts signed token approvals through permit. Under EIP-8151, holders whose accounts take real code lose permit but can still call approve. An EIP-7702 delegation keeps the signed path available.

## Evidence

- [permit](https://etherscan.io/address/0x0c76196a98f8135acd4cffe0f17df9181c9c11a9#code) recovers the holder's signature before setting the allowance.
- [approve](https://etherscan.io/address/0x0c76196a98f8135acd4cffe0f17df9181c9c11a9#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

Token inherits ERC20 and ERC20Permit without overriding approvals. permit checks the supplied deadline, consumes the holder's current nonce and hashes the fields using the EIP-712 domain. ECDSA.recover checks low-s, calls ecrecover and rejects an invalid recovery; permit requires the recovered address to equal owner before _approve. _approve requires nonzero parties and writes the allowance. There is no global phase, pause, cap or external guard on approvals. approve uses msg.sender and reaches the same write without recovery. At the pinned block the deployed token reports its name and a supply of 100000000000000000000000000; a read-only approve call returns true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the permit implementation uses ECDSA.recover without an account-signature fallback.
- Ruled out: Closed path or unused implementation: Token constructs the token and mints its supply directly; the deployed address reports that supply. Approval has no global activation guard.
- Ruled out: Only-signature exit: approve provides the direct alternative, checked by source and a read-only call.
- Ruled out: Later reliance: this permit checks and applies the approval in the same call, not a later settlement.
- Ruled out: No replay is supplied in this dossier; no sender-gas failure is asserted. The ECDSA source uses Solidity ecrecover without an explicit gas cap. The assessment is source-based, not an EIP-8151 execution.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
