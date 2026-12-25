---
id: nttmanager-1e0fe9dd-rotate-signer-before-migrating
format: 2
title: MORPHO NTT manager locks its tokens if seven Wormhole guardians take real code
status: confirmed
severity: HIGH
justification: "If seven guardians' accounts take real code, users' money locks for good; only the guardians can change the keys first."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x1e0fe9dd7256f0950c6c1b69d16235fa7756fa3a'
  name: NttManager
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x1e0fe9dd7256f0950c6c1b69d16235fa7756fa3a#code
  proxy_of: '0xe85782ecb9ef5657592a279b48302839b3b8acc0'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
unfixed: third-party
action: Have the guardians move this manager to another transceiver, or rotate their set, before any guardian's account takes
  real code.
evidence_level: source
checks:
- id: transceivers
  call: '0x1e0fe9dd7256f0950c6c1b69d16235fa7756fa3a'
  fn: getTransceivers()(address[])
  is:
  - '0x43d0fce6125704b40aa8449864a31d1062baec67'
  says: its only transceiver is the Wormhole transceiver
  for:
  - what
  - evidence-1
- id: threshold
  call: '0x1e0fe9dd7256f0950c6c1b69d16235fa7756fa3a'
  fn: getThreshold()(uint8)
  is: 1
  says: one transceiver's attestation approves a message
  for:
  - what
  - evidence-1
- id: t-core
  call: '0x43d0fce6125704b40aa8449864a31d1062baec67'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the transceiver verifies messages with Wormhole's core bridge
  for:
  - what
  - evidence-1
- id: t-verify
  source: '0x6f5cd5173a75fd7062e622f06d0f51561b6d4426'
  file: WormholeTransceiver.sol
  line: 148
  has: wormhole.parseAndVerifyVM(encodedMessage);
  says: the transceiver accepts a message only after the core bridge verifies it
  for:
  - what
  - evidence-1
- id: approved
  source: '0xe85782ecb9ef5657592a279b48302839b3b8acc0'
  file: ManagerBase.sol
  line: 170
  has: if (!isMessageApproved(digest)) {
  says: a transfer runs only once the message is approved by enough transceivers
  for:
  - what
- id: mode
  call: '0x1e0fe9dd7256f0950c6c1b69d16235fa7756fa3a'
  fn: getMode()(uint8)
  is: 0
  says: 'the manager runs in locking mode: it pays out tokens it holds'
  for:
  - what
- id: unlock
  source: '0xe85782ecb9ef5657592a279b48302839b3b8acc0'
  file: NttManager.sol
  line: 650
  has: IERC20(token).safeTransfer(recipient, untrimmedAmount);
  says: in locking mode the manager transfers the token it holds to the recipient
  for:
  - what
  - evidence-2
- id: symbol
  call: '0x58d97b57bb95320f9a05dc918aef65434969c2b2'
  fn: symbol()(string)
  is: MORPHO
  says: the token is MORPHO
  for:
  - what
  - evidence-2
- id: balance
  call: '0x58d97b57bb95320f9a05dc918aef65434969c2b2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1e0fe9dd7256f0950c6c1b69d16235fa7756fa3a'
  is: '359204406926180000000000'
  says: the manager holds 359,204.41 MORPHO
  for:
  - evidence-2
- id: set-transceiver
  source: '0xe85782ecb9ef5657592a279b48302839b3b8acc0'
  file: ManagerBase.sol
  lines:
  - 361
  - 363
  has: function setTransceiver( address transceiver ) external onlyOwner {
  says: the owner can add a transceiver, such as a post-quantum one
  for:
  - evidence-2
  - action
- id: upgrade
  source: '0xe85782ecb9ef5657592a279b48302839b3b8acc0'
  file: ManagerBase.sol
  lines:
  - 331
  - 333
  has: function upgrade( address newImplementation ) external onlyOwner {
  says: the owner can upgrade the manager
  for:
  - evidence-2
  - upgradeable
- id: owner
  call: '0x1e0fe9dd7256f0950c6c1b69d16235fa7756fa3a'
  fn: owner()(address)
  is: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  says: the manager's owner is Wormhole's governance executor
  for:
  - what
  - evidence-3
  - justification
- id: verify
  source: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  file: src/wormhole/Governance.sol
  line: 119
  has: wormhole.parseAndVerifyVM(encodedVM);
  says: the executor acts only after the Wormhole core verifies a guardian message
  for:
  - evidence-3
  - justification
- id: core
  bytecode: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  has: 98f3c9e6e3face36baad05fe09d375ef1464288b
  says: the contract's code embeds the Wormhole core contract 0x98f3c9e6 as the verifier it calls
  for:
  - evidence-3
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
- id: declared-name
  source: '0xe85782ecb9ef5657592a279b48302839b3b8acc0'
  file: src/NttManager/NttManager.sol
  line: 38
  has: contract NttManager is
  says: the source Etherscan matches to this bytecode declares NttManager
  for:
  - name
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: one transceiver, threshold 1, t-verify, locking mode, owner the governance executor and setTransceiver/upgrade onlyOwner settle it"
  claims: "fe26b90c3505ad378090ee93ee5b043952f3ee42d8d1d8443509462d3335ad13"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users lose; only Wormhole's guardians, who govern this contract by signature, can change their set or upgrade it in time. The checks were re-read at the card's block."
  claims: "4029115bb70139c84ff43d2b6f603e6256e2f7c67932278c8c9e7589927f904f"
related:
- nttmanager-1e0fe9dd-guardian-signatures
- governance-23fea551-rotate-signer-before-migrating
- implementation-98f3c9e6-rotate-signer-before-migrating
---

## What happens

This NTT manager releases the MORPHO it locks when its one transceiver passes a message the Wormhole core verified: 13 of 19 guardians' ECDSA signatures, sent by relayers. Its owner, Wormhole's governance executor, acts only on those signatures, so seven guardians with real code lock the MORPHO.

## Evidence

- Its only [transceiver](https://etherscan.io/address/0x43d0fce6125704b40aa8449864a31d1062baec67#code) passes a transfer after the Wormhole core verifies 13 of 19 guardians' ECDSA signatures; one approval releases it.
- The [manager](https://etherscan.io/address/0xe85782ecb9ef5657592a279b48302839b3b8acc0#code) holds 359,204.41 MORPHO; only its owner can swap transceivers or upgrade it.
- Its owner is [Wormhole's governance executor](https://etherscan.io/address/0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf#code), which acts only on messages the guardians sign.

## Reviewer notes

### Mechanism

The Wormhole transceiver's receiveMessage (WormholeTransceiver.sol 148) has the core verify the message and passes it to the manager, which needs one approval (threshold 1, one transceiver) before executeMsg releases MORPHO from its balance in locking mode (NttManager.sol 650). The core needs 13 of the 19 guardians of set 8 (Messages.sol 93) with no code branch. setTransceiver and upgrade are onlyOwner (ManagerBase.sol 331-333, 361-363), and the owner is the governance executor 0x23fea551, which calls only on a guardian message the core verifies. Relayers submit, so a guardian's code never runs to vouch. With seven guardians holding code, 12 remain, below 13: no transfer arrives, and nobody can swap the transceiver or upgrade.

### Checks

- eth_getCode at block 26,660,000: 209 bytes
- EIP-1967 implementation slot at block 26,660,000: 0xe85782ecb9ef5657592a279b48302839b3b8acc0
- EIP-1967 admin slot empty and upgradeable is yes, by the upgrade path the checks cite
- Sourcify/Blockscout/Routescan for 0x1e0fe9dd7256f0950c6c1b69d16235fa7756fa3a: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0xe85782ecb9ef5657592a279b48302839b3b8acc0: verified, name NttManager
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The executor has no owner and no upgrade; its verifier is in its code.
- Managers whose owner is a team's own account can swap transceivers by a function and are not filed.
- Etherscan shows the implementation's source only as a Similar Match, so `code` is bytecode.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed for the bridge-consumer discovery task, as a rotate notice the amended EIP-8151 does not cover (relayers submit).
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): users lose; only Wormhole's guardians, who govern this contract by signature, can change their set or upgrade it in time.
