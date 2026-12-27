---
id: contract-74f09cb3-pyth-wormhole-receiver
format: 2
title: Pyth Lazer Wormhole receiver trusts a 19-key ECDSA guardian quorum
status: candidate
severity: HIGH
justification: "Its code cannot change; its executor moves to another receiver only on a message 13 of 19 guardians sign."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x74f09cb3c7e2a01865f424fd14f6dc9a14e3e94e'
  name: ReceiverImplementation
  code: verified
  code_url: https://etherscan.io/address/0x87047526937246727e4869c5f76a347160e08672#code
  proxy_of: '0x87047526937246727e4869c5f76a347160e08672'
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 382
impact: funds-loss
action: Upgrade the Pyth executor 0xccd7e24e to a post-quantum receiver, via a guardian-signed message, before a
  quantum computer exists.
evidence_level: source
checks:
- id: impl
  storage: '0x74f09cb3c7e2a01865f424fd14f6dc9a14e3e94e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000087047526937246727e4869c5f76a347160e08672'
  says: the proxy runs 0x87047526
  for:
  - what
- id: admin
  storage: '0x74f09cb3c7e2a01865f424fd14f6dc9a14e3e94e'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no EIP-1967 admin
  for:
  - justification
- id: src-parseverify
  source: '0x87047526937246727e4869c5f76a347160e08672'
  file: contracts/wormhole-receiver/ReceiverMessages.sol
  line: 21
  has: function parseAndVerifyVM(
  says: the verified source has parseAndVerifyVM, which parses and verifies VAAs
  for:
  - evidence-1
  - what
- id: src-verifysigs
  source: '0x87047526937246727e4869c5f76a347160e08672'
  file: contracts/wormhole-receiver/ReceiverMessages.sol
  line: 273
  has: function verifySignatures(
  says: the verified source has verifySignatures, which checks guardian signatures against a set
  for:
  - evidence-1
  - what
- id: src-quorum
  source: '0x87047526937246727e4869c5f76a347160e08672'
  file: contracts/wormhole-receiver/ReceiverMessages.sol
  line: 140
  has: 'return (vm, false, "no quorum");'
  says: the code returns 'no quorum' when too few guardian signatures
  for:
  - what
- id: src-rotate
  source: '0x87047526937246727e4869c5f76a347160e08672'
  file: contracts/wormhole-receiver/ReceiverGovernance.sol
  lines:
  - 32
  - 36
  has: function submitNewGuardianSet(bytes memory _vm) public { ReceiverStructs.VM memory vm = parseVM(_vm); (bool isValid, string memory reason) = verifyGovernanceVM(vm); require(isValid, reason);
  says: the guardian set is replaced only from a VAA the governance path verifies
  for:
  - evidence-1
  - justification
  - what
- id: no-upgrade
  selector: '0x87047526937246727e4869c5f76a347160e08672'
  fn: upgradeTo(address)
  absent: true
  says: no upgradeTo
  for:
  - evidence-1
  - justification
- id: no-uups
  selector: '0x87047526937246727e4869c5f76a347160e08672'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: no upgradeToAndCall
  for:
  - justification
- id: no-cu
  selector: '0x87047526937246727e4869c5f76a347160e08672'
  fn: submitContractUpgrade(bytes)
  absent: true
  says: no governance upgrade
  for:
  - justification
- id: idx
  call: '0x74f09cb3c7e2a01865f424fd14f6dc9a14e3e94e'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: '7'
  says: current guardian set is 7
  for:
  - what
- id: set7
  call: '0x74f09cb3c7e2a01865f424fd14f6dc9a14e3e94e'
  data: '0xf951975a0000000000000000000000000000000000000000000000000000000000000007'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000130000000000000000000000005893b5a76c3f739645648885bdccc06cd70a3cd3000000000000000000000000ff6cb952589bde862c25ef4392132fb9d4a42157000000000000000000000000114de8460193bdf3a2fcf81f86a09765f4762fd1000000000000000000000000107a0086b32d7a0977926a205131d8731d39cbeb0000000000000000000000008c82b2fd82faed2711d59af0f2499d16e726f6b200000000000000000000000042579bffbcf4276e290ab8e4c162bd4052b97970000000000000000000000000938f104aeb5581293216ce97d771e0cb721221b1000000000000000000000000f3ea0ad4ffb5a178ae4ebc21861651b25bdcbb910000000000000000000000009d16870160e703324d057c3361c34c5befba2c34000000000000000000000000000ac0076727b35fbea2dac28fee5ccb0fea768e000000000000000000000000af45ced136b9d9e24903464ae889f5c8a723fc14000000000000000000000000f93124b7c738843cbb89e864c862c38cddcccf95000000000000000000000000d2cc37a4dc036a8d232b48f62cdd4731412f4890000000000000000000000000da798f6896a3331f64b48c12d1d57fd9cbe70811000000000000000000000000ae565927bb8db25cd8bf3e7bb663d70023e4ea780000000000000000000000003f851ad586a47cef8d04748f33ab0d71395f06b4000000000000000000000000178e21ad2e77ae06711549cfbb1f9c7a9d8096e80000000000000000000000007899ceab1dc961dae9defdb7a4f521269a5448fc00000000000000000000000061d9800f9fcb4160fb0c6cf3a0902592bac2b434'
  says: set 7 holds 19 guardian keys and no expiry
  for:
  - what
- id: gov-chain
  call: '0x74f09cb3c7e2a01865f424fd14f6dc9a14e3e94e'
  fn: governanceChainId()(uint16)
  is: '1'
  says: governance VAAs come from chain 1
  for:
  - notes
- id: gov-addr
  call: '0x74f09cb3c7e2a01865f424fd14f6dc9a14e3e94e'
  fn: governanceContract()(bytes32)
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: governance emitter is 0x...04
  for:
  - notes
- id: no-slot
  bytecode: '0x87047526937246727e4869c5f76a347160e08672'
  has: 360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc
  absent: true
  says: the implementation never touches the EIP-1967 slot
  for:
  - justification
- id: set6
  call: '0x74f09cb3c7e2a01865f424fd14f6dc9a14e3e94e'
  data: '0xf951975a0000000000000000000000000000000000000000000000000000000000000006'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000006a3e53f300000000000000000000000000000000000000000000000000000000000000130000000000000000000000005893b5a76c3f739645648885bdccc06cd70a3cd3000000000000000000000000ff6cb952589bde862c25ef4392132fb9d4a42157000000000000000000000000114de8460193bdf3a2fcf81f86a09765f4762fd1000000000000000000000000107a0086b32d7a0977926a205131d8731d39cbeb0000000000000000000000008c82b2fd82faed2711d59af0f2499d16e726f6b200000000000000000000000042579bffbcf4276e290ab8e4c162bd4052b97970000000000000000000000000938f104aeb5581293216ce97d771e0cb721221b100000000000000000000000018e41674ccf26329cd111406c1d05c6c80b23edc0000000000000000000000009d16870160e703324d057c3361c34c5befba2c34000000000000000000000000000ac0076727b35fbea2dac28fee5ccb0fea768e000000000000000000000000af45ced136b9d9e24903464ae889f5c8a723fc14000000000000000000000000f93124b7c738843cbb89e864c862c38cddcccf95000000000000000000000000d2cc37a4dc036a8d232b48f62cdd4731412f4890000000000000000000000000da798f6896a3331f64b48c12d1d57fd9cbe70811000000000000000000000000d1f64e26238811de5553c40f64af41ee1b6057cc0000000000000000000000003f851ad586a47cef8d04748f33ab0d71395f06b4000000000000000000000000178e21ad2e77ae06711549cfbb1f9c7a9d8096e80000000000000000000000007899ceab1dc961dae9defdb7a4f521269a5448fc0000000000000000000000006fbebc898f403e4773e95feb15e80c9a99c8348d'
  says: set 6 expiry 0x6a3e53f3, before the block's timestamp
  for:
  - notes
- id: ex-wh
  storage: '0xccd7e24e71ba746cbc758c39cbab11f4e0dfc46f'
  slot: '0xfb'
  is: '0x00010002000000000000043574f09cb3c7e2a01865f424fd14f6dc9a14e3e94e'
  says: Pyth executor stores this receiver as its Wormhole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ex-owner
  call: '0xccd7e24e71ba746cbc758c39cbab11f4e0dfc46f'
  data: '0x8da5cb5b'
  is: '0x000000000000000000000000ccd7e24e71ba746cbc758c39cbab11f4e0dfc46f'
  says: executor owns itself
  for:
  - action
  - justification
  - what
- id: ex-up
  selector: '0x395921b642ba511d421ae834fef56ac886735ca2'
  fn: upgradeTo(address)
  says: executor implementation can be upgraded
  for:
  - action
  - justification
- id: lz-owner
  call: '0xacea761c27a909d4d3895128ebe6370fde2df481'
  data: '0x8da5cb5b'
  is: '0x000000000000000000000000ccd7e24e71ba746cbc758c39cbab11f4e0dfc46f'
  says: PythLazer's owner is the executor
  for:
  - evidence-2
  - what
- id: lz-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xacea761c27a909d4d3895128ebe6370fde2df481'
  is: '59200'
  says: PythLazer holds 59,200 wei
  for:
  - notes
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode), for 0x74f09cb3
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review17 (PythLazer source, bytecode selectors, on-chain reads, Blockscout internal calls)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: r-74f09cb3-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: Quantum exposure (PQ-5): every message needs a quorum of the 19 current Wormhole guardian ECDSA keys
    after version, guardian-set, expiry and ordering checks; new guardians come only by a message the current set
    signs; no upgrade, admin or pause, so the fix is a new receiver users move to: MEDIUM. A forged message reaches
    the Pyth executor 0xccd7e24e and through it PythLazer 0xacea761c; the executor can switch receivers only through
    a guardian-signed message checked here. Impact funds-loss is not backed by a check; who reads Lazer prices stays
    a question (candidate). Kept MEDIUM. The first refuter''s objections were applied; a second round agreed.'
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok: the verified source has the VAA parse, the 19-key quorum check and the guardian-set rotation, no upgrade path exists here, and the executor stores this receiver and owns PythLazer."
  claims: "7600c23ae6405f723e3aaf9abbcd71ecdb651aef0d1487ec646955bc107a8436"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 20 checks re-ran ok at block 26,438,999: parseAndVerifyVM needs a guardian ECDSA quorum of the 19 keys; no upgrade path, and the executor it serves moves only on a guardian-signed message."
  claims: "1f325ca6ad4b66d7aa2d48781941f40433c49886d29f381d7087a9e9bc25ac2e"
related: []
---

## What happens

This proxy verifies Wormhole messages by recovering guardian ECDSA signatures and requiring a quorum of its 19 current keys. The Pyth executor 0xccd7e24e trusts it; the executor owns itself and PythLazer. Forged guardian keys let anyone run the executor, take PythLazer and its prices.

## Evidence

- [Implementation's verified source](https://etherscan.io/address/0x87047526937246727e4869c5f76a347160e08672#code) has parseAndVerifyVM, verifySignatures and submitNewGuardianSet, and no upgrade function.
- [Executor](https://etherscan.io/address/0xccd7e24e71ba746cbc758c39cbab11f4e0dfc46f) stores this receiver and owns [PythLazer](https://etherscan.io/address/0xacea761c27a909d4d3895128ebe6370fde2df481).

## Reviewer notes

### Mechanism

The ERC1967 proxy (admin slot zero) delegates to 0x87047526 (ReceiverImplementation.sol, verified on Etherscan). parseAndVerifyVM (0xc0fd8bde) parses a VAA: gates before the signature check are the version byte (1), the guardian set index read from the VAA, which must exist and be the current set (7) or an unexpired older one (sets 0-6 expired before the block), signature indexes ascending, and a quorum ('no quorum'). It then ecrecovers each signature and compares it with the set's keys. submitNewGuardianSet (0x6606b4e0) installs a new set only from a VAA signed by the current set and emitted by the governance chain 1 and contract 0x...04. Neither proxy nor implementation has upgradeTo, upgradeToAndCall or submitContractUpgrade, so the ECDSA scheme cannot change here. The executor 0xccd7e24e stores this receiver (slot 0xfb), owns itself (UUPS upgradeTo) and owns PythLazer 0xacea761c, which can upgrade and add trusted signers; so a forged VAA takes PythLazer, and the executor can only be repointed by a VAA this receiver accepts. Rated HIGH (step 3; the owner's census session, 2026-12-26): only a message signed by 13 of the 19 independent guardians can fix it, and more than ten is many.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A pause or owner: the implementation has no owner() or pause() selector and the proxy's admin slot is zero.
- Ruled out: Rotating guardians: the new set is still ECDSA keys.
- Ruled out: Funds held: PythLazer holds 59,200 wei; any loss falls on contracts that read Lazer prices, which no check names.

### Questions

- Which contracts read PythLazer 0xacea761c prices and what do they hold? That is whose money a forged guardian quorum reaches.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: the implementation's code re-read as verified source (Routescan); bytecode and selector checks replaced with source checks.
- 2026-12-26: MEDIUM to HIGH (the owner's census session, 2026-12-26): only 13 of the 19 guardians together can sign the fix.
