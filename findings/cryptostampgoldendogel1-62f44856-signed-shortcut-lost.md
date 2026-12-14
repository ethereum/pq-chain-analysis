---
id: cryptostampgoldendogel1-62f44856-signed-shortcut-lost
format: 2
title: Signed NFT transfers stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The signed transfer only accepts an ECDSA signature by the holder; a direct transfer stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x62f44856ce7f4a9c71e9221b8c8c421c149e3bb8'
  name: CryptostampGoldenDogeL1
  code: verified
  code_url: https://etherscan.io/address/0x62f44856ce7f4a9c71e9221b8c8c421c149e3bb8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Move tokens with a direct transfer, not a signed one, before the holder's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x62f44856ce7f4a9c71e9221b8c8c421c149e3bb8'
  file: CryptostampGoldenDogeL1.sol
  line: 1780
  has: address signer = ECDSA.recover(hash, _signature);
  says: the signed transfer recovers the signer from the signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x62f44856ce7f4a9c71e9221b8c8c421c149e3bb8'
  file: CryptostampGoldenDogeL1.sol
  line: 1781
  has: require(signer == _currentOwner,
  says: the recovered signer must equal the token's current owner
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x62f44856ce7f4a9c71e9221b8c8c421c149e3bb8'
  file: CryptostampGoldenDogeL1.sol
  line: 1025
  has: function transferFrom(address from, address to, uint256 tokenId) public virtual override {
  says: a direct transferFrom exists
  for:
  - action
  - what
- id: directguard
  source: '0x62f44856ce7f4a9c71e9221b8c8c421c149e3bb8'
  file: CryptostampGoldenDogeL1.sol
  line: 1027
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: the direct transfer is allowed for the token's owner or an approved account
  for:
  - notes
- id: enabled
  call: '0x62f44856ce7f4a9c71e9221b8c8c421c149e3bb8'
  fn: transferEnabled()(bool)
  is: true
  says: transfers are enabled
  for:
  - what
- id: owner
  call: '0x62f44856ce7f4a9c71e9221b8c8c421c149e3bb8'
  fn: ownerOf(uint256)(address)
  args:
  - 170
  is: '0x5D786f0D894c898bc66E7422AadC3816A92E269A'
  says: token 170 is held by this account
  for:
  - notes
- id: ownercode
  code: '0x5d786f0d894c898bc66e7422aadc3816a92e269a'
  is: empty
  says: the holder of token 170 has no code today
  for:
  - notes
- id: wrong
  call: '0x62f44856ce7f4a9c71e9221b8c8c421c149e3bb8'
  fn: signedTransfer(uint256,address,bytes)()
  args:
  - 170
  - '0x000000000000000000000000000000000000dEaD'
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  reverts_with: Signature needs to match parameters, nonce, and current owner.
  says: a well-formed signature by another key is refused, owner without code
  for:
  - what
- id: wrongstub
  call: '0x62f44856ce7f4a9c71e9221b8c8c421c149e3bb8'
  fn: signedTransfer(uint256,address,bytes)()
  args:
  - 170
  - '0x000000000000000000000000000000000000dEaD'
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  override:
    '0x5d786f0d894c898bc66e7422aadc3816a92e269a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: Signature needs to match parameters, nonce, and current owner.
  says: 'the same call with ERC-1271-answering code at the owner is refused the same way: the signed path never
    asks the owner'
  for:
  - what
- id: direct-real
  call: '0x62f44856ce7f4a9c71e9221b8c8c421c149e3bb8'
  data: '0x23b872dd0000000000000000000000005d786f0d894c898bc66e7422aadc3816a92e269a000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000aa'
  from: '0x5D786f0D894c898bc66E7422AadC3816A92E269A'
  is: ''
  says: the owner's direct transfer succeeds
  for:
  - notes
- id: direct-stub
  call: '0x62f44856ce7f4a9c71e9221b8c8c421c149e3bb8'
  data: '0x23b872dd0000000000000000000000005d786f0d894c898bc66e7422aadc3816a92e269a000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000aa'
  from: '0x5D786f0D894c898bc66E7422AadC3816A92E269A'
  override:
    '0x5d786f0d894c898bc66e7422aadc3816a92e269a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: ''
  says: the owner's direct transfer still succeeds with code at the owner
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x62f44856, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: signed transfers accept only an ECDSA signature by the token''s holder,
    the direct transfer works; transfers enabled; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed path ECDSA-recovers and compares to holder (source lines 1780-1781); stub at owner refused identically; direct transferFrom succeeds with stub; transferEnabled true, path live."
  claims: "7c5e5c4b1042880ddc02b380acb3cdc4a07fd4d34710660651d735ff9da3f67d"
related: []
---

## What happens

A signed transfer recovers the signer with ECDSA and requires it to equal the token's holder; the holder's account is never asked. A holder whose account takes real code loses it; the direct transfer still works. Transfers are enabled and a signature by another key is refused: the path is live.

## Evidence

- [The signed transfer](https://etherscan.io/address/0x62f44856ce7f4a9c71e9221b8c8c421c149e3bb8#code) recovers an ECDSA signer and compares it with the holder.

## Reviewer notes

### Mechanism

recover and compare show the signed path is ECDSA-only; wrong and wrongstub refuse the same signature with and without ERC-1271-answering code at the owner; direct-real and direct-stub show the direct transfer works in both cases.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: wrongstub gives the same refusal as wrong with code answering the magic value at the owner

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
