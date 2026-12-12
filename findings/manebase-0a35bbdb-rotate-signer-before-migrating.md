---
id: manebase-0a35bbdb-rotate-signer-before-migrating
format: 2
title: 'CyberApe 2077 presale: replace the signer before it moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the factory owner can replace that signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a35bbdb6123691b843abbb105e1528e0e729dec'
  name: ManeBase
  code: verified
  code_url: https://etherscan.io/address/0x0a35bbdb6123691b843abbb105e1528e0e729dec#code
  copies: 5
  family: 71b2b59001826f2c34e466ac83465b80
  upgradeable: 'no'
  admin: '0x08eef1c4a38256f6ebf3fa1bd039140684873ebd'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the factory's signer with setSignaturePublic before its account moves to real code, if the presale
  is reopened.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0a35bbdb6123691b843abbb105e1528e0e729dec'
  file: contracts/manebase.sol
  line: 403
  has: address hash_address = ecrecover(prefixHash, v, r, s);
  says: requireMintSign recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x0a35bbdb6123691b843abbb105e1528e0e729dec'
  file: contracts/manebase.sol
  line: 405
  has: require(hash_address == ManeFactory(factory).signerAddress(), "MB:sign");
  says: the recovered address must equal the factory's signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: presale-sig
  source: '0x0a35bbdb6123691b843abbb105e1528e0e729dec'
  file: contracts/manebase.sol
  lines:
  - 255
  - 256
  has: requireMintSign(minter, mint_price, count, sign_deadline, r, s, v);
  says: presale mints call requireMintSign
  for:
  - what
- id: sale-nosig
  source: '0x0a35bbdb6123691b843abbb105e1528e0e729dec'
  file: contracts/manebase.sol
  line: 264
  has: //requireMintSign(minter, mint_price, sign_deadline, r, s, v);
  says: the public sale branch has the signature check commented out
  for:
  - evidence-3
  - what
- id: no-1271
  bytecode: '0x0a35bbdb6123691b843abbb105e1528e0e729dec'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0a35bbdb6123691b843abbb105e1528e0e729dec'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: factory
  call: '0x0a35bbdb6123691b843abbb105e1528e0e729dec'
  fn: factory()(address)
  is: '0x5baf93d823328eddca6c3020b9105363a5b26b1a'
  says: the factory whose signer it trusts is 0x5baf…6b1a
  for:
  - evidence-2
  - what
- id: signer
  call: '0x5baf93d823328eddca6c3020b9105363a5b26b1a'
  fn: signerAddress()(address)
  is: '0x10240994e25e3f36b8a84a752e2fe4f21ab01231'
  says: the factory's signer is 0x1024…1231 at the block
  for:
  - action
  - evidence-2
- id: signer-code
  code: '0x10240994e25e3f36b8a84a752e2fe4f21ab01231'
  is: empty
  says: the signer's account has no code
  for:
  - evidence-2
- id: setter
  source: '0x5baf93d823328eddca6c3020b9105363a5b26b1a'
  file: contracts/manebase.sol
  lines:
  - 540
  - 541
  has: signerAddress = newAddress;
  says: the factory owner's setSignaturePublic replaces the signer
  for:
  - action
  - evidence-2
  - justification
- id: fowner
  call: '0x5baf93d823328eddca6c3020b9105363a5b26b1a'
  fn: owner()(address)
  is: '0x7a931fb33fe5e70c364e658444e933adaf5e63bd'
  says: the factory's owner is 0x7a93…63bd
  for:
  - action
  - evidence-2
  - justification
- id: fowner-nonce
  nonce: '0x7a931fb33fe5e70c364e658444e933adaf5e63bd'
  min: 11
  says: the factory's owner has sent transactions
  for:
  - action
  - evidence-2
  - justification
- id: presale-end
  call: '0x0a35bbdb6123691b843abbb105e1528e0e729dec'
  fn: presaleEndTime()(uint256)
  is: '1664546400'
  says: the presale window ended at 2022-09-30 14:00 UTC
  for:
  - evidence-3
  - what
- id: sale-open
  call: '0x0a35bbdb6123691b843abbb105e1528e0e729dec'
  fn: saleEndTime()(uint256)
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the public sale has no end time
  for:
  - evidence-3
- id: reopen
  source: '0x0a35bbdb6123691b843abbb105e1528e0e729dec'
  file: contracts/manebase.sol
  lines:
  - 456
  - 457
  has: function setPresaleTimes(uint256 startTime_, uint256 endTime_) public onlyOwner {
  says: the owner can set new presale times
  for:
  - action
  - evidence-3
  - what
- id: owner
  call: '0x0a35bbdb6123691b843abbb105e1528e0e729dec'
  fn: owner()(address)
  is: '0x08eef1c4a38256f6ebf3fa1bd039140684873ebd'
  says: the contract's owner is 0x08ee…3ebd
  for:
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0x08eef1c4a38256f6ebf3fa1bd039140684873ebd'
  min: 7562
  says: the owner has sent transactions
  for:
  - evidence-3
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
- who: r-0a35bbdb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CyberApe 2077 (ManeBase): presale mints need the factory''s stored signer to sign with ECDSA,
    with no ERC-1271 path; the factory owner (a live EOA) replaces it with setSignaturePublic. The presale ended
    in 2022 but the sale owner can reopen it with setPresaleTimes, so the card states it as dormant; the public
    sale needs no signature. A migration notice (PQ-17, INFORMATIONAL, was LOW). Refuter agreed; no corrections.
    Linked to the factory''s card.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; the card's claims, pattern and INFORMATIONAL rating fit the rules, and the signed path's state at the block is stated."
  claims: "15fc4f26b2bc979b888194a44c8dec2cd715fd7030014db3b009f87dd60c4a1e"
related: []
---

## What happens

This NFT sale accepts presale mints only with an ECDSA signature from the signer its factory keeps; public sale mints need none. The presale closed in 2022 and the owner can reopen it. A signer whose account takes real code is then refused; an EIP-7702 delegation keeps working.

## Evidence

- [requireMintSign](https://etherscan.io/address/0x0a35bbdb6123691b843abbb105e1528e0e729dec#code) recovers the presale signature with ECDSA and compares it with the factory's signer; it never asks that account.
- [The factory](https://etherscan.io/address/0x5baf93d823328eddca6c3020b9105363a5b26b1a#code) keeps signer 0x1024…1231, an account without code; its owner can replace it with setSignaturePublic.
- The presale ended on 2022-09-30; the public sale mints without a signature, and [setPresaleTimes](https://etherscan.io/address/0x0a35bbdb6123691b843abbb105e1528e0e729dec#code) lets the owner reopen the presale.

## Reviewer notes

### Mechanism

mint (manebase.sol, line 230) picks a period from stored times. In the presale window (line 238) every token minted calls requireMintSign (line 256), which recovers an eth_sign-prefixed hash of minter, price, count and deadline with ecrecover (line 403) and requires the result to equal signerAddress() of the factory that deployed it (line 405). The factory (0x5baf…6b1a) stores signer 0x1024…1231 (no code, nonce 0, presumed live); its owner 0x7a93…63bd (an account without code, nonce 11) can replace it with setSignaturePublic (line 540). The public sale branch (lines 263-267) has the signature check commented out. At the block the presale window ended at 1664546400 (2022-09-30), the public sale runs from 1664632800 with no end, the contract is not paused, 200 of 5,000 are minted and no presale mint was ever made (presaleMintedCount 0). The ManeBase owner 0x08ee…3ebd (an account without code, nonce 7562) can reopen the presale with setPresaleTimes (line 456). Under EIP-8151 a signer with real code recovers no address, so presale mints would revert with MB:sign; a delegated signer still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, and requireMintSign (lines 398-406) has no such branch.
- Ruled out: a closed path: the presale window has ended, but the live owner can set new presale times (line 456), so the signed path can reopen.
- Ruled out: a fixed gas amount: ecrecover is called as a Solidity builtin with all gas (line 403).
- Ruled out: the factory's own signature check on deploy is a separate card (manefactory-5baf93d8-rotate-signer-before-migrating).
- Ruled out: what the address holds: 0 ETH at the block, so no value is at stake now; whose money a reopened presale would take is not stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
