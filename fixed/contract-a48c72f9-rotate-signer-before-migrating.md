---
id: contract-a48c72f9-rotate-signer-before-migrating
format: 2
title: Smart wallet refuses its signer key once that account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the wallet can add a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa48c72f9fddea1b078c5c37ebc1b0d872d025aeb'
  code: bytecode
  code_url: https://etherscan.io/address/0xa48c72f9fddea1b078c5c37ebc1b0d872d025aeb#code
  proxy_of: '0x37ae31ed77fe61db17c8cb269f31135f2bcdb90c'
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Add a new signer key with addLocalSigner and remove the old one before the current signer's account takes
  real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xa48c72f9fddea1b078c5c37ebc1b0d872d025aeb'
  slot: '0x000000000000000000000000a48c72f9fddea1b078c5c37ebc1b0d872d025aeb'
  is: '0x00000000000000000000000037ae31ed77fe61db17c8cb269f31135f2bcdb90c'
  says: the proxy runs the implementation stored at the slot named by its own address
  for:
  - proxy_of
  - what
- id: type2
  bytecode: '0x37ae31ed77fe61db17c8cb269f31135f2bcdb90c'
  has: 60028160ff16036116de57
  says: the signature-type branch for first byte 0x02 (local signer)
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x37ae31ed77fe61db17c8cb269f31135f2bcdb90c'
  has: 60019060a0016020604051602081039080840390855afa
  says: a staticcall to the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: signer-check
  bytecode: '0x37ae31ed77fe61db17c8cb269f31135f2bcdb90c'
  has: 610bd881611d0256
  says: the recovered address goes to the stored-signer check (isValidSigner body at 0x1d02)
  for:
  - evidence-1
- id: signer-ok
  call: '0xa48c72f9fddea1b078c5c37ebc1b0d872d025aeb'
  fn: isValidSigner(address)(bool)
  args:
  - '0x278c96ee2927ff91c555e9b27411ba7ff81c9ac4'
  is: true
  says: 0x278c96ee is a valid signer of the wallet at the block
  for:
  - justification
  - what
- id: signer-slot
  storage: '0xa48c72f9fddea1b078c5c37ebc1b0d872d025aeb'
  slot: '0xe60a55f10d8d82f1c50a68511a8bf9a15da0ed855bffc1ab9264c3f3fa619943'
  is: '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  says: the signer's stored expiry is the maximum, so it never expires
  for:
  - what
  - whose
- id: signer-code
  code: '0x278c96ee2927ff91c555e9b27411ba7ff81c9ac4'
  is: empty
  says: the signer is an account without code at the block
  for:
  - notes
- id: add
  bytecode: '0x37ae31ed77fe61db17c8cb269f31135f2bcdb90c'
  has: '333014610913'
  says: addLocalSigner requires msg.sender to be the wallet itself, then stores the new signer
  for:
  - action
  - justification
  - what
- id: del
  bytecode: '0x37ae31ed77fe61db17c8cb269f31135f2bcdb90c'
  has: 333014610d7a57
  says: delLocalSigner requires msg.sender to be the wallet itself
  for:
  - action
- id: add-sel
  selector: '0x37ae31ed77fe61db17c8cb269f31135f2bcdb90c'
  fn: addLocalSigner(address,uint256)
  says: the implementation has addLocalSigner
  for:
  - notes
- id: init-tx
  tx: '0xa8e621e698a8c2a0e4377fa9e76a332f937ba8cde668a7ba5eac853f593ef171'
  to: '0xb484c5bb5b34ecd2b645a928f0ac13e0fd5c4826'
  ok: true
  says: the factory call that created and initialized the wallet
  for:
  - evidence-2
- id: added
  logs: '0xa48c72f9fddea1b078c5c37ebc1b0d872d025aeb'
  topic: '0x50999ebf9b59bf3157a58816611976f2d723378ad51457d7b0413209e0cdee59'
  from: 18496207
  to: 18496207
  has: 278c96ee2927ff91c555e9b27411ba7ff81c9ac4ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
  says: at creation the wallet logged signer 0x278c96ee added with expiry 2^256-1
  for:
  - evidence-2
- id: usdt-out
  tx: '0x7f02bc080d1b991ecc7bd7f9766a995b15f1224308e1e1fce9149ba90caf6ba4'
  to: '0xa48c72f9fddea1b078c5c37ebc1b0d872d025aeb'
  ok: true
  says: a signed execute on the wallet that transferred USDT out
  for:
  - evidence-2
  - whose
- id: usdt-log
  logs: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000a48c72f9fddea1b078c5c37ebc1b0d872d025aeb'
  from: 18496208
  to: 18496208
  has: 2540be400
  says: USDT logged a transfer of 10,000 USDT from the wallet in that block
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa48c72f9fddea1b078c5c37ebc1b0d872d025aeb'
  is: 0
  says: the wallet holds no ETH
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa48c72f9fddea1b078c5c37ebc1b0d872d025aeb'
  is: 0
  says: the wallet holds no USDT
  for:
  - what
- id: nonce
  call: '0xa48c72f9fddea1b078c5c37ebc1b0d872d025aeb'
  fn: nonce()(uint256)
  is: 1
  says: the wallet has run one signed transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-a48c72f9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: To rotate-signer-before-migrating, INFORMATIONAL PQ-17: the wallet accepts ECDSA signatures from
    stored local signers, and the wallet itself can replace them with addLocalSigner/delLocalSigner. Author and
    refuter agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Type 0x02 branch recovers with ecrecover and checks the stored local signer; 0x278c96ee is valid with max expiry and addLocalSigner (self-only) lets it rotate first"
  claims: "304aeb00326967b10861bb817d2178b06919feb9b7670ffee52198be9e62438c"
related: []
---

## What happens

This smart wallet runs a transaction when a stored signer key signs it with ECDSA; key 0x278c96ee is set with no expiry, and the wallet holds nothing at this block. If that key's account takes real code, its signatures stop counting until another key is added; an EIP-7702 delegation keeps working.

## Evidence

- [Wallet code](https://etherscan.io/address/0x37ae31ed77fe61db17c8cb269f31135f2bcdb90c#code) recovers the signer with ECDSA and accepts it if it is a stored local signer that has not expired.
- [Creation](https://etherscan.io/tx/0xa8e621e698a8c2a0e4377fa9e76a332f937ba8cde668a7ba5eac853f593ef171) set signer 0x278c96ee with no expiry; a [signed transfer](https://etherscan.io/tx/0x7f02bc080d1b991ecc7bd7f9766a995b15f1224308e1e1fce9149ba90caf6ba4) moved USDT out.

## Reviewer notes

### Mechanism

The address is a 26-byte Sequence-style proxy that delegates to the implementation stored at the slot named by its own address (0x37ae31ed). execute (0x77717336) checks the signature by its first byte. Type 0x02: the digest is wrapped in the eth_sign prefix, recovered with ECDSA (ecrecover with all gas), and the recovered address must be a local signer: mapping under key 0x998ad2fa with value an expiry, valid when non-zero and above block.timestamp (isValidSigner). initialize stored signer 0x278c96ee with expiry 2^256-1 at creation. addLocalSigner(address,uint256) (0x040df888) and delLocalSigner(address) (0x4fc78256) are callable only by the wallet itself, so a transaction the current signer signs can add or remove keys. There is no ERC-1271 call for a local signer. The wallet nonce is 1: its one signed transaction (block 18,496,208) sent 10,000 USDT out.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a local signer with code: the type 0x02 branch goes from the ECDSA recovery straight to the stored-signer check (bytecode at 0x2193-0x222b).
- Ruled out: a signer the code no longer checks: isValidSigner(0x278c96ee) is true at the block and its stored expiry is 2^256-1.
- Ruled out: a fixed gas amount: the ecrecover staticcall forwards GAS.
- Ruled out: a second signature type (first byte 0xff) compares a stored guardian value (slot 0x5d9aa1cb, zero at the block) and calls 0x41438919, an address with no code at the block; not judged here.
- Ruled out: the row's old root issue (key replaceable only by an upgrade): addLocalSigner and delLocalSigner replace the key without an upgrade.
- Ruled out: other signers added later through a signed transaction: the wallet's nonce is 1 at the block and its one signed transaction was the USDT transfer. Additions by another path were not ruled out.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
