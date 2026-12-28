---
id: tao-c7a32297-fixed-signer
format: 2
title: Tao allowlist mint signer is fixed and must stay a plain account
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, presale buyers lose the presale mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7a3229724e73c66c5072b6c6b923a9e76dd8d83'
  name: Tao
  code: verified
  code_url: https://etherscan.io/address/0xc7a3229724e73c66c5072b6c6b923a9e76dd8d83#code
  copies: 1
  upgradeable: 'no'
  admin: '0xacb23b363c855c52ebe5b44b6f551fe29ab275a1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
unfixed: third-party
action: Keep the allowlist signer account free of real code; it cannot be replaced.
evidence_level: source
checks:
- id: name
  source: '0xc7a3229724e73c66c5072b6c6b923a9e76dd8d83'
  file: Tao.sol
  line: 1619
  has: contract Tao is ERC721A
  says: the contract is named Tao
  for:
  - name
- id: ctor
  source: '0xc7a3229724e73c66c5072b6c6b923a9e76dd8d83'
  file: Tao.sol
  line: 1669
  has: _Signer = Signer;
  says: the allowlist signer is assigned in the constructor
  for:
  - action
  - justification
- id: ecrec
  source: '0xc7a3229724e73c66c5072b6c6b923a9e76dd8d83'
  file: Tao.sol
  lines:
  - 1733
  - 1735
  has: ecrecover(digest
  says: the allowlist check recovers with ecrecover and compares to the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: presale
  source: '0xc7a3229724e73c66c5072b6c6b923a9e76dd8d83'
  file: Tao.sol
  line: 1715
  has: require(_isVerifiedIdentity(digest, identity)
  says: the presale mint requires the allowlist check
  for:
  - what
- id: enum
  source: '0xc7a3229724e73c66c5072b6c6b923a9e76dd8d83'
  file: Tao.sol
  lines:
  - 1632
  - 1638
  has: PreSaleMint,
  says: status value 2 is PreSaleMint
  for:
  - what
- id: status
  call: '0xc7a3229724e73c66c5072b6c6b923a9e76dd8d83'
  fn: status()(uint8)
  is: '2'
  says: the status at the block is 2
  for:
  - what
- id: signer-slot
  storage: '0xc7a3229724e73c66c5072b6c6b923a9e76dd8d83'
  slot: '0xa'
  is: '0x00000000000000000000004f12f4c8d37298b3b313dc163ba7fce819e8aa9302'
  says: slot 10 holds the status byte and the stored signer address
  for:
  - what
- id: signer-code
  code: '0x4f12f4c8d37298b3b313dc163ba7fce819e8aa93'
  is: empty
  says: the signer account has no code
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x4f12f4c8d37298b3b313dc163ba7fce819e8aa93'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
- id: "who-sends"
  source: "0xc7a3229724e73c66c5072b6c6b923a9e76dd8d83"
  file: "Tao.sol"
  line: 1716
  has: "_safeMint(msg.sender, quantity);"
  says: "_PreSaleMint acts for its sender: presale buyers send it with the signature"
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
reviews:
- who: r-0xc7a32297, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL (fixed-signer: the allowlist signer is set in the constructor and no setter
    is claimed): the presale mint accepts one stored allowlist signer by ECDSA only; the presale is open at the
    block and the signer has no code; refuter agreed, no objections; the public-sale signer path is not covered.'
- who: "reader-92"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _Signer is assigned only in the constructor (Tao.sol:1669); _isVerifiedIdentity (1733-1735) uses ecrecover alone, with no ERC-1271 branch; status()==2 (PreSaleMint); signer has no code."
  claims: "52ce260ac04fbe432680b8c889103b751e32d72c4213cf61253099c281c069dd"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: _isVerifiedIdentity recovers with ecrecover and returns signer == _Signer (lines 1733-1735), status is 2 (PreSaleMint) so the presale is open, and the stored signer 0x4f12f4c8 has no code and nonce 0. The signer cannot be replaced: _Signer is written only in the constructor (line 1669) and no setter exists (grep over the verified source)."
  claims: "52ce260ac04fbe432680b8c889103b751e32d72c4213cf61253099c281c069dd"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Stored signer read from slot 10, codeless, never sent; presale mint open; no funds behind the signature; INFORMATIONAL and unfixed third-party hold; all checks ok"
  claims: "6ab6352cdb7adec334f2553d65cda7e592a6d486346787f27653161a36aeba13"
related: []
---

## What happens

Tao's presale mint accepts a buyer only on an ECDSA signature of one stored allowlist signer. If its account takes real code, presale mints fail and buyers can't make it vouch; an EIP-7702 delegation keeps working. The presale is open at the block.

## Evidence

- [_isVerifiedIdentity](https://etherscan.io/address/0xc7a3229724e73c66c5072b6c6b923a9e76dd8d83#code) recovers with ecrecover and compares to the stored signer.

## Reviewer notes

### Mechanism

ecrec: the recovered address is compared with the stored signer. ctor: the signer is assigned in the constructor. presale: the presale function requires that check. status and enum: the status read is the presale value. signer-slot, signer-code, signer-nonce: the stored signer, its code and its transaction count. Amended text: presale buyers need the key's signature and lose the presale mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 branch: ecrec shows ecrecover alone decides.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
