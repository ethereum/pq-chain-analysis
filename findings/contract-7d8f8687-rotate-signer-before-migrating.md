---
id: contract-7d8f8687-rotate-signer-before-migrating
format: 2
title: Unit mint and redeem stop if the signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7d8f8687c1f7a3002e75fdd0d6c10469e38f8690'
  code: bytecode
  code_url: https://etherscan.io/address/0x7d8f8687c1f7a3002e75fdd0d6c10469e38f8690#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3c1c5e42a38ef1254181653b1cd3966370ca2de0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Replace the signer key with setSigner before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: mint-ok
  call: '0x7d8f8687c1f7a3002e75fdd0d6c10469e38f8690'
  data: '0x723d9a5a00000000000000000000000000000000000000000000000000000000001e848000000000000000000000000000000000000000000000a728ebd7f828c6891c55000000000000000000000000384b41f96c83f08ec6677665af35c51b9c0aee9e000000000000000000000000000000000000000000000000000001a0d6b07d1d000000000000000000000000000000000000000000000000000000006ab5efbd0000000000000000000000000000000000000000033b2e3c9fd0803ce80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000154c9260000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000004120339207d4e41da974ad44b92b139ce01c539e81ed5c6c885bab41131365c70a1925f6c710c989be8d330106e24bae454d03b1c2cec40986154ca3abf4753a9f1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x384b41f96c83f08ec6677665af35c51b9c0aee9e'
  at: 26051897
  is: '0x00000000000000000000000000000000000000000000a8d92c4957c1c0c88e66'
  says: the real mint of September 2026 (selector 0x723d9a5a), re-run before it was mined, succeeds with the signature
    it carried
  for:
  - what
- id: mint-bad
  call: '0x7d8f8687c1f7a3002e75fdd0d6c10469e38f8690'
  data: '0x723d9a5a00000000000000000000000000000000000000000000000000000000001e848000000000000000000000000000000000000000000000a728ebd7f828c6891c55000000000000000000000000384b41f96c83f08ec6677665af35c51b9c0aee9e000000000000000000000000000000000000000000000000000001a0d6b07d1d000000000000000000000000000000000000000000000000000000006ab5efbd0000000000000000000000000000000000000000033b2e3c9fd0803ce80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000154c9260000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000004120339207d4e41da974ad44b92b139ce01c539e81ed5c6c885bab41131365c70a1925f6c710c989be8d330106e24bae454d03b1c2cec40986154ca3abf4753a9f1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x384b41f96c83f08ec6677665af35c51b9c0aee9e'
  at: 26051897
  override:
    '0x7d8f8687c1f7a3002e75fdd0d6c10469e38f8690':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: '0x05312688'
  says: the same mint reverts with a signature error once storage slot 1 (the signer key) holds another address
  for:
  - evidence-1
  - what
- id: red-ok
  call: '0x7d8f8687c1f7a3002e75fdd0d6c10469e38f8690'
  data: '0x0814b7bd00000000000000000000000000000000000000000000a8d92c4957c1c0c88e6600000000000000000000000000000000000000000000000000000000001e0fbf000000000000000000000000384b41f96c83f08ec6677665af35c51b9c0aee9e000000000000000000000000000000000000000000000000000001a0d6b0afb7000000000000000000000000000000000000000000000000000000006ab5efca0000000000000000000000000000000000000000033a85637387287b2737719a00000000000000000000000000000000000000000000a8d92c4957c1c0c88e6600000000000000000000000000000000000000000000000000000000175993e20000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000004181657009aace5447a51b7a2f83b8db18f17e14e8cb3a40693607fd09d9b582080a84f56e50d0d99d43507d0632b3c2376e0785cb743e67ecd0705c7204d769331b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x384b41f96c83f08ec6677665af35c51b9c0aee9e'
  at: 26051898
  is: '0x00000000000000000000000000000000000000000000000000000000001e5d7c'
  says: the real redeem of September 2026 (selector 0x0814b7bd), re-run before it was mined, succeeds
  for:
  - what
- id: red-bad
  call: '0x7d8f8687c1f7a3002e75fdd0d6c10469e38f8690'
  data: '0x0814b7bd00000000000000000000000000000000000000000000a8d92c4957c1c0c88e6600000000000000000000000000000000000000000000000000000000001e0fbf000000000000000000000000384b41f96c83f08ec6677665af35c51b9c0aee9e000000000000000000000000000000000000000000000000000001a0d6b0afb7000000000000000000000000000000000000000000000000000000006ab5efca0000000000000000000000000000000000000000033a85637387287b2737719a00000000000000000000000000000000000000000000a8d92c4957c1c0c88e6600000000000000000000000000000000000000000000000000000000175993e20000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000004181657009aace5447a51b7a2f83b8db18f17e14e8cb3a40693607fd09d9b582080a84f56e50d0d99d43507d0632b3c2376e0785cb743e67ecd0705c7204d769331b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x384b41f96c83f08ec6677665af35c51b9c0aee9e'
  at: 26051898
  override:
    '0x7d8f8687c1f7a3002e75fdd0d6c10469e38f8690':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: '0x05312688'
  says: the same redeem reverts with a signature error once storage slot 1 holds another address
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0x7d8f8687c1f7a3002e75fdd0d6c10469e38f8690'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x7d8f8687c1f7a3002e75fdd0d6c10469e38f8690'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call, so a signer with real code is never asked another way
  for:
  - what
- id: signer
  call: '0x7d8f8687c1f7a3002e75fdd0d6c10469e38f8690'
  fn: signer()(address)
  is: '0xf2511ab615ca0961b8e9a47a4c96e6f51172903d'
  says: the stored signer key at the block
  for:
  - evidence-1
- id: slot1
  storage: '0x7d8f8687c1f7a3002e75fdd0d6c10469e38f8690'
  slot: 1
  is: '0xf2511ab615ca0961b8e9a47a4c96e6f51172903d'
  says: storage slot 1 holds the signer key (with the pause flag clear)
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0xf2511ab615ca0961b8e9a47a4c96e6f51172903d'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: setsig-code
  bytecode: '0x7d8f8687c1f7a3002e75fdd0d6c10469e38f8690'
  has: 6bffffffffffffffffffffffff60a01b6001541617600155
  says: setSigner writes the new address into storage slot 1, keeping the pause flag
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsig-owner
  call: '0x7d8f8687c1f7a3002e75fdd0d6c10469e38f8690'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x3c1c5e42a38ef1254181653b1cd3966370ca2de0'
  is: 0x
  says: setSigner called by the owner succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsig-other
  call: '0x7d8f8687c1f7a3002e75fdd0d6c10469e38f8690'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x384b41f96c83f08ec6677665af35c51b9c0aee9e'
  reverts_with: '0x30cd7471'
  says: setSigner called by anyone else reverts with NotOwner
  for:
  - evidence-2
- id: owner
  call: '0x7d8f8687c1f7a3002e75fdd0d6c10469e38f8690'
  fn: owner()(address)
  is: '0x3c1c5e42a38ef1254181653b1cd3966370ca2de0'
  says: the owner at the block
  for:
  - evidence-2
- id: owner-eoa
  code: '0x3c1c5e42a38ef1254181653b1cd3966370ca2de0'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x3c1c5e42a38ef1254181653b1cd3966370ca2de0'
  is: 3
  says: the owner has sent transactions, so it is a live key
  for:
  - justification
- id: paused
  call: '0x7d8f8687c1f7a3002e75fdd0d6c10469e38f8690'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: allowed
  call: '0x7d8f8687c1f7a3002e75fdd0d6c10469e38f8690'
  data: '0xd63a8e11000000000000000000000000384b41f96c83f08ec6677665af35c51b9c0aee9e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the caller of the September 2026 mint and redeem is on the contract's allow list
  for:
  - what
- id: unitname
  call: '0xee70b02ab9e5dcbc0ba6c4d5ca0bc9ce9060997b'
  fn: name()(string)
  is: Unit
  says: the token this contract mints and burns is named Unit
  for:
  - what
- id: unitsupply
  call: '0xee70b02ab9e5dcbc0ba6c4d5ca0bc9ce9060997b'
  fn: totalSupply()(uint256)
  is: 0
  says: no Unit is in circulation at the block
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7d8f8687c1f7a3002e75fdd0d6c10469e38f8690'
  is: 119851
  says: the contract holds 0.119851 USDC at the block
  for:
  - evidence-3
- id: tx-mint
  tx: '0x2d46dfe3fd24b3fa812cf2813370f0cfdbffa2f35fb5289ead3d9abdbc1b041d'
  to: '0x7d8f8687c1f7a3002e75fdd0d6c10469e38f8690'
  ok: true
  says: a real mint on 2026-09-25
  for:
  - evidence-3
- id: tx-red
  tx: '0x9b9c7ea300dab7bc3de636138da2a85c92b29547dfba926110da27d9b95f230e'
  to: '0x7d8f8687c1f7a3002e75fdd0d6c10469e38f8690'
  ok: true
  says: a real redeem on 2026-09-25
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7d8f8687, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Unit token: mint and redeem need a 40-second ECDSA quote from the signer in slot 1,
    no ERC-1271; setSigner lets the owner (account without code) replace it. Supply 0, holds 0.119851 USDC. Migration
    notice, PQ-17, INFORMATIONAL (from LOW); candidate (bytecode). Refuter agreed; no corrections by the reader.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint-ok/mint-bad and red-ok/red-bad show mint and redeem need the slot 1 signer's quote; setsig-owner shows the owner replaces it"
  claims: "41c545344de1ed6c85c76f931bb514b3a3ddcc40d246487653658d113752907e"
related: []
---

## What happens

Allowed callers mint and redeem the Unit token for USDC here; each call needs a quote signed with ECDSA by one stored signer key. If that signer's account moves to real code, both stop until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x7d8f8687c1f7a3002e75fdd0d6c10469e38f8690#code) recovers the quote's signer with ecrecover; real mints and redeems revert once the stored key is another address.
- The [owner](https://etherscan.io/address/0x3c1c5e42a38ef1254181653b1cd3966370ca2de0) can replace the key with setSigner; any other caller is refused.
- At the block no Unit is in circulation and the contract holds 0.119851 USDC; the [last mint](https://etherscan.io/tx/0x2d46dfe3fd24b3fa812cf2813370f0cfdbffa2f35fb5289ead3d9abdbc1b041d) was on 2026-09-25.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Mint (0x723d9a5a) and redeem (0x0814b7bd) share one check: it reverts if paused (bit 160 of slot 1), if the caller is not in the allow list (mapping at slot 2), or if the quote expired; it then hashes chain id, this address and the quote fields, wraps them in the eth_sign prefix, recovers a 65-byte signature through the ecrecover precompile with all gas, and reverts with 0x05312688 unless the result is non-zero and equals the address in slot 1 (signer()). Mint takes USDC and mints Unit; redeem burns Unit from the caller and sends USDC. setSigner (0x6c19e783) checks caller == owner (slot 0), rejects zero and writes slot 1. Re-running the real mint and redeem of 2026-09-25 at the block before each succeeds, and fails with 0x05312688 when slot 1 is overridden.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the isValidSignature selector is absent and the only recovery is ecrecover.
- Ruled out: a fixed gas amount: the ecrecover call forwards all remaining gas (PUSH1 1, GAS, STATICCALL).
- Ruled out: a closed path: the contract is not paused, the owner is a live account (nonce 3) that can change the signer, and the allowed caller used both functions in September 2026.
- Ruled out: a signature checked later on chain: the quote is checked when the caller submits it, so nobody holds a signature the signer could void.
- Ruled out: a proxy or copies: the tool reads no proxy and the dossier lists no other address running this code.
- Ruled out: the owner also has an owner-only function 0x62c06767(address,address,uint256) that succeeds when the owner calls it; whether it sweeps tokens is not read from code, so the card does not claim it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
