---
id: dssvestmintable-fc0465c1-trusted-forwarder-ecdsa-only
format: 2
title: A forged relayed request can move a vesting award to another account
status: confirmed
severity: HIGH
justification: Its forwarder is fixed and accepts ECDSA only, and the clone cannot be upgraded, so award holders stay exposed.
category: quantum-exposure
pattern: PQ-1
study: null
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc0465c1452564d225725f9e362481e788671399'
  name: DssVestMintable
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xfc0465c1452564d225725f9e362481e788671399#code
  proxy_of: '0xde2b84fcae56a0bebc94b1daced90c3b9043161b'
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Deploy a vesting contract whose forwarder accepts post-quantum account signatures, and re-create the awards there.
evidence_level: source
primitive: ecrecover
checks:
- id: fwd-recover
  source: '0xaa3e82b4c4093b4ba13cb5714382c99adbf750ca'
  file: /Users/dror/IdeaProjects/depl/gsn/packages/contracts/src/forwarder/Forwarder.sol
  line: 139
  has: digest.recover(sig) == req.from
  says: the forwarder accepts a request only if the ECDSA signer is the named user
  for: &id001
  - what
  - evidence-1
  - justification
- id: fwd-append
  source: '0xaa3e82b4c4093b4ba13cb5714382c99adbf750ca'
  file: /Users/dror/IdeaProjects/depl/gsn/packages/contracts/src/forwarder/Forwarder.sol
  line: 67
  has: abi.encodePacked(req.data, req.from)
  says: the forwarder appends the named user to the call it makes
  for:
  - what
  - notes
- id: fwd-no1271
  bytecode: '0xaa3e82b4c4093b4ba13cb5714382c99adbf750ca'
  has: 1626ba7e
  absent: true
  says: the forwarder code has no ERC-1271 isValidSignature selector
  for: *id001
- id: trusts
  call: '0xfc0465c1452564d225725f9e362481e788671399'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0xaa3e82b4c4093b4ba13cb5714382c99adbf750ca'
  is: true
  says: this contract trusts the forwarder at the block
  for:
  - what
  - evidence-2
  - justification
- id: immut
  source: '0xde2b84fcae56a0bebc94b1daced90c3b9043161b'
  file: node_modules/@openzeppelin/contracts/metatx/ERC2771Context.sol
  line: 13
  has: address private immutable _trustedForwarder;
  says: the trusted forwarder is an immutable of the code
  for:
  - what
  - justification
  - action
- id: move
  source: '0xde2b84fcae56a0bebc94b1daced90c3b9043161b'
  file: src/DssVest.sol
  line: 493
  has: require(awards[_id].usr == _msgSender(), "DssVest/only-user-can-move");
  says: an award's user moves it, as read from the forwarder context
  for:
  - what
  - evidence-2
- id: gem
  call: '0xfc0465c1452564d225725f9e362481e788671399'
  fn: gem()(address)
  is: '0x4769734b013ce356515b3bf68335482c0ad33d75'
  says: the vested token is the GSN-relayed token 0x4769734b
  for:
  - notes
- id: awards
  call: '0xfc0465c1452564d225725f9e362481e788671399'
  fn: ids()(uint256)
  is: 5
  says: five awards were created in this clone
  for:
  - what
  - notes
- id: award-open
  call: '0xfc0465c1452564d225725f9e362481e788671399'
  fn: valid(uint256)(bool)
  args:
  - 5
  is: true
  says: award 5 is not fully paid at the block
  for:
  - what
- id: mint-allowance
  call: '0x4769734b013ce356515b3bf68335482c0ad33d75'
  fn: mintingAllowance(address)(uint256)
  args:
  - '0xfc0465c1452564d225725f9e362481e788671399'
  is: 1382619249679639802926
  says: the gem still lets this clone mint more than its awards have left
  for:
  - notes
sources:
- who: casparschwa:T-01a268eb-ba10-75f8-b695-d88751bb149e (Claude)
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a27845-2200-7671-9db0-680f57e4bd19, DeepSeek"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The GSN forwarder recovers the ECDSA signer and appends it; move hands an award to any address, five awards exist and award 5 is not fully paid."
  claims: "cec55a04edfe0a26bb25350edc5190898446f48a4d790b9af05ad773b759d689"
- who: "skylenet:T-01a27845-2200-7671-9db0-680f57e4bd19, DeepSeek"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The GSN forwarder recovers the ECDSA signer and appends it; move hands an award to any address, five awards exist and award 5 is not fully paid."
  claims: "dd9f18c85fb333851b362cc8b42460c7591b05f12be14d40d00aa61bb7476844"
related:
- forwarder-aa3e82b4-signed-shortcut-lost
---

## What happens

This vesting contract lets an award's user move the award to another address, and takes that user as the sender its forwarder appends. Five awards exist and four are not fully paid at the block. The forwarder accepts ECDSA only, so a forged key can take an award. The forwarder is fixed in the code.

## Evidence

- [The forwarder](https://etherscan.io/address/0xaa3e82b4c4093b4ba13cb5714382c99adbf750ca#code) accepts a request only when the ECDSA signer is the named user, and has no ERC-1271 path.
- [move](https://etherscan.io/address/0xde2b84fcae56a0bebc94b1daced90c3b9043161b#code) lets the award's user, read through the forwarder context, send the award to any address.

## Reviewer notes

### Mechanism

A relayer calls execute on the GSN forwarder, which requires the ECDSA signer to equal req.from (Forwarder.sol line 139) and appends it (line 67). The clone runs DssVestMintable, whose _msgSender comes from ERC2771Context with an immutable forwarder. move (DssVest.sol line 492) requires awards[_id].usr == _msgSender() and hands the award to _dst; vest then pays it out by minting the gem. Wards, also read through _msgSender (line 161), create awards.

At the block the clone has created five awards (ids() = 5) and award 5 is not fully paid (valid(5) is true), so the path is live. The gem still lets this clone mint more than the awards have left, so vesting pays out. A forged key of an award's user moves that award to itself and mints what is left.

### Checks

- Header facts: this address alone, at block 26,438,999.
- eth_getCode at block 26,438,999: 45 bytes
- EIP-1167 clone of 0xde2b84fcae56a0bebc94b1daced90c3b9043161b (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,438,999: no answer
- Sourcify/Blockscout/Routescan for 0xfc0465c1452564d225725f9e362481e788671399: not verified
- Sourcify/Blockscout/Routescan for 0xde2b84fcae56a0bebc94b1daced90c3b9043161b: verified, name DssVestMintable
- value at block 26,438,999: 0.00 ETH + 0 priced tokens = $0; the clone mints its gem rather than holding it
- Read: isTrustedForwarder(GSN forwarder) true at the block, gem(), ids(), awards 1 to 5 with their users, totals and paid amounts, valid(5), and the clone's minting allowance on the gem. Ruled out: an upgrade path (a fixed clone), a setter for the forwarder (immutable), and a pause.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-15: read again for confirmation; the awards and the minting allowance read, the path stated live, the action corrected to re-creating the awards rather than moving them.
