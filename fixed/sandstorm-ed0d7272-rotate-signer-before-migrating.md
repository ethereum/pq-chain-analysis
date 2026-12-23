---
id: sandstorm-ed0d7272-rotate-signer-before-migrating
format: 2
title: SandStorm minting stops if its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Minting works until the owner's account takes real code; the owner can hand ownership to another
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed0d7272bf8aa3f8c114c46192b0020d03714f6a'
  name: SandStorm
  code: verified
  code_url: https://etherscan.io/address/0xed0d7272bf8aa3f8c114c46192b0020d03714f6a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x25a40857ceddf982d419a3b15615206d8ebb3bbc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership with transferOwnership to a key that keeps signing before moving the owner's account
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xed0d7272bf8aa3f8c114c46192b0020d03714f6a'
  file: SandStorm.sol
  line: 890
  has: require(owner == ecrecover(
  says: verifySign requires the ECDSA-recovered address to equal the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xed0d7272bf8aa3f8c114c46192b0020d03714f6a'
  file: SandStorm.sol
  lines:
  - 893
  - 899
  has: verifySign(uri, _msgSender(), sign);
  says: mint, open to any caller, calls verifySign before minting
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xed0d7272bf8aa3f8c114c46192b0020d03714f6a'
  file: SandStorm.sol
  lines:
  - 873
  - 878
  has: function transferOwnership(address newOwner) external onlyOwner
  says: the owner can replace itself with any non-zero address by a direct call
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xed0d7272bf8aa3f8c114c46192b0020d03714f6a'
  fn: owner()(address)
  is: '0x25a40857ceddf982d419a3b15615206d8ebb3bbc'
  says: the owner whose signature mint checks
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x25a40857ceddf982d419a3b15615206d8ebb3bbc'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x25a40857ceddf982d419a3b15615206d8ebb3bbc'
  is: 15
  says: the owner key has sent 15 transactions, so it is live
  for:
  - notes
- id: minted
  storage: '0xed0d7272bf8aa3f8c114c46192b0020d03714f6a'
  slot: 11
  is: '0x0000000000000000000000000000000000000000000000000000000000000043'
  says: newItemId is 67, so 66 tokens were minted
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ed0d7272, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SandStorm NFT: mint, the only way to mint, needs an ECDSA signature recovered to the stored owner,
    no ERC-1271 path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks only if the owner''s account
    takes real code, and the owner (live, 15 transactions) can hand over ownership with transferOwnership first.
    66 minted; open at the block. The refuter agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (SandStorm.sol:893-899) requires verifySign's ecrecover to equal owner (l.890), no ERC-1271 or owner mint; transferOwnership (l.873-878) is onlyOwner; owner has no code, nonce 15"
  claims: "96b5495c805bbd80c21b25ef1439687b759aceb4ec961ecb61ba8328ec91d7a4"
related: []
---

## What happens

SandStorm is an ERC-1155 collection where anyone mints a new token with a signature from the contract's owner, checked with ECDSA. If the owner's account takes real code, every mint fails; an EIP-7702 delegation keeps working. 66 tokens have been minted.

## Evidence

- [verifySign](https://etherscan.io/address/0xed0d7272bf8aa3f8c114c46192b0020d03714f6a#code) requires the ECDSA-recovered address to equal the stored owner; mint calls it with no other path.
- The [owner](https://etherscan.io/address/0x25a40857ceddf982d419a3b15615206d8ebb3bbc) is an account without code and can pass ownership to another address with transferOwnership.

## Reviewer notes

### Mechanism

mint (lines 893-899) marks the signature's nonce used, then calls verifySign (lines 888-891), which hashes this contract, the caller, the token URI and the nonce, and requires ecrecover of the signed-message hash to equal the stored owner. There is no ERC-1271 branch and no owner-only mint, so minting depends only on the owner's ECDSA signature. transferOwnership (lines 873-878, onlyOwner) replaces the owner with any non-zero address; the owner calls it directly, without a signature. At block 26,438,999 the owner is 0x25a4...3bbc, an account with no code and nonce 15; newItemId (slot 11) is 67, so 66 tokens were minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a code-size branch for an owner with code: verifySign has none (line 890).
- Ruled out: a mint without the owner's signature: mint is the only external function that creates tokens, and it always calls verifySign (lines 893-899).
- Ruled out: a fixed gas amount for the recovery: the source calls ecrecover directly, which forwards the gas it needs.
- Ruled out: proxy or upgrade: not a proxy; the code has no upgrade function.
- Ruled out: funds at stake: the contract holds no ETH or priced tokens and has no payable function; minting creates new tokens for the caller, so what stops is a service, not money held.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
