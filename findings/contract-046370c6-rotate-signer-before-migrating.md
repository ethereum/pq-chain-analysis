---
id: contract-046370c6-rotate-signer-before-migrating
format: 2
title: Red packet claims stop if the claim signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the claim signer's account takes real code, and the owner can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x046370c64ae1ee02a684f7ad9dcc8fd943d596c5'
  code: bytecode
  code_url: https://etherscan.io/address/0x046370c64ae1ee02a684f7ad9dcc8fd943d596c5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7302e2f5ac1bf464cf2d88ab91788779bec1a59f'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the claim signer with setClaimSigner before that key's account takes real code.
evidence_level: bytecode
checks:
- id: redpacket
  bytecode: '0x046370c64ae1ee02a684f7ad9dcc8fd943d596c5'
  has: 5265645061636b6574
  says: the code holds the EIP-712 domain name RedPacket
  for:
  - what
- id: ecrec
  bytecode: '0x046370c64ae1ee02a684f7ad9dcc8fd943d596c5'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x046370c64ae1ee02a684f7ad9dcc8fd943d596c5'
  has: 5b6001600160a01b031614610a2957604051638964e19b60e01b
  says: the claim compares the recovered address with the signer loaded from slot 4 and reverts with 0x8964e19b
    when they differ
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x046370c64ae1ee02a684f7ad9dcc8fd943d596c5'
  fn: claimSigner()(address)
  is: '0xede0d86e11a65c748e82186a4465240300743f0e'
  says: the stored claim signer at the block
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0xede0d86e11a65c748e82186a4465240300743f0e'
  is: empty
  says: the claim signer's account has no code at the block
  for:
  - what
- id: no1271
  bytecode: '0x046370c64ae1ee02a684f7ad9dcc8fd943d596c5'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: setter
  bytecode: '0x046370c64ae1ee02a684f7ad9dcc8fd943d596c5'
  has: 5b610f8561105256
  says: setClaimSigner's body starts by calling the owner check at offset 0x1052 before writing slot 4
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  bytecode: '0x046370c64ae1ee02a684f7ad9dcc8fd943d596c5'
  has: 5b6002546001600160a01b0316331461059f
  says: the owner check requires the caller to be the address in slot 2, the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x046370c64ae1ee02a684f7ad9dcc8fd943d596c5'
  fn: owner()(address)
  is: '0x7302e2f5ac1bf464cf2d88ab91788779bec1a59f'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x7302e2f5ac1bf464cf2d88ab91788779bec1a59f'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x7302e2f5ac1bf464cf2d88ab91788779bec1a59f'
  is: 1
  says: the owner has sent a transaction
  for:
  - action
  - evidence-2
  - justification
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x046370c64ae1ee02a684f7ad9dcc8fd943d596c5'
  is: 1000000
  says: the contract holds 1 USDT
  for:
  - what
  - whose
- id: packet1
  call: '0x046370c64ae1ee02a684f7ad9dcc8fd943d596c5'
  fn: packets(uint256)(address,address,uint256,uint256,uint64,uint32,uint32,bool)
  args:
  - 1
  is:
  - '0x05d773dbdaf554ed5721313c12e6da153275af61'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - 1000000
  - 1000000
  - 1791560387
  - 1
  - 0
  - false
  says: 'packet 1: creator 0x05d7…af61, 1 USDT of which 1 USDT remains, expiry 1791560387 (2026-10-09), not refunded'
  for:
  - evidence-3
  - what
  - whose
- id: create-tx
  tx: '0x755249a4e7f3f9d69095f14d94fd8ca7580ffca1da6b6ee637cb566934f974ba'
  to: '0x046370c64ae1ee02a684f7ad9dcc8fd943d596c5'
  ok: true
  says: the creator's transaction that funds a packet with 1 USDT
  for:
  - evidence-3
  - whose
- id: refund
  call: '0x046370c64ae1ee02a684f7ad9dcc8fd943d596c5'
  data: '0x1402b17a0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: 'refundExpired(1) from an unrelated address succeeds: packet 1 is past its expiry and is returned to its
    creator without a signature'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-046370c6, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17), candidate (bytecode only): the RedPacket contract pays
    claims only on an ECDSA signature from the claim signer in slot 4 (no code, no ERC-1271 path); the owner, a
    plain account, replaces it with setClaimSigner. Its only packet (1 USDT) has expired and anyone can refund it
    to the creator without a signature. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: claims need an ECDSA signature equal to the claim signer in slot 4, the live owner can replace it, and the expired packet refunds without a signature. A PQ-17 notice at INFORMATIONAL, candidate on bytecode evidence."
  claims: "7639493f764518aae5e777244f2da7385606a9d75bee5d3182521f186ea6663c"
related: []
---

## What happens

This red packet contract pays a claim only on an ECDSA signature of its stored claim signer, which the owner can replace. If that signer's account takes real code, claims fail; an EIP-7702 delegation still works. It holds 1 USDT of an expired packet; anyone can return it to its creator unsigned.

## Evidence

- The [contract code](https://etherscan.io/address/0x046370c64ae1ee02a684f7ad9dcc8fd943d596c5#code) is unverified; its claim recovers the signature with ECDSA and compares it with the stored claim signer.
- [setClaimSigner](https://etherscan.io/address/0x046370c64ae1ee02a684f7ad9dcc8fd943d596c5#code) replaces the claim signer and only the owner, an account without code, can call it.
- A [transaction](https://etherscan.io/tx/0x755249a4e7f3f9d69095f14d94fd8ca7580ffca1da6b6ee637cb566934f974ba) by its creator funds packet 1 with 1 USDT.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly and a decompiler's output. The claim function (selector 0xc60722f3) checks the packet, its expiry and the claimer, builds an EIP-712 digest (domain name RedPacket), and calls the ecrecover precompile with all remaining gas (offset 0x16bc). At offset 0x9b2 it loads storage slot 4, whose low 160 bits are the claim signer (bits 160 and 168 are the create and claim pause flags), and at 0xa02 compares it with the recovered address, reverting with 0x8964e19b when they differ. setClaimSigner (0xfed80d43, body at 0xf7d) first runs the owner check at 0x1052 (caller equals slot 2, else OwnableUnauthorizedAccount 0x118cdaa7), refuses the zero address, and writes the new signer into slot 4. refundExpired(uint256) needs no signature: after expiry anyone can send the packet's remainder to its creator. Creating a packet (0xf367bb6b) pulls tokens from the caller with transferFrom.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e does not occur in the code.
- Ruled out: a fixed gas amount: the precompile call passes GAS, all remaining gas.
- Ruled out: a closed path: neither pause flag is set at the block (slot 4 holds only the signer), so new packets can be created and claimed.
- Ruled out: an owner function that pays out a packet: the dispatcher has none besides refundExpired, which pays the creator after expiry.
- Ruled out: a rechecked signature: a claim signature only lets a claimer take part of a packet; nobody gives anything up for it, and the creator can still refund after expiry.
- Ruled out: an implementation used only by proxies: the address holds a funded packet and its creator called it directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
