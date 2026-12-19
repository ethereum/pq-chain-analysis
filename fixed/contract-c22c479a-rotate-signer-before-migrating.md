---
id: contract-c22c479a-rotate-signer-before-migrating
format: 2
title: Claim authority key must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop only if the authority key's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc22c479a54925608cc8cd60fbf69510df31aef26'
  code: bytecode
  code_url: https://etherscan.io/address/0xc22c479a54925608cc8cd60fbf69510df31aef26#code
  proxy_of: '0x89b268b9a9d420db3315052a726abc12e2147bc3'
  copies: 4
  family: bc362389e03a5a3e193d4847eb2f9f5c
  upgradeable: 'yes'
  admin: '0x97f4355ffd4f44352d204be672b17df4b53b6aad'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the authority key with setAuthority before moving that key's account to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x89b268b9a9d420db3315052a726abc12e2147bc3'
  has: 60015afa15
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x89b268b9a9d420db3315052a726abc12e2147bc3'
  has: 5b909291926124c2565b6005546001600160a01b03908116911603
  says: after the ECDSA recovery the code compares an address with storage slot 5
  for:
  - evidence-1
  - justification
  - what
- id: claim-text
  bytecode: '0x89b268b9a9d420db3315052a726abc12e2147bc3'
  has: 636c61696d3a2062616420736967
  says: 'the code holds the revert text ''claim: bad sig'''
  for:
  - what
- id: no-1271
  bytecode: '0x89b268b9a9d420db3315052a726abc12e2147bc3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x89b268b9a9d420db3315052a726abc12e2147bc3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: authority
  call: '0xc22c479a54925608cc8cd60fbf69510df31aef26'
  fn: authority()(address)
  is: '0xfb2a714fcf9c6e25c5ea2f1d21edf049f6f2bca9'
  says: the authority at slot 5 is 0xfb2a714f... at the block
  for:
  - evidence-3
  - what
- id: authority-code
  code: '0xfb2a714fcf9c6e25c5ea2f1d21edf049f6f2bca9'
  is: empty
  says: 'the authority''s account has no code: an ECDSA key controls it'
  for:
  - evidence-3
  - what
- id: authority-nonce
  nonce: '0xfb2a714fcf9c6e25c5ea2f1d21edf049f6f2bca9'
  is: 0
  says: the authority account has never sent a transaction
  for:
  - evidence-3
- id: set-selector
  selector: '0x89b268b9a9d420db3315052a726abc12e2147bc3'
  fn: setAuthority(address)
  says: setAuthority(address) is a function of the code
  for:
  - action
  - evidence-2
  - what
- id: set-owner
  call: '0xc22c479a54925608cc8cd60fbf69510df31aef26'
  fn: setAuthority(address)()
  args:
  - '0xfb2a714fcf9c6e25c5ea2f1d21edf049f6f2bca9'
  from: '0x1d75e498fd7602391b568f83c1d7827221e5d04c'
  is: ''
  says: setAuthority does not revert when the owner calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-other
  call: '0xc22c479a54925608cc8cd60fbf69510df31aef26'
  fn: setAuthority(address)()
  args:
  - '0xfb2a714fcf9c6e25c5ea2f1d21edf049f6f2bca9'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: setAuthority reverts for any other caller with the unauthorized-account error
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xc22c479a54925608cc8cd60fbf69510df31aef26'
  fn: owner()(address)
  is: '0x1d75e498fd7602391b568f83c1d7827221e5d04c'
  says: the owner is 0x1d75e498... at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x1d75e498fd7602391b568f83c1d7827221e5d04c'
  min: 291
  says: the owner account has sent at least 291 transactions
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x1d75e498fd7602391b568f83c1d7827221e5d04c'
  is: empty
  says: the owner is an account with no code
  for:
  - evidence-2
- id: paused
  call: '0xc22c479a54925608cc8cd60fbf69510df31aef26'
  data: '0x5c975abb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: paused() answers false
  for:
  - what
- id: idle-7-early
  storage: '0xc22c479a54925608cc8cd60fbf69510df31aef26'
  slot: '0x7'
  at: 25790999
  is: '0x00000000000000000000000000002bbf00000000000000000000000ba43b7400'
  says: use counters about 90 days before the block
  for:
  - what
- id: idle-7-pinned
  storage: '0xc22c479a54925608cc8cd60fbf69510df31aef26'
  slot: '0x7'
  is: '0x00000000000000000000000000002bbf00000000000000000000000ba43b7400'
  says: 'the same use counters at the pinned block: no claim ran in between'
  for:
  - what
- id: idle-8-early
  storage: '0xc22c479a54925608cc8cd60fbf69510df31aef26'
  slot: '0x8'
  at: 25790999
  is: '0x000000006a82d0e3000000006a82d0e300000000000000000000000000002bbf'
  says: window start about 90 days before the block
  for:
  - what
- id: idle-8-pinned
  storage: '0xc22c479a54925608cc8cd60fbf69510df31aef26'
  slot: '0x8'
  is: '0x000000006a82d0e3000000006a82d0e300000000000000000000000000002bbf'
  says: the same window start at the pinned block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c22c479a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: dormancy: the contract is idle (use counters in slots 7 and 8 unchanged over the 90 days to the
    block, 0 calls) but a live owner could restart it; the card must say so in What happens with a re-runnable idle
    check (storage at an earlier block with at); it has no such sentence or check (the card was edited after this
    answer)'
- who: reader-27, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Proxy to unverified code (bytecode and decompile): claim recovers a signature with plain ECDSA and
    compares it with the stored authority key; the owner replaces it with setAuthority; the authority is a no-code
    account that never sent a transaction. The refuter objected that the card did not state the idleness: I added
    a sentence with its four storage checks (use counters unchanged between block 25,790,999 and the block). whose
    unestablished; candidate INFORMATIONAL PQ-17.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all checks ok: claim recovers by precompile and compares to slot-5 authority, no 1271 selector, owner-only setAuthority replaces key"
  claims: "ef530b7e69455c5a71d19c913d3ba6a2a7f2e47c842056fbfcee8ba68a944a31"
related: []
---

## What happens

The claim function recovers an ECDSA signature and compares it with the authority key in storage. If that account takes real code its signatures stop counting; an EIP-7702 delegation keeps working. The owner can replace the key with setAuthority. No claim ran in the 90 days to the block.

## Evidence

- [The claim code](https://etherscan.io/address/0x89b268b9a9d420db3315052a726abc12e2147bc3#code) recovers with ECDSA and compares with the stored authority; neither ERC-1271 selector is in it.
- [setAuthority](https://etherscan.io/address/0x89b268b9a9d420db3315052a726abc12e2147bc3#code) replaces the key; the owner, a live account with no code, can call it, others cannot.
- [The authority](https://etherscan.io/address/0xfb2a714fcf9c6e25c5ea2f1d21edf049f6f2bca9) is an account with no code that has never sent a transaction.

## Reviewer notes

### Mechanism

Unverified code behind an EIP-1967 proxy (impl 0x89b268b9...). Read from bytecode and a decompiler: the claim function (selector 0xc734ea44) ends in OpenZeppelin ECDSA tryRecover (ecrecover precompile at address 1 called with all remaining gas, so no fixed-gas fault), throws on error, then compares the recovered address with storage slot 5 (authority) and reverts 'claim: bad sig' otherwise. Only two STATICCALLs exist in the code: balanceOf and ecrecover, so a signer with code is never asked through ERC-1271. setAuthority(address) (0x7a9e5e4b) is restricted to the owner (slot of OZ Ownable) and rejects zero. The authority is a no-code account with nonce 0, presumed live. Activity was not established: the dossier lists no calls in 90 days for this address while the family trace window lists calls.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for an authority with code: no isValidSignature selector (0x1626ba7e or 0x20c13b0b) is in the code, and the only STATICCALLs are balanceOf and ecrecover.
- Ruled out: a fixed gas amount for the recovery (PQ-14): the ecrecover call is made with GAS (all remaining gas).
- Ruled out: PQ-19: the signing authority (0xfb2a...) and the owner (0x1d75...) are different accounts, so the owner's signature is not what is recovered; no direct-call alternative to a signed claim was found in the code.
- Ruled out: an unused implementation: this is the proxy in use, with its own storage (authority, owner and caps set).
- Ruled out: PQ-15: a claim is signed and redeemed in one call; nothing is checked later on a signature another party already acted on.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
