---
id: governancewrappederc20-1be325a2-signed-shortcut-lost
format: 2
title: Wrapped token holders lose signed shortcuts after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Migrating holders lose signed approvals and delegation, but direct approve and delegate calls remain
  available.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1be325a2526936d117651821e2fc241ec3957c09'
  name: GovernanceWrappedERC20
  code: verified
  code_url: https://etherscan.io/address/0x24f068e91148c3e5678320e6558d66cee768c7ae#code
  proxy_of: '0x24f068e91148c3e5678320e6558d66cee768c7ae'
  copies: 18
  family: f2afa70e76644e436e5a37401222b49b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to switch to direct approve and delegate calls before moving their accounts to real code.
evidence_level: source
checks:
- id: inherit
  source: '0x24f068e91148c3e5678320e6558d66cee768c7ae'
  file: src/erc20/GovernanceWrappedERC20.sol
  lines:
  - 40
  - 46
  has: ERC20VotesUpgradeable
  says: The wrapper inherits voting and wrapping behavior.
  for:
  - what
- id: permit
  source: '0x24f068e91148c3e5678320e6558d66cee768c7ae'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 56
  - 75
  has: require(signer == owner
  says: Permit checks deadline and owner nonce, recovers the holder and writes allowance after matching it.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate
  source: '0x24f068e91148c3e5678320e6558d66cee768c7ae'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  lines:
  - 167
  - 194
  has: _delegate(_msgSender(), delegatee);
  says: Direct delegation uses the caller, while signed delegation checks expiry, recovery and signer nonce.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x24f068e91148c3e5678320e6558d66cee768c7ae'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  lines:
  - 124
  - 155
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery invokes the precompile and rejects unsuccessful recovery without a contract-signature alternative.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x24f068e91148c3e5678320e6558d66cee768c7ae'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 145
  has: _approve(owner, spender, amount);
  says: Direct approval sets allowance for the caller without recovery.
  for:
  - action
  - justification
  - what
- id: approval-state
  source: '0x24f068e91148c3e5678320e6558d66cee768c7ae'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 313
  - 319
  has: _allowances[owner][spender] = amount;
  says: The shared approval helper checks the two addresses and writes allowance.
  for:
  - evidence-1
  - what
- id: delegation-state
  source: '0x24f068e91148c3e5678320e6558d66cee768c7ae'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  lines:
  - 234
  - 255
  has: _delegates[delegator] = delegatee;
  says: The shared delegation helper updates delegation and moves the holder's voting power.
  for:
  - evidence-2
  - what
- id: clone
  code: '0x1be325a2526936d117651821e2fc241ec3957c09'
  is: contract
  bytes: 45
  says: The address has a deployed 45-byte clone runtime.
  for:
  - evidence-3
- id: target
  bytecode: '0x1be325a2526936d117651821e2fc241ec3957c09'
  has: 363d3d373d3d3d363d7324f068e91148c3e5678320e6558d66cee768c7ae5af43d82803e903d91602b57fd5bf3
  says: The clone delegates to the implementation whose source is checked.
  for:
  - evidence-3
- id: name
  call: '0x1be325a2526936d117651821e2fc241ec3957c09'
  fn: name()(string)
  is: Governance New Epoch
  says: The clone has its own token name.
  for:
  - notes
- id: underlying
  call: '0x1be325a2526936d117651821e2fc241ec3957c09'
  fn: underlying()(address)
  is: '0xbb0c828a94fc758cd0ccc4bfc8b0e9a3418c4c43'
  says: The clone identifies the token it wraps.
  for:
  - notes
- id: supply
  call: '0x1be325a2526936d117651821e2fc241ec3957c09'
  fn: totalSupply()(uint256)
  is: 7000000000000000000
  says: The clone has nonzero wrapped token supply at the pinned block.
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1be325a2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: The fixed clone has its own wrapped token supply and delegates to the reviewed implementation. Permit
    and signed vote delegation use ECDSA beside direct approve and delegate without global path guards. PQ-19 INFORMATIONAL
    depends on holder migration; prepare direct calls. Author and refuter agree; no corrections or replay claim.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned clone target and supply establish the execution address; verified signed and direct entries share allowance and delegation helpers with no global closure."
  claims: "76652b96afd0c55f740d4002c789f1181a6f68b49a71160db42499c7197e15a9"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned clone target and supply establish the execution address; verified signed and direct entries share allowance and delegation helpers with no global closure."
  claims: "76652b96afd0c55f740d4002c789f1181a6f68b49a71160db42499c7197e15a9"
related: []
---

## What happens

This wrapped token uses ECDSA for permit and signed vote delegation. Under EIP-8151, holders moving to real code lose those shortcuts but retain direct approve and delegate calls. EIP-7702 delegation keeps the signed paths available.

## Evidence

- [permit](https://etherscan.io/address/0x24f068e91148c3e5678320e6558d66cee768c7ae#code) checks the recovered holder before setting allowance.
- [Vote delegation](https://etherscan.io/address/0x24f068e91148c3e5678320e6558d66cee768c7ae#code) accepts a signature or a direct call from the holder.
- [The wrapper](https://etherscan.io/address/0x1be325a2526936d117651821e2fc241ec3957c09#code) has a nonzero token supply and forwards calls to this implementation.

## Reviewer notes

### Mechanism

The fixed EIP-1167 clone runs GovernanceWrappedERC20, inheriting ERC20VotesUpgradeable and ERC20WrapperUpgradeable. ERC20VotesUpgradeable inherits ERC20PermitUpgradeable. permit checks the deadline, hashes the owner nonce and allowance data, recovers the signer and compares it with the owner, then writes allowance. delegateBySig checks expiry, recovers the signer, consumes its nonce and calls _delegate. ECDSAUpgradeable rejects unsuccessful recovery; neither signed path asks ERC-1271. Direct approve writes the caller's allowance and delegate updates the caller's delegation through the same state-changing helpers. These paths have no pause, role, sale window or supply-allocation gate. Signature deadlines and nonces are per-request constraints, not permanent closure. At the pinned block the clone is named Governance New Epoch, points to its underlying token, and has supply 7000000000000000000. This is source-level compatibility evidence, not a fork execution.

### Checks

- Header facts: this address alone, at block 26,438,999; 18 addresses run this code.
- Ruled out: The address is a fixed clone with its own token name, underlying token and nonzero supply, not merely the implementation address.
- Ruled out: Direct approve and delegate are present and call the same allowance/delegation helpers without recovery. This is a shortcut notice, not loss of a signature-only exit.
- Ruled out: There is no ERC-1271 branch in the two signed paths. Recovery uses Solidity ecrecover, not an explicit fixed 3000-gas assembly call. The dossier supplies no transaction replay, so no independent gas-regression claim is made.
- Ruled out: No claim is made about total asset holdings or the activity of other copies. The scaffold's priced value is not evidence that all assets are absent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
