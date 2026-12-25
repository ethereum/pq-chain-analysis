---
id: privacypool-d10042a3-entry-by-own-signature-only
format: 2
title: Funders whose accounts take real code can no longer pay into this pool
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the relayer sends and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd10042a39726b407e31d9d885bb1060b409b4150'
  name: PrivacyPool
  code: verified
  code_url: https://etherscan.io/address/0xd10042a39726b407e31d9d885bb1060b409b4150#code
  copies: 1
  upgradeable: 'no'
  admin: '0x53127719c4a3e24aeaa751a6e76055140db80593'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell whitelisted funders that funding stops once their accounts take real code; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: fund-sigs
  source: '0xd10042a39726b407e31d9d885bb1060b409b4150'
  file: src/PrivacyPool.sol
  lines:
  - 288
  - 289
  has: _verifySignature(_hash, _v[1], _r[1], _s[1], _senderAddress, "Funder signature verification failed");
  says: fund checks the operator's signature and then the funder's own signature against the funder's address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0xd10042a39726b407e31d9d885bb1060b409b4150'
  file: src/PrivacyPool.sol
  line: 244
  has: IERC20(_tokenAddress).safeTransferFrom(_senderAddress, address(this), _value);
  says: funding pulls the funder's own tokens into the pool
  for:
  - evidence-1
  - what
  - whose
- id: whitelist
  source: '0xd10042a39726b407e31d9d885bb1060b409b4150'
  file: src/PrivacyPool.sol
  line: 284
  has: require(whitelistFund[_senderAddress], "Funder wallet is not whitelisted");
  says: the funder must be on the funding whitelist
  for:
  - what
- id: recover
  source: '0xd10042a39726b407e31d9d885bb1060b409b4150'
  file: src/PrivacyPool.sol
  line: 202
  has: return ecrecover(messageDigest, v, r, s);
  says: verifyHash recovers the signer with ecrecover and nothing else
  for:
  - action
  - evidence-2
  - what
- id: only-relayer
  source: '0xd10042a39726b407e31d9d885bb1060b409b4150'
  file: src/PrivacyPool.sol
  line: 281
  has: ) public onlyRelayer {
  says: fund may be called only by the relayer
  for:
  - evidence-1
  - justification
  - what
- id: relayer
  call: '0xd10042a39726b407e31d9d885bb1060b409b4150'
  fn: getRELAYER_ADDRESS()(address)
  is: '0x275F7b0aC8cAa6ebeF2d51b6b94897AA058b4EFD'
  says: the relayer that sends fund is 0x275f7b0a..., not the funder
  for:
  - justification
  - what
- id: relayer-code
  code: '0x275f7b0ac8caa6ebef2d51b6b94897aa058b4efd'
  is: empty
  says: the relayer is an account without code that calls the pool directly
  for:
  - what
- id: in-use
  call: '0xd10042a39726b407e31d9d885bb1060b409b4150'
  fn: levelSize(uint256)(uint256)
  args:
  - 0
  is: '20'
  says: 'the note tree''s first level holds 20 entries: the pool has been used'
  for:
  - notes
- id: pull-line
  source: '0xd10042a39726b407e31d9d885bb1060b409b4150'
  file: src/PrivacyPool.sol
  line: 244
  has: IERC20(_tokenAddress).safeTransferFrom(_senderAddress, address(this), _value);
  says: fund pulls the funder's tokens into the pool and pays the relayer nothing
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d10042a3, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-188, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PrivacyPool: fund is relayer-only (line 281) and checks the funder''s own signature with plain ecrecover
    (lines 202, 289) before pulling its tokens (line 244); no ERC-1271 and no other funding path; the relayer 0x275f...
    has no code; notes already in the pool leave on the operator''s stored signer only. PQ-21 INFORMATIONAL migration
    notice with unfixed: no-vouch under the lead''s interim rule (15:00 UTC on #209): the funder loses and the relayer
    sends the checking call. Refuter agrees; no corrections.'
- who: "reader-188"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. PrivacyPool: fund is relayer-only (line 281) and checks the funder's own signature with plain ecrecover (lines 202, 289) before pulling its tokens (line 244); no ERC-1271 and no other funding path; the relayer 0x275f... has no code; notes already in the pool leave on the operator's stored signer only. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the funder loses and the relayer sends the checking call. Refuter agrees; no corrections."
  claims: "ff0ff73e05305bc18eeda5a2ac54f17eabbff0612569bd1b1969acb66c16f95a"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the relayer sends and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "2f181b4696613ded2e33362919f582cd939789116766357a0145d04b52c89ac6"
related: []
---

## What happens

This pool pulls a whitelisted funder's tokens only when the funder's own ECDSA signature and the operator's both match. The pool's relayer sends that call and earns nothing, so a funder whose account takes real code cannot vouch.

## Evidence

- [fund](https://repo.sourcify.dev/1/0xd10042a39726b407e31d9d885bb1060b409b4150) checks the funder's recovered address, then takes the funder's tokens; only the relayer may call it.
- [verifyHash](https://repo.sourcify.dev/1/0xd10042a39726b407e31d9d885bb1060b409b4150) recovers the signer with ECDSA and never asks the account's code.

## Reviewer notes

### Mechanism

fund (lines 271-292) may be called only by RELAYER_ADDRESS (onlyRelayer, line 60), read at the block as 0x275f7b0ac8caa6ebef2d51b6b94897aa058b4efd, an account without code. It requires the funder to be whitelisted (line 284), hashes the deposit, and checks two signatures through _verifySignature (line 225): the stored signer's (line 288) and the funder's, against _senderAddress (line 289). verifyHash (lines 187-203) applies the Ethereum signed message prefix (signMode 0 at the block) and calls ecrecover; there is no ERC-1271 branch. _fund then pulls the funder's approved tokens with safeTransferFrom (line 244) and inserts the notes. Under EIP-8151 a funder whose account has real code recovers to nothing, so fund reverts. The relayer sends the call and earns nothing (fund pulls the funder's tokens into the pool and pays the relayer nothing (checks only-relayer, pull-line)); under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays. Notes already in the pool leave through withdraw and transact, which check only the operator's signer, so nothing already deposited is affected.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the funder: verifyHash and _verifySignature have none (lines 187-226).
- Ruled out: a direct entry: no function takes the caller's tokens without the funder's signature; transact (lines 318-336) adds notes on the operator's signature alone, but moves no tokens and is the operator's call, not the funder's.
- Ruled out: the funder sending fund itself: only the relayer may; the owner could name a funder as relayer with setRELAYER_ADDRESS (line 56), which is not a standing path.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all remaining gas (line 202), so nothing breaks with nobody migrating.
- Ruled out: the operator's signer (getSigner, 0x28b9e6fbd916009cbd475472b7d132d190ce2c0a, no code) guards fund, withdraw and transact and can be replaced by the owner with setSigner (line 69); the owner 0x53127719c4a3e24aeaa751a6e76055140db80593 holds an EIP-7702 delegation. That is a separate rotate-signer notice, not this card.
- Ruled out: the address is in use: the first level of its note tree holds 20 entries at the block.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender is a set party that earns nothing; stays no-vouch.
