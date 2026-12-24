---
id: accountpositionmanager-cc3c95a8-fixed-signer
format: 2
title: Position manager opens no new positions once its owner moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code, and no function can replace the owner key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc3c95a8221c677894d89ce8bd3f9619067e18ad'
  name: AccountPositionManager
  project: optimex
  code: verified
  code_url: https://etherscan.io/address/0x5d59d3dac8fa1f3c291ff29b7a7ce7300578cd32#code
  proxy_of: '0x5d59d3dac8fa1f3c291ff29b7a7ce7300578cd32'
  copies: 1
  upgradeable: 'no'
  admin: '0xcb2ca82c7bb8a975833c7d9e4b394cce70783d38'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Open the wanted positions before the owner's account takes real code, or have that account send supply itself
  and vouch in it.
evidence_level: source
checks:
- id: optimex
  source: '0xcc3c95a8221c677894d89ce8bd3f9619067e18ad'
  file: contracts/AccountPositionManager.sol
  line: 16
  has: within the Optimex protocol
  says: the verified source names the Optimex protocol
  for:
  - project
  - what
- id: setauth
  source: '0xcc3c95a8221c677894d89ce8bd3f9619067e18ad'
  file: contracts/AccountPositionManager.sol
  lines:
  - 179
  - 191
  has: _verifySetAuthSig(
  says: a position with no authorizer is opened only if the signature checks against owner, else InvalidOwnerSig
  for:
  - evidence-1
  - what
- id: recover
  source: '0xcc3c95a8221c677894d89ce8bd3f9619067e18ad'
  file: contracts/utils/AccountPositionManagerSigner.sol
  line: 67
  has: isValid = hash.recover(signature) == signer;
  says: the owner's signature is checked by ECDSA recovery compared with the owner address
  for:
  - evidence-1
  - justification
  - what
- id: owner-set
  source: '0xcc3c95a8221c677894d89ce8bd3f9619067e18ad'
  file: contracts/AccountPositionManager.sol
  line: 108
  has: owner = initOwner;
  says: owner is written in initialize
  for:
  - evidence-1
  - justification
  - what
- id: owner-fixed
  source: '0xcc3c95a8221c677894d89ce8bd3f9619067e18ad'
  file: contracts/AccountPositionManager.sol
  lines:
  - 42
  - 44
  has: This address is set when the APM is initialized and cannot be changed
  says: the owner cannot be changed after initialization
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xcc3c95a8221c677894d89ce8bd3f9619067e18ad'
  fn: owner()(address)
  args: []
  is: '0xcb2ca82c7bb8a975833c7d9e4b394cce70783d38'
  says: the owner at the block
  for:
  - evidence-2
- id: owner-code
  code: '0xcb2ca82c7bb8a975833c7d9e4b394cce70783d38'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0xcb2ca82c7bb8a975833c7d9e4b394cce70783d38'
  is: 0
  says: the owner has sent no transaction
  for:
  - evidence-2
- id: paused
  call: '0x8227b3e07cd3136516aac5a56d20a1e4b4516e8b'
  fn: paused()(bool)
  args: []
  is: false
  says: the manager's MorphoManagement contract is not paused
  for:
  - evidence-2
- id: mgmt
  call: '0xcc3c95a8221c677894d89ce8bd3f9619067e18ad'
  fn: management()(address)
  args: []
  is: '0x8227b3e07cd3136516aac5a56d20a1e4b4516e8b'
  says: the manager's MorphoManagement contract
  for:
  - notes
- id: valid
  call: '0x8227b3e07cd3136516aac5a56d20a1e4b4516e8b'
  data: '0xd473dd6b000000000000000000000000cc3c95a8221c677894d89ce8bd3f9619067e18ad'
  is: 0x
  says: validateAPM accepts this address as a valid manager (no revert)
  for:
  - notes
- id: obtc
  call: '0x9f14f9f28c73a702cdf5887f97ff40cad25dfc10'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcc3c95a8221c677894d89ce8bd3f9619067e18ad'
  is: 0
  says: the manager holds no oBTC, the protocol's collateral token
  for:
  - notes
- id: setauth-revert
  source: '0xcc3c95a8221c677894d89ce8bd3f9619067e18ad'
  file: contracts/AccountPositionManager.sol
  lines:
  - 179
  - 191
  has: ErrorLib.InvalidOwnerSig()
  says: a new position's supply checks the owner's signature at the time supply runs, else reverts
  for:
  - action
- id: supply-no-gate
  source: '0xcc3c95a8221c677894d89ce8bd3f9619067e18ad'
  file: contracts/AccountPositionManager.sol
  line: 165
  has: ) external whenAvailable(positionId) nonReentrant {
  says: 'supply has no caller gate: anyone, the owner included, can send it'
  for:
  - action
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cc3c95a8, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: signing positions before migrating does not help, because the owner''s signature is recovered
    when supply runs; the card should say open (submit supply for) the positions before migrating, or have the owner''s
    wallet vouch in a supply transaction it sends itself (supply has no caller gate). (the card was edited after
    this answer)'
- who: reader-200, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Optimex AccountPositionManager clone: a new position''s supply recovers the owner''s ECDSA signature
    and reverts unless it is the owner written once in initialize, with no setter or upgrade. PQ-17 INFORMATIONAL
    notice, covered by the vouch (no unfixed): the owner is the one who loses and supply has no caller gate, so
    the owner''s account can send supply and vouch in it; refuter agreed. Reader correction per the refuter: the
    action no longer says to sign positions in advance (the signature is checked when supply runs); it says to open
    them before migrating or to send supply from the owner''s account and vouch. Candidate on its questions (owner
    and authorizer holders, use).'
- who: "reader-200"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each claim rests on a passing check: owner set once in initialize, supply recovers the owner and has no caller gate, owner without code, not paused."
  claims: "9e621bd068a4821560c64be938cd8950511ce369076bd26dd4e840af36b13c2a"
related: []
---

## What happens

This Optimex position manager opens a new lending position only with an ECDSA signature of its owner, a key set once at creation that no function replaces. If the owner's account takes real code, new positions stop; an EIP-7702 delegation keeps working.

## Evidence

- [supply](https://etherscan.io/address/0xcc3c95a8221c677894d89ce8bd3f9619067e18ad#code) opens a position only when the owner's ECDSA signature recovers to the owner set in initialize.
- [The owner](https://etherscan.io/address/0xcb2ca82c7bb8a975833c7d9e4b394cce70783d38) is an account with no code that has sent no transaction; the manager's protocol is not paused.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of AccountPositionManager, initialized by its MorphoManagement contract, which accepts it as a valid manager. supply opens a position the first time it is called for a position id: _verifySetAuthSig recovers the owner's EIP-712 SetAuthorizer signature with OpenZeppelin ECDSA and compares it with owner, then stores the authorizer and market for the position. owner is written only in initialize, and the clone's code has no setter and no upgrade path. supply has no caller check, so anyone may submit it. Later supply, borrow, withdraw and claim on a position check the signature of that position's authorizer, set once on opening and never replaced; repay needs no signature, and forceClose is open to the protocol's liquidator role. At the block the protocol is not paused, the owner is an account with no code and no transactions, and the manager holds no oBTC.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an owner with code: the signer check is a plain ECDSA recovery compared with the owner (signer contract, line 67).
- Ruled out: a fixed gas amount or anything that fails with nobody migrating: the recovery is OpenZeppelin ECDSA, which forwards all gas.
- Ruled out: a way to replace the owner: owner is written only in initialize (line 108), and the clone points to code with no upgrade function.
- Ruled out: an unused implementation: this address is an initialized clone with its own owner, and MorphoManagement's validateAPM accepts it at the block.
- Ruled out: the per-position authorizer keys are a second fixed signer on this code (withdraw, borrow, claim); who holds them needs logs and is a question below.

### Questions

- Which authorizers has this manager set (its AuthorizerSet events), and who holds them? Each is fixed for its position and signs withdraw, borrow and claim; if it is an Optimex service key, users who need a withdrawal cannot make it vouch.
- Is the owner 0xcb2ca82c7bb8a975833c7d9e4b394cce70783d38 the manager's user or a key Optimex holds? It is not the address of the stored public key (that key's address is 0xffa1c26b631b530d3ba776c73c80d4f5ed4939ed), and it has sent no transaction.
- Has this manager ever opened a position? Its positions in Morpho are keyed by position ids that only its logs list.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
