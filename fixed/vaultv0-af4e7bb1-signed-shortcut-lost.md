---
id: vaultv0-af4e7bb1-signed-shortcut-lost
format: 2
title: Vault permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaf4e7bb1c16b42350965336be0458e5177891a77'
  name: VaultV0
  code: verified
  code_url: https://etherscan.io/address/0xaf4e7bb1c16b42350965336be0458e5177891a77#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbb856548bcd0eba1749c2336244139f1dbe93498'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-sel
  selector: '0xaf4e7bb1c16b42350965336be0458e5177891a77'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit selector
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0xaf4e7bb1c16b42350965336be0458e5177891a77'
  fn: approve(address,uint256)
  says: the deployed code has the approve selector
  for:
  - evidence-2
  - what
- id: permit-recover
  source: '0xaf4e7bb1c16b42350965336be0458e5177891a77'
  file: node_modules/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0xaf4e7bb1c16b42350965336be0458e5177891a77'
  file: node_modules/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit requires the recovered address to equal the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0xaf4e7bb1c16b42350965336be0458e5177891a77'
  file: node_modules/solmate/src/tokens/ERC20.sol
  line: 156
  has: allowance[recoveredAddress][spender] = value;
  says: a valid permit sets the owner's allowance
  for:
  - notes
- id: approve-direct
  source: '0xaf4e7bb1c16b42350965336be0458e5177891a77'
  file: node_modules/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 74
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xaf4e7bb1c16b42350965336be0458e5177891a77'
  has: 1626ba7e
  absent: true
  says: the code has no final ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xaf4e7bb1c16b42350965336be0458e5177891a77'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 selector
  for:
  - notes
- id: name
  call: '0xaf4e7bb1c16b42350965336be0458e5177891a77'
  fn: name()(string)
  is: HYPE++_Ethena_sub
  says: the vault's share token name at the block
  for:
  - what
- id: supply
  call: '0xaf4e7bb1c16b42350965336be0458e5177891a77'
  fn: totalSupply()(uint256)
  is: 0
  says: no shares are outstanding at the block
  for:
  - evidence-3
  - what
- id: asset
  call: '0xaf4e7bb1c16b42350965336be0458e5177891a77'
  fn: asset()(address)
  is: '0x4c9EDD5852cd905f086C759E8383e09bff1E68B3'
  says: the vault's asset token address at the block
  for:
  - evidence-3
  - what
- id: usde-symbol
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: symbol()(string)
  is: USDe
  says: the asset token's symbol is USDe
  for:
  - evidence-3
  - what
- id: asset-balance
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaf4e7bb1c16b42350965336be0458e5177891a77'
  is: 0
  says: the vault's USDe balance is zero at the block
  for:
  - evidence-3
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaf4e7bb1c16b42350965336be0458e5177891a77'
  is: 0
  says: the vault holds no ETH at the block
  for:
  - notes
- id: owner
  call: '0xaf4e7bb1c16b42350965336be0458e5177891a77'
  fn: owner()(address)
  is: '0xbb856548bcd0eba1749c2336244139f1dbe93498'
  says: the owner at the block is the Safe proxy 0xbb856548bcd0eba1749c2336244139f1dbe93498
  for:
  - what
- id: owner-code
  code: '0xbb856548bcd0eba1749c2336244139f1dbe93498'
  is: contract
  bytes: 171
  says: the owner is a 171-byte Safe proxy contract
  for:
  - what
- id: owner-version
  call: '0xbb856548bcd0eba1749c2336244139f1dbe93498'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner Safe reports version 1.4.1
  for:
  - notes
- id: owner-threshold
  call: '0xbb856548bcd0eba1749c2336244139f1dbe93498'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe's threshold is 2
  for:
  - notes
- id: owner-owners
  call: '0xbb856548bcd0eba1749c2336244139f1dbe93498'
  fn: getOwners()(address[])
  is:
  - '0x5215B4ee0914eA3C62Aa1d059837293C5d2ccEEf'
  - '0x2D3e4375501b7c1433a9b32F3Bc8E5e38A6CEF54'
  - '0x5fdd50B7b6a03d4cf78fFa35007553a9A4D33D2b'
  says: the owner Safe has three owners
  for:
  - notes
- id: started
  call: '0xaf4e7bb1c16b42350965336be0458e5177891a77'
  fn: started()(bool)
  is: true
  says: an epoch has been started
  for:
  - what
- id: custodied
  call: '0xaf4e7bb1c16b42350965336be0458e5177891a77'
  fn: custodied()(bool)
  is: false
  says: no funds are out with the trader
  for:
  - what
- id: epoch
  call: '0xaf4e7bb1c16b42350965336be0458e5177891a77'
  fn: getCurrentEpochInfo()((uint256,uint256,uint256))
  is:
  - 1758520800
  - 1758652200
  - 1758738600
  says: epoch 1 ran in September 2025 and has ended
  for:
  - what
- id: epoch-id
  call: '0xaf4e7bb1c16b42350965336be0458e5177891a77'
  fn: getCurrentEpoch()(uint256)
  is: 1
  says: the current epoch number is 1
  for:
  - notes
- id: start-epoch-src
  source: '0xaf4e7bb1c16b42350965336be0458e5177891a77'
  file: contracts/VaultV0.sol
  line: 138
  has: function startEpoch(uint256 _fundingStart, uint256 _epochStart, uint256 _epochEnd) public onlyOwner notDuringEpoch
  says: startEpoch is owner-only and allowed outside an epoch
  for:
  - what
- id: start-epoch-allow
  source: '0xaf4e7bb1c16b42350965336be0458e5177891a77'
  file: contracts/VaultV0.sol
  line: 139
  has: require(!started || !custodied, "!allowed");
  says: startEpoch requires that no funds are out with the trader
  for:
  - what
- id: start-epoch-owner
  call: '0xaf4e7bb1c16b42350965336be0458e5177891a77'
  fn: startEpoch(uint256,uint256,uint256)()
  args:
  - 1800000000
  - 1800200000
  - 1800300000
  from: '0xbb856548bcd0eba1749c2336244139f1dbe93498'
  is: ''
  says: the owner can start a new epoch at the block
  for:
  - what
- id: start-epoch-not-owner
  call: '0xaf4e7bb1c16b42350965336be0458e5177891a77'
  fn: startEpoch(uint256,uint256,uint256)()
  args:
  - 1800000000
  - 1800200000
  - 1800300000
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: a non-owner cannot start an epoch
  for:
  - notes
- id: no-proxy
  storage: '0xaf4e7bb1c16b42350965336be0458e5177891a77'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0xaf4e7bb1c16b42350965336be0458e5177891a77'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-af4e7bb1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: VaultV0 (ERC-4626 vault inheriting solmate ERC20, verified source): permit hashes the EIP-712 Permit
    struct, calls ecrecover and requires the recovered address to equal the owner, while approve sets the caller''s
    own allowance directly; under EIP-8151 permit stops for holders whose accounts take real code (an EIP-7702 delegation
    keeps working). Migration notice, PQ-19, INFORMATIONAL: nothing is locked. At the block totalSupply and USDe
    balance are 0 and epoch 1 ended in 2025, so the vault is dormant; its owner (a 2-of-3 Safe) can call startEpoch
    to reopen, so the path is dormant, not closed. It is not a proxy and holds no ETH. Refuter agreed; no correction
    made.'
- who: "reader-121"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: VaultV0's solmate permit recovers the holder with ecrecover and requires it to equal the owner, with direct approve beside it; no shares are outstanding and the owner can reopen."
  claims: "9beb2575d77bfde6e1bdaaa5b8a22e79e7bcd3488803ef91e116491724628e9e"
related: []
---

## What happens

The vault's shares have an EIP-2612 permit: a holder approves by ECDSA signature or by calling approve. Holders whose accounts take real code lose permit; approve still works; an EIP-7702 delegation keeps it. No shares are outstanding and the vault holds no USDe; its owner can start a new epoch.

## Evidence

- [permit](https://etherscan.io/address/0xaf4e7bb1c16b42350965336be0458e5177891a77#code) recovers the signer with ecrecover and requires the recovered address to equal the named owner.
- [approve](https://etherscan.io/address/0xaf4e7bb1c16b42350965336be0458e5177891a77#code) sets the caller's own allowance directly, with no signature.
- At this block [the vault](https://etherscan.io/address/0xaf4e7bb1c16b42350965336be0458e5177891a77) has no shares outstanding and holds no USDe.

## Reviewer notes

### Mechanism

VaultV0 inherits solmate ERC20 through ERC4626. Its permit (node_modules/solmate/src/tokens/ERC20.sol lines 116-160) hashes the EIP-712 Permit struct with nonces[owner]++, calls ecrecover and requires recoveredAddress != address(0) && recoveredAddress == owner before setting allowance[recoveredAddress][spender] = value. Under EIP-8151 ecrecover returns nothing when the owner's account has real code, so permit reverts; an EIP-7702 delegation still recovers. approve (lines 68-74) sets allowance[msg.sender][spender] directly, so the same act stays open by a direct call. No ERC-1271 branch exists. At block 26,438,999 totalSupply and totalAssets are 0; epoch 1 ended 2025-09-24; custodied is false; owner 0xbb856548bcd0eba1749c2336244139f1dbe93498 is a Safe 1.4.1 with 2 of 3 owners, and a startEpoch call from it succeeds, so the vault is dormant, not closed; deposits are whitelist-only and the owner sets the whitelist.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither ERC-1271 selector is in the code (0x1626ba7e and 0x20c13b0b absent), and permit calls only ecrecover.
- Ruled out: a second recovery site: the verified source calls ecrecover only in solmate ERC20.permit; LayerZero's lzReceive checks msg.sender == endpoint (OAppReceiver.sol line 103), not a signature.
- Ruled out: an upgrade: the address is not a proxy (EIP-1967 implementation slot empty) and has no upgradeTo selector; the code is fixed.
- Ruled out: a fixed gas amount: ecrecover is called with all remaining gas; no constant gas cap appears in the source.
- Ruled out: a signature relied on earlier: permit is checked in the same call that sets the allowance.
- Ruled out: a closed path: permit has no pause, whitelist or owner guard; at the block no shares exist, but the owner can start a new epoch and whitelist depositors.
- Ruled out: copies: this address is the only address running this code.
- Ruled out: value: the vault holds no ETH and no USDe at the block; other token balances were not read, so the card does not claim it holds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
