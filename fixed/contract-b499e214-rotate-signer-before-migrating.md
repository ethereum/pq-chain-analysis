---
id: contract-b499e214-rotate-signer-before-migrating
format: 2
title: Two-of-three vote signers must rotate before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signer moves to real code; the governor can then replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb499e214ed27c735fe2f59b7f9f63d0106f2fed1'
  code: bytecode
  code_url: https://etherscan.io/address/0xb499e214ed27c735fe2f59b7f9f63d0106f2fed1#code
  proxy_of: '0xc0c9752dc025b4006706e40f150c20567f4724e5'
  copies: 1
  upgradeable: 'yes'
  admin: '0x845c52bb0ef5348310af32ccb1b32e20f9082b43'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a whitelisted key with setWhitelist from the governor account before that signer's account moves
  to real code.
evidence_level: bytecode
checks:
- id: wl
  call: '0xb499e214ed27c735fe2f59b7f9f63d0106f2fed1'
  fn: getWhitelist()(address[])
  args: []
  is:
  - '0x84E94F8032b3F9fEc34EE05F192Ad57003337988'
  - '0x4f721D4DBce6ab15Ab54b61A4A904B77b1d40D8F'
  - '0x66B49878FdDbC94883089cA486a94c4A7D87162a'
  says: the whitelist holds three keys at the block
  for:
  - evidence-2
  - what
- id: req
  call: '0xb499e214ed27c735fe2f59b7f9f63d0106f2fed1'
  fn: requiredCount()(uint256)
  args: []
  is: '2'
  says: two votes are required
  for:
  - evidence-2
  - what
- id: gov
  call: '0xb499e214ed27c735fe2f59b7f9f63d0106f2fed1'
  fn: governor()(address)
  args: []
  is: '0x5EBdA6ff471a9d523c1f6d7520179dDeD99753e1'
  says: the governor account at the block
  for:
  - action
  - justification
- id: gov-code
  code: '0x5ebda6ff471a9d523c1f6d7520179dded99753e1'
  is: empty
  says: the governor is a live account without code
  for:
  - action
- id: set-ok
  call: '0xb499e214ed27c735fe2f59b7f9f63d0106f2fed1'
  data: '0xf4217648000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x5EBdA6ff471a9d523c1f6d7520179dDeD99753e1'
  is: 0x
  says: setWhitelist from the governor is accepted
  for:
  - action
  - evidence-2
  - justification
- id: set-no
  call: '0xb499e214ed27c735fe2f59b7f9f63d0106f2fed1'
  data: '0xf4217648000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x84E94F8032b3F9fEc34EE05F192Ad57003337988'
  reverts_with: Only governor allowed
  says: setWhitelist from any other account reverts
  for:
  - action
  - evidence-2
  - justification
- id: recover
  bytecode: '0xc0c9752dc025b4006706e40f150c20567f4724e5'
  has: 60018682858560405160008152602001604052604051610d4c94939291906119b5565b6020604051602081039080840390855afa
  says: the vote is recovered by a STATICCALL to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: member
  bytecode: '0xc0c9752dc025b4006706e40f150c20567f4724e5'
  has: '60358281548110'
  says: the recovered address is compared with each entry of the whitelist array at slot 0x35
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  bytecode: '0xc0c9752dc025b4006706e40f150c20567f4724e5'
  has: '60345460366000868152602001908152602001600020600081546001019190508190551415'
  says: the vote count for the digest is incremented and compared with requiredCount
  for:
  - what
- id: target-call
  bytecode: '0xc0c9752dc025b4006706e40f150c20567f4724e5'
  has: 63b09eb8b6
  says: on reaching the count the contract calls the target with selector 0xb09eb8b6
  for:
  - what
- id: no-1271
  bytecode: '0xc0c9752dc025b4006706e40f150c20567f4724e5'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the implementation
  for:
  - what
- id: s1
  code: '0x84e94f8032b3f9fec34ee05f192ad57003337988'
  is: empty
  says: the first whitelisted key has no code today
  for:
  - notes
- id: s2
  code: '0x4f721d4dbce6ab15ab54b61a4a904b77b1d40d8f'
  is: empty
  says: the second whitelisted key has no code today
  for:
  - notes
- id: s3
  code: '0x66b49878fddbc94883089ca486a94c4a7d87162a'
  is: empty
  says: the third whitelisted key has no code today
  for:
  - notes
- id: admin-owner
  call: '0x845c52bb0ef5348310af32ccb1b32e20f9082b43'
  fn: owner()(address)
  is: '0x5ebda6ff471a9d523c1f6d7520179dded99753e1'
  says: the proxy admin's owner is the governor
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b499e214, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-10, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: The proxy that runs the Opium oracle aggregator 0xc0c9752d (whose own row was removed as an uninitialized
    implementation; this proxy''s EIP-1967 slot names it): it counts ECDSA votes from a stored whitelist of three
    keys, two of three call the target, no ERC-1271 path. The governor can replace the keys with setWhitelist, so
    not upgrade-only: moved from signer-upgrade-only (LOW) to rotate-signer-before-migrating, INFORMATIONAL, PQ-17.
    A candidate on bytecode; the author''s question on who holds the keys stays. The refuter agreed with every part.'
- who: "reader-10"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks at the block confirm ecrecover vs the stored 3-key whitelist, 2 required, no 1271, and governor-only setWhitelist from a live codeless account."
  claims: "b5d69b19c497dc494d45afad6738a26fc5b64adcb4499959d3873b8f30d37f3a"
- who: "skylenet:T-01a25ad7-9948-701d-aed5-6bc66b39c13b, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned reads and runtime control flow establish two-of-three ecrecover voting, no unsigned vote path, and governor-only whitelist replacement before signer migration."
  claims: "5c575d04599afae50ad71b9fb076a701b459695deec8411c20b750a959e3d739"
related: []
---

## What happens

This contract counts ECDSA votes from a stored whitelist of three keys; once two keys sign the same target and two numbers, it calls the target with them. A whitelisted key whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0xc0c9752dc025b4006706e40f150c20567f4724e5#code) recovers each vote with ecrecover and requires the signer to be on the stored whitelist.
- At the block, [getWhitelist](https://etherscan.io/address/0xb499e214ed27c735fe2f59b7f9f63d0106f2fed1#readProxyContract) holds three keys, two are required, and only the governor account can replace the list.

## Reviewer notes

### Mechanism

The proxy runs unverified code at 0xc0c9752d. Function 0x2d2f09c9 takes (target, a, b, signature): it builds an EIP-712 digest of (target, a, b) with the domain separator in slot 0, requires a 65-byte signature and recovers it through the ecrecover precompile with all remaining gas (pc 3370-3421). The recovered address must be in the whitelist array at slot 0x35 (loop at pc 2847-2990), else it reverts. A per-signer flag (slot 0x37) stops a double vote; the vote count for the digest (slot 0x36) is incremented, and when it equals requiredCount (slot 0x34, now 2) the contract calls target.0xb09eb8b6(a, b) (pc 3054-3160). setWhitelist (pc 2485-2723) requires msg.sender to equal the governor in slot 0x38 and a non-empty list, then rewrites slot 0x35. At the block the governor is an account with no code, which a simulated setWhitelist from it accepts, and the proxy admin's owner is the same account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the implementation's bytecode holds neither 0x1626ba7e nor 0x20c13b0b, and its only external call besides the precompile is the call to the target.
- Ruled out: a vote by direct call without a signature: the implementation's selectors are requiredCount, governor, votes, setRequiredCount, setGovernor, initialize, getWhitelist, setWhitelist, 0x2d2f09c9 (the signed vote), two pure helpers and one view; none records a vote from msg.sender.
- Ruled out: signer-upgrade-only (the row's claim): setWhitelist replaces the keys without an upgrade, so this is a key the governor can rotate.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL).

### Questions

- Has this proxy ever executed a vote (logs of topic 0xc2a08fb93e3dfb3aadf3dcc04a770467c460b59c5fb923e7b2315d86c5977c44 from the proxy), and what is the target that answers 0xb09eb8b6? The card does not say whether it is in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
