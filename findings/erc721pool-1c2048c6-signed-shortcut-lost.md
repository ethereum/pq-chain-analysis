---
id: erc721pool-1c2048c6-signed-shortcut-lost
format: 2
title: Pool token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost; the holder keeps approve, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c2048c69bc2b3b631e4c9d14351459490650f29'
  name: ERC721Pool
  code: verified
  code_url: https://etherscan.io/address/0x1c2048c69bc2b3b631e4c9d14351459490650f29#code
  copies: 20
  family: 59ae1bcbad5a95164d1642ef5200ed59
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with approve, not permit, before moving the account to real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: permit
  source: '0x1c2048c69bc2b3b631e4c9d14351459490650f29'
  file: contracts/ERC-721/ERC20Wnft.sol
  line: 131
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  source: '0x1c2048c69bc2b3b631e4c9d14351459490650f29'
  file: contracts/ERC-721/ERC20Wnft.sol
  line: 132
  has: recoveredAddress != owner
  says: the recovered address must equal the named owner
  for:
  - notes
- id: approve
  source: '0x1c2048c69bc2b3b631e4c9d14351459490650f29'
  file: contracts/ERC-721/ERC20Wnft.sol
  line: 88
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x1c2048c69bc2b3b631e4c9d14351459490650f29'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: the pool token has no supply
  for:
  - what
- id: holdings
  call: '0x1c2048c69bc2b3b631e4c9d14351459490650f29'
  fn: holdingsLength()(uint256)
  args: []
  is: '0'
  says: the pool holds no NFTs
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1c2048c6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pool token permit stops for holders whose accounts take real code. A signed shortcut (permit
    or signed relay) that recovers the holder with ECDSA only, with a direct call beside it: PQ-19 INFORMATIONAL
    (a migration notice), was LOW. Filed as confirmed. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires owner (ERC20Wnft.sol:131-132), no ERC-1271 branch; approve (line 88) stays; supply and holdings read 0."
  claims: "d11c686e029a2b66828239989fd26502555b77aaaed93cf34e7d9135ea6c49ba"
related: []
---

## What happens

This NFT pool token lets a holder approve a spender with an ECDSA permit signature, or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. At the block the pool has no supply and holds no NFTs.

## Evidence

- [permit](https://etherscan.io/address/0x1c2048c69bc2b3b631e4c9d14351459490650f29#code) recovers the signer with ecrecover and requires it to equal the named owner.

## Reviewer notes

### Mechanism

ERC20Wnft.permit (lines 112-135) builds the EIP-712 digest, recovers with ecrecover and reverts unless the result is the owner argument, then calls _approve. approve (line 87) sets the same allowance for msg.sender with no signature. ERC721Pool inherits both; permit has no ERC-1271 branch. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for that owner and approve stays open.

### Checks

- Header facts: this address alone, at block 26,438,999; 20 addresses run this code.
- Ruled out: ERC-1271: permit has no code-size branch or second path (lines 112-135).
- Ruled out: direct path: approve exists at line 87.
- Ruled out: no fixed gas: the recovery is a plain ecrecover, not a call with a set gas amount (scanner finds no constant).
- Ruled out: pool state: not frozen, zero supply, zero holdings and zero ETH at the block, so nothing at stake today; deposit is open (poolFrozen false) so it can fill.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
