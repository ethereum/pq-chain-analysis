---
id: cryptostampgoldenunicorn-478059f5-signed-shortcut-lost
format: 2
title: Cryptostamp holders lose the signed transfer once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The signed transfer needs the owner's ECDSA signature, and transferFrom does the same act from the
  caller.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x478059f577cb739f0af0f37a365dd069ba5bd8be'
  name: CryptostampGoldenUnicorn
  code: verified
  code_url: https://etherscan.io/address/0x478059f577cb739f0af0f37a365dd069ba5bd8be#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell holders to use transferFrom directly before moving their accounts to real code; signed transfers stop
  for them.
evidence_level: source
checks:
- id: sig-recover
  source: '0x478059f577cb739f0af0f37a365dd069ba5bd8be'
  file: CryptostampGoldenUnicorn.sol
  line: 2043
  has: address signer = ECDSA.recover(hash, _signature);
  says: the signed transfer's signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: sig-owner
  source: '0x478059f577cb739f0af0f37a365dd069ba5bd8be'
  file: CryptostampGoldenUnicorn.sol
  line: 2044
  has: require(signer == _currentOwner, "Signature needs to match parameters, nonce, and current owner.");
  says: the recovery must equal the token's current owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0x478059f577cb739f0af0f37a365dd069ba5bd8be'
  file: CryptostampGoldenUnicorn.sol
  line: 1282
  has: function transferFrom(address from, address to, uint256 tokenId) public virtual override {
  says: transferFrom moves the token from the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x478059f577cb739f0af0f37a365dd069ba5bd8be'
  fn: totalSupply()(uint256)
  is: 1000
  says: the collection has tokens at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-478059f5, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This NFT''s signed transfer recovers the signer with ECDSA and requires it to equal the token''s
    current owner, while transferFrom moves the token from the caller. PQ-19 migration notice, severity moved from
    the study''s LOW to INFORMATIONAL. The refuter agreed: a foreign key''s well-formed signature is refused, ERC-1271-answering
    code at the owner is refused identically, and transferFrom succeeded from the owner of token 0.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed transfer recovers with ECDSA and requires signer == currentOwner (lines 2043-2044), transferFrom (line 1282) moves the token from the caller, and no ERC-1271 path exists."
  claims: "f68221b34c192a13ec33746a794749e9c665b60a87c459cb7e81fe53ba25bd12"
related: []
---

## What happens

This NFT lets a holder move a token with an off-chain ECDSA signature, accepted only when it recovers to the token's current owner. A holder whose account takes real code recovers nothing, so that path stops; transferFrom, a direct call, still moves the token.

## Evidence

- [CryptostampGoldenUnicorn.sol](https://etherscan.io/address/0x478059f577cb739f0af0f37a365dd069ba5bd8be#code) recovers the signed transfer's signer and requires it to be the token's current owner.
- [The same contract](https://etherscan.io/address/0x478059f577cb739f0af0f37a365dd069ba5bd8be#code) moves a token from the caller with no signature.

## Reviewer notes

### Mechanism

_signedTransferInternal (lines 2039-2050) hashes the transfer data with ECDSA.toEthSignedMessageHash, recovers the signer at line 2043 and requires it to equal the current owner at line 2044 before moving the token. The ERC721 transferFrom (line 1282) moves a token from the caller with no signature. The collection's totalSupply is 1,000 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the comparison is ECDSA recovery against the owner, with no signature check on that account.
- Ruled out: a direct path for the same act: transferFrom (line 1282) moves the token from the caller.
- Ruled out: a closed path: the collection has tokens at the block.
- Ruled out: a fault usable today: the signed transfer only moves the owner's own token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
