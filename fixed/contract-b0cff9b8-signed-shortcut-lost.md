---
id: contract-b0cff9b8-signed-shortcut-lost
format: 2
title: Owners whose accounts take real code lose the signed relay path
status: candidate
severity: INFORMATIONAL
justification: Signed relay stops for an owner whose account takes real code; the direct owner call still works,
  so nothing locks.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  code: bytecode
  code_url: https://etherscan.io/address/0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new owner key before moving an owner account to real code, or switch to the direct owner call.
evidence_level: bytecode
checks:
- id: code
  code: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  is: contract
  bytes: 20792
  says: the address holds 20,792 bytes of contract code at the block
  for:
  - notes
- id: no-impl-slot
  storage: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is zero: this address is not a proxy'
  for:
  - notes
- id: no-beacon-slot
  storage: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: 'the EIP-1967 beacon slot is zero: this address is not a beacon proxy'
  for:
  - notes
- id: signed-sel-1
  bytecode: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  has: 63e994e355
  says: the dispatcher has selector 0xe994e355, a signed function taking (bytes,uint256,bytes)
  for:
  - evidence-1
  - what
- id: signed-sel-2
  bytecode: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  has: 63f4724de3
  says: the dispatcher has selector 0xf4724de3, a signed function taking (bytes,uint256,bytes)
  for:
  - evidence-1
  - what
- id: direct-sel-1
  bytecode: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  has: 63bc73ddf0
  says: the dispatcher has selector 0xbc73ddf0, a direct owner function taking bytes
  for:
  - action
  - evidence-3
  - justification
  - what
- id: direct-sel-2
  bytecode: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  has: 638caeda0f
  says: the dispatcher has selector 0x8caeda0f, a direct owner function taking bytes
  for:
  - action
  - evidence-3
  - justification
  - what
- id: addowner-sel
  bytecode: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  has: 637065cb48
  says: the dispatcher has selector 0x7065cb48, addOwner(address)
  for:
  - action
  - evidence-2
- id: removeowner-sel
  bytecode: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  has: 63173825d9
  says: the dispatcher has selector 0x173825d9, removeOwner(address)
  for:
  - evidence-2
- id: ecrecover
  bytecode: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 0x01) with GAS, forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: owner-check
  bytecode: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  has: 60018060a01b0382165f525f602052600160ff60405f2054161515036101d957
  says: after recovery, the code reads mapping slot 0 for the recovered address and jumps to the NOT_OWNER revert
    path when its low byte is zero
  for:
  - evidence-1
  - justification
  - what
- id: nonce-check
  bytecode: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  has: 6001600160a01b0382165f9081526001602052604090205481111561306957
  says: the recovered owner's nonce in mapping slot 1 must be below the supplied nonce, else the code jumps to the
    NONCE_NOT_INCREASING revert path
  for:
  - what
- id: nonce-string
  bytecode: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  has: 4e4f4e43455f4e4f545f494e4352454153494e47
  says: the code holds the NONCE_NOT_INCREASING revert string
  for:
  - notes
- id: checkowner-body
  bytecode: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  has: 60018060a01b03165f525f602052602060ff60405f2054166040519015158152f3
  says: checkOwner reads the low byte of mapping slot 0 for its argument and returns it as a bool
  for:
  - notes
- id: direct-caller-check
  bytecode: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  has: 335f525f602052600160ff60405f2054161515036101d957
  says: the direct owner functions read mapping slot 0 for CALLER and revert NOT_OWNER when it is unset
  for:
  - action
  - evidence-3
  - justification
  - what
- id: addowner-body
  bytecode: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  has: 5b346101635760203660031901126101635760043561048181610173565b335f525f602052600160ff60405f2054161515036101d9576001600160a01b03165f908152602081905260409020805460ff1916600117905500
  says: the addOwner body checks the caller is an owner and sets the low byte of mapping slot 0 for its argument
  for:
  - action
  - evidence-2
- id: removeowner-body
  bytecode: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  has: 5b34610163576020366003190112610163576004356101a181610173565b335f525f602052600160ff60405f2054161515036101d9576001600160a01b03165f908152602081905260409020805460ff1916905500
  says: the removeOwner body checks the caller is an owner and clears the low byte of mapping slot 0 for its argument
  for:
  - evidence-2
- id: no-1271
  bytecode: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature selector
  for:
  - notes
- id: owner1-call
  call: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  fn: checkOwner(address)(bool)
  args:
  - '0x595caa1ce7d8cb5df54c017d07d86ed0e24a3b2c'
  is: true
  says: 0x595c...a3b2c is an owner at the block
  for:
  - evidence-2
  - what
- id: owner2-call
  call: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  fn: checkOwner(address)(bool)
  args:
  - '0x8cc8c0cb623072cd9332e11fe29d03cfbbc8065d'
  is: true
  says: 0x8cc8...8065d is an owner at the block
  for:
  - evidence-2
  - what
- id: owner3-call
  call: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  fn: checkOwner(address)(bool)
  args:
  - '0xe3d5e8d77dc4031013e6fa53c26164555dc273ad'
  is: true
  says: 0xe3d5...73ad is an owner at the block
  for:
  - evidence-2
  - what
- id: owner1-slot
  storage: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  slot: '0x9135cc7f92142a0ada8575ec306613f00c0bf66a464552903f87b43e0ca7a066'
  is: 1
  says: the owner mapping entry for 0x595c...a3b2c is 1 at the block
  for:
  - evidence-2
  - what
- id: owner2-slot
  storage: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  slot: '0x1043773ab1cc4a022705beac4fc4bb2ef821647020d7d7dffba6bc0fc6a152c1'
  is: 1
  says: the owner mapping entry for 0x8cc8...8065d is 1 at the block
  for:
  - evidence-2
  - what
- id: owner3-slot
  storage: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  slot: '0xd4f1f2d3cf667c04ac93f74b9edfb446468d47254365677a4b1069525a7c4e95'
  is: 1
  says: the owner mapping entry for 0xe3d5...73ad is 1 at the block
  for:
  - evidence-2
  - what
- id: nonowner-slot
  storage: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  slot: '0xada5013122d395ba3c54772283fb069b10426056ef8ca54750cb9bb552a59e7d'
  is: 0
  says: the owner mapping entry for 0x0000...0001 is 0 at the block
  for:
  - notes
- id: owner1-code
  code: '0x595caa1ce7d8cb5df54c017d07d86ed0e24a3b2c'
  is: empty
  says: owner 0x595c...a3b2c has no code at the block
  for:
  - evidence-2
  - what
- id: owner2-code
  code: '0x8cc8c0cb623072cd9332e11fe29d03cfbbc8065d'
  is: empty
  says: owner 0x8cc8...8065d has no code at the block
  for:
  - evidence-2
  - what
- id: owner3-code
  code: '0xe3d5e8d77dc4031013e6fa53c26164555dc273ad'
  is: empty
  says: owner 0xe3d5...73ad has no code at the block
  for:
  - evidence-2
  - what
- id: signed-not-owner
  call: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  data: '0xe994e35500000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041df7e6ea82706d98bc9012c5120c04ae1916b14971af0fb4115b52d564619947413c2df4f2154334dc0a7ab6d860ab979786ee03fb55f3d63b918a79b0da2165e1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: NOT_OWNER
  says: a valid ECDSA signature over the contract's message from a key that is not an owner is refused as NOT_OWNER
  for:
  - evidence-1
  - justification
  - what
- id: signed-not-owner-f472
  call: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  data: '0xf4724de300000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041df7e6ea82706d98bc9012c5120c04ae1916b14971af0fb4115b52d564619947413c2df4f2154334dc0a7ab6d860ab979786ee03fb55f3d63b918a79b0da2165e1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: NOT_OWNER
  says: the same non-owner signature on the second signed function is refused as NOT_OWNER
  for:
  - notes
- id: signed-owner-stub
  call: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  data: '0xf4724de300000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041df7e6ea82706d98bc9012c5120c04ae1916b14971af0fb4115b52d564619947413c2df4f2154334dc0a7ab6d860ab979786ee03fb55f3d63b918a79b0da2165e1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab':
      stateDiff:
        '0x723077b8a1b173adc35e5f0e7e3662fd1208212cb629f9c128551ea7168da722': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: INVALID_DATA_LENGTH
  says: with the signer stubbed as an owner in storage, the call passes the signature and owner checks and reaches
    decompression
  for:
  - evidence-3
  - justification
  - what
- id: direct-owner
  call: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  data: '0xbc73ddf000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x595caa1ce7d8cb5df54c017d07d86ed0e24a3b2c'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: an owner calling 0xbc73ddf0 with an empty operation list succeeds and returns an empty list
  for:
  - action
  - evidence-3
  - justification
  - what
- id: direct-nonowner
  call: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  data: '0xbc73ddf000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: NOT_OWNER
  says: a non-owner calling 0xbc73ddf0 is refused as NOT_OWNER
  for:
  - evidence-3
- id: direct-compressed-owner
  call: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  data: '0x8caeda0f00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x595caa1ce7d8cb5df54c017d07d86ed0e24a3b2c'
  reverts_with: INVALID_DATA_LENGTH
  says: an owner calling 0x8caeda0f passes the owner check and reaches decompression (INVALID_DATA_LENGTH on empty
    input)
  for:
  - evidence-3
- id: direct-compressed-nonowner
  call: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  data: '0x8caeda0f00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: NOT_OWNER
  says: a non-owner calling 0x8caeda0f is refused as NOT_OWNER
  for:
  - evidence-3
- id: addowner-owner
  call: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  data: '0x7065cb480000000000000000000000000000000000000000000000000000000000000001'
  from: '0x595caa1ce7d8cb5df54c017d07d86ed0e24a3b2c'
  is: 0x
  says: an owner calling addOwner at the block succeeds
  for:
  - action
  - evidence-2
- id: addowner-nonowner
  call: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  data: '0x7065cb480000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: NOT_OWNER
  says: a non-owner calling addOwner is refused as NOT_OWNER
  for:
  - action
- id: removeowner-owner
  call: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  data: '0x173825d90000000000000000000000008cc8c0cb623072cd9332e11fe29d03cfbbc8065d'
  from: '0x595caa1ce7d8cb5df54c017d07d86ed0e24a3b2c'
  is: 0x
  says: an owner calling removeOwner at the block succeeds
  for:
  - evidence-2
- id: removeowner-nonowner
  call: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  data: '0x173825d90000000000000000000000008cc8c0cb623072cd9332e11fe29d03cfbbc8065d'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: NOT_OWNER
  says: a non-owner calling removeOwner is refused as NOT_OWNER
  for:
  - notes
- id: owner1-nonce
  storage: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  slot: '0xb7d7173124451786a1b6f691f6f1e90d51d3cc1db10cb633e900e64605a28488'
  is: 0
  says: the nonce mapping entry for 0x595c...a3b2c is 0 at the block, so the signed path is open
  for:
  - evidence-2
  - what
- id: owner2-nonce
  storage: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  slot: '0xecc37bd49c9a8d7191a7dc1c9797e5715118de72d12391fa616bd91f96ae3c20'
  is: 0
  says: the nonce mapping entry for 0x8cc8...8065d is 0 at the block
  for:
  - evidence-2
  - what
- id: owner3-nonce
  storage: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  slot: '0xeafa7874ce3444b0667d7fbd9c7a6371c321784e51ff4c07fccd021a59ce6c01'
  is: 0
  says: the nonce mapping entry for 0xe3d5...73ad is 0 at the block
  for:
  - evidence-2
  - what
- id: signed-owner-ok
  call: '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab'
  data: '0xe994e3550000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417631ce0cbf6da40b0a1e01fe3466061c73148cae28d81495b5a7c0d66afb79933c51d80015826708bb8f257ba361d6f3c627375fd0db5ef522588c658d66ef9e1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab':
      stateDiff:
        '0x723077b8a1b173adc35e5f0e7e3662fd1208212cb629f9c128551ea7168da722': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: a valid ECDSA signature from a stubbed owner passes the checks and runs an empty operation list
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b0cff9b8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to root issue signed-shortcut-lost (PQ-19, INFORMATIONAL, candidate on unverified bytecode):
    the contract''s signed owner paths recover with ecrecover and check an owner mapping and nonce, while owner-gated
    direct calls reach the same operation-list executor, so nothing locks. At block 26,438,999 the three constructor-set
    owners have empty code and nonce 0; direct 0xbc73ddf0 still succeeds when the caller has code; empty ecrecover
    output reverts and the code has no ERC-1271 or signer-code branch. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Candidate on unverified bytecode: signed selectors recover ecrecover and require an owner; direct owner-only selectors run the same operation list, so a migrated owner keeps the direct path; no ERC-1271."
  claims: "383c71fd581eb0063cc4ef62725e312abd3e5ff62a340dd7a0f98db4a1c3cce7"
related: []
---

## What happens

An owner's ECDSA signature or direct call runs an operation list. Three owner addresses have empty code at the block, so the signed path is live. If an owner account takes real code, its signatures stop working; the direct call still works, and an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab#code) recovers signatures with ecrecover and requires the recovered address to be an owner.
- [Three addresses](https://etherscan.io/address/0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab#code) are owners at the block and have empty code; addOwner and removeOwner change the owner set.
- [Direct calls](https://etherscan.io/address/0xb0cff9b85de26ba01c3e92e756fa0f19c98b37ab#code) (0xbc73ddf0, 0x8caeda0f) run the same operation list; a non-owner call reverts NOT_OWNER.

## Reviewer notes

### Mechanism

The two signed functions (selectors 0xe994e355 and 0xf4724de3) decode (bytes data, uint256 nonce, bytes signature), hash keccak256(abi.encode(data, nonce, address(this), chainid)), recover the signer with the OpenZeppelin ECDSA library's ecrecover precompile call (GAS forwarded), require the recovered address in mapping slot 0 (owners) else NOT_OWNER, require the nonce in mapping slot 1 to increase else NONCE_NOT_INCREASING, and then execute the operation list through the loop at 0x1c19. The two direct functions (selectors 0xbc73ddf0 and 0x8caeda0f) decode bytes, require msg.sender in mapping slot 0, and execute the same operation list through 0x1c19 (0x8caeda0f decompresses first). addOwner and removeOwner set or clear the low byte of mapping slot 0 for their argument when the caller is an owner. Three addresses read as owners at the block, all with empty code; neither ERC-1271 selector is present. Under EIP-8151 ecrecover returns nothing for an account with real code, so an owner that takes real code fails the recovery on the signed path; the direct call checks msg.sender and still works, and an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with real code: neither isValidSignature selector is in the code, and the recovery is followed directly by the owner mapping check.
- Ruled out: a missing direct path: the two direct functions check the caller is an owner and execute the same operation list through the same loop; an owner call succeeds.
- Ruled out: a fixed gas amount below 6,100: the code calls ecrecover with GAS, forwarding all remaining gas; no fixed gas amount is in the code.
- Ruled out: a signature rechecked later on chain: the signature is verified and the operation list executed in the same call; the nonce is stored and no confirmation is recorded.
- Ruled out: the key unset or a contract: three owner addresses are set in mapping slot 0 at the block and all have empty code.
- Ruled out: a proxy or another contract's code: this address holds 20,792 bytes of code and the EIP-1967 implementation and beacon slots are zero.
- Ruled out: another signed function left out: the ecrecover precompile call (byte pattern 60015afa) is reached through the two signed selectors 0xe994e355 and 0xf4724de3; the other calls in the code go to dynamic addresses.
- Ruled out: the tool reads 3 wei and no priced tokens at the block; the signed and direct paths are owner-gated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
