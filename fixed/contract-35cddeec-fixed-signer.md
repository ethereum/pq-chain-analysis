---
id: contract-35cddeec-fixed-signer
format: 2
title: NFT whitelist and private mints stop once their fixed signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its own account to real code; the signer is fixed in the code with
  no setter.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35cddeec0410c17bcbdb89e47efc94d862a1fe6e'
  code: decompiled
  code_url: code/0xba8a5f9ca233436add16d2a80c78bf11d8da209cd513ef634586466cd6242633.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xc3d672b09c79cec504565e8b1d29c01dd5592e3c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Keep signer 0x5104b2a2 a plain account or an EIP-7702 delegation while these sales may reopen; the code
  cannot replace it.
evidence_level: bytecode
checks:
- id: rec-a
  bytecode: '0x35cddeec0410c17bcbdb89e47efc94d862a1fe6e'
  has: 602060405103519050735104b2a2ade2e3b8ba26c410f9bf0588398f2fd7
  says: the first recovery result is compared with the constant signer 0x5104b2a2
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec-b
  bytecode: '0x35cddeec0410c17bcbdb89e47efc94d862a1fe6e'
  has: 3d6000fd5b505050602060405103519050735104b2a2ade2e3b8ba26c410f9bf0588398f2fd773
  says: both recovery results are compared with the same constant signer
  for:
  - evidence-1
  - justification
  - what
- id: msg-sig
  bytecode: '0x35cddeec0410c17bcbdb89e47efc94d862a1fe6e'
  has: 4e6f74207369676e6564206279207369676e6572
  says: a mismatch reverts with 'Not signed by signer'
  for:
  - what
- id: msg-wl
  bytecode: '0x35cddeec0410c17bcbdb89e47efc94d862a1fe6e'
  has: 57686974656c6973742073616c6520686173206e6f74206265656e2073746172
  says: the code carries the whitelist sale's revert text
  for:
  - what
- id: msg-priv
  bytecode: '0x35cddeec0410c17bcbdb89e47efc94d862a1fe6e'
  has: '72207468652070726976617465207265736572766529'
  says: the code carries the private reserve's revert text
  for:
  - what
- id: no1271
  bytecode: '0x35cddeec0410c17bcbdb89e47efc94d862a1fe6e'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - evidence-1
  - justification
- id: signer-eoa
  code: '0x5104b2a2ade2e3b8ba26c410f9bf0588398f2fd7'
  is: empty
  says: the signer account has no code today
  for:
  - action
  - what
- id: wl-off
  call: '0x35cddeec0410c17bcbdb89e47efc94d862a1fe6e'
  fn: whitelistActive()(bool)
  is: 'false'
  says: the whitelist sale is off
  for:
  - what
- id: priv-off
  call: '0x35cddeec0410c17bcbdb89e47efc94d862a1fe6e'
  fn: privateActive()(bool)
  is: 'false'
  says: the private sale is off
  for:
  - what
- id: mint-off
  call: '0x35cddeec0410c17bcbdb89e47efc94d862a1fe6e'
  fn: mintingActive()(bool)
  is: 'false'
  says: the public mint is off
  for:
  - what
- id: supply
  call: '0x35cddeec0410c17bcbdb89e47efc94d862a1fe6e'
  fn: totalSupply()(uint256)
  is: '3594'
  says: 3,594 tokens are minted
  for:
  - what
- id: max
  call: '0x35cddeec0410c17bcbdb89e47efc94d862a1fe6e'
  fn: maxMintingSupply()(uint256)
  is: '6534'
  says: the cap is 6,534
  for:
  - what
- id: owner
  call: '0x35cddeec0410c17bcbdb89e47efc94d862a1fe6e'
  fn: owner()(address)
  is: '0xc3d672b09c79cec504565e8b1d29c01dd5592e3c'
  says: the owner is 0xc3d672b0
  for:
  - what
- id: owner-eoa
  nonce: '0xc3d672b09c79cec504565e8b1d29c01dd5592e3c'
  min: 41
  says: the owner has sent transactions
  for:
  - action
  - what
- id: toggle-owner-only
  call: '0x35cddeec0410c17bcbdb89e47efc94d862a1fe6e'
  data: '0xdfe5dd68'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: togglePrivateSale reverts for an address other than the owner
  for:
  - what
- id: owner-code
  code: '0xc3d672b09c79cec504565e8b1d29c01dd5592e3c'
  is: empty
  says: the owner is a plain account
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-35cddeec, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified NFT: whitelist and private mints compare against a constant signer; sales are off
    but the live owner can reopen them (dormant, not closed); holds 0 ETH. A migration notice. Re-rated MEDIUM to
    INFORMATIONAL, PQ-17. Refuter agreed.'
related: []
---

## What happens

This NFT's whitelist and private-reserve mints need an ECDSA signature from a signer fixed in the code; once it takes real code they revert. All sales are off at the block (3,594 of 6,534 minted); the owner, a live plain account, can turn them back on.

## Evidence

- The [runtime code](https://etherscan.io/address/0x35cddeec0410c17bcbdb89e47efc94d862a1fe6e#code) compares both recoveries with the constant signer and has no ERC-1271 selector.

## Reviewer notes

### Mechanism

Unverified ERC721. Two mint routines hash their data as an eth_sign message, call the ecrecover precompile and compare the result with the PUSH20 constant 0x5104b2a2 (at 0x1491 and 0x1dca); a mismatch reverts 'Not signed by signer'. The routines carry 'Whitelist sale has not been started or is over' and 'Would go over the private reserve'. whitelistActive and privateActive are owner-toggled flags (toggleWhitelistSale, togglePrivateSale); both are false, as is mintingActive. No function writes the signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: 0x1626ba7e is absent; the recovered address is only compared with the constant.
- Ruled out: closed for good: supply is below the cap and the live owner can toggle the sales on.
- Ruled out: funds at stake: the contract holds 0 ETH; its owner withdraw pays out with a 2,300-gas transfer, unrelated to the signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
