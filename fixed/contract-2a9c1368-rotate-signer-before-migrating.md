---
id: contract-2a9c1368-rotate-signer-before-migrating
format: 2
title: Bridge claims stop if its one owner key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the owner moves its account to real code, and the owner can install a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a9c1368349c503647078ec72784eb3cc71a9fcd'
  code: bytecode
  code_url: https://etherscan.io/address/0x2a9c1368349c503647078ec72784eb3cc71a9fcd#code
  proxy_of: '0x37409e3e85fff95edfd12511e53014a49153da5f'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9af7344721236dadcf794b259d9077128b90029a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Install a new owner set by an owner proposal before moving the owner's account to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x2a9c1368349c503647078ec72784eb3cc71a9fcd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x37409e3e85fff95edfd12511e53014a49153da5f'
  says: the proxy runs the implementation 0x37409e3e…
  for:
  - evidence-1
- id: ecrecover
  bytecode: '0x37409e3e85fff95edfd12511e53014a49153da5f'
  has: 82805260015afa
  says: the implementation calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: notowner
  bytecode: '0x37409e3e85fff95edfd12511e53014a49153da5f'
  has: 4c696e6b56323a207369676e6572206e6f74206f776e6572
  says: 'a recovered signer outside the owner set is rejected with ''LinkV2: signer not owner'''
  for:
  - evidence-1
  - justification
  - what
- id: ethfail
  bytecode: '0x37409e3e85fff95edfd12511e53014a49153da5f'
  has: 4c696e6b56323a20455448207472616e73666572206661696c6564
  says: 'the claim pays ETH (''LinkV2: ETH transfer failed'') beside its ERC-20 transfer'
  for:
  - what
- id: no1271
  bytecode: '0x37409e3e85fff95edfd12511e53014a49153da5f'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271legacy
  bytecode: '0x37409e3e85fff95edfd12511e53014a49153da5f'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: owners
  call: '0x2a9c1368349c503647078ec72784eb3cc71a9fcd'
  fn: getOwners()(address[])
  is:
  - '0x9af7344721236dadcf794b259d9077128b90029a'
  says: the owner set is one address
  for:
  - admin
  - evidence-2
  - what
- id: required
  call: '0x2a9c1368349c503647078ec72784eb3cc71a9fcd'
  fn: required_sigs()(uint256)
  is: 1
  says: one signature is required
  for:
  - admin
  - what
- id: ownereoa
  code: '0x9af7344721236dadcf794b259d9077128b90029a'
  is: empty
  says: the owner has no code at the block
  for:
  - justification
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2a9c1368349c503647078ec72784eb3cc71a9fcd'
  is: 0
  says: the proxy holds no ETH
  for:
  - what
- id: propose-ok
  call: '0x2a9c1368349c503647078ec72784eb3cc71a9fcd'
  data: '0x0eaff6a60000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x9af7344721236dadcf794b259d9077128b90029a'
  is: 0x
  says: the owner can propose a new owner set (one new owner, threshold 1, weight 1) by its own call
  for:
  - action
  - evidence-2
  - justification
- id: propose-other
  call: '0x2a9c1368349c503647078ec72784eb3cc71a9fcd'
  data: '0x0eaff6a60000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'LinkV2: not an owner'
  says: another account cannot propose it
  for:
  - evidence-2
- id: approve-gate
  call: '0x2a9c1368349c503647078ec72784eb3cc71a9fcd'
  data: '0x1c9f76b50000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'LinkV2: not an owner'
  says: approving a proposal is gated on the caller being an owner, not on a signature
  for:
  - action
  - evidence-2
  - justification
- id: execute-gate
  call: '0x2a9c1368349c503647078ec72784eb3cc71a9fcd'
  data: '0x1934e9560000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'LinkV2: not an owner'
  says: executing a proposal is gated on the caller being an owner
  for:
  - action
  - evidence-2
  - justification
- id: owners-write
  bytecode: '0x37409e3e85fff95edfd12511e53014a49153da5f'
  has: 4c696e6b56323a2071756f72756d206e6f742072656163686564
  says: 'execution checks the proposal''s quorum (''LinkV2: quorum not reached'') before it rewrites the owner set'
  for:
  - action
  - evidence-2
- id: upgrade-ok
  call: '0x2a9c1368349c503647078ec72784eb3cc71a9fcd'
  data: '0xc915fc9300000000000000000000000037409e3e85fff95edfd12511e53014a49153da5f'
  from: '0x9af7344721236dadcf794b259d9077128b90029a'
  is: 0x
  says: the owner can propose an upgrade
  for:
  - admin
- id: upgrade-other
  call: '0x2a9c1368349c503647078ec72784eb3cc71a9fcd'
  data: '0xc915fc9300000000000000000000000037409e3e85fff95edfd12511e53014a49153da5f'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'LinkV2: not an owner'
  says: another account cannot propose an upgrade
  for:
  - admin
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2a9c1368, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: To rotate-signer-before-migrating, INFORMATIONAL PQ-17: a bridge proxy whose claims need its one
    stored owner''s ECDSA signature; that owner can propose and install a new owner set itself. Author and refuter
    agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle it: implementation recovers via ecrecover and rejects non-owners, no ERC-1271; one EOA owner, threshold 1; owner proposal by own call replaces the owner set"
  claims: "93bd5f4bdf9334dca4ca2daa538e4d52c93ead60c540d49f020353d3c24a84a0"
related: []
---

## What happens

This bridge pays out claims in ETH or tokens when its owners sign them with ECDSA; it has one owner and needs one signature. If that owner's account takes real code, claims stop until a new owner set is installed; an EIP-7702 delegation keeps working. It holds no ETH at the block.

## Evidence

- Its [code](https://etherscan.io/address/0x2a9c1368349c503647078ec72784eb3cc71a9fcd#code) recovers each claim signature and rejects a signer outside the owner set.
- The [owner](https://etherscan.io/address/0x9af7344721236dadcf794b259d9077128b90029a) proposes, approves and executes a new owner set with its own transactions, not signatures.

## Reviewer notes

### Mechanism

The proxy delegates every call to its implementation. claim (selector 0x343685d1) builds a typed claim hash, adds the Ethereum Signed Message prefix, splits the signature bytes into 65-byte parts and recovers each through the ecrecover precompile with all gas; each recovered address must be marked in the owner mapping (slot 3), the signers must be sorted without duplicates, and their count must reach required_sigs. It then pays the recipient in ETH or by an ERC-20 transfer. There is no ERC-1271 path. Governance is by proposals that owners create, approve and execute by sending transactions themselves (the owner mapping is checked on the caller): one proposal kind (selector 0x0eaff6a6, owners, threshold, weights) replaces the owner array (slot 2), the owner mapping and the threshold when executed (selector 0x1934e956) after quorum and a deliberation period; another (proposeUpgrade) upgrades the implementation through upgradeToAndCall. At the block the set is one EOA, 0x9af7...029a (nonce 12, no code), with threshold 1; the bridge is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b appears in the implementation's code.
- Ruled out: signer-upgrade-only: the owner set is replaced by an owner proposal, not only by an upgrade (eth_call of the proposal from the owner succeeds; from another account it reverts 'not an owner').
- Ruled out: a fixed gas amount for the recovery: the precompile call passes GAS (60015afa).
- Ruled out: the owner already being a contract: the owner address has no code and nonce 12 at the block.
- Ruled out: the implementation 0x37409e3e85fff95edfd12511e53014a49153da5f on its own: its row was settled as not affected; this card covers the proxy's own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
