---
id: contract-7e564a95-rotate-signer-before-migrating
format: 2
title: Reward claims stop if the signer key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can then set a new signer key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  code: bytecode
  code_url: https://etherscan.io/address/0x7e564a95c03d97a8074a24e90c1125a45e9af5f7#code
  copies: 2
  family: ec06c1afe679c28527c5cc6be1eacbe1
  admin: '0x7cd312a262a90dc67b87a9e8e3b631b12070188c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer key with updateSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  is: contract
  bytes: 2802
  says: the address runs 2,802 bytes of unverified code
  for:
  - notes
- id: claimsel
  selector: '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  fn: claim(uint256,uint256,uint256,bytes)
  says: the code has claim
  for:
  - evidence-1
- id: calllib
  bytecode: '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  has: 860152855173a72f694621a39777f38eea759b2cb5de27a2a25e95631ae895fa
  says: claim calls verify(address,address,uint256,uint256,uint256,bytes) on the library 0xa72f6946 by delegatecall
  for:
  - evidence-1
  - what
- id: libcode
  code: '0xa72f694621a39777f38eea759b2cb5de27a2a25e'
  is: contract
  says: the library has code at the block
  for:
  - notes
- id: librec
  bytecode: '0xa72f694621a39777f38eea759b2cb5de27a2a25e'
  has: 60018682858560405160008152602001604052604051808581526020018460ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa
  says: the library recovers the signature with the precompile at address 1, giving it all remaining gas
  for:
  - evidence-1
  - what
- id: libcmp
  bytecode: '0xa72f694621a39777f38eea759b2cb5de27a2a25e'
  has: 5b9050886001600160a01b0316610375828661038c565b6001600160a01b031614999850505050505050505056
  says: verify returns whether the recovered address equals the signer argument
  for:
  - evidence-1
  - justification
  - what
- id: liblen
  bytecode: '0xa72f694621a39777f38eea759b2cb5de27a2a25e'
  has: 5b600080600083516041
  says: the library requires a 65-byte signature
  for:
  - what
- id: no1271
  selector: '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract never asks a signer through ERC-1271
  for:
  - what
- id: no1271-lib
  selector: '0xa72f694621a39777f38eea759b2cb5de27a2a25e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the library never asks a signer through ERC-1271
  for:
  - what
- id: signer
  call: '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  fn: signer()(address)
  is: '0xd916731c0063e0c8d93552be0a021c9ae15ff183'
  says: the stored signer is 0xd916731c
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0xd916731c0063e0c8d93552be0a021c9ae15ff183'
  is: empty
  says: the signer has no code
  for:
  - notes
- id: signer-nonce
  nonce: '0xd916731c0063e0c8d93552be0a021c9ae15ff183'
  is: 0
  says: the signer has sent no transaction; it signs off chain
  for:
  - notes
- id: owner
  call: '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  fn: owner()(address)
  is: '0x7cd312a262a90dc67b87a9e8e3b631b12070188c'
  says: the owner is 0x7cd312a2
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-eoa
  code: '0x7cd312a262a90dc67b87a9e8e3b631b12070188c'
  is: empty
  says: the owner has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-nonce
  nonce: '0x7cd312a262a90dc67b87a9e8e3b631b12070188c'
  is: 58
  says: the owner has sent 58 transactions, so its key is live
  for:
  - notes
- id: setsig
  bytecode: '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  has: 5b6000546001600160a01b031633146107b557600080fd5b600180546001600160a01b0319166001600160a01b03838116919091179182
  says: updateSigner reverts unless the caller is the owner in slot 0, then writes the new signer to slot 1
  for:
  - action
  - evidence-3
  - justification
  - what
- id: updsel
  selector: '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  fn: updateSigner(address)
  says: the code has updateSigner
  for:
  - action
  - evidence-3
- id: paused
  call: '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  fn: paused()(bool)
  is: false
  says: claims are not paused
  for:
  - what
- id: eth0
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: balcheck
  bytecode: '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  has: 5b814710156105ef5760
  says: claim reverts unless the contract's own ETH balance covers the amount ('treasury insufficient balance')
  for:
  - what
- id: disp
  bytecode: '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  has: '60806040526004361061009157'
  says: a call with no function selector jumps to the fallback
  for:
  - what
- id: fb
  bytecode: '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  has: 5b005b34801561
  says: the fallback stops without checking the value, so plain ETH transfers are accepted
  for:
  - what
- id: ethcoll
  bytecode: '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  has: 5b6000546001600160a01b0316331461074357600080fd5b6000546001600160a01b03166103a4818361096356
  says: emergencyCollectEth is owner-only and sends ETH to the owner
  for:
  - notes
- id: ethcollsel
  selector: '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  fn: emergencyCollectEth(uint256)
  says: the code has emergencyCollectEth
  for:
  - notes
- id: tokcoll
  bytecode: '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  has: 00546001600160a01b0316331461038c57600080fd5b6000546103a49083906001600160a01b03168361080f56
  says: emergencyCollectToken is owner-only and transfers the token to the owner
  for:
  - notes
- id: tokcollsel
  selector: '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  fn: emergencyCollectToken(address,uint256)
  says: the code has emergencyCollectToken
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  is: '100000000000'
  says: the contract holds 100000000000 wei of WETH
  for:
  - notes
- id: t1
  call: '0xabcffedb756f4ea2086da0838fa12fc53150e3ea'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  is: '1400000'
  says: an unpriced token balance
  for:
  - notes
- id: t2
  call: '0x2d56c1e6f1d4a075d231d4938bdf5aace93e4a60'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  is: '1700000'
  says: an unpriced token balance
  for:
  - notes
- id: t3
  call: '0xba8a7a3483ed45291d61cef5d1a28d8f5ad45399'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  is: '2700000000000000000'
  says: an unpriced token balance
  for:
  - notes
- id: t4
  call: '0xcb696c86917175dfb4f0037ddc4f2e877a9f081a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  is: '3177900000000000000'
  says: an unpriced token balance
  for:
  - notes
- id: n1
  call: '0x32c45dd634f58e90776543e29978722fc2b7733e'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  - 0
  is: 0
  says: an ERC-1155 balance of zero
  for:
  - notes
- id: n2
  call: '0x105c6167e7563f42b8d1f5dde6371c649fd1b224'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  - 0
  is: 0
  says: an ERC-1155 balance of zero
  for:
  - notes
- id: n3
  call: '0xce411f9dce86c97308639f305c15ebd3509a5213'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  - 0
  is: 0
  says: an ERC-1155 balance of zero
  for:
  - notes
- id: n4
  call: '0x3f4ece7024bcc4a5e5f1cf0121202b1de2bde2f6'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  - 0
  is: 0
  says: an ERC-1155 balance of zero
  for:
  - notes
- id: n5
  call: '0x8d81356da4516bf7c991f6a131d987b12c0ed586'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  - 0
  is: 1
  says: the contract holds one ERC-1155 token
  for:
  - notes
- id: lasttx
  tx: '0xe50840ec8fc16565c5ec8f0d8ec6fc04a3d2f5f34b679424e7f6e4f61a16538f'
  to: '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  ok: true
  says: a claim call to this contract succeeded
  for:
  - evidence-2
- id: lastlog
  logs: '0x7e564a95c03d97a8074a24e90c1125a45e9af5f7'
  topic: '0x68e1caf97c4c29c1ac46024e9590f80b7a1f690d393703879cf66eea4e1e8421'
  from: 24420079
  to: 24422078
  min: 1
  says: the contract logged a paid claim in block 24,422,078
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7e564a95, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified reward contract: claims pay only on a voucher signed with ECDSA by one stored signer
    key, no ERC-1271; the owner key can replace it with updateSigner, so the issue is rotate-signer-before-migrating.
    INFORMATIONAL PQ-17 candidate; dormant (no ETH to pay). Refuter agreed; after verification the notes'' token
    count was corrected to the four checked.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers via library and compares with stored signer (libcmp, signer), owner EOA can updateSigner (setsig, owner-eoa); not paused, 0 ETH, fallback accepts ETH: dormant"
  claims: "82791bde6657f07ba621717d6df0160e4129290d090f510dd34a2ef6a72efcd7"
related: []
---

## What happens

Claims pay ETH to a caller holding a voucher signed by one stored signer key, checked with ECDSA only. It is not paused but holds no ETH, so paying claims revert until ETH is sent to it. If the signer's account takes real code, claims fail until the owner sets a new key.

## Evidence

- [claim](https://etherscan.io/address/0x7e564a95c03d97a8074a24e90c1125a45e9af5f7#code) hands the stored signer and the claim to a library that recovers the signature and compares the two.
- [A paid claim](https://etherscan.io/tx/0xe50840ec8fc16565c5ec8f0d8ec6fc04a3d2f5f34b679424e7f6e4f61a16538f) shows the signed path in use.
- [updateSigner](https://etherscan.io/address/0x7e564a95c03d97a8074a24e90c1125a45e9af5f7#code) lets the owner, a key-held account without code, replace the signer key.

## Reviewer notes

### Mechanism

claim(uint256,uint256,uint256,bytes) delegate-calls verify on the library at 0xa72f6946, passing the signer in slot 1, the caller and the three numbers. The library requires a 65-byte signature, recovers it with the ecrecover precompile given all remaining gas, and returns whether the result equals the stored signer; claim reverts with 'invalid signature' otherwise. It then requires the contract's own ETH balance to cover the amount, that the voucher is not yet used and that the contract is not paused, and sends the ETH to the caller with all gas. updateSigner(address) is owner-only and writes slot 1. The owner (slot 0) is an account without code that has sent transactions; the signer has no code and has sent none, so it signs off chain. The owner can also take out ETH (emergencyCollectEth) and any token (emergencyCollectToken); neither pays a claimant.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 for a signer with code: neither this code nor the library has isValidSignature, and the library accepts only 65 bytes.
- Ruled out: a direct path for the same payout: no function pays a claimant without the signer's voucher; the owner's two sweeps send funds to the owner.
- Ruled out: closed for good: not paused, the signer is set, and ETH sent to it is accepted by the fallback, so the path reopens when it is funded.
- Ruled out: a voucher checked later (rated issue): the owner can already void every voucher without migrating, by updateSigner or by sweeping the ETH.
- Ruled out: holdings: no ETH; 100000000000 wei of WETH, four unpriced ERC-20s and one ERC-1155 token read with balanceOf; four other ERC-1155s read at 0.
- Ruled out: the old note described another contract's claimOther; the code here checks the stored signer, not the claimant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
