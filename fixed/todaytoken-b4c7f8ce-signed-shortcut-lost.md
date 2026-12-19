---
id: todaytoken-b4c7f8ce-signed-shortcut-lost
format: 2
title: Today NFT holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Only signed delegation is lost when a holder's account takes real code; a direct delegate call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb4c7f8ce9cd92bccbb0d0a13f9baaf8ed583930c'
  name: TodayToken
  code: verified
  code_url: https://etherscan.io/address/0x6d8bc6f409ba7054a13c69be2ed5e44e102ff238#code
  proxy_of: '0x6d8bc6f409ba7054a13c69be2ed5e44e102ff238'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1fbc70227608a7eedc506cce084383400f858b74'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Delegate votes with a direct delegate call from the holder's own account once it has real code; delegateBySig
  will refuse it.
evidence_level: source
checks:
- id: recover
  source: '0x6d8bc6f409ba7054a13c69be2ed5e44e102ff238'
  file: contracts/base/ERC721Checkpointable.sol
  lines:
  - 139
  - 143
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover and delegates the signer's votes, with no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig
  source: '0x6d8bc6f409ba7054a13c69be2ed5e44e102ff238'
  file: contracts/base/ERC721Checkpointable.sol
  lines:
  - 126
  - 144
  has: return _delegate(signatory, delegatee);
  says: the signed delegation ends in _delegate for the recovered signatory
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x6d8bc6f409ba7054a13c69be2ed5e44e102ff238'
  file: contracts/base/ERC721Checkpointable.sol
  lines:
  - 112
  - 115
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets the holder delegate its own votes by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0xb4c7f8ce9cd92bccbb0d0a13f9baaf8ed583930c'
  fn: name()(string)
  is: Today
  says: the proxy's token is named Today
  for:
  - what
- id: supply
  call: '0xb4c7f8ce9cd92bccbb0d0a13f9baaf8ed583930c'
  fn: totalSupply()(uint256)
  is: '365'
  says: 365 tokens exist at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b4c7f8ce, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Today NFT proxy: delegateBySig recovers the signer with plain ecrecover, with no ERC-1271 path;
    delegate(address) moves the caller''s votes directly. LOW to INFORMATIONAL: a migration notice for holders.
    The refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ecrecover and delegates the recovered signer's votes, and delegate does the same for the caller directly; both cited from the verified source, and the name is read on chain. INFORMATIONAL fits a holder-side notice with a direct path open."
  claims: "60b7b0e43f8bc35e888601b058b1edfd743ab9259874ff4baf64b75154f7a65d"
related: []
---

## What happens

The Today NFT lets a holder delegate its votes by a signature anyone can submit, or by calling delegate itself. A holder whose account takes real code can no longer sign a delegation; its direct call still works, and an EIP-7702 delegation keeps signing.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x6d8bc6f409ba7054a13c69be2ed5e44e102ff238#code) recovers the signer with ecrecover and delegates that signer's votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

The proxy runs TodayToken, which inherits ERC721Checkpointable (a Nouns copy of Compound's vote checkpointing). delegateBySig (lines 126-144) builds an EIP-712 digest, recovers the signatory with ecrecover (line 139), requires a non-zero result, a matching nonce and an unexpired signature, then calls _delegate(signatory, delegatee). delegate (lines 112-115) calls _delegate(msg.sender, delegatee) with no signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so its signed delegation fails at line 140 while the direct call stays open. Nothing is held or locked by this path; the token has 365 tokens minted at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: delegateBySig has none (lines 126-144).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the available gas.
- Ruled out: other signed paths: TodayToken's mint is minter-only and its OpenSea proxy approval reads a registry; neither recovers a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
