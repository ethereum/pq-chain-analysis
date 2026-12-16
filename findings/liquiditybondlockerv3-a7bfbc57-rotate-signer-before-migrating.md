---
id: liquiditybondlockerv3-a7bfbc57-rotate-signer-before-migrating
format: 2
title: Dormant LiquidityBondLockerV3 signer must rotate before migrating
status: confirmed
severity: INFORMATIONAL
justification: Dormant and uninitialized; once started, the signer key fails if its account takes real code; the
  owner can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7bfbc57d8f04a055c6bf9a5a4234100d413c603'
  name: LiquidityBondLockerV3
  project: energi-core
  code: verified
  code_url: https://etherscan.io/address/0xa7bfbc57d8f04a055c6bf9a5a4234100d413c603#code
  copies: 1
  upgradeable: 'no'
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
  code: '0xa7bfbc57d8f04a055c6bf9a5a4234100d413c603'
  is: contract
  bytes: 16527
  says: the address holds the 16,527-byte verified LiquidityBondLockerV3 code
  for:
  - notes
- id: slot0
  storage: '0xa7bfbc57d8f04a055c6bf9a5a4234100d413c603'
  slot: '0x0'
  is: 0
  says: 'the initializer flag at slot 0 is zero: initialize has never run'
  for:
  - justification
  - what
- id: owner
  call: '0xa7bfbc57d8f04a055c6bf9a5a4234100d413c603'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no owner is set
  for:
  - evidence-3
  - justification
  - what
- id: signer
  call: '0xa7bfbc57d8f04a055c6bf9a5a4234100d413c603'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer key is set
  for:
  - what
- id: nonce
  call: '0xa7bfbc57d8f04a055c6bf9a5a4234100d413c603'
  fn: nonce()(uint256)
  is: 0
  says: no signed lock has been accepted
  for:
  - notes
- id: paused
  call: '0xa7bfbc57d8f04a055c6bf9a5a4234100d413c603'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa7bfbc57d8f04a055c6bf9a5a4234100d413c603'
  is: 0
  says: the address holds no ETH
  for:
  - evidence-3
  - what
- id: lock-call
  call: '0xa7bfbc57d8f04a055c6bf9a5a4234100d413c603'
  fn: lockPositionChild(uint256,uint256,uint256,bytes,bool)
  args:
  - 1
  - 1
  - 1
  - 0x
  - false
  reverts_with: 'LiquidityBondLocker: Bond does not exist'
  says: the signed function reverts at bondExists because bond 1 does not exist
  for:
  - evidence-3
  - what
- id: set-bond
  source: '0xa7bfbc57d8f04a055c6bf9a5a4234100d413c603'
  file: contracts/LiquidityBondLockerV3.sol
  lines:
  - 550
  - 567
  has: function setBond(
  says: setBond, which writes a bond, is owner-only
  for:
  - evidence-3
  - what
- id: init-open
  call: '0xa7bfbc57d8f04a055c6bf9a5a4234100d413c603'
  data: '0xcc2a9a5b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000006'
  from: '0x0000000000000000000000000000000000000009'
  is: 0x
  says: 'initialize still succeeds from any caller: the initializer is open at the block'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init-src
  source: '0xa7bfbc57d8f04a055c6bf9a5a4234100d413c603'
  file: contracts/LiquidityBondLockerV3.sol
  line: 179
  has: signer = signer_;
  says: initialize sets the signer from its argument
  for:
  - action
  - evidence-1
  - evidence-2
  - what
- id: init-ownable
  source: '0xa7bfbc57d8f04a055c6bf9a5a4234100d413c603'
  file: contracts/LiquidityBondLockerV3.sol
  line: 183
  has: __Ownable_init();
  says: initialize calls the owner initializer
  for:
  - action
  - evidence-2
  - what
- id: owner-init
  source: '0xa7bfbc57d8f04a055c6bf9a5a4234100d413c603'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 34
  has: _transferOwnership(_msgSender());
  says: the owner initializer makes the caller the owner
  for:
  - action
  - evidence-2
  - what
- id: req-signer
  source: '0xa7bfbc57d8f04a055c6bf9a5a4234100d413c603'
  file: contracts/LiquidityBondLockerV3.sol
  line: 251
  has: 'require(signer != address(0), "LiquidityBondLocker: Signer not set");'
  says: the signed lock path requires a signer to be set
  for:
  - what
- id: recover
  source: '0xa7bfbc57d8f04a055c6bf9a5a4234100d413c603'
  file: contracts/LiquidityBondLockerV3.sol
  line: 431
  has: address recoveredSigner = ECDSA.recover(ethSignedMessageHash, _signature);
  says: lockPositionChild recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: ecdsa-op
  source: '0xa7bfbc57d8f04a055c6bf9a5a4234100d413c603'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover opcode, which under EIP-8151 returns nothing for an account with real code
  for:
  - justification
  - what
- id: compare
  source: '0xa7bfbc57d8f04a055c6bf9a5a4234100d413c603'
  file: contracts/LiquidityBondLockerV3.sol
  line: 433
  has: 'require(recoveredSigner == signer, "LiquidityBondLocker: Invalid signature");'
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: msg-addr
  source: '0xa7bfbc57d8f04a055c6bf9a5a4234100d413c603'
  file: contracts/LiquidityBondLockerV3.sol
  line: 428
  has: abi.encodePacked(basePositions[_bondId], _amount0, _amount1, address(this), nonce, msg.sender)
  says: the signed message binds this contract's address
  for:
  - notes
- id: set-signer
  source: '0xa7bfbc57d8f04a055c6bf9a5a4234100d413c603'
  file: contracts/LiquidityBondLockerV3.sol
  line: 645
  has: function setSigner(address _newSigner) external onlyOwner {
  says: only the owner can call setSigner to replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: erc1271
  selector: '0xa7bfbc57d8f04a055c6bf9a5a4234100d413c603'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code
  for:
  - evidence-1
  - what
- id: erc1271-legacy
  selector: '0xa7bfbc57d8f04a055c6bf9a5a4234100d413c603'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
  for:
  - evidence-1
  - what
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
- id: other-code
  code: '0x314b600280591d72d6070c5a5793b587fd7f5bfc'
  is: contract
  bytes: 15489
  says: the implementation those proxies run has different code, 15,489 bytes
  for:
  - notes
- id: team
  source: '0xa7bfbc57d8f04a055c6bf9a5a4234100d413c603'
  file: contracts/LiquidityBondLockerV3.sol
  line: 21
  has: '@author Energi Core'
  says: the verified source names Energi Core as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a7bfbc57, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): LiquidityBondLockerV3 at this address is dormant
    and uninitialized. At block 26,438,999 slot 0, owner, signer and nonce are zero and no bond is set; initialize
    succeeds from any caller, setting signer and making the caller owner, so the path is dormant, not closed. lockPositionChild
    checks ECDSA.recover against the stored signer with no ERC-1271 path; setSigner is onlyOwner; a signer account
    taking real code stops recovering until replaced, an EIP-7702 delegation keeps working. Two EIP-1967 proxies
    point to a different implementation (0x314b6002). Sent back from removal after the second refuter showed initialize
    is open; fresh author wrote the dormant card and a refuter agreed. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: LiquidityBondLockerV3 is uninitialized with open initialize (sets signer and owner), lockPositionChild checks ECDSA against the stored signer with no ERC-1271 path, setSigner is onlyOwner; dormant."
  claims: "6f5832f92b7a491ebc2e7d01d7c25cb09ccadb2483a3e7d1d19441612ef313cb"
related: []
---

## What happens

Dormant and uninitialized: no owner, signer or bond, and holds no ETH. Anyone can call initialize to set a signer and become owner; setSigner is owner-only. The signed lock path checks ECDSA against the stored signer with no ERC-1271 path; an EIP-7702 delegation still works, real code does not.

## Evidence

- The [verified source](https://etherscan.io/address/0xa7bfbc57d8f04a055c6bf9a5a4234100d413c603#code) sets the signer in initialize and checks ECDSA against it in lockPositionChild, no ERC-1271 path.
- The [contract](https://etherscan.io/address/0xa7bfbc57d8f04a055c6bf9a5a4234100d413c603#code) is uninitialized: initialize succeeds from any caller and setSigner is owner-only.
- At the block the [contract](https://etherscan.io/address/0xa7bfbc57d8f04a055c6bf9a5a4234100d413c603#code) holds no ETH and no bond is set; lockPositionChild reverts because bond 1 does not exist.

## Reviewer notes

### Mechanism

initialize (lines 163-186) requires nonzero addresses, sets signer = signer_ (line 179) and calls __Ownable_init (line 183), which makes _msgSender() the owner (OwnableUpgradeable.sol line 34). The initializer modifier reads _initialized at slot 0, which is zero at the block, so any caller can initialize. lockPositionChild (lines 241-316) requires signer != 0 (line 251), bondExists and basePositionExists, increments nonce (line 262) and calls _verifySignature (lines 421-434): it hashes basePositions[_bondId], the amounts, address(this), nonce and msg.sender (line 428), recovers with ECDSA.recover (line 431), which uses the ecrecover opcode (ECDSA.sol line 148), and requires recoveredSigner == signer (line 433). The source calls no ERC-1271 function and both isValidSignature selectors are absent from the runtime code. setSigner (lines 645-652) is onlyOwner. At the block slot 0, owner, signer and nonce are zero, bond 1's collection is zero (lockPositionChild reverts 'Bond does not exist'), paused is false, and the address holds no ETH. setBond, which writes bonds (line 578), is onlyOwner (lines 550-567), and owner is zero, so no bond is set. The two EIP-1967 proxies 0xa656327c and 0xff9ce80e point to 0x314b6002 (15,489 bytes), not this code, so no proxy runs this address's code. The path is dormant, not closed: initialize is open and can set a signer and owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A closed path: slot 0 is zero and a call to initialize from 0x…09 succeeds (returns 0x), so any caller can set the signer and become owner; the path is dormant, not closed.
- Ruled out: A live signer at the block: owner, signer and nonce are zero, no bond is set, and lockPositionChild reverts at bondExists for bond 1.
- Ruled out: An ERC-1271 path: the source calls no isValidSignature and both ERC-1271 selectors are absent from the runtime code; the check is ECDSA.recover against the stored signer.
- Ruled out: An implementation behind proxies: the two EIP-1967 proxies 0xa656327c and 0xff9ce80e point at 0x314b6002, 15,489 bytes, not this 16,527-byte code.
- Ruled out: An EIP-7702 delegation: it still recovers under EIP-8151; an account with real code stops recovering.
- Ruled out: ETH held: Multicall3 reports 0; no bond is set (setBond is owner-only and owner is zero).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
