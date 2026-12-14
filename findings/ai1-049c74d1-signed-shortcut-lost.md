---
id: ai1-049c74d1-signed-shortcut-lost
format: 2
title: AI1 whitelist mints stop if the factory signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Whitelist mints need the signer's key; direct minting stays open and the factory owner can replace
  the key.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x049c74d1985490e39e75fb9610745ecf904dedb2'
  name: AI1
  code: verified
  code_url: https://etherscan.io/address/0x72d8d460e89025d8f6f6fec571789921642bd84e#code
  proxy_of: '0x72d8d460e89025d8f6f6fec571789921642bd84e'
  copies: 25
  family: f3e678eabf02e461363ea1050918f153
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the whitelist signer with setSigner on the factory before that signer's account takes real code.
evidence_level: bytecode
checks:
- id: sel-wl
  selector: '0x72d8d460e89025d8f6f6fec571789921642bd84e'
  fn: whitelistMint(bytes,uint256)
  says: the code has the whitelistMint selector
  for:
  - evidence-1
  - what
- id: bc-getsigner
  bytecode: '0x72d8d460e89025d8f6f6fec571789921642bd84e'
  has: 637ac3c02f
  says: the code pushes the getSigner() selector for an external call
  for:
  - evidence-1
  - justification
  - what
- id: bc-ecdsa
  bytecode: '0x72d8d460e89025d8f6f6fec571789921642bd84e'
  has: f645eedf
  says: the code holds OpenZeppelin's ECDSAInvalidSignature error selector
  for:
  - what
- id: bc-no1271
  bytecode: '0x72d8d460e89025d8f6f6fec571789921642bd84e'
  has: 1626ba7e
  absent: true
  says: the code does not hold the ERC-1271 isValidSignature selector
  for:
  - what
- id: factory
  call: '0x049c74d1985490e39e75fb9610745ecf904dedb2'
  fn: tokenFactory()(address)
  is: '0x0e6ea01c55f1c2560eafacf78d4b58a6b73ae6e3'
  says: tokenFactory() returns 0x0e6ea01c55f1c2560eafacf78d4b58a6b73ae6e3
  for:
  - evidence-1
  - what
- id: signer
  call: '0x0e6ea01c55f1c2560eafacf78d4b58a6b73ae6e3'
  fn: getSigner()(address)
  is: '0x261efffbbe6fe6798999ebafaeacce642fea7632'
  says: getSigner() returns 0x261efffbbe6fe6798999ebafaeacce642fea7632
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x261efffbbe6fe6798999ebafaeacce642fea7632'
  is: empty
  says: the signer's account has no code
  for:
  - what
- id: wl-bad
  call: '0x049c74d1985490e39e75fb9610745ecf904dedb2'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x08e3f8680000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000410079d91efaa7ca55074617a2c255a8855bc278a3e0ca1b837f60ce000109ef8540960e193be95e38fb2f5307ca0c20108fcc420ff49e48b9a8cb11d9074deb461b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: whitelistMint with a well-formed signature from another key reverts with "Invalid signature"
  for:
  - evidence-1
  - justification
  - what
- id: mint-open
  call: '0x049c74d1985490e39e75fb9610745ecf904dedb2'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x40c10f1900000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: mint(0x1111111111111111111111111111111111111111, 1) called from that address returns without error
  for:
  - evidence-2
  - justification
  - what
- id: deadline
  call: '0x049c74d1985490e39e75fb9610745ecf904dedb2'
  fn: whitelistDeadline()(uint256)
  is: 0
  says: whitelistDeadline() returns 0
  for:
  - evidence-2
  - what
- id: start
  call: '0x049c74d1985490e39e75fb9610745ecf904dedb2'
  fn: mintStart()(uint256)
  is: 0
  says: mintStart() returns 0
  for:
  - evidence-2
  - what
- id: published
  call: '0x049c74d1985490e39e75fb9610745ecf904dedb2'
  fn: published()(bool)
  is: false
  says: published() returns false
  for:
  - evidence-2
  - what
- id: sel-setsigner
  selector: '0x0e6ea01c55f1c2560eafacf78d4b58a6b73ae6e3'
  fn: setSigner(address)
  says: the factory's code has the setSigner selector
  for:
  - action
  - evidence-3
- id: owner
  call: '0x0e6ea01c55f1c2560eafacf78d4b58a6b73ae6e3'
  fn: owner()(address)
  is: '0xe2ed404e46f7bb3040739c469c4d3d273fe2fa8f'
  says: owner() returns 0xe2ed404e46f7bb3040739c469c4d3d273fe2fa8f
  for:
  - action
  - evidence-3
- id: set-owner
  call: '0x0e6ea01c55f1c2560eafacf78d4b58a6b73ae6e3'
  from: '0xe2ed404e46f7bb3040739c469c4d3d273fe2fa8f'
  fn: setSigner(address)()
  args:
  - '0x2222222222222222222222222222222222222222'
  is: ''
  says: setSigner(0x2222222222222222222222222222222222222222) called from the owner returns without error
  for:
  - action
  - evidence-3
  - justification
- id: set-other
  call: '0x0e6ea01c55f1c2560eafacf78d4b58a6b73ae6e3'
  from: '0x1111111111111111111111111111111111111111'
  fn: setSigner(address)()
  args:
  - '0x2222222222222222222222222222222222222222'
  reverts_with: '0x118cdaa7'
  says: setSigner called from another address reverts with OwnableUnauthorizedAccount
  for:
  - action
  - evidence-3
  - justification
- id: name
  call: '0x049c74d1985490e39e75fb9610745ecf904dedb2'
  fn: name()(string)
  is: AI1
  says: name() returns AI1
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-049c74d1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: ''Code: verified'' is wrong; the dossier facts give verified=false and no source for the
    clone and its implementation 0x72d8d460e89025d8f6f6fec571789921642bd84e, so contract.code should be bytecode
    (and the name can be ''AI1'' from name()) (the card was edited after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: AI1 token clone whitelistMint checks a factory-named signer by ECDSA
    only; plain mint stays open. Refuter''s objections (code field; name) were resolved by the author: Etherscan
    has the implementation source, name() returns AI1.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "177e192dd686b3617fd42b09f2ec309c73e71047f324b7507742da11717bf869"
related: []
---

## What happens

This AI1 token mints by a whitelist signature that must recover to the signer its factory names, or by a direct mint call, which is open at the block. If the signer's account takes real code, whitelist mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x72d8d460e89025d8f6f6fec571789921642bd84e#code) asks the factory for its signer and reverts with "Invalid signature" when the recovered address differs.
- [mint](https://etherscan.io/address/0x049c74d1985490e39e75fb9610745ecf904dedb2#code) succeeds at the block without a signature; the whitelist deadline and the start time are zero.
- [setSigner](https://etherscan.io/address/0x0e6ea01c55f1c2560eafacf78d4b58a6b73ae6e3#code) on the factory replaces the signer; its owner 0xe2ed404e46f7bb3040739c469c4d3d273fe2fa8f can call it.

## Reviewer notes

### Mechanism

The address is a minimal clone of 0x72d8d460e89025d8f6f6fec571789921642bd84e (code hash matches the dossier), whose source is verified as contract Meme (solc 0.8.28) on Etherscan, as Routescan's Etherscan-compatible API returns it; Sourcify and Blockscout have no match. whitelistMint(bytes,uint256) reads tokenFactory() (0x0e6ea01c55f1c2560eafacf78d4b58a6b73ae6e3), staticcalls its getSigner() (0x261efffbbe6fe6798999ebafaeacce642fea7632, no code, nonce 0), recovers the signature with OpenZeppelin ECDSA (custom error 0xf645eedf on a malformed signature) and reverts "Invalid signature" when the recovered address is not that signer. A well-formed signature from another key reverts with that reason at the block. mint(address,uint256) needs no signature: whitelistDeadline and mintStart are 0, published is false, and mint(0x1111111111111111111111111111111111111111, 1) from that address returns without error at the block (price 0 for 1 unit). On the factory, setSigner(address) is guarded by Ownable (0x118cdaa7 for another caller) and succeeds when called from owner() 0xe2ed404e46f7bb3040739c469c4d3d273fe2fa8f, an account without code (nonce 23).

### Checks

- Header facts: this address alone, at block 26,438,999; 25 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor the legacy 0x20c13b0b is in the implementation's code.
- Ruled out: a fixed gas amount for the recovery: the recovery is OpenZeppelin ECDSA through a staticcall forwarding gas; no replay of this family is recorded in the dossier.
- Ruled out: a rated finding: the signature is checked in the same call that mints (no other party relies on it later), and the same mint stays open by a direct call.
- Ruled out: the 24 other clones of this code: each has its own state (deadline, start, published) and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
