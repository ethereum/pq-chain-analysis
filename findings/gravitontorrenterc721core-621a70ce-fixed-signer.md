---
id: gravitontorrenterc721core-621a70ce-fixed-signer
format: 2
title: Mint signer set in the constructor stops matching if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x621a70ceba7d9464d185142fa562f488457dd0f9'
  name: GravitonTorrentERC721Core
  code: verified
  code_url: https://etherscan.io/address/0x621a70ceba7d9464d185142fa562f488457dd0f9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd21a92e97d677af38cb66a5312d4de40cd8e3409'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: "Keep the signer's account free of real code (an EIP-7702 delegation still works), or deploy a new contract with another signer first."
evidence_level: source
checks:
- id: name
  source: '0x621a70ceba7d9464d185142fa562f488457dd0f9'
  file: contracts/GravitonTorrentERC721Core.sol
  line: 8
  has: contract GravitonTorrentERC721Core is GravitonTorrentERC721
  says: the contract's name
  for:
  - name
- id: recover
  source: '0x621a70ceba7d9464d185142fa562f488457dd0f9'
  file: contracts/Verifier.sol
  lines:
  - 11
  - 20
  has: return ecrecover(messageDigest, signature.v, signature.r, signature.s);
  says: the whole function recovers the signer with ecrecover and has no other branch
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x621a70ceba7d9464d185142fa562f488457dd0f9'
  file: contracts/GravitonTorrentERC721.sol
  line: 120
  has: require(signer == _tnftSigner, "E07");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
  - action
- id: ctor
  source: '0x621a70ceba7d9464d185142fa562f488457dd0f9'
  file: contracts/GravitonTorrentERC721.sol
  line: 54
  has: _tnftSigner = _signer;
  says: the stored signer is assigned in the constructor
  for:
  - justification
  - what
  - action
- id: mintfn
  source: '0x621a70ceba7d9464d185142fa562f488457dd0f9'
  file: contracts/GravitonTorrentERC721Core.sol
  line: 21
  has: function mint(
  says: the mint function's declaration
  for:
  - what
- id: signer
  storage: '0x621a70ceba7d9464d185142fa562f488457dd0f9'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000013'
  is: '0x0000000000000000000000005ce463b3de32741bef2551b656b8f1eb95d7ce6a'
  says: slot 0x13 holds 0x5ce4...7ce6a
  for:
  - what
- id: badsig
  call: '0x621a70ceba7d9464d185142fa562f488457dd0f9'
  data: '0x90333dcf00000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000001c89f4d06ee851d96d394ce5ec60c0bcaf77d9a4f9b9efe42291a107454a7028aa1ad0c12139abba5a51860b21698de8c9c3761472340c73051399d4fa8b89b67c00000000000000000000000000000000000000000000000000000000000000017500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000034530370000000000000000000000000000000000000000000000000000000000'
  says: a mint with a test key's signature reverts with E07
  for:
  - what
- id: oksig
  call: '0x621a70ceba7d9464d185142fa562f488457dd0f9'
  data: '0x90333dcf00000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000001c89f4d06ee851d96d394ce5ec60c0bcaf77d9a4f9b9efe42291a107454a7028aa1ad0c12139abba5a51860b21698de8c9c3761472340c73051399d4fa8b89b67c00000000000000000000000000000000000000000000000000000000000000017500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x621a70ceba7d9464d185142fa562f488457dd0f9':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000013': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: '0x0000000000000000000000000000000000000000000000000000000000000006'
  says: with slot 0x13 set to that test key's address the same mint succeeds, so slot 0x13 is the stored signer
  for:
  - what
- id: scode
  code: '0x5ce463b3de32741bef2551b656b8f1eb95d7ce6a'
  is: empty
  says: the signer account holds no code
  for:
  - what
- id: snonce
  nonce: '0x5ce463b3de32741bef2551b656b8f1eb95d7ce6a'
  is: 0
  says: the signer account has sent no transactions
  for:
  - what
- id: vs
  source: '0x621a70ceba7d9464d185142fa562f488457dd0f9'
  file: contracts/Verifier.sol
  line: 11
  has: function _verifyString(
  says: the declaration of _verifyString, the function that recovers the signer
  for:
  - evidence-1
- id: "who-sends"
  source: "0x621a70ceba7d9464d185142fa562f488457dd0f9"
  file: "contracts/GravitonTorrentERC721Core.sol"
  line: 21
  has: "function mint("
  says: "mint doesn't limit who sends it: any account can bring the signature"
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
- who: r-0x621a70ce, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-1: names _verifyString but no check''s has contains that name; the author needs a source
    check whose has contains it (the card was edited after this answer)'
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL candidate (issue fixed-signer): the mint recovers the signer with ecrecover
    and compares it with the stored signer the constructor sets; whether the signer can be replaced is under Questions;
    the refuter objected only to a name no check carried and the author added the check.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: Verifier.sol 11-20 ecrecover-only, line 120 require(signer == _tnftSigner,\"E07\"), ctor line 54, badsig E07 revert, oksig one-slot differential, signer has no code/nonce 0."
  claims: "3476763cce2ca9a35a448b1d19942bea81c88eb51566a18302fc9630ccae3be9"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires ecrecover == _tnftSigner set only in constructor (lines 54, 120), no setter; badsig E07 / oksig shows slot 0x13 is signer; signer no code; minters lose, unfixed third-party"
  claims: "f174b54a740338b41102535931a81f75bc5b19f9b5f0ab042908ec506aa82705"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires ecrecover == _tnftSigner set only in constructor (lines 54, 120), no setter; badsig E07 / oksig shows slot 0x13 is signer; signer no code; minters lose, unfixed third-party"
  claims: "802e8f44ddcca62f02d8f5e01e9bc479a223a509e350c8fa966427996d1ef833"
related: []
---

## What happens

Minting a torrent NFT needs an ECDSA signature from one signer set at deployment. If its account takes real code, every mint reverts and minters can't make it vouch; an EIP-7702 delegation keeps working. Nothing replaces the signer.

## Evidence

- [_verifyString](https://etherscan.io/address/0x621a70ceba7d9464d185142fa562f488457dd0f9#code) recovers the signer with ecrecover and the mint compares it with the stored signer.

## Reviewer notes

### Mechanism

recover and cmp show the check against the stored signer; ctor shows where it is set; signer, badsig and oksig read it; scode and snonce read that account. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: recover covers the whole _verifyString function.
- The signer cannot be replaced: _tnftSigner is written once, in the constructor (GravitonTorrentERC721.sol 54); a search of the verified source finds no other write.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.
