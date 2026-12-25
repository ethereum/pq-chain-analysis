---
id: securitizebridge-43b93ed4-rotate-signer-before-migrating
format: 2
title: Securitize bridge stops issuing ACRED if seven Wormhole guardians take real code
status: confirmed
severity: HIGH
justification: "If seven guardians' accounts take real code, users' transfers here are stuck unless the live admin upgrades it."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x43b93ed4c13fdb342d17ccbca67f1cc765947845"
  name: "SecuritizeBridge"
  project: securitize
  label:
  code: verified
  code_url: https://etherscan.io/address/0x43b93ed4c13fdb342d17ccbca67f1cc765947845#code
  proxy_of: "0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x59c1eacec450c57dcb9b8725d0f96635c2b676ee"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: Plan an upgrade to another verifier, or have the guardians rotate, before any Wormhole guardian's account takes
  real code.
evidence_level: source
checks:
- id: core
  call: '0x43b93ed4c13fdb342d17ccbca67f1cc765947845'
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
  call: '0x43b93ed4c13fdb342d17ccbca67f1cc765947845'
  fn: dsToken()(address)
  is: '0x17418038ecf73ba4026c4f428547bf099706f27b'
  says: the bridge mints ACRED
  for:
  - what
- id: symbol
  call: '0x17418038ecf73ba4026c4f428547bf099706f27b'
  fn: symbol()(string)
  is: ACRED
  says: the token the bridge issues is ACRED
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
  - action
- id: upgrade-selector
  selector: '0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e'
  fn: upgradeToAndCall(address,bytes)
  says: the implementation's code has the UUPS upgrade entry
  for:
  - notes
- id: owner
  call: '0x43b93ed4c13fdb342d17ccbca67f1cc765947845'
  fn: owner()(address)
  is: '0x59c1eacec450c57dcb9b8725d0f96635c2b676ee'
  says: the bridge's owner, who can upgrade, pause and set peers, is 0x59c1eace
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
  is: 13
  says: 19 guardians need 13 signatures
  for:
  - what
  - justification
  - evidence-1
  - action
- id: idx
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: 8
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
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md'
  says: ecrecover returns nothing for an account with real code unless that account vouches in the same transaction
  for:
  - what
  - justification
- id: upgrade-owner
  call: '0x43b93ed4c13fdb342d17ccbca67f1cc765947845'
  data: '0x4f1ef2860000000000000000000000006e4887c9c62fd11c7baf083884ad1885cf4f7c7e00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x59c1eacec450c57dcb9b8725d0f96635c2b676ee'
  is: '0x'
  says: upgradeToAndCall passes when the bridge's owner sends it
  for:
  - upgradeable
  - evidence-2
  - action
- id: upgrade-other
  call: '0x43b93ed4c13fdb342d17ccbca67f1cc765947845'
  data: '0x4f1ef2860000000000000000000000006e4887c9c62fd11c7baf083884ad1885cf4f7c7e00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: upgradeToAndCall reverts with OwnableUnauthorizedAccount for anyone else
  for:
  - upgradeable
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The bridge issues tokens only on 13 of 19 guardians' ECDSA signatures, which relayers send; seven guardians with code stop it; only the owner's upgrade, run here, replaces the verifier"
  claims: "23924b821558be0d347538117ffc3b227d94b925ee82dc365c617da6c439600f"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users whose transfer is on its way lose; only the live admin's upgrade prevents it. The checks were re-read at the card's block."
  claims: "499a0fc9eb5f47dbb846d968354b883d3ee083440ab3f0c7c83f19b58d8c8cc2"
related:
- securitizebridge-e9d419d6-rotate-signer-before-migrating
---

## What happens

Securitize's bridge issues ACRED on Ethereum for a transfer from another chain once the Wormhole core verifies 13 of 19 guardians' ECDSA signatures; relayers submit them. Its verifier is set only at initialization, so after seven guardians take real code only an owner upgrade lets transfers arrive.

## Evidence

- [executeVAAv1](https://etherscan.io/address/0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e#code) issues tokens only after the Wormhole core verifies 13 of 19 guardians' ECDSA signatures.
- The [verifier](https://etherscan.io/address/0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e#code) is written only in initialize; only the owner's upgrade replaces it, and new guardian sets need the current set.

## Reviewer notes

### Mechanism

Same code as the card securitizebridge-e9d419d6-rotate-signer-before-migrating; its reading of the code applies unchanged to this copy, which has its own state. Values at the block that differ from that card's: token 0x17418038ecf73ba4026c4f428547bf099706f27b; symbol ACRED; owner 0x59c1eacec450c57dcb9b8725d0f96635c2b676ee.

### Checks

- eth_getCode at block 26,690,000: 170 bytes
- EIP-1967 implementation slot at block 26,690,000: 0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,690,000: 0x59c1eacec450c57dcb9b8725d0f96635c2b676ee
- Sourcify for 0x43b93ed4c13fdb342d17ccbca67f1cc765947845: verified, name ERC1967Proxy
- Sourcify for 0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e: verified, name SecuritizeBridge
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Copy differs: symbol reads ACRED here where the card reads BUIDL; the text above uses the copy's value.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of securitizebridge-e9d419d6-rotate-signer-before-migrating, found by the search for copies of the PQ-17 cards' code (#5023).
- 2026-12-24: checked by a second reader (#5142): the upgrade run from the owner and from another account, which answers the open question.
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): users whose transfer is on its way lose; only the live admin's upgrade prevents it.
