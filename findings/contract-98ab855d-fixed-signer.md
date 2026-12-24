---
id: contract-98ab855d-fixed-signer
format: 2
title: OKX CEX Wallet links stop if their shared ECDSA key takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, wallet users lose the new owner key and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x98ab855dac8dcc24e47f1f5dbf68561ce412dc40'
  project: okx
  code: bytecode
  code_url: https://etherscan.io/address/0x98ab855dac8dcc24e47f1f5dbf68561ce412dc40#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the shared ECDSA key's account free of real code, or first link wallets to new clones bound to a new
  key.
evidence_level: bytecode
checks:
- id: e98
  bytecode: '0x98ab855dac8dcc24e47f1f5dbf68561ce412dc40'
  has: 60019060a0016020604051602081039080840390855afa
  says: the validator calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: vtrue
  call: '0x98ab855dac8dcc24e47f1f5dbf68561ce412dc40'
  data: '0x8d75716e000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000218af4391ed1ad7a784a7f4c8f01f7cd72e4da69c1591e2c0fe4791007ef118bf000000000000000000000000000000000000000000000000000000006afd07ba000000000000000000000000000000000000000000000000000000000000000100000000000000000000000073026d7c59bc54cfb00c878ae9d8ab895048b67e00000000000000000000000098ab855dac8dcc24e47f1f5dbf68561ce412dc40ac03cb8108eeaa623c69e0fc5e590d7ad0aed4856346aaeaf871a8d2db7b63f400000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041cc27c8b16d65982f40a7d5e623bb4425bfc4f2aec699b00b3476be1c88c279084d14f4a4657c0533d3f76490129d22051e04fe16ad3c1ae0fb76674572bf56b31b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the validator accepts the signature and credential that transaction carried
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  call: '0x0000000000000000000000000000000000000001'
  data: '0x748048a1813553b20601f47b68886bc9037e1465c331f90b92b93ab2c0f409fe000000000000000000000000000000000000000000000000000000000000001bcc27c8b16d65982f40a7d5e623bb4425bfc4f2aec699b00b3476be1c88c279084d14f4a4657c0533d3f76490129d22051e04fe16ad3c1ae0fb76674572bf56b3'
  is: '0x00000000000000000000000052e6e54053a89af28a7c4017a147d423b46860b6'
  says: that signature recovers 0x52e6e540...60b6
  for:
  - evidence-2
  - what
- id: sknonce
  nonce: '0x52e6e54053a89af28a7c4017a147d423b46860b6'
  is: 0
  says: the recovered key has nonce 0
  for:
  - evidence-2
- id: skcode
  code: '0x52e6e54053a89af28a7c4017a147d423b46860b6'
  is: empty
  says: the recovered key's account has no code
  for:
  - justification
  - what
- id: cbind
  call: '0x4b75ebd8a63d4832d3028dca4636520a3e2cfd5f'
  data: '0xb8fdeadf'
  is: '0x801263bf0ba5a6f606286d91dd77e7fed243ec5453f2398cf6b2ccc628984d21'
  says: the clone stores one hash of its credential ids and validators
  for:
  - notes
- id: cfn
  call: '0x4b75ebd8a63d4832d3028dca4636520a3e2cfd5f'
  data: '0xb0c4e825000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000021dee83d19ceafc039323f4034780f567bad3d4bb508e86ffcfc62777cd00cf39ac03cb8108eeaa623c69e0fc5e590d7ad0aed4856346aaeaf871a8d2db7b63f40000000000000000000000000000000000000000000000000000000000000002000000000000000000000000ea93c8d93b053ba360dd720986147559f5550b3800000000000000000000000098ab855dac8dcc24e47f1f5dbf68561ce412dc40'
  is: '0x801263bf0ba5a6f606286d91dd77e7fed243ec5453f2398cf6b2ccc628984d21'
  says: that hash binds this validator with credential 0xac03cb81...63f4
  for:
  - evidence-2
  - what
  - whose
- id: reinit
  call: '0x4b75ebd8a63d4832d3028dca4636520a3e2cfd5f'
  data: '0x0e687a02000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf92ee8a9'
  says: the clone refuses to be set up again (InvalidInitialization)
  for:
  - action
  - justification
  - what
- id: cimpl
  bytecode: '0x4b75ebd8a63d4832d3028dca4636520a3e2cfd5f'
  has: d8f8b2eb6f6f72a9e432f6396d4fd636805cb8b1
  says: the clone runs the clone implementation 0xd8f8b2eb...b8b1
  for:
  - notes
- id: cloop
  bytecode: '0xd8f8b2eb6f6f72a9e432f6396d4fd636805cb8b1'
  has: 80610551576040517f8baa579f00000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b50600101610395
  says: the clone reverts InvalidSignature unless each bound validator returns true
  for:
  - what
- id: cadd
  bytecode: '0xd8f8b2eb6f6f72a9e432f6396d4fd636805cb8b1'
  has: 7f7935e145
  says: the clone builds an addOwner call for the wallet
  for:
  - what
  - whose
- id: tx
  tx: '0xe094d82dfa6fa65a0f44937cd59a62ae1feb5fb737aeaa984a485ffa33f86043'
  to: '0x6f714629052538051c41d5965369bec0eea594e3'
  ok: true
  says: the transaction through the clone's router succeeded
  for:
  - evidence-2
  - justification
  - notes
  - what
- id: olog
  logs: '0x73026d7c59bc54cfb00c878ae9d8ab895048b67e'
  topic: '0xa4715788e87597f0794c5c3d35a25a5357d7ed7eb7f09f1ca1270964a44b6e36'
  from: 26438885
  to: 26438885
  count: 1
  has: 18af4391ed1ad7a784a7f4c8f01f7cd72e4da69c1591e2c0fe4791007ef118bf
  says: the smart wallet logged OwnerAdded for the new owner in that block
  for:
  - evidence-2
  - what
  - whose
- id: lg1
  logs: '0x6f714629052538051c41d5965369bec0eea594e3'
  topic: '0x10d6845efff7bdf83603fddeadc65af44cea45ef172a96a4c72315fbc302c9e5'
  from: 26437116
  to: 26437116
  count: 1
  has: ac03cb8108eeaa623c69e0fc5e590d7ad0aed4856346aaeaf871a8d2db7b63f4
  says: a clone created at block 26,437,116 binds credential 0xac03cb81...63f4
  for:
  - action
  - evidence-3
  - what
- id: lg2
  logs: '0x6f714629052538051c41d5965369bec0eea594e3'
  topic: '0x10d6845efff7bdf83603fddeadc65af44cea45ef172a96a4c72315fbc302c9e5'
  from: 26437266
  to: 26437266
  count: 1
  has: ac03cb8108eeaa623c69e0fc5e590d7ad0aed4856346aaeaf871a8d2db7b63f4
  says: a clone created at block 26,437,266 binds the same credential
  for:
  - action
  - evidence-3
  - what
- id: lg3
  logs: '0x6f714629052538051c41d5965369bec0eea594e3'
  topic: '0x10d6845efff7bdf83603fddeadc65af44cea45ef172a96a4c72315fbc302c9e5'
  from: 26438786
  to: 26438786
  count: 1
  has: ac03cb8108eeaa623c69e0fc5e590d7ad0aed4856346aaeaf871a8d2db7b63f4
  says: a clone created at block 26,438,786 binds the same credential
  for:
  - action
  - evidence-3
  - what
- id: lgall
  logs: '0x6f714629052538051c41d5965369bec0eea594e3'
  topic: '0x10d6845efff7bdf83603fddeadc65af44cea45ef172a96a4c72315fbc302c9e5'
  from: 26437000
  to: 26438999
  count: 13
  says: the router created 13 clones in blocks 26,437,000 to 26,438,999
  for:
  - notes
- id: r-init
  selector: '0x6f714629052538051c41d5965369bec0eea594e3'
  fn: initialize(bytes32[],address[])
  says: the router initializes the clones it deploys with credential ids and validators
  for:
  - action
- id: w-rm
  call: '0x73026d7c59bc54cfb00c878ae9d8ab895048b67e'
  data: '0xfccc314606433e7a9c11c43723230ab55d8b1d62ced3f6e5d66277f26e46167c27d86d82'
  from: '0x73026d7c59bc54cfb00c878ae9d8ab895048b67e'
  is: 0x
  says: the wallet can remove its clone owner (keccak of clone 0x4b75...fd5f) by a call from itself
  for:
  - action
- id: w-rm-dead
  call: '0x73026d7c59bc54cfb00c878ae9d8ab895048b67e'
  data: '0xfccc314606433e7a9c11c43723230ab55d8b1d62ced3f6e5d66277f26e46167c27d86d82'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0xa575ba1c'
  says: removeOwner reverts when any other address calls it
  for:
  - notes
- id: w-add
  call: '0x73026d7c59bc54cfb00c878ae9d8ab895048b67e'
  data: '0x7935e145e9fa04a02523e6c0017e3d7c312930221c2b68dcd6e8a14ce74e69195d2b046b00000000000000000000000000000000000000000000000000000000000000010000000000000100000000000000000000000000000000000000000000000000'
  from: '0x73026d7c59bc54cfb00c878ae9d8ab895048b67e'
  is: 0x
  says: the wallet can add another clone (here 0x2428...b77b) as an owner by a call from itself
  for:
  - action
- id: team
  call: '0xea93c8d93b053ba360dd720986147559f5550b38'
  fn: project()(string)
  is: OKX CEX Wallet
  says: the Groth16 validator that clone 0x4b75ebd8 binds beside this one names its project OKX CEX Wallet
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-98ab855d, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: ''a deployed clone cannot replace its credential'' leaves out the replacement route.
    The router deploys and initializes clones with credentials from calldata, and each wallet can removeOwner its
    clone and addOwner a new one (both succeed from the wallet, and removeOwner reverts from other addresses). Say
    instead: ''Keep the shared ECDSA key''s account free of real code, or first link wallets to new clones bound
    to a new key.'' (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: OKX wallet-link ECDSA validator (unverified). It hashes the recovered signer
    and compares with the credential the clone passes; no storage, no ERC-1271. Every clone the router created binds
    one shared credential, key 0x52e6...60b6 (no code); a clone''s binding is written once. Filed under fixed-signer:
    INFORMATIONAL PQ-17, liveness, users, candidate (unverified). Refuter objected only to the action (wallets can
    swap clones: removeOwner/addOwner by self-call; the router binds any credential); the reader applied the refuter''s
    action with its checks and resubmitted ACCEPTED.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team okx rests on `team`: OKX CEX Wallet"
  claims: "e0a0acb654d5f0d3f806cef5a9d3879707e9aab9cdc5eed660a9af1baf35dd7d"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: wallet users hold the key's signature and lose the new owner key; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "fd5f53dc81543eb5f8bd122dfdd6c6d12fb4fa9f8746b9c17f6b2453c2d143d4"
related: []
---

## What happens

OKX CEX Wallet clones add an owner to a user's wallet only if every bound validator passes; this one checks a signature of one shared key, fixed at set-up. If its account takes real code, wallet users can add no owner this way and cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [The validator](https://etherscan.io/address/0x98ab855dac8dcc24e47f1f5dbf68561ce412dc40#code) recovers an ECDSA signature and accepts it when the signer's hash equals the credential the clone passes.
- [This transaction](https://etherscan.io/tx/0xe094d82dfa6fa65a0f44937cd59a62ae1feb5fb737aeaa984a485ffa33f86043) added a wallet owner via a clone; its signature recovers 0x52e6e540...60b6, nonce 0.
- [The router](https://etherscan.io/address/0x6f714629052538051c41d5965369bec0eea594e3#events) logged clones created at blocks 26,437,116, 26,437,266 and 26,438,786, all with one ECDSA credential.

## Reviewer notes

### Mechanism

Unverified; read from bytecode. The validator has one function, 0x8d75716e(request, sig): it hashes three request fields with the signed-message prefix, recovers sig's 65-byte signature (ecrecover, all gas) and returns true only if keccak256(abi.encode(recovered)) equals sig's credential id; it holds no storage. Each user's clone (EIP-1167 to 0xd8f8b2eb...b8b1) stores in slot 0 keccak(credential ids, validators), written only by initialize (0x0e687a02), which runs once; execute (0x98c2f162) reverts unless the call's binding matches slot 0 and every bound validator returns true, then has the wallet add the owner. Clone 0x4b75ebd8a63d4832d3028dca4636520a3e2cfd5f binds the Groth16 validator 0xea93c8d9...0b38 and this one with credential 0xac03cb81...63f4 = keccak256(abi.encode(0x52e6e54053a89af28a7c4017a147d423b46860b6)); transaction 0xe094d82d... (block 26,438,885) recovers that address. The router logged 13 clone creations in blocks 26,437,000 to 26,438,999; the three checked carry this credential next to different email credentials, so it is one shared signer. Under EIP-8151 a signer account with real code recovers nothing, so every clone bound to it reverts. The team name is read from the Groth16 validator's project(), OKX CEX Wallet: the same clone binds it beside this validator. Amended text: wallet users send the key's signature and lose the new owner key when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The row's root issue: the key is stored per clone, but a clone writes its binding only once at set-up and refuses re-initialization, so no function replaces it: filed as fixed-signer, not rotate-signer-before-migrating.
- Ruled out: An ERC-1271 route: the validator has a single function and no call besides the ecrecover precompile; it never asks the signer's account.
- Ruled out: A direct path for the key holder: the clone's execute is the only path here that adds an owner, and it needs every validator's approval.
- Ruled out: Unused: the validator holds nothing but runs in transaction 0xe094d82d... at block 26,438,885 through a clone that binds it.
- Ruled out: Filed card contract-c3dace2f-okx-wallet-link-groth16 covers the quantum exposure of the Groth16 side of these clones; this card is the migration notice for the ECDSA side, consistent with it.
- Ruled out: The user's own key: clones of different users carry different email credentials but the same ECDSA credential, so it is not each user's key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
