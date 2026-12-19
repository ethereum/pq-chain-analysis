---
id: contract-f252f281-rotate-signer-before-migrating
format: 2
title: Token sale stops selling if its KYC signer moves its account to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the KYC signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf252f28129017888b20dfe8e3d0b4bdcd588ad67'
  code: bytecode
  code_url: https://etherscan.io/address/0xf252f28129017888b20dfe8e3d0b4bdcd588ad67#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0b66378ab3020a5fcffa14dd216b044716e28146'
value:
  usd: 24
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the KYC signer with setKycSigner before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: sel-buy
  selector: '0xf252f28129017888b20dfe8e3d0b4bdcd588ad67'
  fn: buy(uint256,bytes)
  says: the sale has a payable buy function that takes a signature
  for:
  - what
- id: typehash
  call: '0xf252f28129017888b20dfe8e3d0b4bdcd588ad67'
  fn: PURCHASE_TYPEHASH()(bytes32)
  is: '0x69406a96bd3d4fd4eae3b2b3cdc3c441e01aa55761ae18ed8a21ab28461f564b'
  says: the signed message is keccak256('Purchase(address buyer,uint256 nonce,uint256 deadline)')
  for:
  - what
- id: ecrec
  bytecode: '0xf252f28129017888b20dfe8e3d0b4bdcd588ad67'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: ozerr
  bytecode: '0xf252f28129017888b20dfe8e3d0b4bdcd588ad67'
  has: f645eedf
  says: the ECDSAInvalidSignature error of OpenZeppelin 5.x ECDSA is in the code
  for:
  - evidence-1
- id: no1271
  bytecode: '0xf252f28129017888b20dfe8e3d0b4bdcd588ad67'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: kycmsg
  bytecode: '0xf252f28129017888b20dfe8e3d0b4bdcd588ad67'
  has: 496e76616c6964204b5943207369676e6174757265
  says: a purchase whose recovered signer is not the KYC signer reverts with 'Invalid KYC signature'
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xf252f28129017888b20dfe8e3d0b4bdcd588ad67'
  fn: kycSigner()(address)
  is: '0x85ca0349cdede97fdc33ff8eeb4e0c04dc0cf574'
  says: the stored KYC signer at the block
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x85ca0349cdede97fdc33ff8eeb4e0c04dc0cf574'
  is: empty
  says: the KYC signer's account has no code, so it signs today
  for:
  - notes
- id: short-revert
  bytecode: '0xf252f28129017888b20dfe8e3d0b4bdcd588ad67'
  has: 6004361061011b57
  says: calldata shorter than a selector jumps to offset 0x11b
  for:
  - what
- id: no-fallback
  bytecode: '0xf252f28129017888b20dfe8e3d0b4bdcd588ad67'
  has: 61019b575b5f5ffd
  says: 'after the last selector, the dispatcher falls to offset 0x11b, which reverts: there is no receive or fallback'
  for:
  - what
- id: paused
  call: '0xf252f28129017888b20dfe8e3d0b4bdcd588ad67'
  fn: paused()(bool)
  is: false
  says: the sale is not paused
  for:
  - what
- id: remaining
  call: '0xf252f28129017888b20dfe8e3d0b4bdcd588ad67'
  fn: tokensRemaining()(uint256)
  is: '1999487263159999999880980'
  says: the sale still holds about 1,999,487 iJAM to sell
  for:
  - what
- id: owner
  call: '0xf252f28129017888b20dfe8e3d0b4bdcd588ad67'
  fn: owner()(address)
  is: '0x0b66378ab3020a5fcffa14dd216b044716e28146'
  says: the owner that can set the KYC signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate
  call: '0xf252f28129017888b20dfe8e3d0b4bdcd588ad67'
  data: '0x7adaeebe000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0b66378ab3020a5fcffa14dd216b044716e28146'
  is: ''
  says: setKycSigner(0x...dEaD) called by the owner succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-denied
  call: '0xf252f28129017888b20dfe8e3d0b4bdcd588ad67'
  data: '0x7adaeebe000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: setKycSigner from anyone else reverts with OwnableUnauthorizedAccount
  for:
  - action
  - evidence-2
- id: safe-v
  call: '0x0b66378ab3020a5fcffa14dd216b044716e28146'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is a Safe 1.4.1
  for:
  - evidence-2
- id: safe-t
  call: '0x0b66378ab3020a5fcffa14dd216b044716e28146'
  fn: getThreshold()(uint256)
  is: 1
  says: the Safe needs one owner signature
  for:
  - evidence-2
- id: safe-o
  call: '0x0b66378ab3020a5fcffa14dd216b044716e28146'
  fn: getOwners()(address[])
  is:
  - '0xa4384d36aaa2c149f1b1d3aa6987f5c923134fac'
  says: the Safe's one owner
  for:
  - notes
- id: safe-o-live
  nonce: '0xa4384d36aaa2c149f1b1d3aa6987f5c923134fac'
  is: 6
  says: the Safe's owner has sent transactions
  for:
  - notes
- id: wtok-owner
  call: '0xf252f28129017888b20dfe8e3d0b4bdcd588ad67'
  fn: withdrawTokens(uint256)()
  args:
  - 1
  from: '0x0b66378ab3020a5fcffa14dd216b044716e28146'
  is: []
  says: the owner can withdraw the sale's tokens
  for:
  - whose
- id: wtok-denied
  call: '0xf252f28129017888b20dfe8e3d0b4bdcd588ad67'
  fn: withdrawTokens(uint256)()
  args:
  - 1
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: nobody else can withdraw the sale's tokens
  for:
  - whose
- id: weth-sel
  selector: '0xf252f28129017888b20dfe8e3d0b4bdcd588ad67'
  fn: withdrawEth()
  says: the sale has a withdrawEth function for the ETH buyers paid
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f252f281, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: iJAM token sale, unverified: buy needs a KYC pass recovered with OpenZeppelin 5.x ECDSA against
    the stored signer, no ERC-1271; the owner, a 1-of-1 Safe 1.4.1, can replace it with setKycSigner. LOW to INFORMATIONAL
    migration notice (PQ-17), candidate (bytecode); live. Refuter agrees; verify_card accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy recovers the KYC pass with ECDSA against the stored signer, no ERC-1271 (ecrec, kycmsg, signer, no1271); the 1-of-1 Safe owner can setKycSigner (rotate, rotate-denied)"
  claims: "e2c7c942e6207b2d561d45be3a97a9492b4fdd6dfb05d5d81f2da8cf29a58dcd"
related: []
---

## What happens

This iJAM token sale sells tokens for ETH only to buyers with an ECDSA pass from its stored KYC signer key. If that key's account takes real code, purchases stop until the owner sets a new signer; an EIP-7702 delegation keeps working. At the block the sale is not paused and holds tokens.

## Evidence

- The [contract code](https://etherscan.io/address/0xf252f28129017888b20dfe8e3d0b4bdcd588ad67#code) recovers the buyer's pass with ECDSA, compares it with the stored KYC signer and has no ERC-1271 path.
- The [owner](https://etherscan.io/address/0x0b66378ab3020a5fcffa14dd216b044716e28146), a Safe with one owner key, can replace the signer with setKycSigner.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompiler's output. buy(uint256 deadline, bytes signature) is payable: whenNotPaused, nonReentrant, deadline not passed, msg.value > 0, then an EIP-712 digest of Purchase(address buyer,uint256 nonce,uint256 deadline) with the buyer = msg.sender and its per-buyer nonce, recovered by OpenZeppelin 5.x ECDSA (ECDSAInvalidSignature/Length/S custom errors; a staticcall to precompile 1 that forwards all gas). The recovered address must equal kycSigner (revert 'Invalid KYC signature'); then the nonce is incremented and rate * msg.value iJAM tokens are transferred from the sale's balance. setKycSigner(address) is onlyOwner and refuses the zero address. The owner is a Safe 1.4.1 with threshold 1. withdrawEth and withdrawTokens are onlyOwner. There is no receive or fallback: any other calldata reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-first check: the ERC-1271 selector 0x1626ba7e is absent from the code, and the recovery is OpenZeppelin 5.x ECDSA.recover only, so OpenZeppelin 5.1+ SignatureChecker is not used.
- Ruled out: a direct purchase without a signature (PQ-19 step 3): buy is the only selling function, and the dispatcher reverts on any other or short calldata, so no receive or fallback sells.
- Ruled out: a closed path: paused() is false, the sale holds 1,999,487 iJAM, rate is 7670, and the KYC signer is an account without code (nonce 0, presumed live).
- Ruled out: a fixed gas amount: the precompile call forwards all gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: a dead owner: the owner Safe's sole owner 0xa4384d36aaa2c149f1b1d3aa6987f5c923134fac has no code and nonce 6, and a call from the Safe to setKycSigner succeeds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
