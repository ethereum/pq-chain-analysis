---
id: contract-4274b153-rotate-signer-before-migrating
format: 2
title: Operator signatures stop counting once the key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the key's account takes real code; the owner can then replace the key with one config
  call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4274b1536e4374a7ddfbc8a7f30623fdccd27035'
  code: bytecode
  code_url: https://etherscan.io/address/0x4274b1536e4374a7ddfbc8a7f30623fdccd27035#code
  copies: 1
  upgradeable: 'no'
  admin: '0x996213ed4099707059b8b5d7489fff23dac9770d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set the operator key only where its account will not take real code, or rotate it with the owner config
  call before it does.
evidence_level: bytecode
checks:
- id: code-contract
  code: '0x4274b1536e4374a7ddfbc8a7f30623fdccd27035'
  is: contract
  bytes: 12439
  says: the runtime code at the address, 12,439 bytes
  for:
  - notes
- id: signer-inactive
  call: '0x4274b1536e4374a7ddfbc8a7f30623fdccd27035'
  fn: operatorSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no operator key is active at the block; the owner, a live account, can set one with the config call the
    card names
  for:
  - what
- id: owner
  call: '0x4274b1536e4374a7ddfbc8a7f30623fdccd27035'
  fn: owner()(address)
  is: '0x996213ed4099707059b8b5d7489fff23dac9770d'
  says: the owner that can replace the key
  for:
  - notes
- id: owner-code
  code: '0x996213ed4099707059b8b5d7489fff23dac9770d'
  is: empty
  says: the owner is a plain account with no code
  for:
  - notes
- id: not-paused
  call: '0x4274b1536e4374a7ddfbc8a7f30623fdccd27035'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: season-zero
  call: '0x4274b1536e4374a7ddfbc8a7f30623fdccd27035'
  fn: currentSeasonId()(uint256)
  is: 0
  says: no season has started at the block
  for:
  - what
- id: treasury-inactive
  call: '0x4274b1536e4374a7ddfbc8a7f30623fdccd27035'
  fn: treasury()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the treasury is not configured at the block
  for:
  - notes
- id: no-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4274b1536e4374a7ddfbc8a7f30623fdccd27035'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: deploy
  tx: '0xd1e6173c7e9c71869147838886e2d7af3bb4a7d283f48ec51424cc9c9ad3d153'
  ok: true
  says: the owner's deployment transaction of this contract succeeded (block 25,767,974, creation)
  for:
  - notes
- id: owner-can-set
  call: '0x4274b1536e4374a7ddfbc8a7f30623fdccd27035'
  data: '0x50eb160e000000000000000000000000000000000000000000000000000000c0ffee0001000000000000000000000000000000000000000000000000000000c0ffee000200000000000000000000000000000000000000000000000000000000000007d000000000000000000000000000000000000000000000000000005af3107a4000000000000000000000000000000000000000000000000000000000000000003c000000000000000000000000000000000000000000000000000000000000003c'
  from: '0x996213ed4099707059b8b5d7489fff23dac9770d'
  says: the owner's config call that writes the operator key succeeds at the block (simulated)
  is: 0x
  for:
  - action
  - justification
  - what
- id: setter-owner-only
  call: '0x4274b1536e4374a7ddfbc8a7f30623fdccd27035'
  data: '0x50eb160e000000000000000000000000000000000000000000000000000000c0ffee0001000000000000000000000000000000000000000000000000000000c0ffee000200000000000000000000000000000000000000000000000000000000000007d000000000000000000000000000000000000000000000000000005af3107a4000000000000000000000000000000000000000000000000000000000000000003c000000000000000000000000000000000000000000000000000000000000003c'
  from: '0x00000000000000000000000000000000c0ffee00'
  reverts_with: '0x118cdaa7'
  says: only the owner can call the config that writes the key
  for:
  - notes
- id: key-write
  bytecode: '0x4274b1536e4374a7ddfbc8a7f30623fdccd27035'
  has: 60038054610100600160a81b03191660089290921b610100600160a81b0316919091179055
  says: one function writes the key into bits 8-168 of the packed slot (the config call)
  for:
  - action
- id: key-compare
  bytecode: '0x4274b1536e4374a7ddfbc8a7f30623fdccd27035'
  has: 60035460081c6001600160a01b0390811691161490
  says: the code compares the recovered address with the stored key (slot 3, bits 8-168)
  for:
  - evidence-1
  - justification
  - what
- id: signed-entry
  call: '0x4274b1536e4374a7ddfbc8a7f30623fdccd27035'
  data: '0xfa3184df000000000000000000000000000000000000000000000000000000000000006f00000000000000000000000000000000000000000000000000000000000000de000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000090000000000000000000000000000000000000000000000000000000000000041565264b250594e7415f99e072f59f73309a31dd6790060f0e68490a202a8398841e0369e2f6795c593fdaa3ecfbc7ba15e97ced40cbd5d8c2d2bffff5543d9e41c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000009'
  override:
    '0x4274b1536e4374a7ddfbc8a7f30623fdccd27035':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x00000000000000000000002322a6bb4e6ab38f6f3a5e90b83c06ae84fa77e200'
  says: with the key set (state override), the operator's signature over the entry digest verifies and the entry
    runs
  is: 0x
  for:
  - evidence-2
  - what
- id: signed-other
  call: '0x4274b1536e4374a7ddfbc8a7f30623fdccd27035'
  data: '0xfa3184df000000000000000000000000000000000000000000000000000000000000006f00000000000000000000000000000000000000000000000000000000000000de000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000090000000000000000000000000000000000000000000000000000000000000041565264b250594e7415f99e072f59f73309a31dd6790060f0e68490a202a8398824f039641433636c80c15584d5d84708d9975a05f648500159af288d99f479971c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000009'
  override:
    '0x4274b1536e4374a7ddfbc8a7f30623fdccd27035':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x00000000000000000000002322a6bb4e6ab38f6f3a5e90b83c06ae84fa77e200'
  reverts_with: '0x5cd5d233'
  says: the same entry signed by a different key reverts BadSignature
  for:
  - evidence-2
  - what
- id: no-erc1271
  bytecode: '0x4274b1536e4374a7ddfbc8a7f30623fdccd27035'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer's contract (ERC-1271 absent)
  for:
  - notes
- id: precompile-gas
  bytecode: '0x4274b1536e4374a7ddfbc8a7f30623fdccd27035'
  has: 60015afa
  says: the single recovery call forwards all remaining gas to the precompile
  for:
  - notes
- id: upgrade-call
  selector: '0x4274b1536e4374a7ddfbc8a7f30623fdccd27035'
  fn: upgradeToAndCall(address,bytes)
  says: the code has the UUPS upgrade entry
  for:
  - notes
- id: proxiable
  call: '0x4274b1536e4374a7ddfbc8a7f30623fdccd27035'
  fn: proxiableUUID()(bytes32)
  is: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  says: the upgrade slot is the standard EIP-1967 one
  for:
  - notes
- id: slot-empty
  storage: '0x4274b1536e4374a7ddfbc8a7f30623fdccd27035'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty at the block: no proxy names this code'
  for:
  - upgradeable
- id: upgrade-reverts
  call: '0x4274b1536e4374a7ddfbc8a7f30623fdccd27035'
  fn: upgradeToAndCall(address,bytes)
  args:
  - '0x0000000000000000000000000000000000000042'
  - '0x00'
  from: '0x0000000000000000000000000000000000000042'
  says: the UUPS entry reverts unless called at the contract's own compiled-in address, where it cannot change the
    code
  reverts_with: '0xe07c8dba'
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x4274b153, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: upgradeable "yes" is wrong for this address — the EIP-1967 implementation slot is empty
    at the block, no proxy or clone runs this code, the dispatch has no fallback delegation, and the UUPS entry
    reverts unless called at the contract''s own compiled-in address, where it cannot change the code that runs;
    the card should say no, the key change being the owner config call it already describes (the card was edited
    after this answer)'
- who: reader-123, the reader who settled the row (also its author)
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: An unverified launch-kit game contract: the author moved the row off its signer-upgrade-only placement
    to rotate-signer-before-migrating (PQ-17, INFORMATIONAL, candidate - the code is unverified) - it compares recovered
    signatures against a single stored operator key the owner replaces with one config call, not an upgrade-only
    signer. The refuter''s single objection is resolved as a fact correction: the upgradeable fact read yes from
    the scaffold but the EIP-1967 slot is empty at the block, no proxy or clone runs this code, and the UUPS entry
    reverts even at its own compiled-in address, so the fact is now no with two checks (slot-empty, upgrade-reverts).
    No operator key is active at the block and no season has started, but the notice is reopenable, not closed.
    Kept as refute-before-edit.json. Author and refuter agree after the correction.'
- who: "reader-123"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node reads and simulations settle every claim: key unset, owner-only config writes it, entry verifies against the stored key (another key reverts BadSignature), no ERC-1271; no duplicate filed."
  claims: "45ba97d14bbbbc8611ef93516afb923643adef15ca28c791737d0b000f2baba5"
related: []
---

## What happens

At the block this staking game's operator key is unset and no season has started. A game entry is a call whose operator signature must recover to the stored key. Once the operator's account takes real code, entries stop until the owner replaces the key.

## Evidence

- The code recovers each entry's signature and compares it with the stored key ([the contract's code](https://etherscan.io/address/0x4274b1536e4374a7ddfbc8a7f30623fdccd27035#code)).
- A simulated entry with the key set and the operator's signature runs; another key's signature reverts ([the contract's code](https://etherscan.io/address/0x4274b1536e4374a7ddfbc8a7f30623fdccd27035#code)).

## Reviewer notes

### Mechanism

The runtime code is unverified; this path is read from bytecode and confirmed by simulated calls. Storage slot 3 packs the pause flag (byte 0) and the operator key (bits 8-168): operatorSigner() returns the key, paused() the flag. The signed entry path (selector 0xfa3184df) takes (address, address, bytes, address): it requires the contract unpaused, the record unused, and the caller to be the last address or its registered session. It charges the fee stored in slot 56 as msg.value or from the caller's deposited balance (mapping slot 2, credited by deposit()). It builds keccak256(abi.encode(chainid, this, firstAddress, fourthAddress, secondAddress)), recovers the signature, and requires the recovered address to equal the stored key. The owner-only config call (0x50eb160e, gated on slot 0) writes the key into bits 8-168 of slot 3 together with the treasury address and fee, and emits ConfigUpdated(); pause() and unpause() write only the flag byte. A simulated call with the key set and the operator's signature over the same digest succeeded at the block; the same call with another key's signature reverted BadSignature, and without the key set it also reverts. The contract is UUPS-upgradeable code used directly: its EIP-1967 slot is empty, the owner sits in its own slot 0, and the owner's transaction created this contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the isValidSignature selector is absent from the runtime code, so a key whose account has code is never asked through its contract.
- Ruled out: The recovered address is compared with the stored key at exactly one place in the code; no second path accepts a signer with code.
- Ruled out: The key is replaceable without an upgrade: the owner-only config call succeeds at the block, and pause() and unpause() write only the flag byte of the same slot.
- Ruled out: The path is not closed for good: the contract is not paused and the owner's config call succeeds, so the dormant state can be restarted.
- Ruled out: No fixed-gas finding: the single recovery call forwards all remaining gas to the precompile, so nothing here fails on activation day by itself.
- Ruled out: A session path on the same contract (a key signing itself in with an expiry) is a separate notice; there the recovered address must equal the key argument, not the stored key.
- Ruled out: The signature is checked in the same call that acts on it, so this is not a signature another party already holds and has acted on.
- Ruled out: No replay or trace evidence exists for this address, and no real transaction of it is recorded, so nothing real has failed.
- Ruled out: Not an unused implementation: it holds its own owner, its EIP-1967 slot is empty, and the owner's transaction created this contract directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
