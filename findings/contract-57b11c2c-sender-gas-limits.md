---
id: contract-57b11c2c-sender-gas-limits
format: 2
title: Signed mints sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: A real mint with a tight gas limit fails under the change; the code passes all gas, so the sender's
  limit decides.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x57b11c2ced3c974aa5b4669644c4b4cde3326605'
  code: bytecode
  code_url: https://etherscan.io/address/0x57b11c2ced3c974aa5b4669644c4b4cde3326605#code
  copies: 1
  upgradeable: 'no'
  admin: '0x86bf8b324dc0ef5699510ee833344037626fd4b6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 130
impact: liveness
action: Re-estimate the gas limit of signed mint transactions under EIP-8151 instead of reusing today's estimates.
evidence_level: executed
checks:
- id: name
  call: '0x57b11c2ced3c974aa5b4669644c4b4cde3326605'
  fn: name()(string)
  is: The Trading Post
  says: the contract's name on chain is The Trading Post
  for:
  - what
- id: signer
  call: '0x57b11c2ced3c974aa5b4669644c4b4cde3326605'
  fn: signer()(address)
  is: '0x86bf8b324dc0ef5699510ee833344037626fd4b6'
  says: the stored signer is 0x86bf...d4b6, the address real mints recover
  for:
  - what
- id: minted
  logs: '0x57b11c2ced3c974aa5b4669644c4b4cde3326605'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26422061
  to: 26422061
  has: cb90dd8a79be00ca9ab62284978cf881c2899346
  says: the transaction mints a token to its sender
  for:
  - what
- id: signercode
  replay: '0x2f6a6787abf33ecc07e141b46d8d7293f9b2a8c7abb32e94442c2954b20398e3'
  run: eip8151_signer_code
  ok: false
  says: a real mint reverts when the signer's account has real code, so the mint depends on the recovered signature
  for:
  - what
- id: mint-tx
  tx: '0xfcbafbbfa2c9c70054b771a640b449d29ea1a3808d97d0b57b07f54139d255c3'
  to: '0x57b11c2ced3c974aa5b4669644c4b4cde3326605'
  ok: true
  says: the mint was sent to this contract and succeeded
  for:
  - evidence-1
  - what
- id: today
  replay: '0xfcbafbbfa2c9c70054b771a640b449d29ea1a3808d97d0b57b07f54139d255c3'
  run: today
  ok: true
  says: replayed under today's rules the mint succeeds as in its receipt
  for:
  - evidence-1
  - justification
  - what
- id: tight
  replay: '0xfcbafbbfa2c9c70054b771a640b449d29ea1a3808d97d0b57b07f54139d255c3'
  run: eip8151
  ok: false
  says: replayed under EIP-8151 with its sender's gas limit the mint runs out of gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allgas
  bytecode: '0x57b11c2ced3c974aa5b4669644c4b4cde3326605'
  has: 60019060a0016020604051602081039080840390855afa
  says: the call to the recovery precompile 0x01 is a STATICCALL given all remaining gas (GAS), not a constant
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-57b11c2c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: The Trading Post (unverified): mint 0xfcba used 309,861 of a 314,910 limit and runs out of gas under
    EIP-8151 in the study''s replay; the recovery gets all gas, so LOW PQ-18, candidate until a more-gas replay
    is recorded. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode passes all gas to the ecrecover precompile (allgas); mint 0xfcba succeeded with 309,861 of 314,910; the study's replay runs out under EIP-8151 at that limit"
  claims: "188b9d434afb73a8bcd938939144a9b7dbd26179cb04e61b6680bb11fa449bce"
related: []
---

## What happens

The Trading Post mints tokens to callers with a signature from its signer, checked with ECDSA. A real mint that succeeded with a tight gas limit runs out of gas when replayed under EIP-8151. The signature check gets all remaining gas, so the sender's gas limit falls short.

## Evidence

- [This mint](https://etherscan.io/tx/0xfcbafbbfa2c9c70054b771a640b449d29ea1a3808d97d0b57b07f54139d255c3) succeeded, and runs out of gas when replayed under EIP-8151.
- The [contract's code](https://etherscan.io/address/0x57b11c2ced3c974aa5b4669644c4b4cde3326605#code) calls the signature check with all remaining gas, not a fixed amount.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompiler. The mint function (selector 0x7ab996e6) requires the caller to be the address named in the call, a token id in range 1001-3333 not yet minted, and a set launch time, then recovers an ECDSA signature: the only call to the precompile (offset 15211) is PUSH1 0x01 ... GAS STATICCALL, so it receives all remaining gas. The recovered address in real calls is 0x86bf...d4b6, which signer() and owner() return at the block. In transaction 0xfcbafbbf... the sender's limit was 314,910 and the receipt used 309,861 after refunds; replayed under EIP-8151 the transaction stops with out of gas at its limit. The same transaction also moves an ERC-1155 token from the sender with this contract as operator, which checks no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the only STATICCALL to the precompile is preceded by GAS (bytecode 60019060a0016020604051602081039080840390855afa), so the code fixes no amount itself.
- Ruled out: another signed step in the failing transaction: its only other call is an ERC-1155 transfer from the sender with this contract as operator, which checks no signature.
- Ruled out: a separate migration notice: the signer is a stored key, 0x86bf...d4b6 (an account with no code), that the owner (the same address) can replace with setSigner (selector 0x6c19e783); the replays of transaction 0x2f6a6787... with code or with an EIP-7702 delegation at the signer both revert. That is a different root issue and is not folded into this card.
- Ruled out: under EIP-8151 alone, transaction 0x2f6a6787... (larger margin) still succeeds, so only tight limits fail.

### Questions

- No replay of 0xfcbafbbfa2c9c70054b771a640b449d29ea1a3808d97d0b57b07f54139d255c3 with more gas is recorded; that a higher limit makes it succeed rests on the code forwarding all gas to the check. A run with eip8151_more_gas would settle it and give the extra gas the mint needs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
