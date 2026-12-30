---
id: tokenbridge-fde17774-rotate-signer-before-migrating
format: 2
title: "ASG bridged here stays unpaid if seven Wormhole guardians take real code"
status: candidate
severity: HIGH
justification: "If seven guardians' accounts take real code, users' transfers here are stuck unless the live owner upgrades it."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xfde177747c29d02d2a0a487ee287f56f98c5cae3"
  name: "TokenBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfde177747c29d02d2a0a487ee287f56f98c5cae3#code
  proxy_of: "0xbcd2619ab95f49b1a660c383756a4c83359ce05d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2a6c19f62d7f8fa814ace7b9b1ba27b27f64c65b"
value:
  usd: 1
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Upgrade to a replaceable verifier before seven Wormhole guardians' accounts take real code."
evidence_level: source
sources:
- who: "skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related: []
unfixed: third-party
checks:
- id: impl
  storage: '0xfde177747c29d02d2a0a487ee287f56f98c5cae3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000bcd2619ab95f49b1a660c383756a4c83359ce05d'
  says: 'the proxy runs this implementation'
  for:
  - what
- id: core
  call: '0xfde177747c29d02d2a0a487ee287f56f98c5cae3'
  fn: wormhole_core_bridge_address()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the contract reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: verify
  source: '0xbcd2619ab95f49b1a660c383756a4c83359ce05d'
  file: contracts/TokenBridge.sol
  line: 165
  has: '(IWormhole.VM memory vm, bool valid, string memory reason) = core_bridge.parseAndVerifyVM(encodedToken);'
  says: 'the implementation accepts a message only after Wormhole verifies its guardian signatures'
  for:
  - what
  - evidence-1
- id: admin
  storage: '0xfde177747c29d02d2a0a487ee287f56f98c5cae3'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000002a6c19f62d7f8fa814ace7b9b1ba27b27f64c65b'
  says: 'the proxy admin can upgrade the implementation'
  for:
  - justification
  - upgradeable
  - admin
  - evidence-3
  - action
- id: admin-owner
  call: '0x2a6c19f62d7f8fa814ace7b9b1ba27b27f64c65b'
  fn: owner()(address)
  is: '0x84ecf06572ffcf2d445832eda18d7d43a9c88e77'
  says: 'the proxy admin is controlled by a live owner'
  for:
  - justification
  - evidence-3
  - action
- id: no-setter
  selector: '0xbcd2619ab95f49b1a660c383756a4c83359ce05d'
  fn: setWormhole(address)
  absent: true
  says: 'the implementation has no external Wormhole setter'
  for:
  - justification
  - evidence-3
  - action
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 93
  has: 'if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){'
  says: 'the core recovers each guardian signature with ecrecover'
  for:
  - what
  - justification
  - evidence-1
  - evidence-2
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: '13'
  says: '19 guardians need 13 signatures'
  for:
  - what
  - justification
  - evidence-1
  - evidence-2
- id: idx
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: '8'
  says: 'the current guardian set is set 8'
  for:
  - what
  - notes
- id: pays-users
  source: '0xbcd2619ab95f49b1a660c383756a4c83359ce05d'
  file: contracts/TokenBridge.sol
  line: 188
  has: 'SafeToken.safeTransfer(out.dstToken, out.dstUser, amt);'
  says: 'a verified message pays the bridged tokens to the user it names'
  for:
  - whose
- id: owner-withdraw
  source: '0xbcd2619ab95f49b1a660c383756a4c83359ce05d'
  file: contracts/TokenBridge.sol
  lines:
  - 207
  - 208
  has: 'function withdrawEmergency(address token_, address to, uint256 value) external onlyOwner { SafeToken.safeTransfer(token_, to, value);'
  says: 'the owner moves any token out by a direct call'
  for:
  - notes
- id: actor
  code: "0x84ecf06572ffcf2d445832eda18d7d43a9c88e77"
  is: empty
  says: "the proxy admin's owner is a plain account without code"
  for: [justification, action, notes]
- id: token
  call: "0xfde177747c29d02d2a0a487ee287f56f98c5cae3"
  fn: "token()(address)"
  is: "0xb533687ef77459093368c43e95f8df1c2b5a1f7a"
  says: "ASG is the one token the bridge takes and pays"
  for: [notes]
- id: held-token
  call: "0xb533687ef77459093368c43e95f8df1c2b5a1f7a"
  fn: "balanceOf(address)(uint256)"
  args: ["0xfde177747c29d02d2a0a487ee287f56f98c5cae3"]
  is: "518649979000000000"
  says: "the bridge holds 0.5186 ASG"
  for: [notes]
- id: held-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xfde177747c29d02d2a0a487ee287f56f98c5cae3"]
  is: "696750439205280"
  says: "the bridge holds 0.0007 ETH"
  for: [notes]
- id: upgrade-runs
  call: "0x2a6c19f62d7f8fa814ace7b9b1ba27b27f64c65b"
  data: "0x99a88ec4000000000000000000000000fde177747c29d02d2a0a487ee287f56f98c5cae3000000000000000000000000bcd2619ab95f49b1a660c383756a4c83359ce05d"
  from: "0x84ecf06572ffcf2d445832eda18d7d43a9c88e77"
  is: "0x"
  says: "an upgrade call from the owner goes through"
  for: [justification, action, notes]
- id: upgrade-refused
  call: "0x2a6c19f62d7f8fa814ace7b9b1ba27b27f64c65b"
  data: "0x99a88ec4000000000000000000000000fde177747c29d02d2a0a487ee287f56f98c5cae3000000000000000000000000bcd2619ab95f49b1a660c383756a4c83359ce05d"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "the same call from another account is refused"
  for: [justification, action, notes]
- id: eth-receive
  source: "0xbcd2619ab95f49b1a660c383756a4c83359ce05d"
  file: "contracts/TokenBridge.sol"
  line: 65
  has: "receive() external payable {}"
  says: "the bridge takes plain ETH and records nobody for it"
  for: [whose, notes]
- id: eth-in
  tx: "0x6f4e06967e7eae56ad4aa41be4e6d698418032ddd8aa629b1f705bedfce2d57e"
  to: "0xfde177747c29d02d2a0a487ee287f56f98c5cae3"
  ok: true
  says: "ETH came in a plain transfer to the bridge"
  for: [whose, notes]
- id: actor-live
  nonce: "0x84ecf06572ffcf2d445832eda18d7d43a9c88e77"
  min: 38
  says: "that account is live: it has sent transactions"
  for: [justification, action, notes]
---

## What happens

This bridge pays out the ASG users send from other chains only when a Wormhole message says so. Once seven of the 19 guardians' accounts take real code, no message passes, and only the owner's upgrade can bring another verifier. The owner can take the tokens; users can't make it pay them.

## Evidence

- [Contract](https://etherscan.io/address/0xfde177747c29d02d2a0a487ee287f56f98c5cae3#code) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](https://etherscan.io/address/0xfde177747c29d02d2a0a487ee287f56f98c5cae3#code) can only be replaced by an implementation upgrade.

## Reviewer notes

### Mechanism

Whose money: the ETH came in plain transfers, and no function pays it out or credits it to a user, so it is counted as the operator's; the 0.5186 ASG is users'.

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. Only an implementation upgrade could replace the Wormhole verifier. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops for users; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum. An owner's own choice to pay is no way out for users (the census on #6055). An update exists, the live owner's upgrade, and only it prevents the lock: HIGH.

### Checks

- Ruled out: withdrawEmergency (lines 207-208) as users' way out: the owner sends the tokens where it chooses; the ASG it holds is owed to users (line 188).
- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: Only an implementation upgrade could replace the Wormhole verifier.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): confirmed; corrected the face to the 13-of-19 quorum, and impact liveness, since the owner's withdrawEmergency moves funds.
- 2026-12-28: INFORMATIONAL to HIGH: payouts need the guardians' signatures, and only the owner's upgrade frees the money (the census's rule on #6055, #6070).
- 2026-12-29: the ETH held is not users' bridged money, so title, text and `whose` are corrected; the owner, its upgrade and the holdings are now read (#6034).
- 2026-12-29: checks added for the ways to change the code and for who can act (#6034).
