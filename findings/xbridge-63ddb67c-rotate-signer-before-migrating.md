---
id: xbridge-63ddb67c-rotate-signer-before-migrating
format: 2
title: XBridge refuses claims an oracle key signs once its account has real code
status: confirmed
severity: INFORMATIONAL
justification: Two oracle keys are listed and either one suffices; the admin can replace a key with setProxies before
  it migrates.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x63ddb67c2c52ab3dea62fd938dc6cd57151ac4c6'
  name: XBridge
  code: verified
  code_url: https://etherscan.io/address/0xfb7b63ee06cb56af6a6c10287d85a41d85b0ecbd#code
  proxy_of: '0xfb7b63ee06cb56af6a6c10287d85a41d85b0ecbd'
  copies: 5
  family: ec53db3bef55c2f319d9ed6dc0927122
  upgradeable: 'yes'
  admin: '0x5965851f21dae82ea7c62f87fb7c57172e9f2add'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a replacement oracle key with setProxies before any oracle key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xfb7b63ee06cb56af6a6c10287d85a41d85b0ecbd'
  file: contracts/XBridge.sol
  line: 637
  has: source = ecrecover(hash, v, r, s);
  says: the oracle message's signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: oracle
  source: '0xfb7b63ee06cb56af6a6c10287d85a41d85b0ecbd'
  file: contracts/XBridge.sol
  line: 675
  has: require(proxies[source], XBridgeErrors.NOT_ORACLE_PROXY);
  says: the recovered signer must be on the stored oracle list
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0xfb7b63ee06cb56af6a6c10287d85a41d85b0ecbd'
  file: contracts/XBridge.sol
  line: 702
  has: _verifyOracle(_request, fromTokenNeed);
  says: every claim verifies the oracle signature before paying
  for:
  - what
- id: pay
  source: '0xfb7b63ee06cb56af6a6c10287d85a41d85b0ecbd'
  file: contracts/XBridge.sol
  line: 765
  has: _transferToken(_request.to, _request.fromToken, _request.amount);
  says: a claim pays the recipient from the bridge's balance
  for:
  - what
- id: setproxies
  source: '0xfb7b63ee06cb56af6a6c10287d85a41d85b0ecbd'
  file: contracts/XBridge.sol
  lines:
  - 907
  - 916
  has: proxies[proxiesList[i]] = values[i];
  says: setProxies, callable by the admin, adds or removes oracle keys
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0x63ddb67c2c52ab3dea62fd938dc6cd57151ac4c6'
  fn: admin()(address)
  is: '0x8B3997e0a91DDF63585aBbC032C406F47ad45633'
  says: the admin that can call setProxies
  for:
  - action
  - evidence-2
  - justification
- id: admincode
  code: '0x8b3997e0a91ddf63585abbc032c406f47ad45633'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-2
- id: paused
  call: '0x63ddb67c2c52ab3dea62fd938dc6cd57151ac4c6'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused
  for:
  - evidence-2
- id: key-a
  call: '0x63ddb67c2c52ab3dea62fd938dc6cd57151ac4c6'
  fn: proxies(address)(bool)
  args:
  - '0x8b83d77c1584e9e1d81d3172608c045e6e5876e5'
  is: true
  says: the first oracle key is on the list
  for:
  - justification
  - what
- id: key-b
  call: '0x63ddb67c2c52ab3dea62fd938dc6cd57151ac4c6'
  fn: proxies(address)(bool)
  args:
  - '0x8c22c43de39e2a33be35c5fe38d0b17b27a4dbc3'
  is: true
  says: a second oracle key is on the list
  for:
  - justification
  - what
- id: keys-set
  logs: '0x63ddb67c2c52ab3dea62fd938dc6cd57151ac4c6'
  topic: '0x4519d4931af171182c3df6a6b61730c684f07903a4bd23a3edbff97685da4374'
  from: 22070941
  to: 22072941
  count: 2
  says: two ProxiesChanged events after deployment set the two oracle keys
  for:
  - notes
- id: code-a
  code: '0x8b83d77c1584e9e1d81d3172608c045e6e5876e5'
  is: empty
  says: the first oracle key has no code
  for:
  - what
- id: code-b
  code: '0x8c22c43de39e2a33be35c5fe38d0b17b27a4dbc3'
  is: empty
  says: the second oracle key has no code
  for:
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
- who: r-63ddb67c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2, title, justification: two oracle keys are listed and any one signature suffices, so one
    key moving to code stops only the claims it signs; all claims stop only when every listed key''s account has
    code; evidence-1: the link is the proxy''s source (TransparentUpgradeableProxy, no ecrecover); it should link
    the implementation 0xfb7b63ee06cb56af6a6c10287d85a41d85b0ecbd#code (the card was edited after this answer)'
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: XBridge: a claim needs one ECDSA signature from a key on the stored oracle list (two keys at
    the block); if a key''s account moves to real code only the claims it signs fail, and the admin can add keys
    with setProxies. INFORMATIONAL PQ-17 notice, not LOW. Refuter objected that the card said one key stopped all
    claims and linked the proxy source: reader had both corrected.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: XBridge.sol:637 and 675 recover with ecrecover and require proxies[source]; both listed keys have no code; the admin (no code) can call setProxies; not paused"
  claims: "3ec47f13f8287221eb199200790316c39eeb7ce2ee9dcf48127b5ef65349620e"
related: []
---

## What happens

Claims paid out by this bridge need a message signed by a key on its stored oracle list, checked with ECDSA. Two keys are listed. Claims signed by a key whose account moves to real code fail; all stop only if both do. An EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xfb7b63ee06cb56af6a6c10287d85a41d85b0ecbd#code) recovers the oracle signature with ecrecover and requires the signer to be on the oracle list.
- The [admin](https://etherscan.io/address/0x8b3997e0a91ddf63585abbc032c406f47ad45633), an account without code, can change the oracle list with setProxies; the bridge is not paused.

## Reviewer notes

### Mechanism

claim and doBatch (onlyMPC, whenNotPaused) call _claimInternal, which calls _verifyOracle before paying the recipient. _verifyOracle decodes (message, signature) from extData; _decode recovers the signer with ecrecover over the eth_sign hash of the message (line 637); the signer must be non-zero and proxies[source] true (lines 674-675), and the message must name this chain id (sysRatio[3] = 1), this address, the source tx hash, recipient and token. setProxies (lines 907-916, onlyAdmin) sets or clears oracle keys; admin is set by setAdmin (onlyOwner). At the block owner and admin are both 0x8b39...5633, an account without code. Two oracle keys are listed at the block, 0x8b83d77c1584e9e1d81d3172608c045e6e5876e5 and 0x8c22c43de39e2a33be35c5fe38d0b17b27a4dbc3, both without code; one signature from either key passes line 675.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for an oracle with code: _decode and _verifyOracle have none (lines 624-688).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the gas available, so nothing breaks with nobody migrating.
- Ruled out: a signature another party holds and acted on: the oracle attests the source-chain transfer for the operator's MPC caller, and the admin can switch oracle keys, so a migrating oracle voids nothing that cannot be re-signed by a new key.
- Ruled out: swapBridgeToWithPermit: the permit signature is checked by the token, not by this contract.
- Ruled out: other oracle keys: two ProxiesChanged events in blocks 22,070,941 to 22,072,941 set the two keys; events outside that window were not read, so another listed key cannot be excluded, which only adds a working signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
