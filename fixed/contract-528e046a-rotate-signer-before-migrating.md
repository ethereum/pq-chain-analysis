---
id: contract-528e046a-rotate-signer-before-migrating
format: 2
title: Ghost mint signers must be replaced before they move to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a listed signer moves to real code; the owner can then add a new signer key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0'
  code: bytecode
  code_url: https://etherscan.io/address/0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0#code
  proxy_of: '0x17dfb09194ab77dcf318839cfdd01f587a73a77e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2aa1eccb2dcb0c1ffd44abc6c92fcdd4d26fdc10'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new signer with addSigner and remove the old one before moving any signer's account to real code.
evidence_level: bytecode
checks:
- id: paused
  call: '0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0'
  fn: paused()(bool)
  is: true
  says: minting is paused at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0'
  fn: owner()(address)
  is: '0x2aA1EcCb2dcB0c1fFD44aBc6C92FCDD4d26Fdc10'
  says: the owner at the block
  for:
  - evidence-2
- id: owner-eoa
  code: '0x2aa1eccb2dcb0c1ffd44abc6c92fcdd4d26fdc10'
  is: empty
  says: the owner is an externally owned account
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x2aa1eccb2dcb0c1ffd44abc6c92fcdd4d26fdc10'
  min: 15
  says: the owner key has sent transactions
  for:
  - evidence-2
- id: unpause-owner
  call: '0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0'
  from: '0x2aa1eccb2dcb0c1ffd44abc6c92fcdd4d26fdc10'
  data: '0x3f4ba83a'
  is: 0x
  says: the owner can unpause
  for:
  - evidence-2
  - what
- id: add-owner
  call: '0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0'
  from: '0x2aa1eccb2dcb0c1ffd44abc6c92fcdd4d26fdc10'
  data: '0xeb12d61e00000000000000000000000000000000000000000000000000000000000a11ce'
  is: 0x
  says: the owner can add a signer
  for:
  - action
  - evidence-2
  - justification
- id: remove-owner
  call: '0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0'
  from: '0x2aa1eccb2dcb0c1ffd44abc6c92fcdd4d26fdc10'
  data: '0x0e316ab700000000000000000000000000000000000000000000000000000000000a11ce'
  is: 0x
  says: the owner can remove a signer
  for:
  - action
  - justification
- id: add-other
  call: '0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0'
  from: '0x00000000000000000000000000000000000a11ce'
  data: '0xeb12d61e00000000000000000000000000000000000000000000000000000000000a11ce'
  reverts_with: 'Ownable: caller is not the owner'
  says: no one else can add a signer
  for:
  - evidence-2
- id: mint-paused
  call: '0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0'
  from: '0x00000000000000000000000000000000000a11ce'
  data: '0xdb7fd408000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041aee066351ee86d9bed3753c9277cffc14bff9e766529701c89b56ed5218844b94bf60717f32c2f7f3af54e1985816876ef1d1236e0f3f1bc541bea9939cc8f701c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'Pausable: paused'
  says: mint is closed by the pause at the block
  for:
  - what
- id: mint-ok
  call: '0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0'
  from: '0x00000000000000000000000000000000000a11ce'
  data: '0xdb7fd408000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041aee066351ee86d9bed3753c9277cffc14bff9e766529701c89b56ed5218844b94bf60717f32c2f7f3af54e1985816876ef1d1236e0f3f1bc541bea9939cc8f701c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000097': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x02b6c18c7f5b944be16940a7a42f031f3312149abb4be3a87879d94fdedd8a7c': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with the pause lifted and the test key listed, mint accepts that key's ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: mint-bad
  call: '0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0'
  from: '0x00000000000000000000000000000000000a11ce'
  data: '0xdb7fd408000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041aee066351ee86d9bed3753c9277cffc14bff9e766529701c89b56ed5218844b94bf60717f32c2f7f3af54e1985816876ef1d1236e0f3f1bc541bea9939cc8f701c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000097': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: with the pause lifted, the same signature from an unlisted key is refused
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x17dfb09194ab77dcf318839cfdd01f587a73a77e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: allgas
  bytecode: '0x17dfb09194ab77dcf318839cfdd01f587a73a77e'
  has: 5afa
  says: the recovery STATICCALL forwards all gas
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-528e046a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-109, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: refuter agrees, reading a decompilation of the unverified implementation: Ghost (GHT) proxy mints
    only when ECDSA recovers a listed signer, no ERC-1271; the live owner can change the list with addSigner and
    removeSigner and can unpause; INFORMATIONAL notice. Correction: dropped the author''s open question on who the
    current signers are, since the card names none'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Simulated mints accept a listed signer and refuse an unlisted one, no ERC-1271 path exists, minting is paused, and the live EOA owner can unpause and add or remove signers."
  claims: "2dd7bfabc5215ebb65e66e013a1a82507c31150e9d86090006ba2b6dfaf066b4"
related: []
---

## What happens

Ghost mints a token to the caller only with an ECDSA signature from an address on its signer list. Minting is paused at this block; its owner can resume it. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0#code) refuses a signature that does not recover a listed signer, and the code has no ERC-1271 path.
- Minting is [paused](https://etherscan.io/address/0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0#readProxyContract); the owner, an externally owned account, can unpause it and add or remove signers.

## Reviewer notes

### Mechanism

The proxy delegates to the unverified implementation 0x17dfb091. mint(uint256,bytes) (selector 0xdb7fd408, code at 0x1bce) checks the reentrancy guard and the pause flag (slot 0x97), checks the mint capacity, then hashes (tokenId, chainid, the caller's nonce from mapping slot 0x161, this address, the caller) as an Ethereum signed message, recovers it with OpenZeppelin ECDSA (STATICCALL to precompile 1 with all gas, 0x3573) and requires the recovered address to be true in mapping slot 0x160 ('Invalid signature'). It then bumps the nonce and mints. addSigner (0xeb12d61e, 0x1daf) and removeSigner (0x0e316ab7, 0x0b53) set and clear that mapping behind onlyOwner (slot 0xfb). A simulated call with the pause cleared and a test key listed mints; the same call without the key listed reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the selector 0x1626ba7e is absent from the implementation, and the recovered address is only looked up in the signer mapping.
- Ruled out: a fixed gas amount: the recovery's STATICCALL forwards GAS (0x5afa at 0x3573), so no gas finding.
- Ruled out: the implementation 0x17dfb091 itself: never set up and not in use; its row was settled as removed, and this proxy is the copy in use (copies table lists only this proxy).
- Ruled out: another mint path: the selectors list no other mint function; the owner cannot mint without a signature.
- Ruled out: a dead owner: the owner is an externally owned account with nonce 15 at the block, and simulated owner calls to unpause, addSigner and removeSigner succeed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
