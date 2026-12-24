---
id: scatterbidrouter-c17ad521-fixed-signer
format: 2
title: Scatter bid router fee splits stop if its authorizer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'With real code at the key, sellers lose sales that name an affiliate or royalty and can''t make it vouch.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc17ad5217dc97c172889f3b27944f0aba163501f'
  name: ScatterBidRouter
  code: verified
  code_url: https://etherscan.io/address/0xc17ad5217dc97c172889f3b27944f0aba163501f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x62c9de2cc5086c6d52954bd16590ad0145443de9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a new router with another fee authorizer before moving the current authorizer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc17ad5217dc97c172889f3b27944f0aba163501f'
  file: src/ScatterBidRouter.sol
  line: 192
  has: if (ECDSA.recover(digest, signature) != FEE_AUTHORIZER) revert InvalidFeeAuthorization();
  says: the fee authorization must be signed by FEE_AUTHORIZER with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0xc17ad5217dc97c172889f3b27944f0aba163501f'
  file: src/ScatterBidRouter.sol
  line: 63
  has: address public immutable FEE_AUTHORIZER;
  says: the authorizer is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xc17ad5217dc97c172889f3b27944f0aba163501f'
  file: src/ScatterBidRouter.sol
  line: 115
  has: FEE_AUTHORIZER = feeAuthorizer;
  says: the authorizer is set once at deployment
  for:
  - action
  - justification
- id: skip
  source: '0xc17ad5217dc97c172889f3b27944f0aba163501f'
  file: src/ScatterBidRouter.sol
  line: 182
  has: if (signature.length != 0) revert InvalidFeeAuthorization();
  says: a sale with no affiliate and no royalty recipient takes no signature
  for:
  - what
- id: fa
  call: '0xc17ad5217dc97c172889f3b27944f0aba163501f'
  fn: FEE_AUTHORIZER()(address)
  is: '0x1f285dD528cf4cDE3081C6d48D9df7A4F8FA9383'
  says: the authorizer at the block
  for:
  - notes
- id: facode
  code: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  is: empty
  says: the authorizer has no code at the block
  for:
  - notes
- id: paused
  call: '0xc17ad5217dc97c172889f3b27944f0aba163501f'
  fn: paused()(bool)
  is: 'false'
  says: the router is not paused
  for:
  - notes
- id: who-sends
  source: '0xc17ad5217dc97c172889f3b27944f0aba163501f'
  file: 'src/ScatterBidRouter.sol'
  line: 189
  has: 'abi.encode(FEE_AUTHORIZATION_TYPEHASH, msg.sender, affiliate, royaltyRecipient, ordersHash, deadline)'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-c17ad521, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Scatter bid router (verified): sales that pay an affiliate or royalty need a signature from a
    fee authorizer fixed at deployment (0x1f285dd5, plain) with no setter; sales paying neither need none. Re-rated
    from MEDIUM to INFORMATIONAL PQ-17; not paused, holds 0 ETH. The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA.recover must equal immutable FEE_AUTHORIZER (ScatterBidRouter.sol:192, 63, 115); no setter or ERC-1271 path; authorizer has no code, router not paused"
  claims: "bae26509214f89c8ad44ea7bf0fb4d32b650bfbb4240f1dde15e57c8b95d4e00"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sellers need the key's signature and lose sales that name an affiliate or royalty; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "e18af0bf6a7f764fb872c152e7d85e2df16518f31f08e2ac39e583fb07b7af09"
related: []
---

## What happens

This router sells NFTs into OpenSea bids. A sale that pays an affiliate or a royalty recipient needs a fee authorization signed by one address fixed at deployment. If that account takes real code, those sales fail; sales with neither recipient need no signature. Sellers can't make the key vouch.

## Evidence

- [_validateFeeAuthorization](https://etherscan.io/address/0xc17ad5217dc97c172889f3b27944f0aba163501f#code) requires the recovered address to equal the immutable FEE_AUTHORIZER.

## Reviewer notes

### Mechanism

sellIntoOpenSeaBid and sellIntoOpenSeaBids (whenNotPaused) call _validateFeeAuthorization. With no affiliate and no royalty recipient it returns without a signature (line 182). Otherwise it builds an EIP-712 digest and requires ECDSA.recover(digest, signature) == FEE_AUTHORIZER (line 192). FEE_AUTHORIZER is immutable, set in the constructor (line 115); no setter exists. At the block it is 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383, an account with no code, and the router is not paused. Under the amended EIP-8151 only the key's own code could vouch for its signature. Sellers lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the comparison at line 192 is ECDSA only.
- Ruled out: a setter for the authorizer: it is immutable (line 63); the owner can only pause, unpause and rescue tokens.
- Ruled out: a fixed gas: OpenZeppelin ECDSA.recover uses the ecrecover builtin with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
