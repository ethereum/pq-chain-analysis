---
id: vault-1ee1a169-signed-shortcut-lost
format: 2
title: Vault share permits stop for holders migrating to real code
status: confirmed
severity: INFORMATIONAL
justification: Migrating holders lose signed approvals, but can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ee1a16902e71cef4ddbaf0b12fca793ebf63645'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0x752bd98d8c559b3dec00d254a7f476e02aed2a2b#code
  proxy_of: '0x752bd98d8c559b3dec00d254a7f476e02aed2a2b'
  copies: 5
  family: 0d0719496c93b2345ded1f34ceeba28e
  upgradeable: 'no'
  admin: '0x9348927981c77290e31cffae362e603cbe441fa9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to switch from permit to direct approve before moving their accounts to real code.
evidence_level: source
checks:
- id: inherit
  source: '0x752bd98d8c559b3dec00d254a7f476e02aed2a2b'
  file: src/Vault.sol
  line: 34
  has: contract Vault is ERC20, ReentrancyGuard, OwnableRoles
  says: Vault inherits ERC20 approval functions
  for:
  - what
- id: permit
  source: '0x752bd98d8c559b3dec00d254a7f476e02aed2a2b'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 389
  - 469
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: Permit checks deadline and holder recovery, then updates nonce and allowance without ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x752bd98d8c559b3dec00d254a7f476e02aed2a2b'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 183
  - 209
  has: sstore(keccak256(0x0c, 0x34), amount)
  says: Direct approve stores the caller's allowance without signature verification
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit2
  source: '0x752bd98d8c559b3dec00d254a7f476e02aed2a2b'
  file: src/Vault.sol
  lines:
  - 213
  - 216
  has: return false;
  says: Vault disables automatic Permit2 infinite allowance
  for:
  - notes
- id: clone
  bytecode: '0x1ee1a16902e71cef4ddbaf0b12fca793ebf63645'
  has: 363d3d373d3d3d363d73752bd98d8c559b3dec00d254a7f476e02aed2a2b5af43d82803e903d91602b57fd5bf3
  says: The runtime delegates to the verified Vault implementation
  for:
  - evidence-2
- id: name
  call: '0x1ee1a16902e71cef4ddbaf0b12fca793ebf63645'
  fn: name()(string)
  is: Kaname USDC Balanced
  says: The proxy reports its own configured share name
  for:
  - notes
- id: supply
  call: '0x1ee1a16902e71cef4ddbaf0b12fca793ebf63645'
  fn: totalSupply()(uint256)
  is: 0
  says: The vault reports zero share supply, not a statement about assets held
  for:
  - evidence-2
  - what
- id: direct
  call: '0x1ee1a16902e71cef4ddbaf0b12fca793ebf63645'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x0000000000000000000000000000000000000002'
  is: true
  says: A read-only direct approval succeeds at the pinned block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1ee1a169, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: The named vault clone inherits permit beside direct approve, with the Permit2 special case disabled
    for both. Zero shares do not gate allowance creation and establish nothing about assets held. PQ-19 INFORMATIONAL
    depends on holder migration; prepare direct approvals. Author and refuter agree; no corrections.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned clone target and metadata match Vault; inherited permit and approve write allowances without share-supply gates, and the Permit2 override applies to both."
  claims: "952928ea082e8bed3cd73a18bef734e40d8fa99cfe26d888219ef1a56dfa59c3"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned clone target and metadata match Vault; inherited permit and approve write allowances without share-supply gates, and the Permit2 override applies to both."
  claims: "952928ea082e8bed3cd73a18bef734e40d8fa99cfe26d888219ef1a56dfa59c3"
related: []
---

## What happens

This vault accepts signed share approvals through permit. Under EIP-8151, holders moving to real code lose permit but retain direct approve; EIP-7702 delegations remain compatible. Its share supply is zero at the snapshot.

## Evidence

- [Permit](https://etherscan.io/address/0x752bd98d8c559b3dec00d254a7f476e02aed2a2b#code) recovers the holder and writes the allowance; approve writes the caller's allowance without a signature.
- The [vault](https://etherscan.io/address/0x1ee1a16902e71cef4ddbaf0b12fca793ebf63645#code) delegates to this implementation and reports zero share supply.

## Reviewer notes

### Mechanism

The clone delegates to Vault, which inherits Solady ERC20 without overriding permit or approve. Permit checks the deadline and current nonce, builds its domain using name, chain ID and this address, then calls precompile 1 with gas(). It compares recovery with the holder, increments the nonce and writes allowance. ERC-1271 is not called. Direct approve writes the caller's allowance without recovery. The Vault override disables automatic Permit2 allowance. Permit and approve have no vault shutdown, deposit limit or balance guard. The proxy reports name Kaname USDC Balanced and zero totalSupply at the pinned block; this does not establish absence of underlying or other assets.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: ERC-1271 fallback: the complete inherited permit body has none.
- Ruled out: Fixed recovery gas: permit uses gas(), not a literal budget. The dossier contains no replay establishing a sender-gas failure.
- Ruled out: Unused implementation: this row is a 45-byte clone, and its own name read returns Kaname USDC Balanced.
- Ruled out: Closed approval path: neither approval function checks vault shutdown or share supply; a direct approve eth_call returns true at the block.
- Ruled out: Later settlement: permit sets allowance in the same call; holders can replace that allowance through approve. No claim about asset balances or withdrawal availability is made.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
