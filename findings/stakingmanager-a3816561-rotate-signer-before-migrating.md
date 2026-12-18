---
id: stakingmanager-a3816561-rotate-signer-before-migrating
format: 2
title: StakingManager boost deposits stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the trusted signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa3816561492a90c049dcbdbfbe2a4bbb379adfde'
  name: StakingManager
  code: verified
  code_url: https://etherscan.io/address/0x85cd626185e187a5b09f21b7507910c5652cca0b#code
  proxy_of: '0x85cd626185e187a5b09f21b7507910c5652cca0b'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe71e254e06192d2fc5429a36acb5af34b0463d46'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set the trusted signer with setTrustedSigner, and replace it before that account takes real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xa3816561492a90c049dcbdbfbe2a4bbb379adfde'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000085cd626185e187a5b09f21b7507910c5652cca0b'
  says: the EIP-1967 implementation slot points at StakingManager 0x85cd6261
  for:
  - what
- id: admin-slot
  storage: '0xa3816561492a90c049dcbdbfbe2a4bbb379adfde'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000e71e254e06192d2fc5429a36acb5af34b0463d46'
  says: the proxy admin is the ProxyAdmin contract 0xe71e254e
  for:
  - notes
- id: admin-owner
  call: '0xe71e254e06192d2fc5429a36acb5af34b0463d46'
  fn: owner()(address)
  is: '0xe9eee3b0396f1c5bf78224052342ab20e37b5551'
  says: the ProxyAdmin is owned by the same account as the proxy's owner
  for:
  - notes
- id: owner
  call: '0xa3816561492a90c049dcbdbfbe2a4bbb379adfde'
  fn: owner()(address)
  is: '0xe9eee3b0396f1c5bf78224052342ab20e37b5551'
  says: the owner that can call setTrustedSigner at the block
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0xe9eee3b0396f1c5bf78224052342ab20e37b5551'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xe9eee3b0396f1c5bf78224052342ab20e37b5551'
  min: 1
  says: the owner account has sent transactions and is live
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa3816561492a90c049dcbdbfbe2a4bbb379adfde'
  fn: trustedSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the stored trusted signer is not active at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-slot
  storage: '0xa3816561492a90c049dcbdbfbe2a4bbb379adfde'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000075'
  is: 0
  says: storage slot 117, the signer slot the probes override, is not active at the block
  for:
  - what
- id: end-block
  call: '0xa3816561492a90c049dcbdbfbe2a4bbb379adfde'
  fn: endBlock()(uint256)
  is: 32689000
  says: staking ends at block 32,689,000, above the pinned block, so depositBoost is open
  for:
  - action
  - evidence-3
  - justification
  - what
- id: deposit-boost-src
  source: '0x85cd626185e187a5b09f21b7507910c5652cca0b'
  file: contracts/StakingManager.sol
  lines:
  - 85
  - 96
  has: function depositBoost(uint256 _amount, bytes memory signature) external
  says: depositBoost is the signature-gated boost deposit entry
  for:
  - evidence-1
  - what
- id: message-src
  source: '0x85cd626185e187a5b09f21b7507910c5652cca0b'
  file: contracts/StakingManager.sol
  line: 90
  has: keccak256(abi.encodePacked(msg.sender, _amount, "Honggildong"))
  says: the signed message binds the caller and the amount
  for:
  - what
- id: compare-src
  source: '0x85cd626185e187a5b09f21b7507910c5652cca0b'
  file: contracts/StakingManager.sol
  line: 92
  has: require(recoveredSigner == trustedSigner, "Invalid signature");
  says: the recovered address must equal the stored trusted signer or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: recover-src
  source: '0x85cd626185e187a5b09f21b7507910c5652cca0b'
  file: contracts/StakingManager.sol
  line: 232
  has: return ecrecover(hash, v, r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: split-src
  source: '0x85cd626185e187a5b09f21b7507910c5652cca0b'
  file: contracts/StakingManager.sol
  lines:
  - 235
  - 243
  has: require(sig.length == 65, "Invalid signature length");
  says: the signature must be 65 bytes
  for:
  - evidence-1
  - what
- id: signer-src
  source: '0x85cd626185e187a5b09f21b7507910c5652cca0b'
  file: contracts/StakingManager.sol
  line: 43
  has: address public trustedSigner;
  says: the trusted signer is a storage variable
  for:
  - evidence-1
  - what
- id: setter-src
  source: '0x85cd626185e187a5b09f21b7507910c5652cca0b'
  file: contracts/StakingManager.sol
  lines:
  - 298
  - 300
  has: function setTrustedSigner(address _trustedSigner) external onlyOwner
  says: setTrustedSigner, onlyOwner, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner-src
  source: '0x85cd626185e187a5b09f21b7507910c5652cca0b'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  lines:
  - 55
  - 57
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner rejects any caller other than owner()
  for:
  - action
  - evidence-2
- id: setter-guard
  call: '0xa3816561492a90c049dcbdbfbe2a4bbb379adfde'
  fn: setTrustedSigner(address)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a non-owner cannot replace the signer
  for:
  - action
  - evidence-2
- id: setter-ok
  call: '0xa3816561492a90c049dcbdbfbe2a4bbb379adfde'
  data: '0x56a1c701000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xE9EEE3b0396f1C5bF78224052342Ab20E37B5551'
  reverts: false
  says: the owner's call to setTrustedSigner passes at the block
  for:
  - action
  - evidence-2
  - what
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the pinned EIP text returns empty output for an account with real code, except an EIP-7702 delegation
  for:
  - what
- id: boost-mult
  call: '0xa3816561492a90c049dcbdbfbe2a4bbb379adfde'
  fn: boostedRewardMultiplier()(uint256)
  is: 0
  says: the boosted reward multiplier is 0 at the block
  for:
  - notes
- id: harvest-lock
  call: '0xa3816561492a90c049dcbdbfbe2a4bbb379adfde'
  fn: harvestLock()(bool)
  is: true
  says: harvesting is locked at the block
  for:
  - notes
- id: stake-token
  call: '0xa3816561492a90c049dcbdbfbe2a4bbb379adfde'
  fn: stakeToken()(address)
  is: '0x01fdcf7efac83861ca12503c2acfbace99fea220'
  says: the staked token is 0x01fdcf7e
  for:
  - notes
- id: token-symbol
  call: '0x01fdcf7efac83861ca12503c2acfbace99fea220'
  fn: symbol()(string)
  is: HGD
  says: the staked token is HGD
  for:
  - evidence-3
- id: tokens-staked
  call: '0xa3816561492a90c049dcbdbfbe2a4bbb379adfde'
  fn: tokensStaked()(uint256)
  is: 18214463379051000000000000000000
  says: the proxy records staked tokens
  for:
  - evidence-3
- id: hgd-balance
  call: '0x01fdcf7efac83861ca12503c2acfbace99fea220'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa3816561492a90c049dcbdbfbe2a4bbb379adfde'
  is: 18214463379051000000000000000000
  says: the proxy holds the staked HGD tokens
  for:
  - evidence-3
- id: no-1271
  bytecode: '0x85cd626185e187a5b09f21b7507910c5652cca0b'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x85cd626185e187a5b09f21b7507910c5652cca0b'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy ERC-1271 selector
  for:
  - notes
- id: probe-mismatch
  call: '0xa3816561492a90c049dcbdbfbe2a4bbb379adfde'
  fn: depositBoost(uint256,bytes)
  args:
  - 1
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  override:
    '0xa3816561492a90c049dcbdbfbe2a4bbb379adfde':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000075': '0x000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: Invalid signature
  says: with the signer slot set to another address, a zero signature is refused with Invalid signature
  for:
  - evidence-1
- id: probe-match
  call: '0xa3816561492a90c049dcbdbfbe2a4bbb379adfde'
  fn: depositBoost(uint256,bytes)
  args:
  - 1
  - '0x44d7018f7592917438550c4166324d77f3b6af4686b5cd7f56be1ef58366886110a607fc0d40686996b4c8a15b15d2239f8b70eeb5088ceb098ca8311a1dd0861c'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  override:
    '0xa3816561492a90c049dcbdbfbe2a4bbb379adfde':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000075': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  reverts_with: 'ERC20: insufficient allowance'
  says: with the signer slot set to the test key, its signature passes the signer check and reaches the token transfer
  for:
  - evidence-1
- id: deposit-src
  source: '0x85cd626185e187a5b09f21b7507910c5652cca0b'
  file: contracts/StakingManager.sol
  line: 74
  has: function deposit(uint256 _amount) external
  says: plain deposit needs no signature
  for:
  - notes
- id: withdraw-src
  source: '0x85cd626185e187a5b09f21b7507910c5652cca0b'
  file: contracts/StakingManager.sol
  line: 138
  has: function withdraw() external
  says: withdraw needs no signature
  for:
  - notes
- id: set-mult-src
  source: '0x85cd626185e187a5b09f21b7507910c5652cca0b'
  file: contracts/StakingManager.sol
  lines:
  - 293
  - 295
  has: function setBoostedRewardMultiplier(uint256 _multiplier) external onlyOwner
  says: the owner can set the boosted multiplier
  for:
  - notes
- id: set-end-src
  source: '0x85cd626185e187a5b09f21b7507910c5652cca0b'
  file: contracts/StakingManager.sol
  lines:
  - 261
  - 263
  has: function setEndBlock(uint _endBlock) external onlyOwner
  says: the owner can reopen or close the deposit window
  for:
  - notes
- id: impl-locked
  storage: '0x85cd626185e187a5b09f21b7507910c5652cca0b'
  slot: '0x0'
  is: 255
  says: the implementation's initializers are disabled at its own address
  for:
  - notes
- id: impl-owner
  call: '0x85cd626185e187a5b09f21b7507910c5652cca0b'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation is not active at its own address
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
- who: r-a3816561-1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: StakingManager proxy 0xa3816561 (EIP-1967 implementation 0x85cd626185e187a5b09f21b7507910c5652cca0b;
    ProxyAdmin 0xe71e254e06192d2fc5429a36acb5af34b0463d46 owned by the same EOA as owner() 0xE9EEE3b0396f1C5bF78224052342Ab20E37B5551,
    no code, nonce 17): depositBoost (StakingManager.sol 85-96) requires block.number < endBlock (32,689,000), hashes
    msg.sender, _amount and ''Honggildong'' with the signed-message prefix, recovers with ecrecover (226-243) and
    requires recoveredSigner == trustedSigner (92, slot 117, which holds no address at the block); setTrustedSigner
    (298-300) is onlyOwner, owner call passes, non-owner reverts. Override probes: slot 117 set to another address
    refuses a zero signature; set to a test key its signature passes and reaches the token transfer. Plain deposit/withdraw
    need no signature; boostedRewardMultiplier 0; harvestLock true; no ERC-1271; proxy holds the staked HGD tokens.
    Not active at the block (the owner can set trustedSigner), PQ-17 migration notice INFORMATIONAL fits. Refuter
    agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: the TransparentUpgradeableProxy 0xa3816561 has EIP-1967 implementation 0x85cd626185e187a5b09f21b7507910c5652cca0b (StakingManager) and admin ProxyAdmin 0xe71e254e06192d2fc5429a36acb5af34b0463d46, whose owner equals the proxy owner 0xE9EEE3b0396f1C5bF78224052342Ab20E37B5551 (EOA, no code, nonce 17). depositBoost (StakingManager.sol 85-96) requires block.number < endBlock (32,689,000 at the block), hashes msg.sender, _amount and 'Honggildong' with the signed-message prefix, recovers with ecrecover (226-243), and requires recoveredSigner == trustedSigner (92, slot 117, not active at the block); setTrustedSigner (298-300) is onlyOwner, the owner's call passes and a non-owner reverts. State-override probes: slot 117 set to another address refuses an invalid signature; set to a test key its signature passes and reaches the token transfer. Plain deposit and withdraw need no signature; boostedRewardMultiplier 0; harvestLock true; no ERC-1271 selectors; proxy holds the staked HGD tokens. The implementation's initializers are locked (slot 0 is 255) and it is not used on its own; its proxy runs it: 0xa3816561492a90c049dcbdbfbe2a4bbb379adfde. PQ-17 migration notice INFORMATIONAL fits (trusted signer not active at the block; setTrustedSigner, owner-only); no other finding for this address."
  claims: "76258971d4030020a093c5e9f0fcffbabd9a6f9df0949f32b7ef4bb5e0e25e60"
related: []
---

## What happens

depositBoost requires an ECDSA recovery equal to the stored trusted signer. The trusted signer is not active at the block; the owner can set one with setTrustedSigner, and staking is open. If the signer's account takes real code, depositBoost reverts until replaced; EIP-7702 delegations still work.

## Evidence

- [StakingManager](https://etherscan.io/address/0x85cd626185e187a5b09f21b7507910c5652cca0b#code) recovers each boost signature with ecrecover and compares it with trustedSigner.
- [setTrustedSigner](https://etherscan.io/address/0x85cd626185e187a5b09f21b7507910c5652cca0b#code) is owner-only; the owner has no code and has sent transactions.
- [The proxy](https://etherscan.io/address/0xa3816561492a90c049dcbdbfbe2a4bbb379adfde#readContract) reports trustedSigner() not active at the block, owner() 0xE9EE…, endBlock() 32,689,000 and holds the staked HGD tokens.

## Reviewer notes

### Mechanism

The proxy is a TransparentUpgradeableProxy: its EIP-1967 slot holds 0x85cd626185e187a5b09f21b7507910c5652cca0b (StakingManager, verified), its admin slot ProxyAdmin 0xe71e254e06192d2fc5429a36acb5af34b0463d46, whose owner() is the same EOA as owner() (0xE9EEE3b0396f1C5bF78224052342Ab20E37B5551). depositBoost (StakingManager.sol 85-96) requires block.number < endBlock (32,689,000 at the block), hashes msg.sender, _amount and "Honggildong" with the signed-message prefix, calls recoverSigner (226-233: 65-byte split at 235-243, ecrecover), then requires recoveredSigner == trustedSigner (92). trustedSigner is slot 117 (line 43), not active at the block (read through the proxy); setTrustedSigner (298-300) is the only writer and is onlyOwner (OwnableUpgradeable 55-57). owner() is an EOA with no code and nonce 17; a non-owner call reverts and the owner's call passes. Under EIP-8151 ecrecover returns nothing when the recovered account has real code (an EIP-7702 delegation still recovers), so once a set signer's account takes real code, recoveredSigner is zero and the require fails for every caller until setTrustedSigner is called again; the owner can also upgrade through the ProxyAdmin. Plain deposit (74-80) and withdraw (138-158) need no signature; boostedRewardMultiplier is 0, harvestLock true. Probes: slot 117 set to another address refuses a zero signature; set to a test key, that key's signature over (caller, 1, "Honggildong") passes the require and reaches the token transfer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: depositBoost makes one ECDSA recovery and compares it with trustedSigner (92, 232); the code holds neither ERC-1271 selector.
- Ruled out: A key not active at the block closes nothing: setTrustedSigner is onlyOwner (298-300), owner() is an EOA with no code and nonce 17, and the same account owns the ProxyAdmin that can upgrade.
- Ruled out: A direct path for the same act: deposit(uint256) needs no signature but always uses multiplier 1; only depositBoost uses boostedRewardMultiplier (0 at the block, owner-settable).
- Ruled out: A signature rechecked later: depositBoost checks the signature in the same call that uses it (line 92); nothing stores it.
- Ruled out: A fixed gas amount: recoverSigner calls the ecrecover builtin directly (line 232); no gas-limited call appears.
- Ruled out: A break with nobody migrating: the dossier lists no replays; the caller pays the extra recovery cost.
- Ruled out: Unused implementation code: this address is the proxy (implementation slot at 0x85cd...), initialized with owner and staked tokens; the implementation's initializers are locked (slot 0 is 255); it is not used on its own; its proxy runs it: 0xa3816561492a90c049dcbdbfbe2a4bbb379adfde.
- Ruled out: Copies: none listed in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
