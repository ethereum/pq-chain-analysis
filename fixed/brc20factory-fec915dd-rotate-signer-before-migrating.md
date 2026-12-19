---
id: brc20factory-fec915dd-rotate-signer-before-migrating
format: 2
title: Token factory stops minting if its signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can add a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfec915dd41e819ec3ec8247344df0418e9a017f5'
  name: BRC20Factory
  code: verified
  code_url: https://etherscan.io/address/0xfec915dd41e819ec3ec8247344df0418e9a017f5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3fe8bf93479cd3ede4d120e03246190cb442fee4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer key with addSigner, then remove the old one, before the owner's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xfec915dd41e819ec3ec8247344df0418e9a017f5'
  file: contracts/BRC20Factory.sol
  lines:
  - 92
  - 93
  has: address signer = ecrecover(digest, v[i], r[i], s[i]);
  says: each signature is recovered with ecrecover and must belong to an authorized signer
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0xfec915dd41e819ec3ec8247344df0418e9a017f5'
  file: contracts/BRC20Factory.sol
  line: 84
  has: require(v.length == signers.length, "invalid signatures");
  says: a mint needs as many signatures as there are listed signers
  for:
  - evidence-1
  - what
- id: add
  source: '0xfec915dd41e819ec3ec8247344df0418e9a017f5'
  file: contracts/BRC20Factory.sol
  lines:
  - 128
  - 133
  has: function addSigner(address account) external onlyOwner {
  says: the owner can add a signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0xfec915dd41e819ec3ec8247344df0418e9a017f5'
  file: contracts/BRC20Factory.sol
  lines:
  - 138
  - 153
  has: function removeSigner(address account) external onlyOwner {
  says: the owner can remove a signer
  for:
  - action
  - evidence-2
- id: onlyowner
  source: '0xfec915dd41e819ec3ec8247344df0418e9a017f5'
  file: contracts/BRC20Factory.sol
  lines:
  - 51
  - 52
  has: require(msg.sender == owner, "UNAUTHORIZED");
  says: the owner acts by a direct call, with no signature
  for:
  - what
- id: owner
  call: '0xfec915dd41e819ec3ec8247344df0418e9a017f5'
  fn: owner()(address)
  is: '0x3fe8bf93479cd3ede4d120e03246190cb442fee4'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer0
  call: '0xfec915dd41e819ec3ec8247344df0418e9a017f5'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x3fe8bf93479cd3ede4d120e03246190cb442fee4'
  says: the first listed signer is the owner
  for:
  - action
  - evidence-2
  - what
- id: len
  storage: '0xfec915dd41e819ec3ec8247344df0418e9a017f5'
  slot: 7
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the signer list has one entry
  for:
  - evidence-2
  - what
- id: ownercode
  code: '0x3fe8bf93479cd3ede4d120e03246190cb442fee4'
  is: empty
  says: the owner and signer has no code at the block
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x3fe8bf93479cd3ede4d120e03246190cb442fee4'
  is: 44
  says: the owner has sent 44 transactions, a live key
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-fec915dd, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BRC20 factory mints only when every listed signer signs with ECDSA; the one listed signer is
    the owner, a live account with no code; no ERC-1271 path. The owner adds and removes signers by direct call,
    so it breaks only if a signer migrates unprepared: a migration notice, PQ-17 INFORMATIONAL (was LOW). The action
    says to add the new key before removing the old, since mint checks the signature count against the signer count.
    The permit of the tokens it deploys is their own issue. The refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint needs one ecrecover signature per listed signer (BRC20Factory.sol:84,92-93); signers(0) is the codeless owner, slot 7 length 1; onlyOwner addSigner/removeSigner allow rotation"
  claims: "c6a2b21a81976c3ec2060aa275c7e570616c5572e9a0e66dd7ce3a0e59b6b67b"
related: []
---

## What happens

This factory mints its tokens only when every listed signer signs the mint with ECDSA. Its one signer is its owner's key. If that account moves to real code, minting stops until the owner adds a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0xfec915dd41e819ec3ec8247344df0418e9a017f5#code) recovers each signature with ecrecover and needs one from every listed signer.
- The [owner](https://etherscan.io/address/0x3fe8bf93479cd3ede4d120e03246190cb442fee4), an account without code, is the only signer and can add or remove signers.

## Reviewer notes

### Mechanism

mint (BRC20Factory.sol, lines 83-102) requires as many signatures as listed signers (line 84), recovers each with ecrecover over an EIP-712 digest, requires the recovered address to be authorized (lines 92-93) and distinct, then mints the BRC20 token through the factory. addSigner and removeSigner (lines 128-156) are onlyOwner (lines 51-52) and edit the list. At the block the list has one entry (slot 7 holds 1), signers(0) is the owner 0x3fe8...fee4, an account without code that has sent 44 transactions. onlyOwner compares msg.sender, so the owner can still call addSigner by a direct call after moving to real code. With an empty list the length check passes with no signatures, so the order in the action matters: add first, then remove.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: mint has none (lines 91-98).
- Ruled out: a proxy or upgrade: the factory has no delegatecall and no upgrade function; the signer list is replaced by the owner's setters instead.
- Ruled out: the owner is unreachable: owner() is an account without code that has sent 44 transactions at the block.
- Ruled out: the permit of the BRC20 tokens this factory deploys is a separate issue of those token contracts, not of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
