---
id: contract-0152e937-rotate-signer-before-migrating
format: 2
title: GIT mining claims stop if the factory signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the factory owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0152e9375df176760473c2edd0b144bdb52cb12f'
  code: bytecode
  code_url: https://etherscan.io/address/0x0152e9375df176760473c2edd0b144bdb52cb12f#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 999
impact: liveness
action: Set a new signer with setSigner on the factory before moving the signing key's account to real code.
evidence_level: bytecode
checks:
- id: sig-other
  call: '0x0152e9375df176760473c2edd0b144bdb52cb12f'
  data: '0x38926b6d0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041635e07900cb61f43390db629bae2c0210c34351060509c27a975fe74f15592a81da8c8b0eb7a4b50a0204bd13fe3e19185b06d1233445fc963a5d6c1bfc063821c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000037369670000000000000000000000000000000000000000000000000000000000'
  says: claim with a valid signature over claimDigest from a key that is not the factory's signer reverts at the
    signer check
  for:
  - evidence-1
  - justification
  - what
- id: factory-const
  bytecode: '0x0152e9375df176760473c2edd0b144bdb52cb12f'
  has: e868513d1f4d4bdb023786641c45fcf1d38754a8
  says: the code holds the factory's address as a constant
  for:
  - evidence-1
  - justification
  - what
- id: signer-sel
  bytecode: '0x0152e9375df176760473c2edd0b144bdb52cb12f'
  has: 63238ac933
  says: the code asks the factory for signer()
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x0152e9375df176760473c2edd0b144bdb52cb12f'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code hashes with the Ethereum signed message prefix before recovering
  for:
  - what
- id: no1271
  bytecode: '0x0152e9375df176760473c2edd0b144bdb52cb12f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - what
- id: no1271-legacy
  bytecode: '0x0152e9375df176760473c2edd0b144bdb52cb12f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature(bytes,bytes) selector
  for:
  - what
- id: signer
  call: '0xe868513d1f4d4bdb023786641c45fcf1d38754a8'
  fn: signer()(address)
  is: '0x4bd10b026dceb88170c3c8a7c207de7719571985'
  says: the factory's signer at the block
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x4bd10b026dceb88170c3c8a7c207de7719571985'
  is: empty
  says: the signer's account has no code
  for:
  - notes
- id: signer-nonce
  nonce: '0x4bd10b026dceb88170c3c8a7c207de7719571985'
  is: 0
  says: the signer's account has sent no transaction
  for:
  - notes
- id: iscoin
  call: '0xe868513d1f4d4bdb023786641c45fcf1d38754a8'
  fn: isCoin(address)(bool)
  args:
  - '0x0152e9375df176760473c2edd0b144bdb52cb12f'
  is: true
  says: the factory lists this address as one of its coins
  for:
  - evidence-2
- id: owner
  call: '0xe868513d1f4d4bdb023786641c45fcf1d38754a8'
  fn: owner()(address)
  is: '0xcdec083a997353429d82e27ef48ab21792a5a559'
  says: the factory's owner at the block
  for:
  - action
  - evidence-2
- id: owner-code
  code: '0xcdec083a997353429d82e27ef48ab21792a5a559'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an account with an EIP-7702 delegation, so it can still send transactions
  for:
  - action
- id: set-ok
  call: '0xe868513d1f4d4bdb023786641c45fcf1d38754a8'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000beef'
  from: '0xcdec083a997353429d82e27ef48ab21792a5a559'
  is: 0x
  says: the owner can replace the signer by a direct call to setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-denied
  call: '0xe868513d1f4d4bdb023786641c45fcf1d38754a8'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: owner
  says: setSigner is open to the owner only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: opened
  call: '0x0152e9375df176760473c2edd0b144bdb52cb12f'
  fn: opened()(bool)
  is: true
  says: the coin reports itself opened at the block
  for:
  - what
- id: opened-slot
  storage: '0x0152e9375df176760473c2edd0b144bdb52cb12f'
  slot: '0x6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the flag in slot 6 that claim requires (else 'closed') is set at the block
  for:
  - what
- id: mined
  call: '0x0152e9375df176760473c2edd0b144bdb52cb12f'
  fn: minedSupply()(uint256)
  is: 0
  says: no GIT has been claimed through the signed path at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0152e937, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GitHash GIT coin (unverified): mined GIT mints only on the factory signer''s ECDSA signature;
    the factory owner can setSigner. Moved to rotate-signer (PQ-17 INFORMATIONAL candidate); no claim made yet.
    Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show claims recover via precompile 1 against the factory signer, no 1271; only the factory owner can setSigner. Candidate on bytecode; PQ-17 INFORMATIONAL fits."
  claims: "550d592a5c8f2444538d33aaa31735f54e1585ac5cabcb79898ed5fcafe6fab2"
related: []
---

## What happens

A caller claims mined GIT only with an ECDSA signature from the signer that its factory names; there is no ERC-1271 check. If that key's account takes real code, claims stop until the factory owner sets a new signer; an EIP-7702 delegation keeps working. Claims are open, and none has been made yet.

## Evidence

- The [code](https://etherscan.io/address/0x0152e9375df176760473c2edd0b144bdb52cb12f#code) rejects a claim signed by any key other than the factory's signer.
- The [factory](https://etherscan.io/address/0xe868513d1f4d4bdb023786641c45fcf1d38754a8#code) lets only its owner replace the signer with setSigner.

## Reviewer notes

### Mechanism

claim(uint256 total, bytes sig) reverts 'closed' unless opened is set, then asks the factory 0xe868…54a8 (an immutable in the code) for signer(). It builds claimDigest(msg.sender, total) under the Ethereum signed message prefix, checks the signature is 65 bytes, v is 27 or 28 and s is in the low half, recovers with the precompile forwarding all gas, reverts 'sig0' on a zero result and 'sig' unless the recovered address equals the factory's signer. It then mints total minus claimed[msg.sender] to the caller, capped by the 1,000,000 GIT mining supply ('mined out'). A valid signature from another key over the right digest reverts 'sig' at the block. The factory's signer is 0x4bd1…1985 (no code, nonce 0). setSigner on the factory is gated by owner (slot 0), 0xcdec…a559, an account with an EIP-7702 delegation; a call from it succeeds and a call from anyone else reverts 'owner'.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: neither isValidSignature selector is in the code, and 'sig' follows the recovery directly.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas to the precompile.
- Ruled out: a direct path that mints from the mining supply without a signature: the dispatcher has no other minting function (its other writes are ERC-20 functions, burn, openPool, collectFees and the pool callback).
- Ruled out: a voucher already relied on (a rated finding): the mined supply is 0 at the block, so no claim has been made, and the factory owner can already void every outstanding signature by replacing the signer without migrating.
- Ruled out: the path closed: opened() is true at the block and the factory signer is set and has no code.

### Questions

- Who holds the signing key 0x4bd1…1985 (the factory's team or a separate service)? Nothing on chain names it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
