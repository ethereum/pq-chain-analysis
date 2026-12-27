---
id: nttmanager-2b6edb94-guardian-signatures
format: 2
title: BDXN NTT manager releases locked tokens on forgeable Wormhole guardian keys
status: confirmed
severity: MEDIUM
justification: Forged guardian signatures release the locked tokens; the owner can add a verifier once a post-quantum one exists.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x2b6edb94df814a95103373ffcad0e47f19edb96f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2b6edb94df814a95103373ffcad0e47f19edb96f#code
  proxy_of: "0x1ce9bb7b59a7d56858c14b319bc61cb3f881edc2"
  copies: 1
  family:
  upgradeable: 'yes'
  admin: "0x20a476941b9ee935b74af5a3d494bf3fb950531f"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Add a post-quantum transceiver and raise the threshold, once one exists, or move Wormhole to post-quantum guardian keys.
evidence_level: bytecode
checks:
- id: mode
  call: '0x2b6edb94df814a95103373ffcad0e47f19edb96f'
  fn: getMode()(uint8)
  is: 0
  says: 'the manager runs in locking mode: it pays out tokens it holds'
  for:
  - what
  - evidence-1
- id: token
  call: '0x2b6edb94df814a95103373ffcad0e47f19edb96f'
  fn: token()(address)
  is: '0xbdbdbdd0c22888e63cb9098ad6d68439197cb091'
  says: the manager's token is BDXN
  for:
  - what
  - evidence-3
- id: symbol
  call: '0xbdbdbdd0c22888e63cb9098ad6d68439197cb091'
  fn: symbol()(string)
  is: BDXN
  says: the token is BDXN
  for:
  - evidence-3
- id: balance
  call: '0xbdbdbdd0c22888e63cb9098ad6d68439197cb091'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2b6edb94df814a95103373ffcad0e47f19edb96f'
  is: 273408618510790800000000000
  says: the manager holds about 273.41 million BDXN
  for:
  - what
  - whose
  - evidence-3
- id: threshold
  call: '0x2b6edb94df814a95103373ffcad0e47f19edb96f'
  fn: getThreshold()(uint8)
  is: 1
  says: one transceiver's attestation approves a message
  for:
  - what
  - evidence-1
  - justification
- id: transceivers
  call: '0x2b6edb94df814a95103373ffcad0e47f19edb96f'
  fn: getTransceivers()(address[])
  is:
  - '0x7986ff196b09586d12a1d356442e19c67a5a88ae'
  says: its only transceiver is the Wormhole transceiver
  for:
  - what
  - evidence-1
- id: approved
  source: "0x28103bece9019b14d317ab166ddaa19daccb0f60"
  file: ManagerBase.sol
  line: 165
  has: if (!isMessageApproved(digest)) {
  says: a transfer runs only once the message is approved by enough transceivers
  for:
  - what
  - evidence-1
- id: unlock
  source: "0x28103bece9019b14d317ab166ddaa19daccb0f60"
  file: NttManager.sol
  line: 634
  has: IERC20(token).safeTransfer(recipient, untrimmedAmount);
  says: in locking mode the manager transfers the token it holds to the recipient
  for:
  - what
  - evidence-1
  - justification
- id: upgrade
  source: "0x28103bece9019b14d317ab166ddaa19daccb0f60"
  file: ManagerBase.sol
  lines:
  - 323
  - 325
  has: function upgrade( address newImplementation ) external onlyOwner {
  says: the owner can upgrade the manager
  for:
  - upgradeable
  - notes
- id: owner
  call: '0x2b6edb94df814a95103373ffcad0e47f19edb96f'
  fn: owner()(address)
  is: '0x20a476941b9ee935b74af5a3d494bf3fb950531f'
  says: the manager's owner is 0x20a47694, who can upgrade and reconfigure it
  for:
  - action
  - admin
  - notes
- id: t-core
  call: '0x7986ff196b09586d12a1d356442e19c67a5a88ae'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the transceiver verifies messages with Wormhole's core bridge
  for:
  - what
  - evidence-2
- id: t-mgr
  call: '0x7986ff196b09586d12a1d356442e19c67a5a88ae'
  fn: nttManager()(address)
  is: '0x2b6edb94df814a95103373ffcad0e47f19edb96f'
  says: the transceiver delivers to this manager
  for:
  - notes
- id: queued
  source: "0x28103bece9019b14d317ab166ddaa19daccb0f60"
  file: NttManager.sol
  line: 320
  has: _mintOrUnlockToRecipient(digest, queuedTransfer.recipient, queuedTransfer.amount, false);
  says: a transfer queued by the inbound rate limit is paid out later
  for:
  - notes
- id: t-verify
  source: '0xaedc44628adb970ce3913b2ffe373531fb17def8'
  file: WormholeTransceiver.sol
  line: 250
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
  call: '0x2b6edb94df814a95103373ffcad0e47f19edb96f'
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
  source: "0x28103bece9019b14d317ab166ddaa19daccb0f60"
  file: ManagerBase.sol
  lines:
  - 353
  - 355
  has: function setTransceiver( address transceiver ) external onlyOwner {
  says: the owner can add a transceiver, such as a post-quantum one
  for:
  - action
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000001ce9bb7b59a7d56858c14b319bc61cb3f881edc2000000000000000000000000000000000000000000000000000000000000028d0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000050f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000055b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000284400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002f0e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000039bf00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003af600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003d3f00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003ff5000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000043d20000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xfecbea25946807000bfeef851c494316e07e00e07eccf243c0ffd1835543b480"
  says: "this contract's code, its 10 immutable words zeroed, hashes to this"
  for: [action, evidence-1, justification, notes, upgradeable, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x00000000000000000000000028103bece9019b14d317ab166ddaa19daccb0f60000000000000000000000000000000000000000000000000000000000000028d0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000050f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000055b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000284400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002f0e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000039bf00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003af600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003d3f00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003ff5000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000043d20000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xfecbea25946807000bfeef851c494316e07e00e07eccf243c0ffd1835543b480"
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
  claims: "09be20055953052ef69827445514bb608bc820064aa64bf2ebb72083716a9355"
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: locking mode, threshold 1, one Wormhole transceiver, isPaused false; unlock line pays from the balance; gset-keys and quorum show 13 of 19 ECDSA guardians"
  claims: "520ee550bcf6a63f4e903beea262ff0c324ffe7607e893b4a08cdd807b0fb11c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code facts corrected: this code has no verified source of its own. The hashes match the verified twin the source lines are read at; the issue, rating and other claims hold as the checks show."
  claims: "b5e2f8f3280a22c1635a4af54db2b2b319ae7336a4570da670b154fd960176f7"
related:
- wormhole-98f3c9e6-guardian-signatures
---

## What happens

This Wormhole NTT manager holds about 273.41 million BDXN locked for transfers to other chains and pays them out on a transfer message from its one Wormhole transceiver. Wormhole accepts a message 13 of its 19 guardians sign with ECDSA, so a quantum attacker who derives 13 keys can release them.

## Evidence

- The [manager](https://etherscan.io/address/0x28103bece9019b14d317ab166ddaa19daccb0f60#code) runs in locking mode and pays a recipient once one transceiver approves the transfer message.
- Its [transceiver](https://etherscan.io/address/0xaedc44628adb970ce3913b2ffe373531fb17def8#code) accepts a message only after the [Wormhole core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers 13 of 19 guardian signatures with ECDSA.
- It holds about 273.41 million [BDXN](https://etherscan.io/token/0xbdbdbdd0c22888e63cb9098ad6d68439197cb091?a=0x2b6edb94df814a95103373ffcad0e47f19edb96f).

## Reviewer notes

### Mechanism

The transceiver's receiveMessage calls wormhole.parseAndVerifyVM and delivers the payload to the manager, which records the attestation. getThreshold() is 1 and getTransceivers() lists only this transceiver, so one Wormhole message approves a transfer. executeMsg then calls _mintOrUnlockToRecipient, which in locking mode (getMode() 0) transfers the token from the manager's balance to the recipient in the message. Transfers above the inbound rate limit are queued and can be completed after the limit's duration, so the limit delays a drain but does not stop it. The core bridge accepts a message when signatures from 13 of the 19 current guardians recover with ecrecover; it is upgraded only by guardian messages (see its card). The manager's owner can upgrade it or add transceivers and raise the threshold, which is the fix once a post-quantum verifier exists.

### Checks

- eth_getCode at block 26,600,000: 130 bytes
- EIP-1967 implementation slot at block 26,600,000: 0x1ce9bb7b59a7d56858c14b319bc61cb3f881edc2
- EIP-1967 admin slot empty; the implementation's upgrade() is onlyOwner, so the owner upgrades it (check upgrade).
- executeMsg is whenNotPaused; isPaused() is false at the block, so the release path is open (check paused).
- Sourcify/Blockscout for 0x2b6edb94df814a95103373ffcad0e47f19edb96f: verified, name ERC1967Proxy
- Etherscan shows source for 0x1ce9bb7b59a7d56858c14b319bc61cb3f881edc2 only as a Similar Match of 0x28103bece9019b14d317ab166ddaa19daccb0f60, which is verified. The two codes are the same but for immutable words (`same-code`, `same-code-twin`), so the source lines are read there.
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Found as an emitter of Wormhole messages on Ethereum in six 1,000-block windows of the core bridge's logs, between blocks 26,149,001 and 26,600,000; its transceiver's nttManager() names this address.
- The verifier itself is carded (wormhole-98f3c9e6); this entry covers a contract holding money behind it.
- Rated MEDIUM like the LayerZero lockbox adapters: the owner's setting is the fix, but it needs a post-quantum verifier that does not exist yet.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: checked for #1403 against verified source; added the reads of the guards, the guardian set and the names noted in Checks.
- 2026-12-27: code facts corrected (#5760): the implementation has no verified source of its own. Nothing else changes.
