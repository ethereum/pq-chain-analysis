---
id: liquiditybondlockerv3-94ad2ab3-rotate-signer-before-migrating
format: 2
title: Dormant LiquidityBondLockerV3 signer must rotate before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Dormant and uninitialized; a signer key set here fails if its account takes real code, and the owner
  can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17'
  name: LiquidityBondLockerV3
  project: energi-core
  code: verified
  code_url: https://etherscan.io/address/0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Initialize with an owner and signer you control, then replace the signer with setSigner before its account
  takes real code.
evidence_level: source
checks:
- id: code
  code: '0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17'
  is: contract
  bytes: 14779
  says: the address holds the 14,779-byte LiquidityBondLockerV3 code
  for:
  - notes
- id: slot0
  storage: '0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17'
  slot: '0x0'
  is: 0
  says: 'the initializer flag at slot 0 is zero: initialize has never run'
  for:
  - evidence-3
  - justification
  - what
- id: init-open
  call: '0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17'
  data: '0xcc2a9a5b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000006'
  from: '0x0000000000000000000000000000000000000009'
  is: 0x
  says: 'initialize still succeeds from any caller: the initializer is open at the block'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no owner is set
  for:
  - justification
  - what
- id: signer
  call: '0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer key is set
  for:
  - justification
  - what
- id: nonce
  call: '0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17'
  fn: nonce()(uint256)
  is: 0
  says: no signed lock has been accepted
  for:
  - notes
- id: paused
  call: '0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17'
  is: 0
  says: the address holds no ETH
  for:
  - evidence-3
  - what
- id: lock-call
  call: '0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17'
  fn: lockPositionChild(uint256,uint256,uint256,bytes,bool,uint256)
  args:
  - 1
  - 1
  - 1
  - 0x
  - false
  - 1
  reverts_with: 'LiquidityBondLocker: Bond does not exist'
  says: the signed function reverts at bondExists because bond 1 does not exist
  for:
  - evidence-3
  - what
- id: set-bond
  source: '0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17'
  file: contracts/LiquidityBondLockerV3.sol
  lines:
  - 517
  - 534
  has: ) external onlyOwner {
  says: setBond, which writes a bond, is owner-only
  for:
  - what
- id: set-signer
  source: '0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17'
  file: contracts/LiquidityBondLockerV3.sol
  line: 612
  has: function setSigner(address _newSigner) external onlyOwner {
  says: only the owner can call setSigner to replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init-src
  source: '0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17'
  file: contracts/LiquidityBondLockerV3.sol
  line: 183
  has: signer = signer_;
  says: initialize sets the signer from its argument
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init-ownable
  source: '0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17'
  file: contracts/LiquidityBondLockerV3.sol
  line: 187
  has: __Ownable_init();
  says: initialize calls the owner initializer
  for:
  - action
  - evidence-2
  - what
- id: owner-init
  source: '0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 34
  has: _transferOwnership(_msgSender());
  says: the owner initializer makes the caller the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init-guard
  source: '0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17'
  file: contracts/LiquidityBondLockerV3.sol
  line: 174
  has: ) external initializer {
  says: initialize is guarded by the initializer modifier
  for:
  - action
  - what
- id: init-flag
  source: '0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17'
  file: '@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol'
  line: 39
  has: bool private _initialized;
  says: the initializer flag is the first state variable, at slot 0
  for:
  - notes
- id: req-signer
  source: '0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17'
  file: contracts/LiquidityBondLockerV3.sol
  line: 214
  has: 'require(signer != address(0), "LiquidityBondLocker: Signer not set");'
  says: the signed lock path requires a signer to be set
  for:
  - what
- id: recover
  source: '0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17'
  file: contracts/LiquidityBondLockerV3.sol
  line: 396
  has: address recoveredSigner = ECDSA.recover(ethSignedMessageHash, _signature);
  says: the lock path recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17'
  file: contracts/LiquidityBondLockerV3.sol
  line: 398
  has: 'require(recoveredSigner == signer, "LiquidityBondLocker: Invalid signature");'
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-op
  source: '0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover opcode, which returns nothing for an account with real code under EIP-8151
  for:
  - justification
  - what
- id: msg-addr
  source: '0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17'
  file: contracts/LiquidityBondLockerV3.sol
  line: 393
  has: abi.encodePacked(basePositions[_bondId], _amount0, _amount1, address(this), nonce, msg.sender)
  says: the signed message binds this contract's address
  for:
  - notes
- id: erc1271
  selector: '0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code
  for:
  - evidence-1
  - what
- id: erc1271-legacy
  selector: '0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
  for:
  - evidence-1
  - what
- id: team
  source: '0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17'
  file: contracts/LiquidityBondLockerV3.sol
  line: 25
  has: '@author Energi Core'
  says: the verified source names Energi Core as its author
  for:
  - project
- id: impl-slot
  storage: '0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot at this address is empty: it is not a proxy'
  for:
  - notes
- id: proxy1
  storage: '0xa656327cafd497f98f8744a0cea3a17e0a7df4df'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000314b600280591d72d6070c5a5793b587fd7f5bfc'
  says: proxy 0xa656327c points at implementation 0x314b6002, not this address
  for:
  - notes
- id: proxy2
  storage: '0xff9ce80ecfdd2748b160520b3f033379f4a9e888'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000314b600280591d72d6070c5a5793b587fd7f5bfc'
  says: proxy 0xff9ce80e points at implementation 0x314b6002, not this address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-94ad2ab3-1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LiquidityBondLockerV3 0x94ad2ab3 (project energi-core): dormant and uninitialized at the block: Initializable
    slot 0 zero, owner() and signer() zero, bond 1 not set (lock call reverts), 0 ETH. initialize (LiquidityBondLockerV3.sol
    167-190) is open: sets signer and makes the caller owner via __Ownable_init (187); setSigner is owner-only.
    lockPositionChild (203-281) requires signer != 0 (214) and _verifySignature (386-399) hashes the position, amounts,
    address(this), nonce and msg.sender (393), recovers with ECDSA.recover (396) and requires recoveredSigner ==
    signer (398); no ERC-1271 path (neither selector in code). No upgrade function and EIP-1967 slot empty. PQ-17
    INFORMATIONAL dormant notice: a signer set here rotates via setSigner before its account takes real code. Same
    shape as the confirmed liquiditybondlockerv3-a7bfbc57 card. Refuter agreed; card check accepted. No corrections.'
- who: "reader-129"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: the contract is uninitialized (Initializable slot 0 zero, owner and signer zero, no bond, 0 ETH) and initialize (LiquidityBondLockerV3.sol 167-190) is open, setting signer and making the caller owner; setSigner is owner-only. lockPositionChild (203-281) requires signer != 0 (214) and _verifySignature (386-399) recovers with ECDSA.recover (396) and requires recoveredSigner == signer (398); neither ERC-1271 selector is in the runtime code. No upgrade function and EIP-1967 slot empty; project energi-core backed by a team source check. Pattern PQ-17 migration notice INFORMATIONAL (dormant) fits; no other finding for this address."
  claims: "10725232f9375af1512bdb342ac8adec3a64f27958785de07a4eb7a55934fcea"
related: []
---

## What happens

Dormant and uninitialized: no owner, signer or bond is set, and it holds no ETH. Anyone can initialize to set a signer and become owner; setSigner is owner-only. The lock path checks ECDSA against the stored signer with no ERC-1271 path; an EIP-7702 delegation still works, real code does not.

## Evidence

- The [verified source](https://etherscan.io/address/0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17#code) checks ECDSA against the stored signer with no ERC-1271 path.
- The [same source](https://etherscan.io/address/0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17#code) lets initialize set the signer and make the caller owner; setSigner is owner-only.
- At the block the [contract](https://etherscan.io/address/0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17#code) is uninitialized, holds no ETH, and its lock call reverts because bond 1 does not exist.

## Reviewer notes

### Mechanism

initialize (contracts/LiquidityBondLockerV3.sol lines 167-190) requires nonzero addresses, sets signer = signer_ (line 183) and calls __Ownable_init (line 187), which makes _msgSender() the owner (OwnableUpgradeable.sol line 34). The initializer reads _initialized at slot 0 (Initializable.sol line 39), zero, so any caller can initialize. lockPositionChild (lines 203-281) requires signer != 0 (line 214) and an existing bond, increments nonce (line 227) and calls _verifySignature (lines 386-399): it hashes basePositions[_bondId], the amounts, address(this), nonce and msg.sender (line 393), recovers with ECDSA.recover (line 396), which uses the ecrecover opcode (ECDSA.sol line 148), and requires recoveredSigner == signer (line 398). Both ERC-1271 selectors are absent from the runtime code. setSigner (lines 612-619) is onlyOwner. At the block slot 0, owner, signer and nonce are zero, bond 1 does not exist, paused is false, no ETH. setBond (lines 517-576) is onlyOwner, owner zero. No proxy points here: the EIP-1967 slot is empty; proxies 0xa656327c and 0xff9ce80e point to 0x314b6002. The path is dormant, not closed: initialize is open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: the source calls no isValidSignature and both selectors are absent from the runtime code; _verifySignature recovers with ECDSA and compares with the stored signer.
- Ruled out: A fixed-gas recovery: ECDSA.recover uses the ecrecover opcode (ECDSA.sol line 148), which forwards the call's gas; no fixed amount; no replays in the dossier.
- Ruled out: A signature re-checked later: lockPositionChild verifies it in the same call that locks; nothing later re-checks a stored signature.
- Ruled out: A direct-call alternative: lockPositionChild checks the stored signer and calls _verifySignature; unlockPosition checks only NFT ownership and lock state, no signature.
- Ruled out: A closed path: slot 0 is zero and initialize from 0x…09 succeeds, so any caller can set the signer and become owner; dormant, not closed.
- Ruled out: A live signer: owner, signer and nonce are zero, bond 1 does not exist (lockPositionChild reverts at bondExists), paused is false.
- Ruled out: A bond that could exist: initialize never ran, so no owner existed to call the onlyOwner setBond.
- Ruled out: A proxy: the EIP-1967 slot here is empty; proxies 0xa656327c and 0xff9ce80e point at 0x314b6002, not this code; the study's scan lists no proxy or runner.
- Ruled out: ETH held: Multicall3 reports 0.
- Ruled out: An EIP-7702 delegation still recovers under EIP-8151; an account with real code stops recovering.
- Ruled out: A rated break with nobody migrating: none - it needs the signer's account to take real code first, and the owner can replace the key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
