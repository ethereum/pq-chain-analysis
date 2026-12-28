---
id: tokenbridge-fde17774-guardian-signatures
format: 2
title: "Token bridge pays its token out on forgeable Wormhole signatures"
status: confirmed
severity: MEDIUM
justification: "Forged guardian signatures release all tokens; the owner can upgrade it or withdraw them first."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xfde177747c29d02d2a0a487ee287f56f98c5cae3"
  name: "TokenBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfde177747c29d02d2a0a487ee287f56f98c5cae3#code
  proxy_of: "0xbcd2619ab95f49b1a660c383756a4c83359ce05d"
  copies: 2
  family: '0xb5fb9e66bf315f6787dece45fe2edba90b3d6c9f05d7ff518cf09100725837b0'
  upgradeable: "yes"
  admin: "0x2a6c19f62d7f8fa814ace7b9b1ba27b27f64c65b"
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Withdraw the tokens to a safe address, or upgrade to a post-quantum check, before such a computer exists."
evidence_level: source
checks:
- id: "core"
  call: "0xfde177747c29d02d2a0a487ee287f56f98c5cae3"
  fn: "wormhole_core_bridge_address()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "verify"
  source: "0xbcd2619ab95f49b1a660c383756a4c83359ce05d"
  file: "contracts/TokenBridge.sol"
  line: 165
  has: "(IWormhole.VM memory vm, bool valid, string memory reason) = core_bridge.parseAndVerifyVM(encodedToken);"
  says: "the bridge has the core bridge verify the message"
  for: [what, evidence-1, justification]
- id: "pay"
  source: "0xbcd2619ab95f49b1a660c383756a4c83359ce05d"
  file: "contracts/TokenBridge.sol"
  line: 188
  has: "SafeToken.safeTransfer(out.dstToken, out.dstUser, amt);"
  says: "the token goes to the user named in the message"
  for: [what, evidence-1, justification]
- id: "withdraw"
  source: "0xbcd2619ab95f49b1a660c383756a4c83359ce05d"
  file: "contracts/TokenBridge.sol"
  line: 207
  has: "function withdrawEmergency(address token_, address to, uint256 value) external onlyOwner {"
  says: "the owner can move any token out"
  for: [action, justification, notes]
- id: "real-pay"
  logs: "0xb533687ef77459093368c43e95f8df1c2b5a1f7a"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000fde177747c29d02d2a0a487ee287f56f98c5cae3"]
  from: 19585166
  to: 19585166
  min: 1
  says: "a real message paid tokens out of the bridge"
  for: [evidence-1, notes]
- id: "we-gate"
  call: "0xfde177747c29d02d2a0a487ee287f56f98c5cae3"
  data: "0x274a0fce000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000026cafc452a1cf2f0eb56b028f9edc88201fdaed30000000000000000000000000000000000000000000000000000000000000001"
  from: "0x0000000000000000000000000000000000001234"
  reverts_with: "Ownable: caller is not the owner"
  says: "withdrawEmergency is owner-gated: another account's call reverts before the token check"
  for: [justification, notes]
- id: "core-impl"
  storage: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  says: "the core bridge runs implementation 0x3c3d457f"
  for: [evidence-2, notes]
- id: "ecdsa"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Messages.sol"
  line: 93
  has: "if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){"
  says: "the core bridge recovers each guardian signature with ecrecover"
  for: [what, evidence-2, justification]
- id: "quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: 13
  says: "a message needs 13 of 19 guardian signatures"
  for: [what, evidence-2]
- id: "set-now"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  is: 8
  says: "guardian set 8 is current at the block"
  for: [evidence-3, notes]
- id: "set-before"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  at: 26600000
  is: 7
  says: "set 7 was current 100,000 blocks earlier, so the guardians still sign and replace their set"
  for: [evidence-3, justification]
- id: "rotate"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 79
  has: "function submitNewGuardianSet(bytes memory _vm) public {"
  says: "a new guardian set is installed by a governance message"
  for: [evidence-3, justification, action]
- id: "current-only"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 198
  has: "if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {"
  says: "only the current guardian set signs that message"
  for: [evidence-3, notes]
- id: "proxy-admin"
  storage: "0xfde177747c29d02d2a0a487ee287f56f98c5cae3"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000002a6c19f62d7f8fa814ace7b9b1ba27b27f64c65b"
  says: "the proxy's admin contract is 0x2a6c…c65b"
  for: [justification, action, notes, upgradeable]
- id: "upgrader"
  call: "0x2a6c19f62d7f8fa814ace7b9b1ba27b27f64c65b"
  fn: "owner()(address)"
  is: "0x84ecf06572ffcf2d445832eda18d7d43a9c88e77"
  says: "the admin contract's owner is 0x84ec…8e77"
  for: [justification, action, notes, upgradeable]
- id: "do-upgrade"
  call: "0x2a6c19f62d7f8fa814ace7b9b1ba27b27f64c65b"
  data: "0x99a88ec4000000000000000000000000fde177747c29d02d2a0a487ee287f56f98c5cae3000000000000000000000000bcd2619ab95f49b1a660c383756a4c83359ce05d"
  from: "0x84ecf06572ffcf2d445832eda18d7d43a9c88e77"
  is: "0x"
  says: "an upgrade of this proxy passes when 0x84ec…8e77 calls the admin contract"
  for: [justification, action, notes, upgradeable]
- id: "do-upgrade-other"
  call: "0x2a6c19f62d7f8fa814ace7b9b1ba27b27f64c65b"
  data: "0x99a88ec4000000000000000000000000fde177747c29d02d2a0a487ee287f56f98c5cae3000000000000000000000000bcd2619ab95f49b1a660c383756a4c83359ce05d"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes, upgradeable]
- id: "admin"
  storage: "0xfde177747c29d02d2a0a487ee287f56f98c5cae3"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000002a6c19f62d7f8fa814ace7b9b1ba27b27f64c65b"
  says: "the proxy admin can upgrade the implementation"
  for: [upgradeable, admin]
- id: "pays-users"
  source: "0xbcd2619ab95f49b1a660c383756a4c83359ce05d"
  file: "contracts/TokenBridge.sol"
  line: 188
  has: "SafeToken.safeTransfer(out.dstToken, out.dstUser, amt);"
  says: "a verified message pays the bridged tokens to the user it names, so what the bridge holds is its users"
  for: [whose]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ab11-ece8-73f9-b015-e8cbd3a15c0e, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the release or redeem path is source-checked, the consumer-side gates (pause, withdraw, upgrade or the roles) read at the block with the owner's calls passing, and the rating case under the ruling on live signers is stated"
  claims: "8692df4f5c40735fd2570d0abd51d56e01f98fbd58991349eeba828b73bdce24"
related:
- wormhole-98f3c9e6-guardian-signatures
- tokenbridge-fde17774-rotate-signer-before-migrating
---

## What happens

This bridge holds tokens users sent to other chains and pays them out on a Wormhole message. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can take every token it holds.

## Evidence

- [receiveEncodedToken](https://etherscan.io/address/0xbcd2619ab95f49b1a660c383756a4c83359ce05d#code) has Wormhole's core bridge verify a message, then pays the token to the user the message names.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- The guardians [install a new set](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) by a message the current set signs; guardian set 8 has replaced set 7.

## Reviewer notes

### Mechanism

receiveEncodedToken calls core_bridge.parseAndVerifyVM, checks the registered emitter and pays the amount in the message. The implementation has no setter for the core bridge. withdrawEmergency lets the owner move any token out. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover. The guardians replace their set by a message the current set signs, so the lasting fix sits there: post-quantum guardian keys, checked by an upgraded core bridge (see its card). The implementation has no setter for the core bridge, so no call switches the consumer to another verifier. The owner's withdrawEmergency is owner-gated and moves tokens out, which empties the bridge but changes no check. Rated MEDIUM (exposure rubric, step 3): the fix is the guardians' key rotation plus the owner's upgrade, several parties acting. By the ruling on live signers: the signers are Wormhole's guardians, whose governance can change both the keys and, through the core, the verification.

### Checks

- eth_getCode at block 26,700,000: 2,227 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xbcd2619ab95f49b1a660c383756a4c83359ce05d
- EIP-1967 admin slot at block 26,700,000: 0x2a6c19f62d7f8fa814ace7b9b1ba27b27f64c65b
- Sourcify for 0xfde177747c29d02d2a0a487ee287f56f98c5cae3: verified, name TransparentUpgradeableProxy
- Sourcify for 0xbcd2619ab95f49b1a660c383756a4c83359ce05d: verified, name TokenBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $1
- Ruled out: an amount cap: the message sets the amount.
- Ruled out: a balance-move replay of the release: the bridge holds about $1 of its own bridged token at the block, and the release binds the amount and recipient to the registered emitter's message, so the payout proof is the verified source beside the balance read.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the withdrawEmergency owner gate reads at the block; MEDIUM kept (exposure rubric, step 3: the fix is the guardians' key rotation plus the owner's upgrade).
