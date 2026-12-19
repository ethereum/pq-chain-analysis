---
id: contract-49f8d1cb-signed-shortcut-lost
format: 2
title: NFT holders whose accounts take real code lose signed permit transfers
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit is lost; a holder whose account takes real code still approves or transfers
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x49f8d1cbe7c996eaacc99048dc0088e8143b2bb7'
  code: bytecode
  code_url: https://etherscan.io/address/0x49f8d1cbe7c996eaacc99048dc0088e8143b2bb7#code
  copies: 3
  family: 2dc449dc3759144f5b1dded499ea8af0
  upgradeable: 'no'
  admin: '0x9e35d63116236c1d64cdc2d12e2727855a7ce165'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 93
impact: liveness
action: Tell holders to approve or transfer directly once their accounts take real code, as their permits then fail.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0x49f8d1cbe7c996eaacc99048dc0088e8143b2bb7'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: typehash
  bytecode: '0x49f8d1cbe7c996eaacc99048dc0088e8143b2bb7'
  has: 49ecf333e5b8c95c40fdafc95c1ad136e8914a8fb55e9dc8bb01eaa83a2df9ad
  says: the code hashes the EIP-712 type Permit(address spender,uint256 tokenId,uint256 nonce,uint256 deadline)
  for:
  - what
- id: cmp-owner
  bytecode: '0x49f8d1cbe7c996eaacc99048dc0088e8143b2bb7'
  has: 5b6001600160a01b03828116911690811491908215
  says: the recovered signer is compared with the token's owner
  for:
  - evidence-1
  - justification
- id: operator
  bytecode: '0x49f8d1cbe7c996eaacc99048dc0088e8143b2bb7'
  has: 5b9091505f52600560205260405f209060018060a01b03165f5260205260
  says: otherwise the signer must be an operator the owner approved (operator approvals, slot 5)
  for:
  - evidence-1
- id: no1271
  bytecode: '0x49f8d1cbe7c996eaacc99048dc0088e8143b2bb7'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0x49f8d1cbe7c996eaacc99048dc0088e8143b2bb7'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - evidence-1
  - what
- id: permit-live
  call: '0x49f8d1cbe7c996eaacc99048dc0088e8143b2bb7'
  fn: permit(address,uint256,uint256,bytes)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '21'
  - '1099511627776'
  - '0x9396339e231cc2d1053692b3db5f689faab107b78a6519a7669e5767ea01fe5447f6f6681d769711d35e27853e0081e10cd999d3bf281b7cc9dded116579990c1b'
  reverts_with: 'ERC721Permit: invalid signature'
  says: permit is open at the block and reaches the signature check, refusing a signature that is not the holder's
  for:
  - what
- id: owner
  call: '0x49f8d1cbe7c996eaacc99048dc0088e8143b2bb7'
  fn: owner()(address)
  is: '0x9e35d63116236c1d64cdc2d12e2727855a7ce165'
  says: the contract's owner at the block
  for:
  - evidence-2
  - what
- id: relay-tx
  tx: '0x03f287fa1b5b446f7f10345fa717e154205da56642010ac1d9d64530942e553a'
  to: '0x49f8d1cbe7c996eaacc99048dc0088e8143b2bb7'
  ok: true
  says: a batchPermitAndTransfer sent by the owner succeeded
  for:
  - evidence-2
  - what
- id: relay-approval
  logs: '0x49f8d1cbe7c996eaacc99048dc0088e8143b2bb7'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 26268189
  to: 26268189
  has: 163162d3f0ae46f653a3b9477d5589c7f9db6c84
  says: in that block the permit approved a spender for token 21 on behalf of its holder 0x1631...6c84
  for:
  - evidence-2
  - what
- id: relay-transfer
  logs: '0x49f8d1cbe7c996eaacc99048dc0088e8143b2bb7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26268189
  to: 26268189
  has: 69d4e16404f0bdb6e627d02c8b977599bb3f6e9e
  says: in that block token 21 was transferred to 0x69d4...6e9e
  for:
  - evidence-2
- id: holder
  call: '0x49f8d1cbe7c996eaacc99048dc0088e8143b2bb7'
  fn: ownerOf(uint256)(address)
  args:
  - '21'
  is: '0x69d4e16404f0bdb6e627d02c8b977599bb3f6e9e'
  says: token 21 belongs to a user account, not the contract's owner
  for:
  - whose
- id: holder-eoa
  code: '0x69d4e16404f0bdb6e627d02c8b977599bb3f6e9e'
  is: empty
  says: that holder's account has no code at the block
  for:
  - whose
- id: direct-transfer
  call: '0x49f8d1cbe7c996eaacc99048dc0088e8143b2bb7'
  data: '0x23b872dd00000000000000000000000069d4e16404f0bdb6e627d02c8b977599bb3f6e9e000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000015'
  from: '0x69d4e16404f0bdb6e627d02c8b977599bb3f6e9e'
  is: 0x
  says: the holder of token 21 can transfer it by a direct call, without a signature
  for:
  - action
  - justification
  - what
- id: direct-approve
  call: '0x49f8d1cbe7c996eaacc99048dc0088e8143b2bb7'
  fn: approve(address,uint256)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '21'
  from: '0x69d4e16404f0bdb6e627d02c8b977599bb3f6e9e'
  is: ''
  says: the holder of token 21 can approve a spender by a direct call
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-49f8d1cb, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost, PQ-19, INFORMATIONAL, a candidate from bytecode. The old row''s stored
    signer was copied from an unrelated template: the XRP SEOUL 2026 NFT 0x49f8d1cb compares its one ecrecover result
    with the token''s holder or that holder''s approved operator, with no ERC-1271 path, so a holder whose account
    takes real code loses permit and batchPermitAndTransfer but keeps approve and transferFrom. The permit path
    is open at the block. The refuter agreed with no objections.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit routine (0x127e) checks deadline, recovers via ecrecover, compares with token owner or operator; tx 0x03f287fa from the owner approved token 21 then moved it; direct approve/transfer succeed"
  claims: "c1ea3394698fea261d50825b50bddaa6ec298a9ebd24fe18a60f3ad6ba53b6b8"
related: []
---

## What happens

This NFT lets a holder approve a spender with an ECDSA-signed permit; the contract's owner submits such permits to move holders' tokens. The path is open at the block. If a holder's account takes real code, its permits fail; an EIP-7702 delegation keeps working, and direct transfers still work.

## Evidence

- The [bytecode](https://etherscan.io/address/0x49f8d1cbe7c996eaacc99048dc0088e8143b2bb7#code) recovers a permit signer with ECDSA, accepts only the token's owner or its operator, and has no ERC-1271 call.
- In [this transaction](https://etherscan.io/tx/0x03f287fa1b5b446f7f10345fa717e154205da56642010ac1d9d64530942e553a) the contract's owner moved token 21 on its holder's signed permit.

## Reviewer notes

### Mechanism

Unverified ERC-721 (name() 'XRP SEOUL 2026', 7,428 bytes), read from the disassembly. permit(address,uint256,uint256,bytes) (0x745a41bc) and batchPermitAndTransfer (0xcf6728aa) reach one routine (0x127e): it reverts 'ERC721Permit: expired' past the deadline, hashes Permit(address spender,uint256 tokenId,uint256 nonce,uint256 deadline) with the per-token nonce (slot 11) under EIP-712, recovers with OpenZeppelin ECDSA (precompile 0x01 called with all gas, 0x1c90), and compares the signer with the token's owner from slot 2 (0x1335), else with the owner's operator approvals in slot 5 (0x1409); otherwise it reverts 'ERC721Permit: invalid signature'. On success it bumps the nonce and writes the token approval (Approval event). batchPermitAndTransfer, callable by anyone, skips the permit when the caller is already authorized, else permits the caller, then safe-transfers each token. Standard approve and transferFrom stay open to the holder. Under EIP-8151 a holder whose account has real code recovers nothing, so its permits revert; a delegated account still recovers. No pause flag guards the path; nextTokenId is 91 at the block and the owner relayed permits in October 2026.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: A stored signer key (the old row's claim, copied from an unrelated template): the recovered address is compared with the token's owner and its operators, not with a stored key; the owner role only mints.
- Ruled out: A fixed gas amount: the recovery forwards all gas (GAS before STATICCALL). No replay of this family is recorded; tx 0x03f287fa used 95,707 of a 120,347 gas limit with one recovery.
- Ruled out: Copies: the row names 3 addresses with this code; this card is this address only, which is in use (93 calls in 90 days).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
