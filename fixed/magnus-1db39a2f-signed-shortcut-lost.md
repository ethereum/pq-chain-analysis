---
id: magnus-1db39a2f-signed-shortcut-lost
format: 2
title: MAGNUS holders lose permit when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Migrating holders lose signed approvals, but can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1db39a2f4409906f6056e6f3cee4b195d42f84d1'
  name: MAGNUS
  code: verified
  code_url: https://etherscan.io/address/0x4b952c40d1d8b2f37a0947f556df5988984aaf7f#code
  proxy_of: '0x4b952c40d1d8b2f37a0947f556df5988984aaf7f'
  copies: 4
  family: b2ec7417667e5a62331563a272042346
  upgradeable: 'yes'
  admin: '0xf33aa7e9edde437d4d87ae1cb0a978fe80daf9e2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to prepare direct approve calls before migrating their accounts to real code.
evidence_level: source
checks:
- id: implementation
  storage: '0x1db39a2f4409906f6056e6f3cee4b195d42f84d1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004b952c40d1d8b2f37a0947f556df5988984aaf7f'
  says: The proxy uses the reviewed implementation.
  for:
  - evidence-1
- id: name
  call: '0x1db39a2f4409906f6056e6f3cee4b195d42f84d1'
  fn: name()(string)
  is: MAGNUS
  says: The proxy reports the token name MAGNUS.
  for:
  - what
- id: supply
  call: '0x1db39a2f4409906f6056e6f3cee4b195d42f84d1'
  fn: totalSupply()(uint256)
  is: 0
  says: Token supply is zero at the block.
  for:
  - what
- id: pause
  call: '0x1db39a2f4409906f6056e6f3cee4b195d42f84d1'
  fn: paused()(bool)
  is: false
  says: The token is not paused at the block.
  for:
  - notes
- id: inheritance
  source: '0x4b952c40d1d8b2f37a0947f556df5988984aaf7f'
  file: src/MAGNUS.sol
  lines:
  - 12
  - 55
  has: ERC20PermitUpgradeable
  says: MAGNUS inherits permit and approve without overriding either; mint is role restricted and the pause override
    affects _update.
  for:
  - evidence-2
- id: permit
  source: '0x4b952c40d1d8b2f37a0947f556df5988984aaf7f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 47
  - 70
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit checks deadline, hashes the nonce-bearing permit, requires the recovered holder and sets the allowance.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x4b952c40d1d8b2f37a0947f556df5988984aaf7f'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 143
  - 164
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA uses ecrecover and rejects failed recovery, without a contract-signature fallback.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x4b952c40d1d8b2f37a0947f556df5988984aaf7f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance without signature recovery.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance
  source: '0x4b952c40d1d8b2f37a0947f556df5988984aaf7f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 297
  - 309
  has: $._allowances[owner][spender] = value;
  says: Approval checks nonzero owner and spender and writes the allowance without a balance or pause guard.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: context
  source: '0x4b952c40d1d8b2f37a0947f556df5988984aaf7f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/ContextUpgradeable.sol
  lines:
  - 23
  - 25
  has: return msg.sender;
  says: The approval caller is msg.sender.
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
- who: r-1db39a2f, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: The MAGNUS proxy uses the checked implementation with inherited permit and direct approve. Approval
    creation has no supply or pause guard, and zero supply is disclosed without assuming mint availability. PQ-19
    INFORMATIONAL depends on holder migration; prepare direct approvals. No corrections.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned proxy target and metadata match MAGNUS; inherited permit and direct approve share an allowance writer that has no supply or pause guard."
  claims: "571837f164196bd3da894d0c65c59c5927ebe74e87fd51f0a5b530a1c529fe42"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned proxy target and metadata match MAGNUS; inherited permit and direct approve share an allowance writer that has no supply or pause guard."
  claims: "571837f164196bd3da894d0c65c59c5927ebe74e87fd51f0a5b530a1c529fe42"
related: []
---

## What happens

MAGNUS accepts signed allowances through permit, though its token supply is zero at the block. Under EIP-8151, holders whose accounts take real code lose permit but retain direct approve; EIP-7702 delegations still recover.

## Evidence

- [permit](https://etherscan.io/address/0x4b952c40d1d8b2f37a0947f556df5988984aaf7f#code) recovers the holder and sets the allowance.
- [approve](https://etherscan.io/address/0x4b952c40d1d8b2f37a0947f556df5988984aaf7f#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

The proxy points to MAGNUS, which inherits ERC20PermitUpgradeable without overriding permit or approve. permit checks its deadline, consumes the holder nonce, hashes the typed permit and recovers the holder through ECDSA, then calls _approve. EIP-8151 rejecting a holder with real code prevents that approval. Direct approve uses msg.sender and the same allowance update. Nonzero owner and spender are required; neither approval route checks balances or paused state. The proxy reports MAGNUS, totalSupply 0 and paused false at the block. No existing supply or recent use is assumed. mint is restricted to MINTER_ROLE; this notice does not assume who can mint.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: The reviewed address is the proxy, not the implementation; its implementation slot matches the verified code cited.
- Ruled out: No ERC-1271 branch occurs in permit; MAGNUS does not override its inherited signature or direct-approval paths.
- Ruled out: The pause hook affects _update rather than _approve. Supply is not a permit guard. No fixed-gas recovery or replay result is claimed. The dossier contains no replay record.
- Ruled out: The signature sets an allowance in the same call; the direct approval alternative makes this a migration notice, not a later recheck claim.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
