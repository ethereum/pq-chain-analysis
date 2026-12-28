---
id: nnsstaking-b168615d-signer-upgrade-only
format: 2
title: NNS staking reward claims stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, stakers lose the reward claim and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb168615d5e3f8c8e58ca9a48aaa7d936bb77cc6e'
  name: NNSStaking
  code: verified
  code_url: https://etherscan.io/address/0x9e1579e329f7f3558c317988a8076528af1d4725#code
  proxy_of: '0x9e1579e329f7f3558c317988a8076528af1d4725'
  copies: 1
  upgradeable: 'yes'
  admin: '0xeba5c66565569a6f16cdf1083d5b4adb0ad6ce55'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the proxy to a new signer before the signer's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0xb168615d5e3f8c8e58ca9a48aaa7d936bb77cc6e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x9e1579e329f7f3558c317988a8076528af1d4725'
  says: the proxy runs NNSStaking 0x9e1579…4725
  for:
  - what
- id: admin
  storage: '0xb168615d5e3f8c8e58ca9a48aaa7d936bb77cc6e'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0xeba5c66565569a6f16cdf1083d5b4adb0ad6ce55'
  says: the proxy admin is ProxyAdmin 0xeba5…ce55
  for:
  - action
  - evidence-3
  - justification
  - what
- id: upgrade-dispatch
  source: '0xb168615d5e3f8c8e58ca9a48aaa7d936bb77cc6e'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  lines:
  - 88
  - 95
  has: if (selector == ITransparentUpgradeableProxy.upgradeTo.selector) {
  says: the proxy's admin can dispatch upgradeTo
  for:
  - action
  - evidence-3
  - what
- id: signer
  call: '0xb168615d5e3f8c8e58ca9a48aaa7d936bb77cc6e'
  fn: signer()(address)
  is: '0xEe6E78D2187f3A75C34F73eA66A16aDa4e243c17'
  says: the stored signer is 0xEe6E…3c17
  for:
  - justification
  - what
- id: signer-code
  code: '0xee6e78d2187f3a75c34f73ea66a16ada4e243c17'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0xee6e78d2187f3a75c34f73ea66a16ada4e243c17'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - evidence-2
- id: recover
  source: '0x9e1579e329f7f3558c317988a8076528af1d4725'
  file: contracts/NNSStaking.sol
  line: 126
  has: address msgSigner = hash.toEthSignedMessageHash().recover(signature);
  says: withdraw recovers the signature with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x9e1579e329f7f3558c317988a8076528af1d4725'
  file: contracts/NNSStaking.sol
  line: 127
  has: require(msgSigner == signer, "invalid signature");
  says: withdraw requires the recovered address equal the stored signer
  for:
  - evidence-1
  - what
- id: pays
  source: '0x9e1579e329f7f3558c317988a8076528af1d4725'
  file: contracts/NNSStaking.sol
  line: 131
  has: coin.safeTransfer(msg.sender, value);
  says: withdraw pays the caller in the reward coin
  for:
  - what
- id: ecrecover
  source: '0x9e1579e329f7f3558c317988a8076528af1d4725'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile directly, with no code check
  for:
  - evidence-1
  - what
- id: erc1271
  bytecode: '0x9e1579e329f7f3558c317988a8076528af1d4725'
  has: '0x1626ba7e'
  absent: true
  says: the implementation has no ERC-1271 selector, so a signer with real code is not asked another way
  for:
  - justification
  - what
- id: init-write
  source: '0x9e1579e329f7f3558c317988a8076528af1d4725'
  file: contracts/NNSStaking.sol
  line: 64
  has: signer = _signer;
  says: initialize sets the signer
  for:
  - evidence-2
- id: init-mod
  source: '0x9e1579e329f7f3558c317988a8076528af1d4725'
  file: contracts/NNSStaking.sol
  line: 60
  has: ) public initializer {
  says: initialize is an initializer and can run once
  for:
  - evidence-2
- id: init-spent
  call: '0xb168615d5e3f8c8e58ca9a48aaa7d936bb77cc6e'
  fn: initialize(address,address,address)()
  args:
  - '0x4af84535625fe40990bfb35019b944a9933f7593'
  - '0x5fa20d59d2a907e5fed9fb80b4a8d9f0d069a48d'
  - '0xee6e78d2187f3a75c34f73ea66a16ada4e243c17'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize called again reverts, so the signer cannot be set again
  for:
  - action
  - evidence-2
  - justification
- id: no-setter
  selector: '0x9e1579e329f7f3558c317988a8076528af1d4725'
  fn: setSigner(address)
  absent: true
  says: the implementation has no setSigner selector
  for:
  - action
- id: stake
  source: '0x9e1579e329f7f3558c317988a8076528af1d4725'
  file: contracts/NNSStaking.sol
  lines:
  - 67
  - 85
  has: function stake(uint256[] calldata _tokenIds) public nonReentrant {
  says: stake takes an NFT from the caller into the contract
  for:
  - what
- id: unstake
  source: '0x9e1579e329f7f3558c317988a8076528af1d4725'
  file: contracts/NNSStaking.sol
  lines:
  - 87
  - 108
  has: function unstake(uint256[] calldata _tokenIds) public nonReentrant {
  says: unstake returns a staked NFT to the caller without a signature
  for:
  - what
- id: nft-held
  call: '0x4af84535625fe40990bfb35019b944a9933f7593'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb168615d5e3f8c8e58ca9a48aaa7d936bb77cc6e'
  is: 187
  says: the contract holds 187 NNS NFTs at the block
  for:
  - what
- id: coin-held
  call: '0x5fa20d59d2a907e5fed9fb80b4a8d9f0d069a48d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb168615d5e3f8c8e58ca9a48aaa7d936bb77cc6e'
  is: 0
  says: the contract holds no NOGS at the block
  for:
  - what
- id: nft-symbol
  call: '0x4af84535625fe40990bfb35019b944a9933f7593'
  fn: symbol()(string)
  is: NNS
  says: the staked NFT collection is NNS
  for:
  - what
- id: coin-symbol
  call: '0x5fa20d59d2a907e5fed9fb80b4a8d9f0d069a48d'
  fn: symbol()(string)
  is: NOGS
  says: the reward token is NOGS
  for:
  - what
- id: pa-owner
  call: '0xeba5c66565569a6f16cdf1083d5b4adb0ad6ce55'
  fn: owner()(address)
  is: '0x9Ea39C35EE1a133B642377f407f6C955f86b2FF0'
  says: the ProxyAdmin is owned by 0x9Ea3…2FF0
  for:
  - action
  - evidence-3
  - justification
- id: pa-owner-code
  code: '0x9ea39c35ee1a133b642377f407f6c955f86b2ff0'
  is: empty
  says: the admin owner is an account with no code
  for:
  - action
- id: pa-owner-nonce
  nonce: '0x9ea39c35ee1a133b642377f407f6c955f86b2ff0'
  is: 39
  says: the admin owner has sent 39 transactions
  for:
  - action
  - evidence-3
- id: upgrade-ok
  call: '0xeba5c66565569a6f16cdf1083d5b4adb0ad6ce55'
  data: '0x99a88ec4000000000000000000000000b168615d5e3f8c8e58ca9a48aaa7d936bb77cc6e0000000000000000000000009e1579e329f7f3558c317988a8076528af1d4725'
  from: '0x9ea39c35ee1a133b642377f407f6c955f86b2ff0'
  is: 0x
  says: ProxyAdmin.upgrade(proxy, implementation) called from the owner succeeds
  for:
  - action
  - evidence-3
  - justification
- id: upgrade-other
  call: '0xeba5c66565569a6f16cdf1083d5b4adb0ad6ce55'
  data: '0x99a88ec4000000000000000000000000b168615d5e3f8c8e58ca9a48aaa7d936bb77cc6e0000000000000000000000009e1579e329f7f3558c317988a8076528af1d4725'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: upgrade called from another address reverts
  for:
  - action
- id: "who-sends"
  source: "0x9e1579e329f7f3558c317988a8076528af1d4725"
  file: "contracts/NNSStaking.sol"
  line: 124
  has: "abi.encodePacked(msg.sender, value, nonce, expiry)"
  says: "withdraw acts for its sender: stakers send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "way-out"
  source: "0x9e1579e329f7f3558c317988a8076528af1d4725"
  file: "contracts/NNSStaking.sol"
  lines: [87, 92]
  has: "function unstake(uint256[] calldata _tokenIds) public nonReentrant {"
  says: "unstaking needs no signature"
  for:
  - what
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
- who: r-b168615d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signer-upgrade-only (PQ-17, INFORMATIONAL): this NNSStaking proxy trusts one stored signer
    for reward claims, and only a proxy upgrade can replace it, so it is a signer-upgrade-only notice rather than
    a rotate-signer notice. At block 26,438,999 the signer 0xEe6E...3c17 has no code and nonce 0, initialize already
    reverted as spent, and the proxy holds 187 NNS NFTs and 0 NOGS (the signed claim is live but pays nothing today).
    Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: proxy delegates to NNSStaking; withdraw recovers ECDSA signer and compares to stored signer; signer written only in initialize (spent); ProxyAdmin owner can upgrade; no ERC-1271"
  claims: "372f1253783586ce6058b5506bf5d51c95df25c8b7196afc58e953bf17405e22"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: only reward claims stop; the 187 staked NFTs leave by unstake with no signature (way-out check); signer set once, only an upgrade replaces it, so third-party holds."
  claims: "12db2055ec9db3c80cc2775ed6d8a91e52f86d4177820ec2a3d74242dfd54c94"
related: []
---

## What happens

Stakers take their NOGS rewards with an ECDSA signature of one stored key. If its account takes real code, rewards stop until an upgrade and stakers can't make it vouch; an EIP-7702 delegation still works. Unstaking the 187 NNS NFTs it holds needs no signature.

## Evidence

- The [verified source](https://etherscan.io/address/0x9e1579e329f7f3558c317988a8076528af1d4725#code) recovers each withdrawal signature with ECDSA and requires it to equal the stored signer; an EIP-7702 delegation still recovers.
- The [signer](https://etherscan.io/address/0xEe6E78D2187f3A75C34F73eA66A16aDa4e243c17) has no code and has never sent a transaction; initialize, which sets it, has already run.
- The [proxy admin](https://etherscan.io/address/0xeba5c66565569a6f16cdf1083d5b4adb0ad6ce55#code), owned by an account with 39 transactions, can upgrade the proxy to a new signer.

## Reviewer notes

### Mechanism

The proxy 0xb168…cc6e is a TransparentUpgradeableProxy: its EIP-1967 implementation slot holds NNSStaking 0x9e1579…4725 and its admin slot holds ProxyAdmin 0xeba5…ce55. withdraw (NNSStaking.sol lines 116-135) hashes (msg.sender, value, nonce, expiry), recovers it with OpenZeppelin ECDSA (toEthSignedMessageHash().recover, line 126; ECDSA.recover calls the ecrecover precompile directly, ECDSA.sol line 139) and requires the result equal the stored signer (line 127), then pays the caller coin (line 131). signer is written only in initialize (line 64), which the proxy has already run (slot 0 is 1; calling initialize reverts as already initialized); no other function writes it. The ProxyAdmin is owned by EOA 0x9Ea3…2FF0 (nonce 39); ProxyAdmin.upgrade(proxy, impl) from it succeeds, while from another address it reverts. Under EIP-8151 the precompile returns empty output when the signer's account has real code; Solidity's ecrecover then returns address(0) (an invalid signature reverts 'ECDSA: invalid signature' today) and withdraw reverts. At the block the signer 0xEe6E…3c17 has no code and nonce 0; the proxy holds 187 NNS NFTs and 0 NOGS; unstake (lines 87-108) needs no signature. Amended text: stakers need the key's signature and lose the reward claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Their way out needs no signature of it: unstake returns the NFTs.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with real code: withdraw calls ECDSA.recover directly (line 126, ECDSA.sol line 139) and the implementation bytecode has no 0x1626ba7e selector.
- Ruled out: a function that replaces the signer: the verified source writes signer only in initialize (line 64), initialize reverts as already initialized, and the compiled selectors are the five functions and their getters, with no setter.
- Ruled out: a closed path: signer is set to 0xEe6E…3c17, an account with no code and nonce 0; no pause; the proxy admin's owner (nonce 39) can upgrade, and upgrade succeeds in an eth_call.
- Ruled out: a failure with nobody migrating: ECDSA.recover uses the Solidity ecrecover builtin, whose STATICCALL is preceded by GAS in the disassembly, so all gas is forwarded; no fixed gas amount; the dossier lists no replay.
- Ruled out: locked funds: unstake (lines 87-108) returns a staked NFT to its staker without a signature, and the contract holds 0 NOGS.
- Ruled out: copies: the reader's table lists this proxy as the only account running 0x9e1579…4725's code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
