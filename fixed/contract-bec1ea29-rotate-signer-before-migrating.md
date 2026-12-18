---
id: contract-bec1ea29-rotate-signer-before-migrating
format: 2
title: Bridge withdrawals stop if its one signer moves its account to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can add a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9'
  code: bytecode
  code_url: https://etherscan.io/address/0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9#code
  proxy_of: '0xa611c6085afe4b9bf8c08d28255314980f4fb5fb'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4f29b3d3de99d889aba8d3a1a2873811ed94b8ab'
value:
  usd: 20
  whose: users
  basis: held
activity: {}
impact: liveness
action: Add a new signer key with addSigners and remove the old one before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a611c6085afe4b9bf8c08d28255314980f4fb5fb'
  says: the EIP-1967 implementation slot points at 0xa611c608
  for:
  - proxy_of
- id: owner
  call: '0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9'
  fn: owner()(address)
  is: '0x4f29b3d3de99d889aba8d3a1a2873811ed94b8ab'
  says: the owner is 0x4f29b3d3
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: signers
  call: '0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9'
  fn: getSigners()(address[])
  is:
  - '0x4f29b3d3de99d889aba8d3a1a2873811ed94b8ab'
  says: the signer set holds only the owner's account
  for:
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9'
  fn: signaturesThreshold()(uint256)
  is: '1'
  says: one signature is enough
  for:
  - evidence-2
  - justification
  - what
- id: eoa
  code: '0x4f29b3d3de99d889aba8d3a1a2873811ed94b8ab'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - what
- id: ecdsa
  bytecode: '0xa611c6085afe4b9bf8c08d28255314980f4fb5fb'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'the implementation recovers signatures with ECDSA (''ECDSA: invalid signature'')'
  for:
  - what
- id: no1271
  bytecode: '0xa611c6085afe4b9bf8c08d28255314980f4fb5fb'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: badsig
  call: '0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9'
  data: '0x94995fc4000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000003333333333333333333333333333333333333333abababababababababababababababababababababababababababababababab0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000418b2ab76d6b07fef5aba06c3e7f12b8fbd48c18036ad4013c73a72a6515dea0b7142866e9fe8272aa22006707a9c4a48b18374d786c677a80e75c011eaa856b091b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'Signers: invalid signer'
  says: a withdrawERC20 signed by a key outside the set is refused
  for:
  - evidence-1
  - justification
  - what
- id: withdraw
  tx: '0xc1f2013cbfb1fc0cc4e74ba0d7f512e6396db7114502ff63963ae4e63130674c'
  to: '0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9'
  ok: true
  says: a user's signed withdrawERC20 succeeded
  for:
  - evidence-1
  - what
- id: deposit
  tx: '0xc8c004968b71c1a776993421f99114bfa968872554ba4dcb5dc1f35672a482bd'
  to: '0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9'
  ok: true
  says: a user deposited tokens into the bridge
  for:
  - whose
- id: link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9'
  is: '2196510000000000000'
  says: the bridge holds 2.19651 LINK
  for:
  - whose
- id: shib
  call: '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9'
  is: '5600000000000000000000'
  says: the bridge holds 5,600 SHIB
  for:
  - whose
- id: rotate-owner
  call: '0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9'
  data: '0xe8906a2d000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  from: '0x4f29b3d3de99d889aba8d3a1a2873811ed94b8ab'
  is: 0x
  says: the owner can add a signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-other
  call: '0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9'
  data: '0xe8906a2d000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can add a signer
  for:
  - action
  - evidence-2
  - what
- id: upgrade-owner
  call: '0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9'
  data: '0x3659cfe6000000000000000000000000a611c6085afe4b9bf8c08d28255314980f4fb5fb'
  from: '0x4f29b3d3de99d889aba8d3a1a2873811ed94b8ab'
  is: 0x
  says: the owner can call upgradeTo
  for:
  - admin
  - upgradeable
- id: upgrade-other
  call: '0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9'
  data: '0x3659cfe6000000000000000000000000a611c6085afe4b9bf8c08d28255314980f4fb5fb'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can upgrade
  for:
  - upgradeable
- id: remove-other
  call: '0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9'
  data: '0x8d361e43000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000004f29b3d3de99d889aba8d3a1a2873811ed94b8ab'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody but the owner can remove a signer
  for:
  - evidence-2
- id: native
  says: the implementation dispatches selector 0x1c3d9c87, withdrawNative(uint256,address,bytes32,uint256,bytes[]),
    a signed ETH withdrawal
  bytecode: '0xa611c6085afe4b9bf8c08d28255314980f4fb5fb'
  has: 631c3d9c87
  for:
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
- who: r46-bec1ea29, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-1967 proxy (copy in use of 0xa611c608, unverified bridge code) that releases token and ETH
    withdrawals only on ECDSA signatures from its signer set, with no ERC-1271 path; at the block the set is the
    owner''s key 0x4f29b3d3 (no code) alone, threshold 1. Re-rated LOW to INFORMATIONAL, PQ-17 (migration notice):
    withdrawals stop only if that key''s account takes real code, and the owner, checked by caller, can add a new
    signer or upgrade first; the signer can already void a signed withdrawal with addHash, so migrating adds nothing
    for its holders. Fix: addSigners with a new key and remove the old one before migrating. Holds about 2.2 LINK
    and 5,600 SHIB. project left empty (strings match Rarimo''s evm-bridge-contracts, a lead only). Refuter agrees;
    no corrections.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer set is the owner key alone, threshold 1, ECDSA only with no 1271; owner-only addSigners and upgradeTo by caller; checks re-run ok"
  claims: "a4cb895d082a19cb3ac9dfffe25b1456164b57032a6a36fc21d66292463f1e5b"
related: []
---

## What happens

This bridge releases withdrawals of tokens and ETH when its signer set signs them with ECDSA. Its one signer is the owner's key, with a threshold of one. If that account takes real code, withdrawals stop until the owner adds a new signer; an EIP-7702 delegation keeps working.

## Evidence

- A [withdrawal](https://etherscan.io/tx/0xc1f2013cbfb1fc0cc4e74ba0d7f512e6396db7114502ff63963ae4e63130674c) needs a signature that recovers to a signer; any other key is refused.
- The [code](https://etherscan.io/address/0xa611c6085afe4b9bf8c08d28255314980f4fb5fb#code) holds one signer, the owner's account, and a threshold of one; only the owner can add or remove signers.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation 0xa611c608 is unverified. Its strings and selectors are those of a bridge with ERC20, ERC721, ERC1155 and native handlers and a signer set: withdrawERC20, withdrawERC721, withdrawERC1155 and withdrawNative take a bytes[] of signatures; each is recovered with ECDSA over an Ethereum signed message hash, must be in the stored set ('Signers: invalid signer'), not repeated, and their count must meet signaturesThreshold. At the block getSigners returns only 0x4f29b3d3, an account with no code that is also owner(), and the threshold is 1. A signature from another key reverts with 'Signers: invalid signer' in an eth_call. addSigners, removeSigners and setSignaturesThreshold are onlyOwner: an eth_call from the owner succeeds, from anyone else reverts with the Ownable message. The owner check uses the caller, not a signature, so the owner can still rotate the signer after its account takes code. upgradeTo (UUPS) is also owner-only, so the owner can replace the code too.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 magic value (0x1626ba7e, 0x20c13b0b) is in the implementation's code.
- Ruled out: a gas amount fixed for the recovery: no replay or trace data for this address; the recovery uses OpenZeppelin ECDSA strings, which forward all gas, but this was read only from the strings, not the opcodes.
- Ruled out: the implementation 0xa611c608 used alone: it was removed in review as never initialized; this proxy is its only known user in this lane.

### Questions

- Which team runs this bridge? The implementation is unverified and no source line or page of the team names this address (its strings match Rarimo's evm-bridge-contracts, which is only a lead).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
