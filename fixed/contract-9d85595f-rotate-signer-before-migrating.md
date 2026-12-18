---
id: contract-9d85595f-rotate-signer-before-migrating
format: 2
title: EasyRouter swaps stop if the signer key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account moves to real code; the owner can then install a new signer key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d85595fe4e75d9811c7c0991333ee9768891093'
  code: bytecode
  code_url: https://etherscan.io/address/0x9d85595fe4e75d9811c7c0991333ee9768891093#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ea519f80f509fade72db90baa279a3c83fac0e5'
value:
  usd: 1377
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner install a new signer key with the signer setter before the current signer's account moves
  to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x9d85595fe4e75d9811c7c0991333ee9768891093'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code holds the ECDSA upper bound on s that OpenZeppelin 5 tryRecover checks
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x9d85595fe4e75d9811c7c0991333ee9768891093'
  has: 19457468657265756d205369676e6564204d6573736167653a0a
  says: the code builds the Ethereum signed-message prefix before recovering
  for:
  - what
- id: badsig
  bytecode: '0x9d85595fe4e75d9811c7c0991333ee9768891093'
  has: 45617379526f757465723a20696e76616c6964207369676e6174757265
  says: 'the code reverts with the text EasyRouter: invalid signature'
  for:
  - evidence-1
  - what
- id: signer-read
  bytecode: '0x9d85595fe4e75d9811c7c0991333ee9768891093'
  has: 8060a01b0360095416916040
  says: the swap function reads storage slot 9 as an address before it recovers the signature
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x9d85595fe4e75d9811c7c0991333ee9768891093'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature
  for:
  - what
- id: signer-slot
  storage: '0x9d85595fe4e75d9811c7c0991333ee9768891093'
  slot: '0x9'
  is: '0x000000000000000000000000ce01c1466d18019c82d4d19cf390b6efa017f8b2'
  says: slot 9 holds the signer address
  for:
  - evidence-2
  - what
- id: signer-call
  call: '0x9d85595fe4e75d9811c7c0991333ee9768891093'
  data: '0x238ac933'
  is: '0x000000000000000000000000ce01c1466d18019c82d4d19cf390b6efa017f8b2'
  says: the public getter 0x238ac933 returns the same address as slot 9
  for:
  - evidence-2
- id: signer-plain
  code: '0xce01c1466d18019c82d4d19cf390b6efa017f8b2'
  is: empty
  says: the signer is a plain account with no code at the block
  for:
  - evidence-2
  - what
- id: setter
  bytecode: '0x9d85595fe4e75d9811c7c0991333ee9768891093'
  has: 636c19e783146115f857
  says: selector 0x6c19e783 is dispatched to a function at 0x15f8
  for:
  - action
  - justification
  - what
- id: setter-write
  bytecode: '0x9d85595fe4e75d9811c7c0991333ee9768891093'
  has: 5b6001600160601b0360a01b6009541617600955
  says: that function replaces the address in storage slot 9
  for:
  - notes
- id: owner
  storage: '0x9d85595fe4e75d9811c7c0991333ee9768891093'
  slot: '0x0'
  is: '0x0000000000000000000000002ea519f80f509fade72db90baa279a3c83fac0e5'
  says: slot 0 holds the owner address
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0x2ea519f80f509fade72db90baa279a3c83fac0e5'
  min: 1
  says: the owner account has sent transactions
  for:
  - action
- id: idle-fee-slot1-then
  storage: '0x9d85595fe4e75d9811c7c0991333ee9768891093'
  slot: '0x1'
  at: 21323885
  is: '0x000000000000000009955c8bedb355fb000000000000000000b9011c965873c3'
  says: the fee accumulator in slot 1 at block 21323885
  for:
  - what
- id: idle-fee-slot1-now
  storage: '0x9d85595fe4e75d9811c7c0991333ee9768891093'
  slot: '0x1'
  is: '0x000000000000000009955c8bedb355fb000000000000000000b9011c965873c3'
  says: 'the same value at the pinned block: no swap has paid a fee since'
  for:
  - what
- id: idle-balance-then
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9d85595fe4e75d9811c7c0991333ee9768891093'
  at: 21323885
  is: '762907867061135343'
  says: the router held the same ETH at block 21323885 as at the pinned block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9d85595f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/justification: the card must state the router is dormant: fee slots 1 and 2 and the ETH
    balance are unchanged from block 21323885 to the pinned block, and the owner''s nonce is 13 at both; The header''s
    ''0 transactions in 90 days'' does not say dormant; add the two-block checks (the card was edited after this
    answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EasyRouter swaps stop if the signer key''s account moves to real code. EasyRouter''s swap recovers
    an ECDSA signature and reverts unless it matches the one signer key stored in the contract. If that signer takes
    real code, swaps revert; an EIP-7702 delegation keeps working. The owner can install a new signer. Its fee slot
    and ETH are unchanged since block 21.3M. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact
    liveness, whose None. Refuter: disagree. Refuter''s objection applied.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: swap reverts unless the recovered address equals slot 9's signer, with no ERC-1271; owner-only selector 0x6c19e783 replaces it, as the bytecode checks show."
  claims: "52d1dbcd149d1031f5c08156f42eed36e22515c97486c9fb18898a1ed5f39e32"
related: []
---

## What happens

EasyRouter's swap recovers an ECDSA signature and reverts unless it matches the one signer key stored in the contract. If that signer takes real code, swaps revert; an EIP-7702 delegation keeps working. The owner can install a new signer. Its fee slot and ETH are unchanged since block 21.3M.

## Evidence

- [Runtime code](https://etherscan.io/address/0x9d85595fe4e75d9811c7c0991333ee9768891093#code) reverts with "EasyRouter: invalid signature" unless the recovered address is the stored signer.
- The [signer](https://etherscan.io/address/0xce01c1466d18019c82d4d19cf390b6efa017f8b2) is a plain account with no code, kept in storage slot 9.

## Reviewer notes

### Mechanism

The swap entry point (selector 0xf7eee6d2, 0x1e0 bytes of calldata) hashes its arguments, prefixes the Ethereum signed-message header, and recovers the signer with OpenZeppelin 5.x style ECDSA (65-byte signatures, the s bound 0x7fff...20a0 and the custom errors ECDSAInvalidSignature, ECDSAInvalidSignatureLength, ECDSAInvalidSignatureS are all in the code). It then compares the recovered address with storage slot 9 (read as the low 160 bits) and reverts with 'EasyRouter: invalid signature' on a mismatch. There is no ERC-1271 call: the final isValidSignature selector 0x1626ba7e is absent. The selector 0x6c19e783 is owner-only (slot 0 compared with CALLER), rejects the zero address and writes slot 9. The code is unverified; I read it from the disassembly, with a decompiler only as a lead. State: the signer 0xce01..f8b2 has nonce 0 and no code; the owner 0x2ea5..c0e5 has sent transactions. The dossier shows no calls in the last 90 days; the study's table recovered 0xce01..f8b2 376 times between blocks 19,412,243 and 21,323,884 and slot 9 held the same address at 21,323,884. The contract holds 0.76 ETH; the owner has rescueEth, so the migration notice affects the swap path only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the code has no isValidSignature selector (0x1626ba7e absent).
- Ruled out: a direct owner function doing the swap without the signature: the owner-only functions set wallets, tokens and adapters or rescue assets; none performs the signed swap.
- Ruled out: a fixed gas amount for the recovery: the precompile is called with GAS, so no PQ-14 fault.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
