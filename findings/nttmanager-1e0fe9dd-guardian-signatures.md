---
id: nttmanager-1e0fe9dd-guardian-signatures
format: 2
title: MORPHO NTT manager releases locked tokens on forgeable Wormhole guardian keys
status: confirmed
severity: HIGH
justification: "Forged guardian keys release the locked tokens; its owner acts only on a message that 13 of the 19 guardians sign."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x1e0fe9dd7256f0950c6c1b69d16235fa7756fa3a"
  name: "NttManager"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1e0fe9dd7256f0950c6c1b69d16235fa7756fa3a#code
  proxy_of: "0xe85782ecb9ef5657592a279b48302839b3b8acc0"
  copies: 1
  family:
  upgradeable: 'yes'
  admin: "0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the guardians approve a transceiver that checks post-quantum signatures, then remove this one."
evidence_level: bytecode
checks:
- id: mode
  call: '0x1e0fe9dd7256f0950c6c1b69d16235fa7756fa3a'
  fn: getMode()(uint8)
  is: 0
  says: 'the manager runs in locking mode: it pays out tokens it holds'
  for:
  - what
  - evidence-1
- id: token
  call: '0x1e0fe9dd7256f0950c6c1b69d16235fa7756fa3a'
  fn: token()(address)
  is: '0x58d97b57bb95320f9a05dc918aef65434969c2b2'
  says: the manager's token is MORPHO
  for:
  - what
  - evidence-3
- id: symbol
  call: '0x58d97b57bb95320f9a05dc918aef65434969c2b2'
  fn: symbol()(string)
  is: MORPHO
  says: the token is MORPHO
  for:
  - evidence-3
- id: balance
  call: '0x58d97b57bb95320f9a05dc918aef65434969c2b2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1e0fe9dd7256f0950c6c1b69d16235fa7756fa3a'
  is: 359204406926180000000000
  says: the manager holds about 359,204 MORPHO
  for:
  - what
  - whose
  - evidence-3
- id: threshold
  call: '0x1e0fe9dd7256f0950c6c1b69d16235fa7756fa3a'
  fn: getThreshold()(uint8)
  is: 1
  says: one transceiver's attestation approves a message
  for:
  - what
  - evidence-1
  - justification
- id: transceivers
  call: '0x1e0fe9dd7256f0950c6c1b69d16235fa7756fa3a'
  fn: getTransceivers()(address[])
  is:
  - '0x43d0fce6125704b40aa8449864a31d1062baec67'
  says: its only transceiver is the Wormhole transceiver
  for:
  - what
  - evidence-1
- id: approved
  source: "0x069fcf6eff75ef8d6604fbb3f079358c832433bc"
  file: ManagerBase.sol
  line: 170
  has: if (!isMessageApproved(digest)) {
  says: a transfer runs only once the message is approved by enough transceivers
  for:
  - what
  - evidence-1
- id: unlock
  source: "0x069fcf6eff75ef8d6604fbb3f079358c832433bc"
  file: NttManager.sol
  line: 650
  has: IERC20(token).safeTransfer(recipient, untrimmedAmount);
  says: in locking mode the manager transfers the token it holds to the recipient
  for:
  - what
  - evidence-1
  - justification
- id: upgrade
  source: "0x069fcf6eff75ef8d6604fbb3f079358c832433bc"
  file: ManagerBase.sol
  lines:
  - 331
  - 333
  has: function upgrade( address newImplementation ) external onlyOwner {
  says: the owner can upgrade the manager
  for:
  - upgradeable
  - notes
- id: owner
  call: '0x1e0fe9dd7256f0950c6c1b69d16235fa7756fa3a'
  fn: owner()(address)
  is: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  says: the manager's owner is 0x23fea551, who can upgrade and reconfigure it
  for:
  - action
  - admin
  - notes
- id: t-core
  call: '0x43d0fce6125704b40aa8449864a31d1062baec67'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the transceiver verifies messages with Wormhole's core bridge
  for:
  - what
  - evidence-2
- id: t-mgr
  call: '0x43d0fce6125704b40aa8449864a31d1062baec67'
  fn: nttManager()(address)
  is: '0x1e0fe9dd7256f0950c6c1b69d16235fa7756fa3a'
  says: the transceiver delivers to this manager
  for:
  - notes
- id: queued
  source: "0x069fcf6eff75ef8d6604fbb3f079358c832433bc"
  file: NttManager.sol
  line: 323
  has: _mintOrUnlockToRecipient(digest, queuedTransfer.recipient, queuedTransfer.amount, false);
  says: a transfer queued by the inbound rate limit is paid out later
  for:
  - notes
- id: t-verify
  source: '0x6f5cd5173a75fd7062e622f06d0f51561b6d4426'
  file: WormholeTransceiver.sol
  line: 148
  has: wormhole.parseAndVerifyVM(encodedMessage);
  says: the transceiver accepts a message only after the core bridge verifies it
  for:
  - what
  - evidence-2
- id: core-impl
  storage: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  says: the core bridge runs implementation 0x3c3d457f
  for:
  - evidence-2
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the core bridge recovers each guardian signature with ecrecover
  for:
  - what
  - evidence-2
  - justification
- id: gset
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: 7
  says: guardian set 7 is current
  for:
  - notes
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: 13
  says: a message needs 13 of the 19 guardians
  for:
  - what
  - evidence-2
- id: paused
  call: '0x1e0fe9dd7256f0950c6c1b69d16235fa7756fa3a'
  fn: isPaused()(bool)
  is: false
  says: the manager is not paused, so executeMsg can release tokens
  for:
  - what
  - notes
- id: gset-keys
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getGuardianSet(uint32)((address[],uint32))
  args:
  - 7
  is:
  - - '0x5893B5A76c3f739645648885bDCcC06cd70a3Cd3'
    - '0xfF6CB952589BDE862c25Ef4392132fb9D4A42157'
    - '0x114De8460193bdf3A2fCf81f86a09765F4762fD1'
    - '0x107A0086b32d7A0977926A205131d8731D39cbEB'
    - '0x8C82B2fd82FaeD2711d59AF0F2499D16e726f6b2'
    - '0x42579bFFbCF4276E290aB8E4C162bd4052b97970'
    - '0x938f104AEb5581293216ce97d771e0CB721221B1'
    - '0xF3ea0AD4FFB5a178AE4EBc21861651B25BdcbB91'
    - '0x9D16870160e703324D057c3361c34C5beFBa2c34'
    - '0x000aC0076727b35FBea2dAc28fEE5cCB0fEA768e'
    - '0xAF45Ced136b9D9e24903464AE889F5C8a723FC14'
    - '0xf93124b7c738843CBB89E864c862c38cddCccF95'
    - '0xD2CC37A4dc036a8D232b48f62cDD4731412f4890'
    - '0xDA798F6896A3331F64b48c12D1D57Fd9cbe70811'
    - '0xaE565927Bb8dB25CD8Bf3e7BB663D70023e4Ea78'
    - '0x3F851Ad586A47ceF8d04748f33ab0D71395f06b4'
    - '0x178e21ad2E77AE06711549CFBB1f9c7a9d8096e8'
    - '0x7899cEAB1DC961Dae9defDB7A4f521269a5448FC'
    - '0x61D9800f9FCb4160FB0C6cf3A0902592bAC2B434'
  - 0
  says: guardian set 7 holds 19 keys and does not expire
  for:
  - what
  - evidence-2
- id: set-transceiver
  source: "0x069fcf6eff75ef8d6604fbb3f079358c832433bc"
  file: ManagerBase.sol
  lines:
  - 361
  - 363
  has: function setTransceiver( address transceiver ) external onlyOwner {
  says: the owner can add a transceiver, such as a post-quantum one
  for:
  - action
- id: "fix-quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: "13"
  says: "any message that changes the check needs 13 of the 19 guardians"
  for:
  - justification
  - notes
- id: "owner-acts"
  source: "0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf"
  file: "src/wormhole/Governance.sol"
  line: 119
  has: "wormhole.parseAndVerifyVM(encodedVM);"
  says: "the manager's owner acts only after the Wormhole core verifies a guardian message"
  for:
  - justification
  - action
  - notes
- id: "impl-name"
  source: "0x069fcf6eff75ef8d6604fbb3f079358c832433bc"
  file: "NttManager.sol"
  line: 38
  has: "contract NttManager is"
  says: "the contract with the same code as its implementation is verified as NttManager"
  for:
  - name
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000e85782ecb9ef5657592a279b48302839b3b8acc00000000000000000000000000000000000000000000000000000000000000290000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004ab000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000005140000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000056100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001c59000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000020110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000213d000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000028a2000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000028f000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003869000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000038ee00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003b2300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003ba40000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000449f00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000004931000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000049a900000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000004a5900000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000004d920000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xd9378c8ca6c18c61be5df750c40da3ec8e9bdca70dcd0d6ed072ebcd9b44898b"
  says: "this contract's code, its 18 immutable words zeroed, hashes to this"
  for: [action, evidence-1, justification, notes, upgradeable, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000069fcf6eff75ef8d6604fbb3f079358c832433bc0000000000000000000000000000000000000000000000000000000000000290000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004ab000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000005140000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000056100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001c59000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000020110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000213d000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000028a2000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000028f000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003869000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000038ee00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003b2300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003ba40000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000449f00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000004931000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000049a900000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000004a5900000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000004d920000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xd9378c8ca6c18c61be5df750c40da3ec8e9bdca70dcd0d6ed072ebcd9b44898b"
  says: "so does the code of the contract the source lines are read at: the same code but for that"
  for: [action, evidence-1, justification, notes, upgradeable, what]
sources:
- who: "skylenet:T-01a26074-f07d-72b8-b09c-487647808bac"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: locking mode, threshold 1, one Wormhole transceiver, isPaused false; unlock line pays from the balance; gset-keys and quorum show 13 of 19 ECDSA guardians"
  claims: "0c756681dccacd81887762e89840c1573e3d34d7a8bba32a360c51fe7035b3e0"
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: locking mode, threshold 1, one Wormhole transceiver, isPaused false; unlock line pays from the balance; gset-keys and quorum show 13 of 19 ECDSA guardians"
  claims: "86c6ffab7ceb2f6da632cdc47d9489784fe7e3c4a98ab24c58b91ab4441495de"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 24 checks re-ran ok at block 26,600,000: locking-mode manager pays out on one Wormhole transceiver's guardian quorum; owner is governance 0x23fea551, which acts only on 13 of 19 guardians."
  claims: "e51a2aadbad46d41aa8c2f3fee2bc7adca3770e2b76964900f63f47603c4fad8"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH holds: contract.code is bytecode, Etherscan shows only a Similar Match, and the implementation code matches the verified NttManager twin once the 18 immutable words are zeroed."
  claims: "3845d0069e230ad6e60f781788620751c5c95ca7742a18653d2f99f3c7326e90"
related:
- wormhole-98f3c9e6-guardian-signatures
---

## What happens

This Wormhole NTT manager holds about 359,204 MORPHO locked for transfers to other chains and pays them out on a transfer message from its one Wormhole transceiver. Wormhole accepts a message 13 of its 19 guardians sign with ECDSA, so a quantum attacker who derives 13 keys can release them.

## Evidence

- The [manager](https://etherscan.io/address/0x069fcf6eff75ef8d6604fbb3f079358c832433bc#code) runs in locking mode and pays a recipient once one transceiver approves the transfer message.
- Its [transceiver](https://etherscan.io/address/0x6f5cd5173a75fd7062e622f06d0f51561b6d4426#code) accepts a message only after the [Wormhole core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers 13 of 19 guardian signatures with ECDSA.
- It holds about 359,204 [MORPHO](https://etherscan.io/token/0x58d97b57bb95320f9a05dc918aef65434969c2b2?a=0x1e0fe9dd7256f0950c6c1b69d16235fa7756fa3a).

## Reviewer notes

### Mechanism

The transceiver's receiveMessage calls wormhole.parseAndVerifyVM and delivers the payload to the manager, which records the attestation. getThreshold() is 1 and getTransceivers() lists only this transceiver, so one Wormhole message approves a transfer. executeMsg then calls _mintOrUnlockToRecipient, which in locking mode (getMode() 0) transfers the token from the manager's balance to the recipient in the message. Transfers above the inbound rate limit are queued and can be completed after the limit's duration, so the limit delays a drain but does not stop it. The core bridge accepts a message when signatures from 13 of the 19 current guardians recover with ecrecover; it is upgraded only by guardian messages (see its card). The manager's owner can upgrade it or add transceivers and raise the threshold, which is the fix once a post-quantum verifier exists.

### Checks

- eth_getCode at block 26,600,000: 209 bytes
- EIP-1967 implementation slot at block 26,600,000: 0xe85782ecb9ef5657592a279b48302839b3b8acc0
- EIP-1967 admin slot empty; the implementation's upgrade() is onlyOwner, so the owner upgrades it (check upgrade).
- executeMsg is whenNotPaused; isPaused() is false at the block, so the release path is open (check paused).
- Sourcify/Blockscout for 0x1e0fe9dd7256f0950c6c1b69d16235fa7756fa3a: verified, name ERC1967Proxy
- Etherscan shows source for 0xe85782ecb9ef5657592a279b48302839b3b8acc0 only as a Similar Match of 0x069fcf6eff75ef8d6604fbb3f079358c832433bc, which is verified. The two codes are the same but for immutable words (`same-code`, `same-code-twin`), so the source lines are read there.
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Found as an emitter of Wormhole messages on Ethereum in six 1,000-block windows of the core bridge's logs, between blocks 26,149,001 and 26,600,000; its transceiver's nttManager() names this address.
- The verifier itself is carded (wormhole-98f3c9e6); this entry covers a contract holding money behind it.
- The owner is Wormhole's governance contract 0x23fea551, which only runs calls that 13 of the 19 guardians sign. Rated HIGH (step 3; the owner's census session, 2026-12-26): more than ten independent guardians must act.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: checked for #1403 against verified source; added the reads of the guards, the guardian set and the names noted in Checks.
- 2026-12-26: MEDIUM to HIGH (the owner's census session, 2026-12-26): the owner acts only on what 13 of the 19 guardians sign.
- 2026-12-27: code facts corrected (#5760): the implementation has no verified source of its own. Nothing else changes.
