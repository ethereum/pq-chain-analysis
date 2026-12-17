---
id: crdnetworkairdropv3-9d3d6f05-rotate-signer-before-migrating
format: 2
title: Rotate the CRD airdrop admin key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the admin account takes real code; the owner can rotate the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d3d6f053e136a8ed1cf8b1860c617422347eab9'
  name: CRDNetworkAirdropV3
  code: verified
  code_url: https://etherscan.io/address/0x9d3d6f053e136a8ed1cf8b1860c617422347eab9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xde78d3e8e46d0184841874da003928ecd89533a9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call resetAdmin from the owner account to replace the admin key before that signer's account takes real
  code.
evidence_level: source
checks:
- id: code
  code: '0x9d3d6f053e136a8ed1cf8b1860c617422347eab9'
  is: contract
  bytes: 4603
  says: this address holds its own contract code of 4,603 bytes
  for:
  - notes
- id: entry
  source: '0x9d3d6f053e136a8ed1cf8b1860c617422347eab9'
  file: AIRDROP_V2/Airdrop.sol
  lines:
  - 24
  - 30
  has: function claimReward(bytes calldata signature
  says: claimReward takes a signature and pays the reward to the caller
  for:
  - what
- id: transfer
  source: '0x9d3d6f053e136a8ed1cf8b1860c617422347eab9'
  file: AIRDROP_V2/Airdrop.sol
  line: 28
  has: IERC20(token).transfer(msg.sender, reward);
  says: a valid claim transfers reward tokens to the caller
  for:
  - evidence-3
  - what
- id: once
  source: '0x9d3d6f053e136a8ed1cf8b1860c617422347eab9'
  file: AIRDROP_V2/Airdrop.sol
  line: 27
  has: require (processedRewards[msg.sender] == false, 'Reward already processed');
  says: each address can claim once
  for:
  - what
- id: recover
  source: '0x9d3d6f053e136a8ed1cf8b1860c617422347eab9'
  file: AIRDROP_V2/Airdrop.sol
  line: 42
  has: return ecrecover(message, v, r, s);
  says: the claim signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x9d3d6f053e136a8ed1cf8b1860c617422347eab9'
  file: AIRDROP_V2/Airdrop.sol
  line: 26
  has: require (recoverSigner(message, signature) == admin , 'Wrong signature');
  says: the recovered address must equal the stored admin, else the claim reverts
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x9d3d6f053e136a8ed1cf8b1860c617422347eab9'
  file: AIRDROP_V2/Airdrop.sol
  lines:
  - 71
  - 73
  has: function resetAdmin(address _admin) public onlyOwner
  says: the owner can replace the stored admin with resetAdmin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x9d3d6f053e136a8ed1cf8b1860c617422347eab9'
  file: AIRDROP_V2/Ownable.sol
  lines:
  - 41
  - 44
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: only the owner passes the onlyOwner check
  for:
  - action
  - what
- id: withdraw
  source: '0x9d3d6f053e136a8ed1cf8b1860c617422347eab9'
  file: AIRDROP_V2/Airdrop.sol
  line: 76
  has: IERC20(_token).transfer(msg.sender, _amount);
  says: the owner-only withdraw can move tokens out of the contract
  for:
  - notes
- id: owner
  call: '0x9d3d6f053e136a8ed1cf8b1860c617422347eab9'
  fn: owner()(address)
  is: '0xde78d3e8e46d0184841874da003928ecd89533a9'
  says: the owner at the block is 0xde78d3e8e46d0184841874da003928ecd89533a9
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xde78d3e8e46d0184841874da003928ecd89533a9'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
  - what
- id: owner-live
  nonce: '0xde78d3e8e46d0184841874da003928ecd89533a9'
  min: 1
  says: the owner account is live and can send resetAdmin
  for:
  - action
  - justification
  - what
- id: admin-slot
  storage: '0x9d3d6f053e136a8ed1cf8b1860c617422347eab9'
  slot: '0x1'
  is: '0x000000000000000000000000776ebe0b1097eb9d7b6d1e36397040dd67a0cf33'
  says: the stored admin signer at the block is 0x776ebe0b1097eb9d7b6d1e36397040dd67a0cf33
  for:
  - notes
- id: admin-eoa
  code: '0x776ebe0b1097eb9d7b6d1e36397040dd67a0cf33'
  is: empty
  says: the admin signer account has no code at the block
  for:
  - evidence-2
- id: reward
  call: '0x9d3d6f053e136a8ed1cf8b1860c617422347eab9'
  fn: reward()(uint256)
  is: 3000000000000000000000
  says: the reward per claim is 3,000 CRD
  for:
  - evidence-3
  - what
- id: token
  call: '0x9d3d6f053e136a8ed1cf8b1860c617422347eab9'
  fn: token()(address)
  is: '0xcaaa93712bdac37f736c323c93d4d5fdefcc31cc'
  says: the reward token contract is 0xcaaa93712bdac37f736c323c93d4d5fdefcc31cc
  for:
  - notes
- id: symbol
  call: '0xcaaa93712bdac37f736c323c93d4d5fdefcc31cc'
  fn: symbol()(string)
  is: CRD
  says: the reward token's symbol is CRD
  for:
  - notes
- id: pool
  call: '0xcaaa93712bdac37f736c323c93d4d5fdefcc31cc'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d3d6f053e136a8ed1cf8b1860c617422347eab9'
  is: 33093000000000000000000000
  says: the contract holds 33,093,000 CRD at the block
  for:
  - evidence-3
  - what
- id: no-1271
  bytecode: '0x9d3d6f053e136a8ed1cf8b1860c617422347eab9'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x9d3d6f053e136a8ed1cf8b1860c617422347eab9'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature selector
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
- who: r-9d3d6f05-1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CRDNetworkAirdropV3 0x9d3d6f05: claimReward (Airdrop.sol 24-30) builds prefixed(keccak256(abi.encodePacked(msg.sender))),
    calls recoverSigner (36-43) returning ecrecover(message, v, r, s), and requires it to equal the stored admin
    (26), reverting ''Wrong signature''; marks processedRewards and transfers 3,000 CRD from the 33,093,000 CRD
    pool held by the contract. resetAdmin is onlyOwner and replaces admin; owner() 0xde78d3e8e46d0184841874da003928ecd89533a9
    is an EOA (no code, nonce 420); stored admin 0x776ebe...cf33 holds no code (nonce 0). No ERC-1271 selector.
    PQ-17 migration notice INFORMATIONAL fits (old row reason wrong: signer is the separate admin key). Refuter
    agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: claimReward (Airdrop.sol 24-30) builds prefixed(keccak256(abi.encodePacked(msg.sender))), calls recoverSigner (36-43), which returns ecrecover(message, v, r, s), and requires it to equal the stored admin (26), reverting 'Wrong signature' otherwise; it then marks processedRewards and transfers reward (3,000 CRD) from a pool of 33,093,000 CRD held by the contract. resetAdmin is onlyOwner and replaces admin; owner() 0xde78d3e8e46d0184841874da003928ecd89533a9 holds no code and has nonce 420; the stored admin 0x776ebe...cf33 holds no code (nonce 0). No ERC-1271 selector. PQ-17 migration notice INFORMATIONAL fits; no other finding for this address."
  claims: "ddef164c9222ed17f8050edee4414bbb3e80422a4fff59a4556f4305e6a2b5df"
related: []
---

## What happens

CRDNetworkAirdropV3 holds 33,093,000 CRD and pays each address once 3,000 CRD when its stored admin key signs the claim with ECDSA. The owner can replace the admin key with resetAdmin. If the admin account takes real code first, claimReward rejects every signature until a new admin is set.

## Evidence

- [Verified source](https://etherscan.io/address/0x9d3d6f053e136a8ed1cf8b1860c617422347eab9#code) recovers the claim signature with ecrecover and requires it to equal the stored admin.
- [resetAdmin](https://etherscan.io/address/0x9d3d6f053e136a8ed1cf8b1860c617422347eab9#code) lets the owner replace the admin key; at the block the owner and admin accounts have no code.
- The [verified source](https://etherscan.io/address/0x9d3d6f053e136a8ed1cf8b1860c617422347eab9#code) pays 3,000 CRD per claim from a pool of 33,093,000 CRD.

## Reviewer notes

### Mechanism

claimReward (Airdrop.sol l.24-30) builds prefixed(keccak256(abi.encodePacked(msg.sender))), calls recoverSigner (l.36-43), which splits a 65-byte signature and returns ecrecover(message, v, r, s), and requires that address to equal the stored admin (l.26), reverting with 'Wrong signature' otherwise. It then marks processedRewards[msg.sender] (l.27, l.29) and transfers reward (l.28). admin is a storage address (l.13), set in the constructor (l.18-22), and onlyOwner can replace it with resetAdmin (l.71-73; Ownable.sol l.41-44). At block 26,438,999 admin is 0x776ebe0b1097eb9d7b6d1e36397040dd67a0cf33 (slot 1), an account with no code and nonce 0; owner is 0xdE78D3e8e46D0184841874da003928ecd89533A9, an account with no code and nonce 420, so resetAdmin is callable. The contract holds 33,093,000 CRD and reward() is 3,000 CRD. Under EIP-8151 ecrecover returns no address once the recovered account has real code, so if the admin account takes real code, recoverSigner returns address(0), the comparison fails, and claimReward reverts for every signature until resetAdmin sets a new admin; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the admin signer: recoverSigner only calls ecrecover (Airdrop.sol l.42), and the bytecode holds neither ERC-1271 selector (1626ba7e, 20c13b0b).
- Ruled out: a direct claim without a signature: claimReward requires recoverSigner(message, signature) == admin before transferring (l.26-28); the owner-only withdraw sends tokens to the owner only (l.75-78).
- Ruled out: a rated signature-rechecked finding: the admin's signature is checked in the same call that pays the claimant (l.24-29), and no other party relies on it before an on-chain check, so this is a migration notice.
- Ruled out: the path closed: admin is set to 0x776ebe0b1097eb9d7b6d1e36397040dd67a0cf33, reward is 3,000 CRD, the contract holds 33,093,000 CRD and the owner account is live (nonce 420), so claims are possible and resetAdmin is callable.
- Ruled out: this address as an implementation behind proxies or a retired copy: it is a standalone contract (not a proxy, 4,603 bytes) with its own owner, token, reward and token balance; the dossier lists no copies.
- Ruled out: a fixed gas amount or a failure at activation with nobody migrating: the source calls Solidity's ecrecover builtin with no gas limit (l.42), and the dossier lists no replay or scan lead.
- Ruled out: EIP-8151 still recovers an account holding an EIP-7702 delegation; only real code stops the signature, so the card says real code.
- Ruled out: the admin key has never sent a transaction (nonce 0): a key that has never sent a transaction is presumed live, and the owner can replace it anyway.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
