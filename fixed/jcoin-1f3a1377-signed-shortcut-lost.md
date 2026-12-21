---
id: jcoin-1f3a1377-signed-shortcut-lost
format: 2
title: Jcoin holders moving to real code lose signed approvals and delegation
status: confirmed
severity: INFORMATIONAL
justification: Migrating holders lose signed shortcuts; direct approval and delegation remain available.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f3a1377d6221a5951a857dfc25121c0e180ee8b'
  name: Jcoin
  code: verified
  code_url: https://etherscan.io/address/0x89214908203ece1dcd0873d3488a721bb9e84bf6#code
  proxy_of: '0x89214908203ece1dcd0873d3488a721bb9e84bf6'
  copies: 2
  family: c79e83cd7996a7b40c3dac2aff9fc7a9
  upgradeable: 'yes'
  admin: '0x488e6662d249ad19569195a91eb7b74d83032dc8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to arrange direct approve and delegate calls before moving their accounts to real code.
evidence_level: source
checks:
- id: implementation
  storage: '0x1f3a1377d6221a5951a857dfc25121c0e180ee8b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000089214908203ece1dcd0873d3488a721bb9e84bf6'
  says: The proxy runs the inspected implementation.
  for:
  - notes
- id: name
  call: '0x1f3a1377d6221a5951a857dfc25121c0e180ee8b'
  fn: name()(string)
  is: Jcoin
  says: The proxy reports the token name Jcoin.
  for:
  - notes
- id: supply
  call: '0x1f3a1377d6221a5951a857dfc25121c0e180ee8b'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: The proxy has outstanding token supply at the block.
  for:
  - notes
- id: permit
  source: '0x89214908203ece1dcd0873d3488a721bb9e84bf6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 49
  - 72
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: Permit checks expiry, consumes the owner's nonce and requires recovery to the owner before approval.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: votes
  source: '0x89214908203ece1dcd0873d3488a721bb9e84bf6'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 157
  - 184
  has: _delegate(signer, delegatee);
  says: Direct delegation uses the caller; signed delegation uses ECDSA recovery with expiry and nonce checks.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-state
  source: '0x89214908203ece1dcd0873d3488a721bb9e84bf6'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 191
  - 198
  has: $._delegatee[account] = delegatee;
  says: Both delegation paths update the same delegate and move the account's voting units.
  for:
  - evidence-2
- id: approve
  source: '0x89214908203ece1dcd0873d3488a721bb9e84bf6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 154
  - 158
  has: _approve(owner, spender, value);
  says: approve changes allowance for the caller without a signature.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allowance
  source: '0x89214908203ece1dcd0873d3488a721bb9e84bf6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 287
  - 320
  has: $._allowances[owner][spender] = value;
  says: The shared approval helper checks the two addresses and writes allowance.
  for:
  - evidence-1
- id: recover
  source: '0x89214908203ece1dcd0873d3488a721bb9e84bf6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 137
  - 172
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA uses the recovery precompile and reverts on a failed recovery.
  for:
  - action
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
- who: r-1f3a1377, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Jcoin proxy state matches the verified implementation, token metadata and supply. Permit and signed
    delegation retain direct counterparts, without mint-cap restrictions on these entries. PQ-19 INFORMATIONAL depends
    on holder migration; prepare direct approvals and delegation. No corrections.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned Jcoin proxy target and supply match the reviewed inheritance; permit and signed delegation retain direct equivalents without minting-cap guards."
  claims: "bed8a533bec88f97d93acb1f52d626273987662370b59436331c5a6b784f0be6"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned Jcoin proxy target and supply match the reviewed inheritance; permit and signed delegation retain direct equivalents without minting-cap guards."
  claims: "bed8a533bec88f97d93acb1f52d626273987662370b59436331c5a6b784f0be6"
related: []
---

## What happens

Jcoin uses ECDSA for permit and delegateBySig. Under EIP-8151, holders moving to real code lose these shortcuts but can still call approve and delegate directly. An EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x89214908203ece1dcd0873d3488a721bb9e84bf6#code) recovers the holder before setting an allowance; approve sets it for the caller.
- [delegateBySig and delegate](https://etherscan.io/address/0x89214908203ece1dcd0873d3488a721bb9e84bf6#code) change the same delegation state using the recovered signer or caller.

## Reviewer notes

### Mechanism

The proxy implementation slot points to Jcoin. Its permit checks the deadline, hashes the owner, spender, value and current nonce, recovers the owner with ECDSA, then sets allowance. delegateBySig checks expiry, recovers its account, checks and consumes that account's nonce, then delegates its voting units. Both use ECDSA.recover, which rejects a failed recovery; neither asks ERC-1271. EIP-8151 therefore rejects the signed shortcuts when their holder takes real code. approve and delegate use the caller instead and reach the same state updates. The proxy reports Jcoin and a total supply of 1000000000000000000000000000 at the block. No pause, sale phase or supply-cap condition gates these approval and delegation entry points. Supply caps apply to minting, not these calls.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 fallback: both signed entry points call ECDSA.recover without a contract-signature branch.
- Ruled out: Signature-only exit: direct approve and delegate remain available without recovery; this is a shortcut notice, not a locked-funds claim.
- Ruled out: Later rechecking: signatures are consumed in the same call that changes allowance or delegation, not stored for later settlement.
- Ruled out: Unused implementation: this reviewed address is the proxy, with its implementation read at the pinned block and a nonzero token supply.
- Ruled out: No replay is supplied by the dossier. No execution or sender-gas-limit result is claimed; ECDSA uses Solidity's ecrecover without an explicit fixed gas budget.
- Ruled out: Priced holdings do not establish absence of assets. No claim about assets held or ownership of those assets is made.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
