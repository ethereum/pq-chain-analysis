---
id: securitizebridge-e9d419d6-rotate-signer-before-migrating
format: 2
title: Securitize bridge stops issuing BUIDL if seven Wormhole guardians take real code
status: confirmed
severity: "HIGH"
justification: "Relayers submit guardian signatures; seven with real code stop transfers, and the owner can upgrade the verifier."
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
action: Plan an upgrade to another verifier, or have the guardians rotate, before any Wormhole guardian's account takes real
  code.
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
  - justification
- id: mint
  source: '0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e'
  file: contracts/bridge/SecuritizeBridge.sol
  line: 397
  has: _dsToken.issueTokens(destinationWallet, value);
  says: the bridge then mints the DS token to the destination wallet
  for:
  - what
  - evidence-1
  - justification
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
  - justification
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
  - justification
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
- id: owner-live
  nonce: '0xe01605f6b6dc593b7d2917f4a0940db2a625b09e'
  min: '1'
  says: the owner is a live account that can send the upgrade
  for:
  - justification
  - action
  - notes
- id: upgrade-owner
  call: '0xe9d419d61935bb511dd6b59c495ca16d5e084e76'
  data: '0x4f1ef2860000000000000000000000006e4887c9c62fd11c7baf083884ad1885cf4f7c7e00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0xe01605f6b6dc593b7d2917f4a0940db2a625b09e'
  is: 0x
  says: upgradeToAndCall passes when the bridge's owner sends it
  for:
  - upgradeable
  - evidence-2
  - action
  - justification
- id: upgrade-other
  call: '0xe9d419d61935bb511dd6b59c495ca16d5e084e76'
  data: '0x4f1ef2860000000000000000000000006e4887c9c62fd11c7baf083884ad1885cf4f7c7e00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: upgradeToAndCall reverts with OwnableUnauthorizedAccount for another account
  for:
  - upgradeable
  - justification
sources:
- who: skylenet:T-01a28e35-9d4c-7749-beea-2f6fe8802d31, Anthropic Claude
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (SecuritizeBridge.sol 330), core-set only in initialize (189), upgrade onlyOwner (BaseContract.sol 38) and owner read settle it"
  claims: "302395d30d081fd7e89e85de2dc192b95cb34033dae4e169cf9653a459fa6316"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (SecuritizeBridge.sol 330), core-set only in initialize (189), onlyOwner _authorizeUpgrade (BaseContract.sol 38) with upgradeToAndCall present, and owner read settle it"
  claims: "1409a8524af6cee27bf7eec4b800f6e6e2353a5b210a0ad0bc93634b73124014"
related:
- securitizebridge-e9d419d6-guardian-signatures
- implementation-98f3c9e6-rotate-signer-before-migrating
---

## What happens

Securitize's bridge issues BUIDL on Ethereum for a transfer from another chain once the Wormhole core verifies 13 of 19 guardians' ECDSA signatures; relayers submit them. Its verifier is set only at initialization, so after seven guardians take real code only an owner upgrade lets transfers arrive.

## Evidence

- [executeVAAv1](https://etherscan.io/address/0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e#code) issues tokens only after the Wormhole core verifies 13 of 19 guardians' ECDSA signatures.
- The [verifier](https://etherscan.io/address/0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e#code) is written only in initialize; only the owner's upgrade replaces it, and new guardian sets need the current set.

## Reviewer notes

### Mechanism

executeVAAv1 (SecuritizeBridge.sol 328-400) has the Wormhole core verify the message (330), checks the source emitter and target chain, and issues the DS token to the destination wallet (397). The core needs 13 of the 19 guardians of set 8 (Messages.sol 93) with no code branch, and new guardian sets need the current set (Governance.sol 79, 197-199). Relayers submit, so a guardian's code never runs to vouch. wormholeCore is written only in initialize (189); the owner authorizes upgrades (BaseContract.sol 38). Seven guardians with code leave 12, below 13: transfers from other chains are not issued until an upgrade.

### Checks

- eth_getCode at block 26,660,000: 170 bytes
- EIP-1967 implementation slot at block 26,660,000: 0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,660,000: 0xe01605f6b6dc593b7d2917f4a0940db2a625b09e
- Sourcify/Blockscout/Routescan for 0xe9d419d61935bb511dd6b59c495ca16d5e084e76: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e: verified, name SecuritizeBridge
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The owner upgrades the bridge; no function replaces the verifier.
- Not read: whether the token's issuer can reissue a stuck transfer by hand.
- SecuritizeBridge (SecuritizeBridge.sol 105) inherits BaseContract, whose _authorizeUpgrade (BaseContract.sol 38) is onlyOwner; no override follows it, and the runtime code has upgradeToAndCall.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed for the bridge-consumer discovery task, as a rotate notice the amended EIP-8151 does not cover (relayers submit).
- 2026-12-19: review settled the upgrade question: SecuritizeBridge inherits BaseContract, whose _authorizeUpgrade is the only one in its chain and is onlyOwner, and its code has upgradeToAndCall.
- 2026-12-26: INFORMATIONAL to HIGH (R4; the owner, 2026-12-26): users' transfers never arrive if seven guardians take real code, and the owner's upgrade can replace the verifier.
