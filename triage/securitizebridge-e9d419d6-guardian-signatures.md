---
id: securitizebridge-e9d419d6-guardian-signatures
format: 2
title: Securitize's Wormhole bridge mints BUIDL on forgeable guardian signatures
status: candidate
severity: MEDIUM
justification: Forged guardian signatures mint BUIDL to a wallet the bridge registers; the fix needs the guardians and Securitize.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xe9d419d61935bb511dd6b59c495ca16d5e084e76"
  name: "SecuritizeBridge"
  project: securitize
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe9d419d61935bb511dd6b59c495ca16d5e084e76#code
  proxy_of: "0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xe01605f6b6dc593b7d2917f4a0940db2a625b09e"
value:
  usd: 166709035
  whose: users
  basis: market-cap
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move Wormhole's guardians to post-quantum signatures and upgrade the core bridge and this bridge to check them.
evidence_level: source
checks:
- id: verify
  source: '0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e'
  file: contracts/bridge/SecuritizeBridge.sol
  line: 330
  has: (IWormhole.VM memory vm, bool valid, ) = _wormholeCore.parseAndVerifyVM(_encodedVM);
  says: the bridge has Wormhole's core bridge verify the VAA's guardian signatures
  for:
  - what
  - evidence-1
  - justification
- id: register
  source: '0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e'
  file: contracts/bridge/SecuritizeBridge.sol
  line: 378
  has: registryService.updateInvestor(investorId, investorId, country, investorWallets, attributeIds, attributeValues, attributeExpirations);
  says: a same-wallet message registers the destination wallet before minting
  for:
  - what
  - evidence-2
- id: mint
  source: '0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e'
  file: contracts/bridge/SecuritizeBridge.sol
  line: 397
  has: _dsToken.issueTokens(destinationWallet, value);
  says: the bridge then mints the DS token to the destination wallet
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: token
  call: '0xe9d419d61935bb511dd6b59c495ca16d5e084e76'
  fn: dsToken()(address)
  is: '0x7712c34205737192402172409a8f7ccef8aa2aec'
  says: the bridge mints BUIDL, BlackRock's money-market token
  for:
  - what
  - evidence-2
- id: supply
  call: '0x7712c34205737192402172409a8f7ccef8aa2aec'
  fn: totalSupply()(uint256)
  is: '166709034737549'
  says: BUIDL's supply is 166,709,034.74 tokens at the block
  for:
  - whose
  - notes
- id: trust
  call: '0x7712c34205737192402172409a8f7ccef8aa2aec'
  fn: issueTokens(address,uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0xe9d419d61935bb511dd6b59c495ca16d5e084e76'
  reverts_with: Wallet not in registry service
  says: the bridge passes BUIDL's trust check; the only remaining gate is the registry the bridge itself updates
  for:
  - what
  - evidence-2
  - notes
- id: core
  call: '0xe9d419d61935bb511dd6b59c495ca16d5e084e76'
  fn: wormholeCore()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the bridge verifies with Wormhole's core bridge
  for:
  - what
  - evidence-1
- id: paused
  call: '0xe9d419d61935bb511dd6b59c495ca16d5e084e76'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused; the owner can pause and unpause it
  for:
  - what
  - notes
- id: upgrade
  source: '0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e'
  file: contracts/utils/BaseContract.sol
  line: 38
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can upgrade the bridge
  for:
  - upgradeable
  - admin
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the core bridge recovers each guardian signature with ECDSA
  for:
  - what
  - evidence-3
  - justification
- id: quorum
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Messages.sol
  lines:
  - 54
  - 56
  has: if (vm.signatures.length < quorum(guardianSet.keys.length)){ return (false, "no quorum");
  says: a message needs a quorum of guardian signatures
  for:
  - what
  - evidence-3
  - justification
- id: project
  source: '0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e'
  file: contracts/bridge/SecuritizeBridge.sol
  line: 2
  has: Copyright 2026 Securitize Inc. All rights reserved.
  says: the verified source names Securitize as the author
  for:
  - project
sources:
- who: "skylenet:T-01a26b1f-e691-7094-b843-f2f6cc3060ec (DeepSeek)"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Securitize's Wormhole bridge accepts a transfer when Wormhole's guardians sign it with ECDSA, then registers the destination wallet and mints BUIDL to it. A quantum attacker who recovers 13 of the 19 guardian keys can mint BUIDL to a wallet it registers.

## Evidence

- [executeVAAv1](https://etherscan.io/address/0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e#code) has the [core bridge](https://etherscan.io/address/0x98f3c9e6e3face36baad05fe09d375ef1464288b) verify the message before the bridge acts.
- The same function [registers the wallet and calls issueTokens](https://etherscan.io/address/0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e#code); BUIDL's supply is 166,709,034.74 tokens, about $167M at its $1 NAV.
- The core bridge [recovers each guardian signature](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) with ECDSA and needs 13 of the 19 current guardians.

## Reviewer notes

### Mechanism

executeVAAv1 (SecuritizeBridge.sol 328-400) calls wormholeCore.parseAndVerifyVM (330), checks the VAA's emitter against the configured bridge peer, decodes the payload (target chain, investor id, value, source wallet, destination wallet, country, attributes), checks the target chain is this chain, and records the VAA hash. For a same-wallet message (sourceWallet == destinationAddress) it calls registryService.updateInvestor (378) to register the destination wallet, then _dsToken.issueTokens(destinationWallet, value) (397) mints BUIDL. For a different wallet it requires the wallet to be registered for the same investor. The bridge is a trusted issuer: a call from the bridge to BUIDL's issueTokens passes the token's trust check and reverts only with "Wallet not in registry service"; a random caller reverts "Insufficient trust level" (not cited as a check). The token's registry gate is the only remaining check, and the same function updates the registry. The core bridge accepts a message when 13 of the 19 current guardian keys sign it with ecrecover (Messages.sol 54-56, 93). The bridge is upgradeable by its owner (BaseContract._authorizeUpgrade, onlyOwner); the guardian verification is in the core bridge, so the guardians must move to post-quantum keys and the core must be upgraded.

### Checks

- eth_getCode at block 26,600,000: 170 bytes; EIP-1967 implementation 0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e; admin slot empty; owner() 0xe01605f6b6dc593b7d2917f4a0940db2a625b09e; upgradeable yes by BaseContract._authorizeUpgrade (line 38, onlyOwner).
- Sourcify: the proxy is ERC1967Proxy; the implementation is SecuritizeBridge.
- BUIDL is 0x7712c34205737192402172409a8f7ccef8aa2aec; name() "BlackRock USD Institutional Digital Liquidity Fund", symbol() "BUIDL", decimals() 6, totalSupply() 166,709,034,737,549. The value is its supply at the $1 NAV, not a balance held by the bridge.
- The issueTokens call from the bridge reverts "Wallet not in registry service", not "Insufficient trust level": the bridge is authorized to issue, and the registry is the only gate.
- The bridge is not paused; the owner can pause and unpause it, so the path is live today.
- Ruled out: another verifier. wormholeCore is a settable address (onlyOwner), but the code path uses it for every VAA; the core's guardian check is the only signature verification on the path.

### Questions

- Does the registry service accept the bridge's updateInvestor for a new wallet in the same call? The code path is written for it, but no real VAA was executed here; the registry's own permissions were not read.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26600000.
