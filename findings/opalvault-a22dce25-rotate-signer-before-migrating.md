---
id: opalvault-a22dce25-rotate-signer-before-migrating
format: 2
title: OPNet vault stops releasing tokens if its relays move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if relays move their accounts to real code; the owner can pause and replace their keys
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa22dce25f9caa99e61ca28551f830b6d27fea2f3'
  name: OpalVault
  code: verified
  code_url: https://etherscan.io/address/0xa22dce25f9caa99e61ca28551f830b6d27fea2f3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf4a731ce3fdea8f4be1c31bf2e733fd68cf2d456'
value:
  usd: 13
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Pause the vault and replace a relay's key with setRelaySigner before that relay's account moves to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa22dce25f9caa99e61ca28551f830b6d27fea2f3'
  file: OpalVault.sol
  line: 350
  has: recovered = ecrecover(digest, v, r, s);
  says: each relay signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa22dce25f9caa99e61ca28551f830b6d27fea2f3'
  file: OpalVault.sol
  line: 331
  has: if (recovered == address(0) || recovered != expectedSigner) revert InvalidRelaySignature();
  says: the recovered address must equal the stored relay key, else the release reverts
  for:
  - evidence-1
  - justification
  - what
- id: nsig
  source: '0xa22dce25f9caa99e61ca28551f830b6d27fea2f3'
  file: OpalVault.sol
  line: 287
  has: if (relayIndexesPacked.length != threshold) revert InvalidRelaySignature();
  says: a release carries exactly threshold relay signatures
  for:
  - what
- id: setter
  source: '0xa22dce25f9caa99e61ca28551f830b6d27fea2f3'
  file: OpalVault.sol
  lines:
  - 205
  - 208
  has: function setRelaySigner(uint8 relayIndex, address signer) external onlyOwner whenPaused {
  says: the owner replaces a relay key while the vault is paused
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause
  source: '0xa22dce25f9caa99e61ca28551f830b6d27fea2f3'
  file: OpalVault.sol
  lines:
  - 142
  - 148
  has: function setPaused(bool nextPaused) external {
  says: the owner can pause and unpause the vault
  for:
  - action
  - what
- id: count
  call: '0xa22dce25f9caa99e61ca28551f830b6d27fea2f3'
  fn: relayCount()(uint8)
  is: 3
  says: three relay slots are in use
  for:
  - what
- id: threshold
  call: '0xa22dce25f9caa99e61ca28551f830b6d27fea2f3'
  fn: relayThreshold()(uint8)
  is: 2
  says: two relay signatures are needed
  for:
  - what
- id: paused
  call: '0xa22dce25f9caa99e61ca28551f830b6d27fea2f3'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - what
- id: r0
  call: '0xa22dce25f9caa99e61ca28551f830b6d27fea2f3'
  fn: relaySigners(uint8)(address)
  args:
  - 0
  is: '0xe37728ed0b55a0d315a37dda02aa76bc57c79cc7'
  says: relay 0 is set
  for:
  - what
- id: r1
  call: '0xa22dce25f9caa99e61ca28551f830b6d27fea2f3'
  fn: relaySigners(uint8)(address)
  args:
  - 1
  is: '0x6f8b2016d4c2722123bb76eb993884f0936aae97'
  says: relay 1 is set
  for:
  - what
- id: r2
  call: '0xa22dce25f9caa99e61ca28551f830b6d27fea2f3'
  fn: relaySigners(uint8)(address)
  args:
  - 2
  is: '0x4dd0af83ea6ab151fbbf49ce3a3294ceb7331259'
  says: relay 2 is set
  for:
  - what
- id: r0code
  code: '0xe37728ed0b55a0d315a37dda02aa76bc57c79cc7'
  is: empty
  says: relay 0 has no code
  for:
  - notes
- id: r1code
  code: '0x6f8b2016d4c2722123bb76eb993884f0936aae97'
  is: empty
  says: relay 1 has no code
  for:
  - notes
- id: r2code
  code: '0x4dd0af83ea6ab151fbbf49ce3a3294ceb7331259'
  is: empty
  says: relay 2 has no code
  for:
  - notes
- id: owner
  call: '0xa22dce25f9caa99e61ca28551f830b6d27fea2f3'
  fn: owner()(address)
  is: '0xf4a731ce3fdea8f4be1c31bf2e733fd68cf2d456'
  says: the owner who can pause and set relay keys
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xf4a731ce3fdea8f4be1c31bf2e733fd68cf2d456'
  is: delegation
  says: the owner is an account with an EIP-7702 delegation, which still signs and sends
  for:
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xf4a731ce3fdea8f4be1c31bf2e733fd68cf2d456'
  min: 93
  says: the owner has sent 93 transactions, a live key
  for:
  - evidence-2
  - justification
- id: ver1
  call: '0xa22dce25f9caa99e61ca28551f830b6d27fea2f3'
  fn: isAttestationVersionAccepted(uint8)(bool)
  args:
  - 1
  is: true
  says: attestation version 1 accepted
  for:
  - what
- id: asset1
  call: '0xa22dce25f9caa99e61ca28551f830b6d27fea2f3'
  fn: assets(uint8)(address,bool)
  args:
  - 1
  is:
  - '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  - true
  says: WBTC asset enabled
  for:
  - what
- id: bridge
  call: '0xa22dce25f9caa99e61ca28551f830b6d27fea2f3'
  fn: opnetBridgeHex()(bytes32)
  is: '0xc18c636f81b73680656a4dc150be2e8e1313fdc27d54caeea5f3a593e70be163'
  says: the source bridge is set, so releases do not revert InvalidSourceBridge
  for:
  - what
- id: guards
  source: '0xa22dce25f9caa99e61ca28551f830b6d27fea2f3'
  file: OpalVault.sol
  lines:
  - 278
  - 282
  has: if (opnetBridgeHex == bytes32(0)) revert InvalidSourceBridge();
  says: a release needs the bridge set, an accepted attestation version and an enabled asset
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a22dce25, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OpalVault (verified): a release needs ECDSA signatures from 2 of its 3 stored relay keys; no
    ERC-1271. Releases are open at the block: not paused, source bridge set, attestation version 1 accepted, WBTC
    asset enabled. The owner (an EIP-7702-delegated account, nonce 93, live) can pause the vault and replace relays
    with setRelaySigner. It breaks only if relay holders move their accounts to real code, and a withdrawal is marked
    processed only after its signatures pass, so a replacement key can sign it again: migration notice, LOW to INFORMATIONAL,
    same pattern. Refuter agreed. Reader correction after the pre-filing check: the open-path sentence now also
    rests on the bridge, version and asset guards (OpalVault.sol 278-282). whose left empty: about $13 of round
    test-like deposits of unestablished owner.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each relay signature's ecrecover must equal relaySigners[index] (OpalVault.sol:331,350); owner-only setRelaySigner while paused (205-208); not paused, bridge set, version 1 and asset 1 enabled"
  claims: "51d9dbbfc8c98e5e9f2ec8ba17c86b01e93b1ef27a1034e2fc8891f08066843a"
related: []
---

## What happens

This vault releases tokens when 2 of its 3 relay keys sign with ECDSA; at the block it is not paused and releases are open. If two relays move to real code, releases stop until the owner pauses and replaces their keys; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xa22dce25f9caa99e61ca28551f830b6d27fea2f3#code) recovers each relay signature with ecrecover and requires it to equal the stored relay key.
- Only the [owner](https://etherscan.io/address/0xf4a731ce3fdea8f4be1c31bf2e733fd68cf2d456), an account with an EIP-7702 delegation, can set relay keys, and only while the vault is paused.

## Reviewer notes

### Mechanism

releaseWithRelaySignatures (whenNotPaused) calls _releaseWithRelaySignatures, which requires exactly relayThreshold indexes and signatures (line 287), builds a sha256 attestation hash, and _verifyRelaySignatures checks each signature in ascending relay index: ecrecover (line 350) must return relaySigners[index] (line 331). There is no ERC-1271 branch. relaySigners are set by setRelaySigner (line 205, onlyOwner whenPaused); the owner can pause and unpause with setPaused (lines 142-148). At block 26,438,999: relayCount 3, relayThreshold 2, paused false, relays 0-2 set to three accounts with no code and nonce 0; owner 0xf4a7...d456 holds an EIP-7702 delegation and has nonce 93. One relay migrating leaves two, which still meet the threshold; two migrating stop releases until the owner replaces keys.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for relays with code: _verifyRelaySignatures (lines 313-333) only compares the ecrecover result.
- Ruled out: an owner sweep or rescue: the contract moves tokens out only in releases and fee payments (lines 359-364, 393); this does not affect the notice.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all gas (line 350); no replays are listed for this code.
- Ruled out: relays that already have code: relays 0-2 have no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
