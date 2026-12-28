---
id: ownedupgradeabilityproxy-c08edf13-rotate-signer-before-migrating
format: 2
title: "Bridge users' tokens stay locked if a peer's account moves to real code"
status: confirmed
severity: HIGH
justification: "If one of three peers takes real code, payouts lock and so does replacing it; only the proxy owner's upgrade helps."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc08edf13be9b9cc584c5da8004ce7e6be63c1316'
  name: OwnedUpgradeabilityProxy
  code: verified
  code_url: https://etherscan.io/address/0xb555a614ff188698d479ab807398f5d1b4a24146#code
  proxy_of: '0xb555a614ff188698d479ab807398f5d1b4a24146'
  copies: 1
  upgradeable: 'yes'
  admin: '0x64ed8a26b434e8ab1bf982bc7caa57c0ce438504'
value:
  usd: 1959
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Rotate a peer's key with addPeerByPeer and removePeerByPeer before it moves to real code; the proxy owner can also upgrade."
evidence_level: source
checks:
- id: impl
  call: '0xc08edf13be9b9cc584c5da8004ce7e6be63c1316'
  fn: implementation()(address)
  is: '0xb555a614ff188698d479ab807398f5d1b4a24146'
  says: the proxy runs Master at 0xb555...4146
  for:
  - proxy_of
- id: fallback
  source: '0xc08edf13be9b9cc584c5da8004ce7e6be63c1316'
  file: Proxy.sol
  line: 25
  has: delegatecall(gas, _impl, ptr, calldatasize, 0, 0)
  says: the proxy's fallback delegates every call to the implementation
  for:
  - proxy_of
- id: owner
  call: '0xc08edf13be9b9cc584c5da8004ce7e6be63c1316'
  fn: proxyOwner()(address)
  is: '0x64ed8a26b434e8ab1bf982bc7caa57c0ce438504'
  says: the proxy owner at the block
  for:
  - action
  - admin
  - evidence-2
  - upgradeable
  - what
- id: ownereoa
  code: '0x64ed8a26b434e8ab1bf982bc7caa57c0ce438504'
  is: empty
  says: the proxy owner is an account without code
  for:
  - admin
  - evidence-2
  - what
- id: upgrade
  source: '0xc08edf13be9b9cc584c5da8004ce7e6be63c1316'
  file: OwnedUpgradeabilityProxy.sol
  lines:
  - 70
  - 72
  has: function upgradeTo(address implementation) public onlyProxyOwner { _upgradeTo(implementation);
  says: the proxy owner can replace the implementation
  for:
  - action
  - evidence-2
  - upgradeable
  - what
- id: ecdsa
  source: '0xb555a614ff188698d479ab807398f5d1b4a24146'
  file: Master.sol
  line: 306
  has: address res = ecrecover(simple_hash, v, r, s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb555a614ff188698d479ab807398f5d1b4a24146'
  file: Master.sol
  line: 280
  has: if (isPeer[recoveredAddress] != true || uniqueAddresses[recoveredAddress] == true) {
  says: a recovered address counts only if it is a stored peer, once
  for:
  - evidence-1
  - justification
  - what
- id: need
  source: '0xb555a614ff188698d479ab807398f5d1b4a24146'
  file: Master.sol
  line: 266
  has: uint needSigs = peersCount - (peersCount - 1) / 3;
  says: the number of peer signatures required
  for:
  - evidence-1
  - justification
  - what
- id: count
  call: '0xc08edf13be9b9cc584c5da8004ce7e6be63c1316'
  fn: peersCount()(uint256)
  is: '3'
  says: three peers at the block, so needSigs is 3
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0xb555a614ff188698d479ab807398f5d1b4a24146'
  file: Master.sol
  lines:
  - 209
  - 236
  has: to.transfer(amount);
  says: withdraw pays out after checkSignatures passes
  for:
  - what
  - whose
- id: mint
  source: '0xb555a614ff188698d479ab807398f5d1b4a24146'
  file: Master.sol
  lines:
  - 320
  - 341
  has: xorTokenInstance.mintTokens(beneficiary, amount);
  says: mintTokensByPeers mints XOR after checkSignatures passes
  for:
  - what
- id: addpeer
  source: '0xb555a614ff188698d479ab807398f5d1b4a24146'
  file: Master.sol
  lines:
  - 103
  - 119
  has: addPeer(newPeerAddress);
  says: addPeerByPeer adds a peer on the peers' signatures
  for:
  - action
  - justification
  - what
- id: rmpeer
  source: '0xb555a614ff188698d479ab807398f5d1b4a24146'
  file: Master.sol
  lines:
  - 124
  - 141
  has: removePeer(peerAddress);
  says: removePeerByPeer removes a peer on the peers' signatures
  for:
  - action
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc08edf13be9b9cc584c5da8004ce7e6be63c1316'
  is: '1085666423068053022'
  says: the ETH it holds at the block
  for:
  - whose
- id: xor
  call: '0x40fd72257597aa14c7231a7b1aaa29fce868f677'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc08edf13be9b9cc584c5da8004ce7e6be63c1316'
  is: '726000000000000000000'
  says: the XOR it holds at the block
  for:
  - notes
- id: initpeers
  call: '0xc08edf13be9b9cc584c5da8004ce7e6be63c1316'
  fn: isPeer(address)(bool)
  args:
  - '0x5ab0b41169db653bb679b5bce4e8dda86eca2db2'
  is: 'false'
  says: a peer set at initialization is no longer a peer
  for:
  - notes
- id: withdraw-open
  source: '0xb555a614ff188698d479ab807398f5d1b4a24146'
  file: Master.sol
  lines:
  - 219
  - 223
  has: public
  says: withdraw is public with no caller check before the signature check
  for:
  - justification
  - what
- id: mint-open
  source: '0xb555a614ff188698d479ab807398f5d1b4a24146'
  file: Master.sol
  lines:
  - 330
  - 333
  has: public
  says: mintTokensByPeers is public with no caller check
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c08edf13, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: the card lacks unfixed: third-party; withdraw and mint are public, users submit the
    peers'' signatures and cannot make a migrated peer vouch, and keys are replaced only by the peers'' own signatures
    or an upgrade (rulings of 2026-12-19); what-2: ''halts it until the proxy owner upgrades'' is too strong; a
    migrated peer can vouch in the peers'' own transaction and still rotate via addPeerByPeer/removePeerByPeer;
    the card should say user-sent withdrawals and mints stop (the card was edited after this answer)'
- who: reader-178, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Sora/Iroha bridge proxy running Master 0xb555...4146: withdraw and mintTokensByPeers need all three
    stored peers'' ECDSA signatures and are public, so users submit the peers'' signatures and cannot make a migrated
    peer vouch: PQ-17 INFORMATIONAL, unfixed third-party (the owner''s 2026-12-19 ruling). Peers rotate keys only
    by their own signatures (addPeerByPeer, removePeerByPeer), or the proxy owner (a live EOA) upgrades. Corrections
    by the reader on the refuter''s objections: added unfixed third-party with public-function checks (Master.sol
    219-223, 330-333); What happens no longer says the bridge halts until an upgrade, only that payouts and mints
    stop until peers or the owner replace the key; the action names the upgrade path.'
- who: "skylenet:T-01a2bcfc-a34a-7287-9ed6-e41bfd97c075, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 3 peers need all 3 signatures (3 - 2/3 = 3; 4 peers stays 3); proxy owner can upgradeTo; HIGH."
  claims: "4592adcef4d96e4f15ecc20a088d9aeb535906fe549379e65dc9e394ee2d6a02"
related: []
---

## What happens

This bridge pays out ETH and tokens, and mints XOR, only when all three peers sign with ECDSA. If one peer's account takes real code, payouts stop, and so does replacing the peer, which needs the same signatures. Users' money then waits for the proxy owner's upgrade.

## Evidence

- [checkSignatures](https://etherscan.io/address/0xb555a614ff188698d479ab807398f5d1b4a24146#code) recovers each signature with ecrecover and counts only stored peers; with three peers it needs all three.
- [upgradeTo](https://etherscan.io/address/0xc08edf13be9b9cc584c5da8004ce7e6be63c1316#code) lets the proxy owner, a plain account, replace the bridge code.

## Reviewer notes

### Mechanism

The address is an OwnedUpgradeabilityProxy whose fallback delegates to Master at 0xb555...4146 (implementation() at the block). Master.withdraw, mintTokensByPeers, register, addPeerByPeer and removePeerByPeer each require checkSignatures over a hash. checkSignatures (lines 258-293 of the implementation's source) recovers each (v, r, s) with ecrecover on the eth_sign hash (line 306), counts a recovered address only if isPeer[address] is set and not already counted (line 280), and requires peersCount - (peersCount - 1) / 3 signatures (line 266). peersCount is 3, so all three peers must sign. Under EIP-8151 a peer whose account holds real code recovers to nothing, so only two can count and every signed function fails, including addPeerByPeer and removePeerByPeer, so the peers can no longer replace the lost key. Before that, the three peers can add a fourth key (needSigs stays 3 with four peers) and remove the old one. The proxy owner 0x64ed...8504, an account with no code and nonce 14, can call upgradeTo to replace the code. The Master owner_ (the same address) can only addToken. An update exists, the proxy owner's upgradeTo, and only it prevents the lock: HIGH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for peers with code: checkSignatures has none (lines 258-293).
- Ruled out: a direct or owner path that moves funds without peer signatures in Master: the only onlyOwner function is addToken (line 150); the proxy owner's upgradeTo is the remaining way out.
- Ruled out: the seven peers set at initialization (tx 0xbf30c44f...b048): isPeer is false for all seven at the block, so they are not the current peers.
- Ruled out: the contract holding nothing: it holds 1.0857 ETH, 1e11 wei WETH and 726 XOR at the block; other unpriced tokens were not listed.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: INFORMATIONAL to HIGH: one peer's migration locks payouts and the peers' own rotation, and only an upgrade frees the money (the census's rule on #6055, #6070).
