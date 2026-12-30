---
id: walletsimple-999d6bbd-owner-ecdsa-keys
format: 2
title: "A quantum attacker with two signer keys empties this 2-of-3 wallet"
status: candidate
severity: CRITICAL
justification: "Two forged keys take everything; nobody can change the signers, and it isn't shown whose money it is."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x999d6bbd1dd57e23ffde246fb2ca7afd5b36ac37"
  name: "WalletSimple"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x999d6bbd1dd57e23ffde246fb2ca7afd5b36ac37#code
  proxy_of: "0xe5dcdc13b628c2df813db1080367e929c1507ca0"
  copies: 4415
  family: '0xc3155d0082ab3efe91a75f7d99b0163c09ca274501ebb62b48bddd7af0e844bd'
  upgradeable: "no"
  admin:
value:
  usd: 791657
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the signers move the money to a wallet that checks post-quantum signatures, before a quantum computer can forge theirs."
evidence_level: executed
checks:
- id: fixed-signers
  source: '0xe5dcdc13b628c2df813db1080367e929c1507ca0'
  file: contracts/WalletSimple.sol
  line: 82
  has: signers[allowedSigners[i]] = true;
  says: init stores the three signers
  for:
  - evidence-3
  - justification
  - what
- id: init-once
  source: '0xe5dcdc13b628c2df813db1080367e929c1507ca0'
  file: contracts/WalletSimple.sol
  line: 145
  has: require(!initialized, 'Contract already initialized');
  says: init runs once; no other function writes the signers
  for:
  - evidence-3
  - justification
  - what
- id: initialized
  call: '0x999d6bbd1dd57e23ffde246fb2ca7afd5b36ac37'
  fn: initialized()(bool)
  is: 'true'
  says: init has run here
  for:
  - evidence-3
- id: onlysigner
  source: '0xe5dcdc13b628c2df813db1080367e929c1507ca0'
  file: contracts/WalletSimple.sol
  line: 137
  has: require(isSigner(msg.sender), 'Non-signer in onlySigner method');
  says: sendMultiSig requires the caller to be a signer
  for:
  - what
  - evidence-1
- id: ecdsa
  source: '0xe5dcdc13b628c2df813db1080367e929c1507ca0'
  file: contracts/WalletSimple.sol
  line: 546
  has: return ecrecover(operationHash, v, r, s);
  says: the second signer is recovered with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: other-signer
  source: '0xe5dcdc13b628c2df813db1080367e929c1507ca0'
  file: contracts/WalletSimple.sol
  line: 449
  has: require(isSigner(otherSigner), 'Invalid signer');
  says: the recovered address must be a signer
  for:
  - evidence-1
- id: notself
  source: '0xe5dcdc13b628c2df813db1080367e929c1507ca0'
  file: contracts/WalletSimple.sol
  line: 451
  has: require(otherSigner != msg.sender, 'Signers cannot be equal');
  says: the recovered signer must differ from the caller
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xe5dcdc13b628c2df813db1080367e929c1507ca0'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: signer-1
  call: '0x999d6bbd1dd57e23ffde246fb2ca7afd5b36ac37'
  fn: isSigner(address)(bool)
  args:
  - '0x9c1234d89177e9975b0ab7b0827c1c96ef4631c9'
  is: 'true'
  says: signer 1 of three, set by init
  for:
  - what
- id: signer-2
  call: '0x999d6bbd1dd57e23ffde246fb2ca7afd5b36ac37'
  fn: isSigner(address)(bool)
  args:
  - '0x84d8936c031d3fdc139c7f6cced22fe3ca3a4a64'
  is: 'true'
  says: signer 2 of three, set by init
  for:
  - what
- id: signer-3
  call: '0x999d6bbd1dd57e23ffde246fb2ca7afd5b36ac37'
  fn: isSigner(address)(bool)
  args:
  - '0x106c7e0b17498e6d6c4aeb40fc83ecb210e68c89'
  is: 'true'
  says: signer 3 of three, set by init
  for:
  - what
- id: held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x999d6bbd1dd57e23ffde246fb2ca7afd5b36ac37"]
  is: 503000000000000000000
  says: "the wallet's ETH, 18 decimals"
  for: [evidence-2]
- id: taken
  call: "0x8ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
  data: "0x00000000"
  override:
    "0x8ae9809fc61b3260a133cf9a45a61ad01cf0e91a":
      code: "0x62000164620000715f395f5f620001645f5f73999d6bbd1dd57e23ffde246fb2ca7afd5b36ac375af162000035573d5f5f3e3d5ffd5b62000024620001d55f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af16200006c573d5f5f3e3d5ffd5b60205ff33912521500000000000000000000000000000000000000000000000000000000000a77ad00000000000000000000000000000000000000000000001b4486fafde57c000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000006b33136b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041abb75e2a5542a1ab2ba64eb9dc7a39e73be292485f682294096906cd0bf8fc8d63e6aaba4ec97032fe4ffe9d405931ea16624046d977604646e7f4a41ede53661b000000000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ad"
    "0x999d6bbd1dd57e23ffde246fb2ca7afd5b36ac37":
      stateDiff:
        "0x82a3ab258626feea2dde11f4623ba83f8ea125ccfa4850dba05a4719a41db208": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xef315bd0c78255fc0916f950d4a31eae9471cc89204c32d46ed24ce620c8101b": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x00000000000000000000000000000000000000000000001b4486fafde57c0000"
  says: "with two test keys listed as signers, their signatures send the wallet's whole ETH to the attacker"
  for: [what, evidence-2, justification, action]
- id: one-short
  call: "0x8ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
  data: "0x00000000"
  override:
    "0x8ae9809fc61b3260a133cf9a45a61ad01cf0e91a":
      code: "0x62000164620000715f395f5f620001645f5f73999d6bbd1dd57e23ffde246fb2ca7afd5b36ac375af162000035573d5f5f3e3d5ffd5b62000024620001d55f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af16200006c573d5f5f3e3d5ffd5b60205ff33912521500000000000000000000000000000000000000000000000000000000000a77ad00000000000000000000000000000000000000000000001b4486fafde57c000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000006b33136b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004188d47c4ca00ce3106ff1c9d0e277a30d7e713164d14b2a4cbf900360252404da1030092eecc1e0582098230420b6d3d9bf7fe579216f65985a0f3440c9e71be11c000000000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ad"
    "0x999d6bbd1dd57e23ffde246fb2ca7afd5b36ac37":
      stateDiff:
        "0x82a3ab258626feea2dde11f4623ba83f8ea125ccfa4850dba05a4719a41db208": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xef315bd0c78255fc0916f950d4a31eae9471cc89204c32d46ed24ce620c8101b": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one signature fewer the payment is refused"
  for: [evidence-2]
- id: same-twice
  call: "0x8ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
  data: "0x00000000"
  override:
    "0x8ae9809fc61b3260a133cf9a45a61ad01cf0e91a":
      code: "0x62000164620000715f395f5f620001645f5f73999d6bbd1dd57e23ffde246fb2ca7afd5b36ac375af162000035573d5f5f3e3d5ffd5b62000024620001d55f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af16200006c573d5f5f3e3d5ffd5b60205ff33912521500000000000000000000000000000000000000000000000000000000000a77ad00000000000000000000000000000000000000000000001b4486fafde57c000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000006b33136b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004188d47c4ca00ce3106ff1c9d0e277a30d7e713164d14b2a4cbf900360252404da1030092eecc1e0582098230420b6d3d9bf7fe579216f65985a0f3440c9e71be11c000000000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ad"
    "0x999d6bbd1dd57e23ffde246fb2ca7afd5b36ac37":
      stateDiff:
        "0x82a3ab258626feea2dde11f4623ba83f8ea125ccfa4850dba05a4719a41db208": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "one signature given twice does not count as two"
  for: [notes]
- id: not-listed
  call: "0x8ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
  data: "0x00000000"
  override:
    "0x8ae9809fc61b3260a133cf9a45a61ad01cf0e91a":
      code: "0x62000164620000715f395f5f620001645f5f73999d6bbd1dd57e23ffde246fb2ca7afd5b36ac375af162000035573d5f5f3e3d5ffd5b62000024620001d55f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af16200006c573d5f5f3e3d5ffd5b60205ff33912521500000000000000000000000000000000000000000000000000000000000a77ad00000000000000000000000000000000000000000000001b4486fafde57c000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000006b33136b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041abb75e2a5542a1ab2ba64eb9dc7a39e73be292485f682294096906cd0bf8fc8d63e6aaba4ec97032fe4ffe9d405931ea16624046d977604646e7f4a41ede53661b000000000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ad"
  reverts: true
  says: "without the test keys on the list, the same call is refused"
  for: [notes]
- id: clone
  bytecode: "0x999d6bbd1dd57e23ffde246fb2ca7afd5b36ac37"
  has: "363d3d373d3d3d363d73e5dcdc13b628c2df813db1080367e929c1507ca05af43d82803e903d91602b57fd5bf3"
  says: "the wallet is a clone whose whole code passes each call to one fixed address"
  for: [justification, notes]
- id: impl-no-upgrade-to
  selector: "0xe5dcdc13b628c2df813db1080367e929c1507ca0"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code it runs has no upgradeTo function"
  for: [justification, notes]
- id: impl-no-upgrade-call
  selector: "0xe5dcdc13b628c2df813db1080367e929c1507ca0"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code it runs has no upgradeToAndCall function"
  for: [justification, notes]
- id: impl-no-owner
  selector: "0xe5dcdc13b628c2df813db1080367e929c1507ca0"
  fn: "owner()"
  absent: true
  says: "the code it runs has no owner function"
  for: [justification, notes]
- id: impl-no-delegatecall
  bytecode: "0xe5dcdc13b628c2df813db1080367e929c1507ca0"
  has: "5af4"
  absent: true
  says: "the code it runs never hands a call over to other code (no GAS, DELEGATECALL in it)"
  for: [justification, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews: []
related: [walletsimple-999d6bbd-wallets-fixed-signers]
---

## What happens

This BitGo wallet pays out when one of its three signers calls it with a second signer's ECDSA signature. No function changes the signers. A quantum attacker who recovers two of the keys sends its 503 ETH to itself.

## Evidence

- [sendMultiSig](https://etherscan.io/address/0xe5dcdc13b628c2df813db1080367e929c1507ca0#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.
- In a simulation, two test keys send all 503.00 ETH of [the wallet](https://etherscan.io/address/0x999d6bbd1dd57e23ffde246fb2ca7afd5b36ac37) to the attacker; with one signature fewer it fails.
- [init](https://etherscan.io/address/0xe5dcdc13b628c2df813db1080367e929c1507ca0#code) stores the three signers and runs once; no other function writes them.

## Reviewer notes

### Mechanism

sendMultiSig (WalletSimple.sol 181) hashes the word ETHER, the recipient, the amount, the data, an expiry and a sequence number, recovers the signer (546), and requires it to be listed and different from the caller. The attacker needs one key to send the transaction and one to sign. sendMultiSigToken and sendMultiSigBatch check the same way.

Nothing changes the signers, and the wallet is a clone of fixed code. Rated CRITICAL (exposure rubric, step 4): the one thing left to the signers is to pay the money out, and that is a fix only if the money is theirs, which nothing shows.

### Checks

- eth_getCode at block 26,732,540: 45 bytes
- EIP-1167 clone of 0xe5dcdc13b628c2df813db1080367e929c1507ca0 (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,732,540: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x999d6bbd1dd57e23ffde246fb2ca7afd5b36ac37: not verified; Etherscan shows only a Similar Match of 0x63863008d18b5bc4bcde71c092a1591cd1ab731d, a lead
- Sourcify for 0xe5dcdc13b628c2df813db1080367e929c1507ca0: verified, name WalletSimple
- value at block 26,732,540: 503.00 ETH + 0 priced tokens = $791,657

### Questions

Is the money the signers' own, or deposits of other people? The chain does not show it. A check that shows it is the signers' own makes the card MEDIUM.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
- 2026-12-29: MEDIUM to CRITICAL: `whose` is open and nobody can change the signers, so step 4 decides (the census on #6482, 2026-12-29 17:20).
- 2026-12-29: checks for no owner and no upgrade.
