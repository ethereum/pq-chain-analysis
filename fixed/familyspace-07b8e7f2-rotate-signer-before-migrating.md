---
id: familyspace-07b8e7f2-rotate-signer-before-migrating
format: 2
title: FamilySpace owner must rotate its key before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; there is no ERC-1271 route at all.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x07b8e7f26fb37516614502908fed8abb7994055c"
  name: "FamilySpace"
  project:
  label:
  code: verified
  code_url: https://sourcify.dev/#/lookup/0x10c66f60adf0e747fa7c043e1a26f5cb32964314
  proxy_of: "0x10c66f60adf0e747fa7c043e1a26f5cb32964314"
  copies: 20
  family: "0x12b790962b3a83e7a0362f856ca14fde7b6a818ef92d7621c2fdcc8f1f8f89f2"
  upgradeable: "no"
  admin: "0xe0c39237dca5c9e9e8b6e931711105c066516adb"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Have the owner sign a ChangeOwner action (and the guardian co-sign it) to a new plain address before the
  owner's account takes real code.
evidence_level: source
checks:
- id: roles
  source: "0x10c66f60adf0e747fa7c043e1a26f5cb32964314"
  file: src/FamilySpace.sol
  lines: [423, 424]
  has: "if (_isSpend(kind) || kind == ActionKind.AddMember || kind == ActionKind.RemoveMember) return memberRole;\n        if (kind == ActionKind.ChangeOwner) return Role.Owner;"
  says: spends need a member's signature (the owner's without a guardian), and only the owner can change the owner
  for: [what, justification, notes]
- id: clone
  bytecode: "0x07b8e7f26fb37516614502908fed8abb7994055c"
  has: "7310c66f60adf0e747fa7c043e1a26f5cb329643145af4"
  says: the account is a clone that delegates every call to the FamilySpace implementation
  for: [proxy_of, name, what, upgradeable]
- id: initialized
  call: "0x07b8e7f26fb37516614502908fed8abb7994055c"
  fn: initialized()(bool)
  is: true
  says: the clone is initialized
  for: [what]
- id: owner-call
  call: "0x07b8e7f26fb37516614502908fed8abb7994055c"
  fn: owner()(address)
  is: "0xe0c39237dca5c9e9e8b6e931711105c066516adb"
  says: the wallet's owner is 0xe0c39237dca5c9e9e8b6e931711105c066516adb
  for: [what, evidence-1, admin]
- id: owner-code
  code: "0xe0c39237dca5c9e9e8b6e931711105c066516adb"
  is: empty
  says: the owner is a plain address
  for: [what, justification]
- id: owner-nonce
  nonce: "0xe0c39237dca5c9e9e8b6e931711105c066516adb"
  is: 0
  says: the owner has nonce 0
  for: [notes]
- id: guardian-set
  call: "0x07b8e7f26fb37516614502908fed8abb7994055c"
  fn: guardian()(address)
  is: "0xacfe9f5b2c59c60dde4a58f3dd535dc21a7a8ef0"
  says: a guardian is set, so a guardian co-signature is also required on most actions
  for: [action, notes]
- id: execute-src
  source: "0x10c66f60adf0e747fa7c043e1a26f5cb32964314"
  file: src/FamilySpace.sol
  line: 233
  has: "address signer = ECDSA.recover(digest, sig.r, sig.vs);"
  says: execute recovers the signer of a message with plain ECDSA, with no ERC-1271 call anywhere in this contract
  for: [what, evidence-1, justification]
- id: checksigner-src
  source: "0x10c66f60adf0e747fa7c043e1a26f5cb32964314"
  file: src/FamilySpace.sol
  line: 432
  has: "if (signer == owner) return;"
  says: a signer equal to the stored owner is accepted for every role
  for: [what, evidence-1]
- id: changeowner-src
  source: "0x10c66f60adf0e747fa7c043e1a26f5cb32964314"
  file: src/FamilySpace.sol
  line: 424
  has: "if (kind == ActionKind.ChangeOwner) return Role.Owner;"
  says: changing the owner itself needs the current owner's signature
  for: [action, evidence-2]
- id: changeowner-fn
  source: "0x10c66f60adf0e747fa7c043e1a26f5cb32964314"
  file: src/FamilySpace.sol
  line: 331
  has: "function _changeOwner(uint16 slot, address newOwner, bytes32[10] calldata siblings) internal {"
  says: a signed ChangeOwner action replaces the stored owner with any new address
  for: [action, evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #527)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute recovers the owner by ECDSA (line 233) with no ERC-1271 anywhere; ChangeOwner (lines 331, 424) lets the owner, with guardian co-signature, name a new plain owner."
  claims: "d1679bf49baf55f49f3962f31cacb0ac2f553ece82f96b03e9cc2a50f424ec8d"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner loses the wallet's funds and can send the transaction itself: execute (src/FamilySpace.sol:221-242) is open to any caller and accepts a recovered signer equal to the stored owner for every action (line 432), so the owner's own wallet vouches for its signature in the transaction it sends. The guardian co-signs as it does today (line 237), and the owner alone can start the guardian's removal and anyone completes it after 90 days (lines 410-412, 268-276). Native sends forward 100,000 gas (line 305), so no 2,300-gas lock."
related: []
---

## What happens

This FamilySpace wallet runs every action only when plain ECDSA recovers the signer: the owner, or a member with a
Merkle proof. There is no ERC-1271 route anywhere, and only the owner can name a new owner. If the owner takes real
code first, a wallet whose only member is the owner cannot spend.

## Evidence

- [execute](https://sourcify.dev/#/lookup/0x10c66f60adf0e747fa7c043e1a26f5cb32964314) recovers every signer with plain ECDSA; the contract never calls ERC-1271.
- [ChangeOwner](https://sourcify.dev/#/lookup/0x10c66f60adf0e747fa7c043e1a26f5cb32964314) lets the current owner (and, with a guardian set, its co-signature) replace itself with any new address.

## Reviewer notes

### Mechanism

The address is a 45-byte EIP-1167 clone of FamilySpace `0x10c66f60`, equivalent-source verified on Sourcify, and is
initialized (owner `0xe0c39237`, a plain address with nonce 0; a guardian `0xacfe9f5b` is also set). execute (line
233) recovers the message signer with `ECDSA.recover(digest, sig.r, sig.vs)`; _checkSigner (line 432) accepts that
recovery directly when it equals the stored owner, for every action kind, and additionally accepts a member's Merkle
proof for spends and membership changes while a guardian is set. Nowhere in the contract is a signer's code checked
or ERC-1271 called: the only route from a signature to authorization is `ecrecover`. Changing the owner itself
(_requiredRole for ActionKind.ChangeOwner, line 424; _changeOwner, line 331) needs the current owner's own signature
(and the guardian's co-signature, since one is set), and writes any new plain address into the owner slot. Under
EIP-8151, once the owner's account has real code, `ecrecover` returns no address, so no signature it produces is
accepted for `execute`, `replaceMemberRoot` or `ChangeOwner` itself, until a new owner is installed by an upgrade or
a fresh deployment.

### Checks

- Header facts at block 26,590,000; 20 clones of this family (post-snapshot rows, #527) run this implementation,
  none holding priced value; this is the family's first row, an initialized clone with one member (the owner itself,
  memberCount 1) and no pending guardian removal.
- Ruled out: an ERC-1271 fallback: the verified source's only cryptographic calls are `ECDSA.recover` and
  `ECDSA.tryRecover`; no `isValidSignature` selector or IERC1271 import exists in the file.
- A locked wallet: this parent's only member is its owner (memberCount 1), and the guardian cannot sign alone (a
  signer equal to the guardian is refused), so if the owner migrates first nothing can spend or change the owner.
  It holds nothing at the block; a family copy with other members keeps spending through them.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #530, family F17 of the post-snapshot rows).
- 2026-12-09: corrected on integration: the owner is the parent's only member and only the owner changes the owner,
  so an unprepared migration locks spends; impact funds-locked, not liveness.
