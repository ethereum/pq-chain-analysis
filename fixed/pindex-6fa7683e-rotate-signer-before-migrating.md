---
id: pindex-6fa7683e-rotate-signer-before-migrating
format: 2
title: PIndex withdrawal signer must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: No authorizer is set now; a future one stops counting if its account takes real code, until the owner
  replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6fa7683ef658c6d1cfadad127670afb734e2d274'
  name: PIndex
  code: verified
  code_url: https://etherscan.io/address/0x6fa7683ef658c6d1cfadad127670afb734e2d274#code
  copies: 2
  family: 028914412e26974e684234c97bfee176
  upgradeable: 'no'
  admin: '0xe71e46a8dd85bb3818fbbdaf8179da50a12d7166'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the authorizer with setAuthorizer before its account takes real code; set one before using this
  contract.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6fa7683ef658c6d1cfadad127670afb734e2d274'
  file: contracts/PIndex.sol
  line: 255
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x6fa7683ef658c6d1cfadad127670afb734e2d274'
  file: contracts/PIndex.sol
  line: 256
  has: recoveredAddress != address(0) && recoveredAddress == signer
  says: the recovered address must be nonzero and equal the signer passed in
  for:
  - evidence-1
  - what
- id: withdraw-uses
  source: '0x6fa7683ef658c6d1cfadad127670afb734e2d274'
  file: contracts/PIndex.sol
  line: 200
  has: permit(asset, authorizer, to, amount, deadline, salt, v, r, s)
  says: withdraw passes the stored authorizer as the signer
  for:
  - evidence-1
  - what
- id: setter
  source: '0x6fa7683ef658c6d1cfadad127670afb734e2d274'
  file: contracts/PIndex.sol
  lines:
  - 71
  - 75
  has: function setAuthorizer(address _authorizer) public onlyOwner
  says: the owner replaces the authorizer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: authorizer-unset
  call: '0x6fa7683ef658c6d1cfadad127670afb734e2d274'
  fn: authorizer()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: the authorizer is zero at the block
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x6fa7683ef658c6d1cfadad127670afb734e2d274'
  fn: owner()(address)
  args: []
  is: '0xe71e46A8dd85BB3818fbBDaF8179da50A12D7166'
  says: the owner is this account
  for:
  - action
  - justification
- id: owner-live
  nonce: '0xe71e46a8dd85bb3818fbbdaf8179da50a12d7166'
  min: 4933
  says: the owner account has sent 4,933 transactions
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6fa7683ef658c6d1cfadad127670afb734e2d274'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-6fa7683e, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PIndex withdrawal signer must rotate before its account takes real code. Withdrawals need an ECDSA
    signature from the authorizer address the owner stores. No authorizer is set and the contract holds no ETH,
    so no withdrawal can pass. Once one is set, it stops counting if its account takes real code; an EIP-7702 delegation
    keeps working. Replace the authorizer with setAuthorizer before its account takes real code; set one before
    using this INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Withdrawals need an ECDSA signature from the authorizer address the owner stores. No authorizer is set and the contract holds no ETH, so no withdrawal can pass. Once one is set, it stops counting if its account takes real code; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x6fa7683ef658c6d1cfadad127670afb734e2d274#code) recovers the signer with ecrecover and requires it to equal the stored authorizer.
- [setAuthorizer](https://etherscan.io/address/0x6fa7683ef658c6d1cfadad127670afb734e2d274#code) lets the owner replace the authorizer; it reads zero now.

## Reviewer notes

### Mechanism

withdraw (PIndex.sol, lines 182-228) calls permit with the stored authorizer as signer (line 200). permit (lines 230-257) rebuilds the EIP-712 digest, recovers the signer with ecrecover (line 255) and accepts only a nonzero result equal to that signer (line 256). There is no ERC-1271 branch. setAuthorizer (lines 71-75) is onlyOwner and replaces the stored key. At block 26,438,999 the authorizer is zero, so no signature can match; the owner is an account that keeps sending transactions. This address was initialized (owner and domain separator are set) and holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with real code: permit has none (lines 230-257).
- Ruled out: a withdrawal without a signature, or an owner function that moves funds: none in PIndex.sol (lines 70-97, 182-228).
- Ruled out: the key is unset now, but the live owner can set one with setAuthorizer, so the path is not closed for good.
- Ruled out: the proxy 0xf5904a28527fa82523374cdecd6882a8c44a0808 runs this code with its own state (own authorizer and pools); it is not this card.
- Ruled out: a gas or replay failure under EIP-8151: the dossier lists no replay and no recovery for this address; its two calls in 90 days are ownership transfers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
