---
id: contract-5b63c639-signer-upgrade-only
format: 2
title: ClashOfNFT signed mints stop if the broker account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the signed mint and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b63c639401787a07c2b0ac6d0d4c31c169cbb8b'
  code: bytecode
  code_url: https://etherscan.io/address/0x5b63c639401787a07c2b0ac6d0d4c31c169cbb8b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Before the broker account takes real code, upgrade the config proxy 0x32a5d69f to an implementation whose
  broker() returns a new key.
evidence_level: bytecode
checks:
- id: config-impl
  storage: "0x32a5d69f59de8271cf5fb9f613d5487a713924b8"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000059dea8bb448b5167fb1cc6380a40a088588aa6c1"
  says: "the config proxy runs the implementation that returns the broker"
  for:
  - what
  - evidence-2
  - notes
- id: config-broker
  call: "0x32a5d69f59de8271cf5fb9f613d5487a713924b8"
  fn: "broker()(address)"
  is: "0x1d78064b9bb8986ddad3b537a5c5621645611177"
  says: "the config proxy names this broker"
  for:
  - what
  - evidence-3
  - notes
- id: config-upgrade
  call: "0x32a5d69f59de8271cf5fb9f613d5487a713924b8"
  data: "0x3659cfe600000000000000000000000059dea8bb448b5167fb1cc6380a40a088588aa6c1"
  from: "0xb78c4903c73b77c7fd562f18af4bf7df6bd3967d"
  is: "0x"
  says: "the account 0xb78c...967d can upgrade the config proxy"
  for:
  - what
  - justification
  - action
  - notes
- id: config-upgrade-other
  call: "0x32a5d69f59de8271cf5fb9f613d5487a713924b8"
  data: "0x3659cfe600000000000000000000000059dea8bb448b5167fb1cc6380a40a088588aa6c1"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "Must master"
  says: "nobody else can"
  for:
  - notes
- id: config-master-code
  code: "0xb78c4903c73b77c7fd562f18af4bf7df6bd3967d"
  is: "empty"
  says: "that account has no code: a plain key"
  for:
  - notes
- id: mint-sel
  bytecode: '0x5b63c639401787a07c2b0ac6d0d4c31c169cbb8b'
  has: 63d6b5ca28
  says: mintForMe(bytes,uint256,uint8) selector
  for:
  - what
- id: broker-call
  bytecode: '0x5b63c639401787a07c2b0ac6d0d4c31c169cbb8b'
  has: 7332a5d69f59de8271cf5fb9f613d5487a713924b8
  says: the config proxy address is in the code
  for:
  - evidence-1
  - justification
  - what
- id: broker-sel
  bytecode: '0x5b63c639401787a07c2b0ac6d0d4c31c169cbb8b'
  has: 63abff0110
  says: broker() selector
  for:
  - what
- id: cmp
  bytecode: '0x5b63c639401787a07c2b0ac6d0d4c31c169cbb8b'
  has: 5b6001600160a01b0316816001600160a01b031614611d7b
  says: the recovered address must equal the broker
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x5b63c639401787a07c2b0ac6d0d4c31c169cbb8b'
  has: 039080840390855afa
  says: the recovery calls the precompile with the remaining gas
  for:
  - evidence-1
  - what
- id: paid-sel
  bytecode: '0x5b63c639401787a07c2b0ac6d0d4c31c169cbb8b'
  has: 63dd951ed7
  says: mintForMe(uint8,address) selector
  for:
  - what
- id: broker-const
  bytecode: '0x59dea8bb448b5167fb1cc6380a40a088588aa6c1'
  has: 731d78064b9bb8986ddad3b537a5c5621645611177
  says: the config implementation returns the broker constant
  for:
  - action
  - evidence-2
  - justification
  - what
- id: broker-code
  code: '0x1d78064b9bb8986ddad3b537a5c5621645611177'
  is: empty
  says: the broker has no code
  for:
  - evidence-3
  - what
- id: "who-sends"
  call: "0x5b63c639401787a07c2b0ac6d0d4c31c169cbb8b"
  data: "0xd6b5ca280000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "ECDSA: invalid signature"
  says: "an account with no role gets as far as the signature check: any account can bring the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-7c21d9ab, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated: ClashOfNFT Passcard, unverified: mintForMe(bytes,uint256,uint8) (selector d6b5ca28)
    recovers the signature with ECDSA and ecrecover, reads broker() (selector abff0110) from the config proxy 0x32a5d69f
    and reverts unless the recovered address equals the broker; it mints to the caller once. The config proxy points
    to implementation 0x59dea8bb, whose broker() returns the constant 0x1d78064b, with no setter, so only an upgrade
    of the proxy replaces the broker. The broker has no code at block 26438999. mintForMe(uint8,address) mints by
    payment without a broker signature. totalSupply is 0. INFORMATIONAL PQ-17 migration notice, not LOW. Draft written
    by the reader from the bytecode; the refuter agreed with no objection, and the card check accepted it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintForMe(bytes,uint256,uint8) recovers the signature and reverts unless it equals broker() from the config proxy (bytes 5b6001600160a01b0316816001600160a01b031614611d7b); the config implementation returns the broker constant (bytes 731d78064b9bb8986ddad3b537a5c5621645611177), so only an upgrade replaces it, and the broker has no code at the block"
  claims: "086164e9c0de2b6b54f674544eec58f5bfe7d2b20237481929df0d6c119b771c"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Broker comes from a config proxy that only a plain-key master upgrades; the implementation returns a constant. Mint moves no tokens and a paid mint exists; nothing is deposited behind the signature."
  claims: "0755a3e23a78e46788059b59b8e62d5396b9e15712841a578ee7071b67deedfc"
related: []
---

## What happens

ClashOfNFT Passcard mints on a signature of the broker account named by a config proxy. If the broker takes real code, signed mints stop until that proxy is upgraded, and buyers can't make it vouch. A buyer can still mint by paying.

## Evidence

- The [Passcard code](https://etherscan.io/address/0x5b63c639401787a07c2b0ac6d0d4c31c169cbb8b#code) recovers the signature, reads broker() from the config proxy 0x32a5d69f and reverts unless the two addresses are equal.
- The [config implementation](https://etherscan.io/address/0x59dea8bb448b5167fb1cc6380a40a088588aa6c1#code) returns the broker as the constant 0x1d78064b, and no function in it writes a broker.
- The broker [0x1d78...1177](https://etherscan.io/address/0x1d78064b9bb8986ddad3b537a5c5621645611177) has no code at block 26438999.

## Reviewer notes

### Mechanism

The code is unverified. mintForMe(bytes,uint256,uint8) (selector d6b5ca28) reverts with Already if mapping slot 0x0f keyed by the caller is set, builds a hash of the contract, the caller, a constant and the arguments, and recovers the signer through the helper at 0x2399, which uses ECDSA and the ecrecover precompile with all remaining gas. It then calls broker() (selector abff0110) on the config proxy 0x32a5d69f59de8271cf5fb9f613d5487a713924b8 (bytes 7332a5d69f59de8271cf5fb9f613d5487a713924b8...63abff0110) and reverts unless the recovered address equals the broker (bytes 5b6001600160a01b0316816001600160a01b031614611d7b). It mints to the caller and marks the caller, with no token transfer. The config proxy is an ERC-1967 proxy to implementation 0x59dea8bb, whose broker() returns the constant 0x1d78064b9bb8986ddad3b537a5c5621645611177 (bytes 731d78064b9bb8986ddad3b537a5c5621645611177); the implementation has no setter for it, and upgradeTo on the proxy asks the registry 0xa5c8c8b5 whether the caller is its master, 0xb78c4903, a plain account. The broker has no code at block 26438999. mintForMe(uint8,address) (selector dd951ed7) mints by paying with transferFrom and needs no broker signature. totalSupply is 0 at the block. A migration notice: PQ-17, INFORMATIONAL. Amended text: buyers need the key's signature and lose the signed mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the broker: the config implementation returns a constant and has no function that writes it.
- Ruled out: the signed mint being the only way to mint: mintForMe(uint8,address) mints by payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: census reading: checks added for the config proxy's implementation and for who upgrades it (#6059).
