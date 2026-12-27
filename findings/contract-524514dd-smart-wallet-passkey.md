---
id: contract-524514dd-smart-wallet-passkey
format: 2
title: 'Smart wallet with a passkey admin owner a quantum attacker could forge'
status: confirmed
severity: MEDIUM
justification: 'A P-256 passkey owner is an admin of the wallet; its owners can add a post-quantum validator and remove it.'
category: classical-exposure
pattern: PQ-9
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x524514dd67ddd277777095db9c9eebd8320f715f"
  name:
  project: okx
  label:
  code: decompiled
  code_url: code/0x9488536b675798f1feac388d5b2bd6166b1b988f454673c5f990cc5fd9596b2e.sol
  proxy_of: "0x36d3cbd83961868398d056efbf50f5ce15528c0d"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Add an owner with a post-quantum validator, then remove the passkey and ECDSA owners.'
evidence_level: bytecode
checks:
- id: logic
  storage: '0x524514dd67ddd277777095db9c9eebd8320f715f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000036d3cbd83961868398d056efbf50f5ce15528c0d'
  says: 'the wallet is an ERC-1967 proxy to the unverified wallet logic'
  for:
  - what
  - whose
- id: vdisp
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: '5f5f196001600160a01b03871601611cee57611ce785858585612e5056'
  says: 'the logic takes validator 1 as ECDSA; any other validator is a P-256 branch or an outside validator contract (pc 0x1cca)'
  for:
  - what
  - evidence-1
- id: vsel
  selector: '0x47f00fd16ccfdcec08617373f524a5e68ac8a29a'
  fn: 'validateSignature(bytes32,bytes32,bytes)'
  says: 'the outside validator implements validateSignature(bytes32,bytes32,bytes), the call the wallet makes to it'
  for:
  - evidence-1
  - what
- id: vimpl
  storage: '0xa9215f1afa5e2a5bb924f53186934b5da3459fe8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000047f00fd16ccfdcec08617373f524a5e68ac8a29a'
  says: 'the outside validator is an ERC-1967 proxy to unverified code'
  for:
  - evidence-1
  - notes
- id: vp
  bytecode: '0x47f00fd16ccfdcec08617373f524a5e68ac8a29a'
  has: 'ffffffff00000001000000000000000000000000ffffffffffffffffffffffff'
  says: 'the validator code carries the P-256 field prime'
  for:
  - evidence-1
  - what
- id: vn
  bytecode: '0x47f00fd16ccfdcec08617373f524a5e68ac8a29a'
  has: 'ffffffff00000000ffffffffffffffffbce6faada7179e84f3b9cac2fc632551'
  says: 'the validator code carries the P-256 group order'
  for:
  - evidence-1
  - what
- id: vg
  bytecode: '0x47f00fd16ccfdcec08617373f524a5e68ac8a29a'
  has: '6b17d1f2e12c4247f8bce6e563a440f277037d812deb33a0f4a13945d898c296'
  says: 'the validator code carries the P-256 generator x coordinate'
  for:
  - evidence-1
- id: added
  logs: '0x524514dd67ddd277777095db9c9eebd8320f715f'
  topic: '0xa4715788e87597f0794c5c3d35a25a5357d7ed7eb7f09f1ca1270964a44b6e36'
  from: 25728508
  to: 25728508
  has: '3a3783c34c4143bb1f015f0eb5af7202e42006f7294582a3486c5969eeb0b9cf000000000000000000000000a9215f1afa5e2a5bb924f53186934b5da3459fe80000000000000100'
  says: 'the wallet emitted OwnerAdded for this key hash with the outside validator and admin settings when it was created'
  for:
  - evidence-2
- id: createtx
  tx: '0x08d8d97d83933b93d8d6ecda19708af9d642a2131a5be5176cde8bef87010894'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: True
  says: 'the user operation that created the wallet, added the owner and carried the passkey assertion succeeded'
  for:
  - evidence-2
  - notes
- id: settings
  call: '0x524514dd67ddd277777095db9c9eebd8320f715f'
  fn: 'getOwnerSettings(bytes32)(address,address,uint40,bool,bool)'
  args:
  - '0x3a3783c34c4143bb1f015f0eb5af7202e42006f7294582a3486c5969eeb0b9cf'
  is:
  - '0xa9215f1afa5e2a5bb924f53186934b5da3459fe8'
  - '0x0000000000000000000000000000000000000000'
  - 0
  - True
  - False
  says: 'at the block the owner uses the outside validator, has no hook or expiry, is an admin and is not expired'
  for:
  - evidence-3
  - justification
  - what
- id: count
  call: '0x524514dd67ddd277777095db9c9eebd8320f715f'
  fn: 'ownerCount()(uint256)'
  is: '2'
  says: 'the wallet has two owners'
  for:
  - evidence-3
  - notes
- id: vreg
  call: '0xa9215f1afa5e2a5bb924f53186934b5da3459fe8'
  data: '0xa88fadd7000000000000000000000000524514dd67ddd277777095db9c9eebd8320f715f'
  is: '0x000000000000000000000000583c80c863d7e93c86ffd7d6a176e8289c9de1ba'
  says: 'the outside validator has this wallet registered, paired with an address'
  for:
  - notes
- id: vowner
  call: '0xa9215f1afa5e2a5bb924f53186934b5da3459fe8'
  fn: 'owner()(address)'
  is: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  says: 'the outside validator has an owner, who can upgrade it'
  for:
  - notes
  - justification
- id: project-app
  ref: 'https://github.com/okx/Wallet-Release/blob/5e957c3b3bb3df152eda795cc839895769f96543/src/consts.ts'
  says: 'OKX''s own repository maps ANDROID_PACKAGE_NAME to com.okinc.okex.gp, the package the creating assertion names as its origin'
  for: [project]
- id: passkey-count
  ref: https://github.com/ethereum/pq-chain-analysis/blob/091c79b4044f740e02ae6e004f7050a8e82213e9/passkey-owners/README.md
  says: "111,170 accounts on this logic added a built-in passkey owner, each as an admin; 20 of 20 sampled still have it"
  for: [notes]
- id: remove-self
  call: "0x524514dd67ddd277777095db9c9eebd8320f715f"
  fn: removeOwner(bytes32)()
  args: ["0x3a3783c34c4143bb1f015f0eb5af7202e42006f7294582a3486c5969eeb0b9cf"]
  from: "0x524514dd67ddd277777095db9c9eebd8320f715f"
  is: "0x"
  says: "the wallet itself can remove the passkey owner"
  for: [action, justification]
- id: add-selector
  selector: "0x36d3cbd83961868398d056efbf50f5ce15528c0d"
  fn: addOwner(bytes32,address,uint256)
  says: "the logic has addOwner, which takes a key hash, its validator and its settings"
  for: [action, justification]
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at block 26,588,000 and the mechanism is backed by them: the wallet is an ERC-1967 proxy to the unverified logic, the disputed owner is an admin with an outside validator that carries the P-256 curve, the owner was added in the creating user operation whose only assertion is the passkey, and a second ECDSA admin owner exists. The count question is left open with what was tried and is stated not to change the rating."
  claims: "f8c0d9fb277ab4b3dc545f8d3c2b9884dcf3a88e334bb3e79416761c561474ac"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A passkey owner is an admin and its P-256 validator accepts the passkey alone; the wallet can remove it and add another validator. MEDIUM, one wallet. Every check re-ran."
  claims: "d81bd1c50aac4cfd46fad009d2b21a682f2f21e8c244679c232cae047d4911a7"
related: []
---

## What happens

This wallet runs a user operation any one owner signs. Its admin owner is a passkey, checked by an outside validator with P-256 code that accepts the passkey alone: the creating user operation carried no other signature. A quantum attacker who derives its private key signs for the wallet.

## Evidence

- The [wallet logic](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) hands an owner's signature to the owner's validator; this owner's [validator](https://etherscan.io/address/0x47f00fd16ccfdcec08617373f524a5e68ac8a29a#code) carries P-256 curve code.
- The [user operation that created the wallet](https://etherscan.io/tx/0x08d8d97d83933b93d8d6ecda19708af9d642a2131a5be5176cde8bef87010894) added this owner as an admin with that validator.
- The [wallet](https://etherscan.io/address/0x524514dd67ddd277777095db9c9eebd8320f715f) still lists the owner as an admin with that validator and no expiry.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to unverified wallet logic 0x36d3cbd8… (eip712Domain SmartWallet 1.0.0). Owners are key hashes with a validator each: 1 built-in ECDSA, 2 a built-in passkey check, any other address an outside validator's validateSignature(keyHash, hash, data). Owner 0x3a3783c3… was added as an admin with outside validator 0xa9215f1a…, an ERC-1967 proxy to unverified 0x47f00fd1… that carries the P-256 prime, order and generator. That validateSignature is a view function; its decompile checks the caller's registration and the key hash and verifies the assertion with no external call, so the paired address takes no part, and the creating user operation's only signature was the passkey assertion: the passkey alone authorizes the wallet. The assertion's clientDataJSON names origin "android:apk-key-hash:…" with package com.okinc.okex.gp, OKX's Android app (project-app). The second owner (0x65a86a86…d6d21) uses the built-in ECDSA validator and is an admin too. Owners are added and removed only by the wallet, through a signed user operation.

### Checks

- The creating transaction's input (handleOps on EntryPoint v0.7) holds a user-operation signature with a WebAuthn assertion (type webauthn.get, an Android app origin, package com.okinc.okex.gp) whose 64-byte point is on P-256 with keccak256(x, y) equal to the owner's key hash, computed locally, plus a 65-byte ECDSA signature.
- Replaying validateUserOp by eth_call from the EntryPoint failed; the reason was not found.
- The validator read in full (2026-12-09, for #852): the passkey alone authorized the wallet's creation. Project (2026-12-09): OKX's repository maps ANDROID_PACKAGE_NAME to com.okinc.okex.gp; project set to okx.
- Sampled: the 96 accounts on this logic holding $1,000 or more at block 26,438,999. Only this one has an owner besides its own key; none of those 96 uses the built-in passkey validator. Value at block 26,588,000: $2 (about $1,000 at 26,438,999); logic and validator not verified.

- Counted over the whole logic to block 26,718,206: of 113,273 accounts that logged an owner, 111,170 added one with the built-in passkey validator and 2,097 one with this wallet's outside validator, all as admins. Of 20 with a built-in passkey, picked at random, all still list it as an admin. So this wallet's exposure is common on the logic, not an exception; what the others hold was not read.

### History

- 2026-12-09: filed from a scan of this logic's accounts for passkey owners; scaffolded at block 26,588,000; a second reading (#338) left the validator's acceptance open.
- 2026-12-09: checked for #852 by parithosh: closed the validator and team questions; the count question stays open.
- 2026-12-11: for #1019 the card is settled on its own facts, which hold..
- 2026-12-27: question answered: about 111,000 accounts on this logic have an admin passkey owner. Confirmed at MEDIUM, for this wallet.
