---
id: contract-157ad40f-rotate-signer-before-migrating
format: 2
title: Token record updates stop if the signer key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x157ad40f43e26e72909f16bb07f2ca97466df849'
  code: bytecode
  code_url: https://etherscan.io/address/0x157ad40f43e26e72909f16bb07f2ca97466df849#code
  copies: 2
  family: 74630467be4635ff2c167fb243546749
  upgradeable: 'no'
  admin: '0xaa48208df756c7feb57ee99c028b7040cc090549'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Replace the signer with setSignerAddress before the signer's account (today the owner's) moves to real code.
evidence_level: bytecode
checks:
- id: path
  bytecode: '0x157ad40f43e26e72909f16bb07f2ca97466df849'
  has: 5b6000600c60009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614905090565b601060009054906101000a900460ff1615611eb357600080fd5b611ebc8c61176e565b73ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614611ef357600080fd5b844210611eff57600080fd5b833414611f0b57600080fd5b60008c8c8c8c8c8c8c8c8c6002604051602001808b81526020018a81526020018981526020018881526020018781526020018681526020018581526020018481526020018381526020018260ff1660ff167f01000000000000000000000000000000000000000000000000000000000000000281526001019a5050505050505050505050604051602081830303815290604052805190602001209050601160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1660018286868660405160008152602001604052604051808581526020018460ff1660ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa15801561203d573d6000803e3d6000fd5b5050506020604051035173ffffffffffffffffffffffffffffffffffffffff161461206757600080fd
  says: 'signed update: not paused, caller owns token, deadline, price; ecrecover with all gas must equal slot 0x11'
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  bytecode: '0x157ad40f43e26e72909f16bb07f2ca97466df849'
  has: 5b6112d9611e41565b6112e257600080fd5b600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415801561134b57503073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614155b61135457600080fd5b80601160006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055505056
  says: setSignerAddress requires isOwner, refuses zero and the contract's own address, and writes the new signer
    to slot 0x11
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x157ad40f43e26e72909f16bb07f2ca97466df849'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: fallback
  bytecode: '0x157ad40f43e26e72909f16bb07f2ca97466df849'
  has: 610436575b600080fd5b348015
  says: the dispatcher's default target (offset 0x263) reverts
  for:
  - what
- id: signer
  storage: '0x157ad40f43e26e72909f16bb07f2ca97466df849'
  slot: '0x11'
  is: '0xaa48208df756c7feb57ee99c028b7040cc090549'
  says: the stored signer, which signerAddress() returns, is 0xaa48…0549
  for:
  - action
  - justification
  - what
- id: owner
  storage: '0x157ad40f43e26e72909f16bb07f2ca97466df849'
  slot: '0x0c'
  is: '0xaa48208df756c7feb57ee99c028b7040cc090549'
  says: the owner, which owner() returns, is the same address as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  storage: '0x157ad40f43e26e72909f16bb07f2ca97466df849'
  slot: '0x10'
  is: '0x167cae9c242c9a3318305e89cd3fdaa6f0dd623200'
  says: the pause flag (low byte) is false; bytes 1-20 hold the treasury 0x167c…6232
  for:
  - what
- id: eoa
  code: '0xaa48208df756c7feb57ee99c028b7040cc090549'
  is: empty
  says: the signer and owner account has no code
  for:
  - action
  - what
- id: live
  nonce: '0xaa48208df756c7feb57ee99c028b7040cc090549'
  min: 208
  says: the signer and owner account has sent at least 208 transactions
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-157ad40f, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token-record contract at 0x157ad40f: a stored-signer notice (PQ-17), re-rated from
    LOW to INFORMATIONAL and kept a candidate at bytecode level. The payable update (0x93ccac66) requires the caller
    to hold the token, the contract to be unpaused (it is unpaused at the block), and an ecrecover result equal
    to slot 0x11; the precompile gets all remaining gas. setSignerAddress (0x046dc166, owner-only) is the only writer
    of slot 0x11. The signer and the owner are the same account, 0xaa48208d (no code, 208 transactions sent). There
    is no ERC-1271 path, and no other function updates an existing record. whose is left empty: no check shows whose
    money is at stake. Refuter agreed with no objections; verify_card accepted (--answer). No correction.'
- who: "reader-77"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show selector 0x93ccac66 compares the ecrecover result with slot 0x11, owner-only setSignerAddress is its only writer, and paused is false"
  claims: "0383c038a09596ea16e511b1a18dee01a2e63d4cf50e9dbb0e0d822dead10482"
related: []
---

## What happens

A token's holder pays to update that token's stored record with an ECDSA signature from one stored signer key. Updates are not paused; the signer is the owner's own account, which has no code. If it takes real code, updates fail until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x157ad40f43e26e72909f16bb07f2ca97466df849#code) recovers the signer with ecrecover and reverts unless it equals the stored signer.
- The [contract code](https://etherscan.io/address/0x157ad40f43e26e72909f16bb07f2ca97466df849#code) lets the owner replace the stored signer with setSignerAddress.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. The payable function with selector 0x93ccac66 checks that the contract is not paused (slot 0x10, low byte), that the caller owns the token (ownerOf), that block.timestamp is below a deadline argument and that msg.value equals a price argument. It hashes nine arguments and a constant with keccak256, calls the ecrecover precompile with all remaining gas, and reverts unless the result equals the address in slot 0x11. It then sends msg.value to the treasury (slot 0x10, bytes 1-20) and writes six fields of the token's record (mapping at slot 0x13). setSignerAddress (0x046dc166) is owner-only (isOwner compares slot 0x0c with the caller) and refuses the zero address and the contract itself; it is the only write to slot 0x11 in the runtime code. signerAddress() and owner() return slots 0x11 and 0x0c. Guards at the block: paused is false (live); pausers can pause it again; the deadline and price are per-signature arguments. Other writers of the record: a minter-only mint writes a record only when none exists, and the holder can burn the token, which deletes it; neither updates an existing record.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the ERC-1271 selector 0x1626ba7e is absent from the code, and the recovered address is compared only with slot 0x11.
- Ruled out: a fixed gas amount to the precompile: the call forwards all remaining gas (GAS before STATICCALL).
- Ruled out: another function behind the fallback: the dispatcher's default target reverts.
- Ruled out: a key nobody can replace: the owner is an account with no code that has sent 208 transactions, and setSignerAddress replaces the signer.
- Ruled out: the one other address running this code: the dossier does not name it; this address is in use (18 calls in the 90 days to the block), so the card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
