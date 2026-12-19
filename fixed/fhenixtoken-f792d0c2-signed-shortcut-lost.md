---
id: fhenixtoken-f792d0c2-signed-shortcut-lost
format: 2
title: Fhenix Token holders lose signed shortcuts after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Migrating holders lose signed approvals and vote delegation; direct approve and delegate calls remain
  available.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf792d0c27c81ee3dfa4b26c2c93ba3076776b70b'
  name: FhenixToken
  code: verified
  code_url: https://etherscan.io/address/0x0e809466b03cd5b2ef5082597f30f137663d004c#code
  proxy_of: '0x0e809466b03cd5b2ef5082597f30f137663d004c'
  copies: 1
  upgradeable: 'yes'
  admin: '0xfdaadf72781a6da8982fcb9b3a45826796111b5b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to prepare direct approve and delegate calls before moving their accounts to real code.
evidence_level: source
checks:
- id: proxy
  storage: '0xf792d0c27c81ee3dfa4b26c2c93ba3076776b70b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000e809466b03cd5b2ef5082597f30f137663d004c'
  says: The proxy points to the source reviewed.
  for:
  - what
- id: supply
  call: '0xf792d0c27c81ee3dfa4b26c2c93ba3076776b70b'
  fn: totalSupply()(uint256)
  is: 11001001000011111101101010100
  says: The proxy has issued token supply at the pinned block.
  for:
  - what
- id: name
  call: '0xf792d0c27c81ee3dfa4b26c2c93ba3076776b70b'
  fn: name()(string)
  is: Fhenix Token
  says: The proxy identifies its token name.
  for:
  - notes
- id: domain
  call: '0xf792d0c27c81ee3dfa4b26c2c93ba3076776b70b'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x958d1f348c7eeca2533de86fa9dd6a0a63ffa6762ece4cc5056a324428ed9db2'
  says: The proxy exposes its current signature domain.
  for:
  - notes
- id: inherit
  source: '0x0e809466b03cd5b2ef5082597f30f137663d004c'
  file: src/FhenixToken.sol
  lines:
  - 23
  - 31
  has: ERC20PermitUpgradeable,
  says: FhenixToken inherits the permit and vote extensions.
  for:
  - what
- id: permit
  source: '0x0e809466b03cd5b2ef5082597f30f137663d004c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 47
  - 70
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: Permit checks deadline and nonce, recovers the owner and sets allowance.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: votes
  source: '0x0e809466b03cd5b2ef5082597f30f137663d004c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 158
  - 199
  has: _delegate(signer, delegatee);
  says: Direct delegation uses the caller; signed delegation recovers the signer and checks expiry and nonce before
    the same state change.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x0e809466b03cd5b2ef5082597f30f137663d004c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: Direct approve sets allowance for the caller without a signature.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allowance
  source: '0x0e809466b03cd5b2ef5082597f30f137663d004c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 297
  - 309
  has: $._allowances[owner][spender] = value;
  says: Allowance is written after address validation, without a global activation guard.
  for:
  - evidence-1
- id: recover
  source: '0x0e809466b03cd5b2ef5082597f30f137663d004c'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 143
  - 173
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA uses the recovery precompile and rejects an empty recovery rather than calling a signature validator
    on the account.
  for:
  - action
  - evidence-2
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
- who: r-f792d0c2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Fhenix Token proxy has issued supply and inherited permit and signed vote delegation beside direct
    approve and delegate. Pinned implementation and source show no global gate on these paths. INFORMATIONAL PQ-19;
    holders should prepare direct calls before migration to real code. Author and refuter agree; no correction or
    fork replay claim.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned proxy and issued supply match the inherited permit and vote paths; direct approve and delegate reach the same updates without recovery or a global guard."
  claims: "98af4355dc42c627be27ee348c64e64dea9b072ce325ee753c4f6caeb9eae85d"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned proxy and issued supply match the inherited permit and vote paths; direct approve and delegate reach the same updates without recovery or a global guard."
  claims: "98af4355dc42c627be27ee348c64e64dea9b072ce325ee753c4f6caeb9eae85d"
related: []
---

## What happens

Fhenix Token uses ECDSA for permits and signed vote delegation. Under EIP-8151, holders moving to real code lose these shortcuts but keep direct approve and delegate calls. EIP-7702 delegations keep working.

## Evidence

- [permit](https://etherscan.io/address/0x0e809466b03cd5b2ef5082597f30f137663d004c#code) recovers the owner before setting allowance; approve sets it for the caller.
- [Vote delegation](https://etherscan.io/address/0x0e809466b03cd5b2ef5082597f30f137663d004c#code) accepts ECDSA via delegateBySig or a direct delegate call.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 implementation is FhenixToken, which inherits ERC20PermitUpgradeable and ERC20VotesUpgradeable without replacing permit, approve, delegate or delegateBySig. Permit checks its deadline, consumes the owner's nonce, hashes the EIP-712 message, recovers the owner and calls _approve. The allowance setter rejects invalid addresses and writes the allowance. delegateBySig checks expiry, recovers the signer, checks and consumes its nonce, then calls _delegate. Direct approve uses msg.sender; direct delegate calls the same _delegate with msg.sender. _delegate updates the chosen delegate and moves votes using the account's token balance. ECDSA.recover rejects an empty recovery result. Neither signed path asks ERC-1271. There is no global pause, phase or allocation guard on either shortcut. Proxy supply and domain were read at the pinned block; these are not an unused implementation's state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Unused implementation: the reviewed address is the proxy; its implementation slot, token name and nonzero supply are checked here.
- Ruled out: Direct-path objection: approve and delegate remain callable without recovery, which is why this is a shortcut notice rather than an exit lock.
- Ruled out: Permanent closure or stored-key dormancy: these paths use per-user signatures and per-signature deadlines/nonces, not a stored operator key or a global enable flag.
- Ruled out: ERC-1271 fallback: both signed entry points use ECDSA.recover and have no alternate validation branch.
- Ruled out: No source-level fixed recovery gas budget or replay evidence of an activation-only failure is supplied; this verdict concerns source-based migration compatibility only.
- Ruled out: No later settlement of a previously relied-on signature: these methods apply allowance or delegation in the signature-checking call. No claim about all assets held is made.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
