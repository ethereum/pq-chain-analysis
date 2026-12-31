---
id: securitizebridge-e9d419d6-rotate-signer-before-migrating
format: 2
title: "BUIDL sent through Securitize's bridge is stuck if 7 guardians take real code"
status: confirmed
severity: HIGH
justification: "If seven guardians' accounts take real code, users' transfers here are stuck unless the live owner upgrades it."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xe9d419d61935bb511dd6b59c495ca16d5e084e76'
  name: SecuritizeBridge
  project: securitize
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xe9d419d61935bb511dd6b59c495ca16d5e084e76#code
  proxy_of: '0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: '0xe01605f6b6dc593b7d2917f4a0940db2a625b09e'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
unfixed: third-party
action: "Plan an upgrade to another verifier, or have the guardians rotate, before seven Wormhole guardians' accounts take real code."
evidence_level: source
checks:
- id: core
  call: '0xe9d419d61935bb511dd6b59c495ca16d5e084e76'
  fn: wormholeCore()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the bridge verifies with Wormhole's core bridge
  for:
  - what
  - evidence-1
- id: verify
  source: '0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e'
  file: contracts/bridge/SecuritizeBridge.sol
  line: 330
  has: (IWormhole.VM memory vm, bool valid, ) = _wormholeCore.parseAndVerifyVM(_encodedVM);
  says: the bridge has Wormhole's core bridge verify the VAA's guardian signatures
  for:
  - what
  - evidence-1
- id: mint
  source: '0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e'
  file: contracts/bridge/SecuritizeBridge.sol
  line: 397
  has: _dsToken.issueTokens(destinationWallet, value);
  says: the bridge then mints the DS token to the destination wallet
  for:
  - what
  - evidence-1
- id: token
  call: '0xe9d419d61935bb511dd6b59c495ca16d5e084e76'
  fn: dsToken()(address)
  is: '0x7712c34205737192402172409a8f7ccef8aa2aec'
  says: the bridge mints BUIDL, BlackRock's money-market token
  for:
  - what
- id: symbol
  call: '0x7712c34205737192402172409a8f7ccef8aa2aec'
  fn: symbol()(string)
  is: BUIDL
  says: the token the bridge issues is BUIDL
  for:
  - what
- id: core-set
  source: '0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e'
  file: contracts/bridge/SecuritizeBridge.sol
  line: 189
  has: wormholeCore = IWormhole(_wormholeCore);
  says: the core bridge address is assigned in initialize, the only assignment in the source; an upgrade changes the verifier
  for:
  - what
  - evidence-2
- id: upgrade
  source: '0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e'
  file: contracts/utils/BaseContract.sol
  line: 38
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can upgrade the bridge
  for:
  - evidence-2
  - upgradeable
  - action
- id: upgrade-selector
  selector: '0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e'
  fn: upgradeToAndCall(address,bytes)
  says: the implementation's code has the UUPS upgrade entry
  for:
  - upgradeable
  - notes
- id: owner
  call: '0xe9d419d61935bb511dd6b59c495ca16d5e084e76'
  fn: owner()(address)
  is: '0xe01605f6b6dc593b7d2917f4a0940db2a625b09e'
  says: the bridge's owner, who can upgrade, pause and set peers, is 0xe01605f6
  for:
  - evidence-2
  - action
- id: project
  source: '0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e'
  file: contracts/bridge/SecuritizeBridge.sol
  line: 2
  has: Copyright 2026 Securitize Inc. All rights reserved.
  says: the verified source names Securitize as the author
  for:
  - project
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the Wormhole core recovers each guardian signature with ecrecover and compares it with the guardian at its index
  for:
  - what
  - justification
  - evidence-1
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: '13'
  says: 19 guardians need 13 signatures
  for:
  - what
  - justification
  - evidence-1
  - action
- id: idx
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: '8'
  says: the current guardian set is set 8
  for:
  - what
  - action
- id: rotate
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  line: 79
  has: function submitNewGuardianSet(bytes memory _vm) public {
  says: a new guardian set is installed only from a governance message
  for:
  - justification
  - action
  - evidence-2
- id: current-only
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  lines:
  - 197
  - 199
  has: if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {
  says: a governance message must be signed by the current guardian set
  for:
  - justification
  - action
  - evidence-2
- id: set8tx
  tx: '0x52e03cb81a19a89e816e383eaf228d664c80080cd172815fbac234af2ba50ebc'
  to: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  ok: true
  says: set 8 was installed by a submitNewGuardianSet in block 26,653,327 sent by an account that is not a guardian
  for:
  - justification
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account vouches in the same transaction
  for:
  - what
  - justification
- id: actor
  code: "0xe01605f6b6dc593b7d2917f4a0940db2a625b09e"
  is: empty
  says: "the owner is a plain account without code"
  for: [justification, action, notes]
- id: upgrade-runs
  call: "0xe9d419d61935bb511dd6b59c495ca16d5e084e76"
  data: "0x4f1ef2860000000000000000000000006e4887c9c62fd11c7baf083884ad1885cf4f7c7e00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0xe01605f6b6dc593b7d2917f4a0940db2a625b09e"
  is: "0x"
  says: "an upgrade call from the owner goes through"
  for: [justification, action, notes]
- id: upgrade-refused
  call: "0xe9d419d61935bb511dd6b59c495ca16d5e084e76"
  data: "0x4f1ef2860000000000000000000000006e4887c9c62fd11c7baf083884ad1885cf4f7c7e00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "the same call from another account is refused"
  for: [justification, action, notes]
- id: actor-live
  nonce: "0xe01605f6b6dc593b7d2917f4a0940db2a625b09e"
  min: 21
  says: "that account is live: it has sent transactions"
  for: [justification, action, notes]
sources:
- who: skylenet:T-01a28e35-9d4c-7749-beea-2f6fe8802d31, Anthropic Claude
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: wormholeCore is written only in initialize, quorum(19) = 13, and a new guardian set needs the current set. The owner 0xe01605f6 is a plain live account whose upgrade goes through."
  claims: "4a108eb10a12a96bf3dcd4949e86e25b7225b0352248319ebe0128b43bf0f865"
related:
- securitizebridge-e9d419d6-guardian-signatures
- implementation-98f3c9e6-rotate-signer-before-migrating
---

## What happens

Securitize's bridge issues BUIDL on Ethereum for a transfer from another chain only when 13 of Wormhole's 19 guardians signed it with ECDSA. Once seven guardians' accounts take real code, no transfer arrives. Its verifier is set only at initialization, so only the owner's upgrade frees them.

## Evidence

- [executeVAAv1](https://etherscan.io/address/0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e#code) issues tokens only after the Wormhole core verifies 13 of 19 guardians' ECDSA signatures.
- The [verifier](https://etherscan.io/address/0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e#code) is written only in initialize; only the owner's upgrade replaces it, and new guardian sets need the current set.

## Reviewer notes

### Mechanism

executeVAAv1 (SecuritizeBridge.sol 328-400) has the Wormhole core verify the message (330), checks the source emitter and target chain, and issues the DS token to the destination wallet (397). The core needs 13 of the 19 guardians of set 8 (Messages.sol 93) with no code branch, and new guardian sets need the current set (Governance.sol 79, 197-199). Relayers submit, so a guardian's code never runs to vouch. wormholeCore is written only in initialize (189); the owner authorizes upgrades (BaseContract.sol 38). Seven guardians with code leave 12, below 13: transfers from other chains are not issued until an upgrade. An update exists, the live owner's upgrade, and only it prevents the lock: HIGH.

### Checks

- eth_getCode at block 26,660,000: 170 bytes
- EIP-1967 implementation slot at block 26,660,000: 0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,660,000: 0xe01605f6b6dc593b7d2917f4a0940db2a625b09e
- Sourcify/Blockscout/Routescan for 0xe9d419d61935bb511dd6b59c495ca16d5e084e76: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e: verified, name SecuritizeBridge
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The owner upgrades the bridge; no function replaces the verifier.
- SecuritizeBridge (SecuritizeBridge.sol 105) inherits BaseContract, whose _authorizeUpgrade (BaseContract.sol 38) is onlyOwner; no override follows it, and the runtime code has upgradeToAndCall.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed for the bridge-consumer discovery task, as a rotate notice the amended EIP-8151 does not cover (relayers submit).
- 2026-12-19: review settled the upgrade question: SecuritizeBridge inherits BaseContract, whose _authorizeUpgrade is the only one in its chain and is onlyOwner, and its code has upgradeToAndCall.
- 2026-12-28: INFORMATIONAL to HIGH: transfers already sent need the guardians' signatures, and only an upgrade frees them (the census's rule on #6055, #6070).
- 2026-12-29: the owner and its upgrade are now read; a line on the issuer's own choice, no way out for users, is dropped (#6034).
- 2026-12-29: checks added for the ways to change the code and for who can act (#6034).
