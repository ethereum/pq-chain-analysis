---
id: polkabridgelaunchpadv2-7df76a64-signer-key
format: 2
title: "PolkaBridge launchpad admits staker purchases on its owner's ECDSA key"
status: confirmed
severity: LOW
justification: "A forged signature only admits a buyer to the staker round, who still pays; the owner can close pools."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350"
  name: "PolkabridgeLaunchPadV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3a6ce939c766005908d4bf3f77cd07f35248fb5f"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Use a check of the stake on chain, or a post-quantum signature, for any new sale."
evidence_level: source
checks:
- id: "owner"
  call: "0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350"
  fn: "owner()(address)"
  is: "0x3a6ce939c766005908d4bf3f77cd07f35248fb5f"
  says: "owner() returns 0x3a6ce939c766005908d4bf3f77cd07f35248fb5f at the block"
  for:
  - evidence-1
  - evidence-2
  - what
  - justification
  - action
- id: "sig"
  source: "0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350"
  file: "PolkabridgeLaunchPadV2.sol"
  lines: [327, 334]
  has: "if (pools[poolIndex].Type == 2) { bytes32 _hash = keccak256(abi.encodePacked(msg.sender, stakeAmount)); bytes32 messageHash = _hash.toEthSignedMessageHash(); require( owner() == ecrecover(messageHash, v, r, s), \"owner should sign purchase info\" );"
  says: "a type-2 purchase recovers the signer with ecrecover and requires it to equal owner()"
  for:
  - evidence-1
  - what
  - justification
  - action
- id: "time"
  source: "0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350"
  file: "PolkabridgeLaunchPadV2.sol"
  lines: [337, 341]
  has: "block.timestamp <= pools[poolIndex].End"
  says: "purchaseIDO requires the call to fall inside the pool's sale window"
  for:
  - evidence-2
  - what
- id: "add-pool"
  source: "0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350"
  file: "PolkabridgeLaunchPadV2.sol"
  lines: [170, 180]
  has: "uint256 _type, IERC20 idoToken, uint256 maxPurchaseTier1, uint256 maxPurchaseTier2, uint256 maxPurchaseTier3, uint256 totalCap, uint256 totalToken, uint256 ratePerETH, uint256 minimumTokenSoldout, uint256 minimumStakeAmount ) public onlyOwner {"
  says: "addPool takes a pool type and sale window and only the owner can call it"
  for:
  - evidence-2
- id: "add-body"
  source: "0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350"
  file: "PolkabridgeLaunchPadV2.sol"
  lines: [182, 187]
  has: "pools.push( IDOPool({ Id: id, Begin: begin, End: end, Type: _type,"
  says: "addPool stores a new pool with the given begin, end and type"
  for:
  - evidence-2
- id: "pool-6"
  call: "0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350"
  fn: "getPoolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,address)"
  args:
  - 6
  is:
  - 1635248060
  - 1735248060
  - 3
  - 133333330000000000000000
  - 265999993350000000000000
  - "0xa4cb0dce4849bdcad2d553e9e68644cf40e26cce"
  says: "pool 6, the one with the latest end (2024-12-26), is a type-3 pool and its window has ended"
  for:
  - evidence-2
  - what
- id: "pool-9"
  call: "0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350"
  fn: "getPoolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,address)"
  args:
  - 9
  is:
  - 1636379970
  - 1636383600
  - 2
  - 65714280000000000000000
  - 570531236719999999982442
  - "0xdefac16715671b7b6aeefe012125f1e19ee4b7d7"
  says: "pool 9, the last staker-round pool, ended in November 2021"
  for:
  - evidence-2
  - what
- id: "pool-11"
  call: "0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350"
  fn: "getPoolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,address)"
  args:
  - 11
  reverts: true
  says: "there is no eleventh pool"
  for:
  - evidence-2
- id: "owner-eoa"
  nonce: "0x3a6ce939c766005908d4bf3f77cd07f35248fb5f"
  min: 88
  says: "the owner is a key that has sent 88 transactions, so it is live"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines 318-341 and 145-165 match; pools 6, 9 and 11 and the owner read as stated; LOW fits: the signature only admits a paying buyer to an ended staker round."
  claims: "4e39e9549b3dd04fb8af6cc59cf7848c6a0e79f9742bf921df57f0a8ae42fb92"
related:
- polkabridgelaunchpadv2-7df76a64-rotate-signer-before-migrating
---

## What happens

This launchpad lets a wallet buy in its staker round when the owner's key has signed the wallet's stake. A quantum attacker who derives that key can admit any wallet. The buyer still pays the sale price, and no sale is open now.

## Evidence

- [The verified source](https://etherscan.io/address/0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350#code) requires type-2 purchases to recover the signer and match owner().
- [Every pool](https://etherscan.io/address/0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350#code) has passed its sale window at the block; the owner can reopen one with addPool or updatePool.

## Reviewer notes

### Mechanism

purchaseIDO (PolkabridgeLaunchPadV2.sol lines 318-341): for a pool whose Type is 2 it hashes keccak256(abi.encodePacked(msg.sender, stakeAmount)), applies toEthSignedMessageHash and requires owner() == ecrecover(messageHash, v, r, s) (raw ecrecover; the ECDSA library is used only for the hash prefix). It then requires block.timestamp within the pool's Begin..End. getPoolInfo(1..10) returns ten pools; type-2 pools are 1, 3, 5, 7, 9, ending in 2021 (1633964400, 1634558400, 1634907600, 1635865200, 1636383600); the latest end, 1735248060, belongs to type-3 pool 6; getPoolInfo(11) reverts; the block timestamp is 1794969479. addPool (onlyOwner, lines 167-200) pushes a new pool with Type _type, Begin and End; updatePool (onlyOwner, lines 252-305) writes Begin, End and Type of an existing pool. transferOwnership (Ownable.sol lines 65-67 and 72-75, onlyOwner) sets _owner = newOwner. Rated LOW (exposure rubric): the signature only opens the staker round, and nothing can be taken through it.

### Checks

- eth_getCode at block 26,700,000: 17,966 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x3a6ce939c766005908d4bf3f77cd07f35248fb5f
- Sourcify for 0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350: verified, name PolkabridgeLaunchPadV2
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Re-checked at block 26,700,000: pools 6, 9 and 11 read through getPoolInfo; the owner key has no code and nonce 88. IsWhitelist (lines 145-165) admits a type-2 buyer whose signed stake meets MinimumStakeAmount, so the signature is the only gate on who buys.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at LOW; added the pool and owner checks.
