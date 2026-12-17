---
id: staticatokenlm-048459e4-meta-deposit-signature
format: 2
title: Static aGHO wrapper accepts signed deposits and permits checked with ECDSA alone
status: confirmed
severity: MEDIUM
justification: A forged signature turns a user's approved aGHO into shares for any receiver; Aave governance can upgrade it
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-16
block: 26640000
contract:
  address: "0x048459e4fb3402e58d8900af7283ad574b91d742"
  name: "StaticATokenLM"
  project: aave
  label:
  code: verified
  code_url: https://etherscan.io/address/0x048459e4fb3402e58d8900af7283ad574b91d742#code
  proxy_of: "0xf487b5787f79e2284ba755f094f1f8feb17b5e79"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd3cf979e676265e4f6379749dece4708b9a22476"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the wrapper to check signatures through ERC-1271 or a post-quantum scheme, or remove its signed deposit,
  withdrawal and permit.
evidence_level: source
checks:
- id: meta-sig
  source: '0xf487b5787f79e2284ba755f094f1f8feb17b5e79'
  file: src/StaticATokenLM.sol
  line: 155
  has: depositor == ecrecover(digest, sigParams.v, sigParams.r, sigParams.s),
  says: metaDeposit accepts the signature when ecrecover returns the depositor named in the call
  for:
  - what
  - evidence-1
  - justification
- id: refuses-1271
  call: '0x048459e4fb3402e58d8900af7283ad574b91d742'
  data: '0xea9be77c00000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001cf13bc8fef3c93f44cff4a6957aecc6cf4e7ce2a8554316337832bb629c6400ef771d5ffa1c77d8709712d21f4d6df520ee41e07ca215cee07b82b81e37e88296'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000013300000000000000000000000000000000000000000000000000000000000000'
  says: a depositor with code that answers the ERC-1271 magic value is still refused with the invalid-signature error
  for:
  - what
  - justification
- id: no-1271
  bytecode: '0xf487b5787f79e2284ba755f094f1f8feb17b5e79'
  has: '1626ba7e'
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - what
  - justification
- id: pull-atoken
  source: '0xf487b5787f79e2284ba755f094f1f8feb17b5e79'
  file: src/StaticATokenLM.sol
  line: 479
  has: _aToken.safeTransferFrom(depositor, address(this), assets);
  says: a deposit of aTokens pulls them from the depositor
  for:
  - what
  - evidence-2
  - justification
- id: pull-gho
  source: '0xf487b5787f79e2284ba755f094f1f8feb17b5e79'
  file: src/StaticATokenLM.sol
  line: 476
  has: IERC20(cachedATokenUnderlying).safeTransferFrom(depositor, address(this), assets);
  says: a deposit into Aave pulls the underlying token from the depositor
  for:
  - what
- id: mint
  source: '0xf487b5787f79e2284ba755f094f1f8feb17b5e79'
  file: src/StaticATokenLM.sol
  line: 482
  has: _mint(receiver, shares);
  says: the shares go to the receiver named in the signed call
  for:
  - what
  - evidence-2
  - justification
- id: atoken
  call: '0x048459e4fb3402e58d8900af7283ad574b91d742'
  fn: aToken()(address)
  is: '0x00907f9921424583e7ffBfEdf84F92B7B2Be4977'
  says: the wrapped aToken is Aave's aGHO
  for:
  - what
- id: asset
  call: '0x048459e4fb3402e58d8900af7283ad574b91d742'
  fn: asset()(address)
  is: '0x40D16FC0246aD3160Ccc09B8D0D3A2cD28aE6C2f'
  says: the underlying asset is GHO
  for:
  - what
- id: withdraw-sig
  source: '0xf487b5787f79e2284ba755f094f1f8feb17b5e79'
  file: src/StaticATokenLM.sol
  line: 214
  has: owner == ecrecover(digest, sigParams.v, sigParams.r, sigParams.s),
  says: metaWithdraw accepts the signature when ecrecover returns the owner named in the call
  for:
  - notes
- id: withdraw-allow
  source: '0xf487b5787f79e2284ba755f094f1f8feb17b5e79'
  file: src/StaticATokenLM.sol
  lines:
  - 515
  - 518
  has: allowance[owner][msg.sender]
  says: a withdrawal for another owner also spends the caller's share allowance from that owner
  for:
  - notes
- id: permit-sig
  source: '0xf487b5787f79e2284ba755f094f1f8feb17b5e79'
  file: src/ERC20.sol
  line: 122
  has: address signer = ECDSA.recover(
  says: the share token's permit recovers its signer with ECDSA
  for:
  - notes
- id: permit-owner
  source: '0xf487b5787f79e2284ba755f094f1f8feb17b5e79'
  file: src/ERC20.sol
  line: 135
  has: require(signer == owner, 'INVALID_SIGNER');
  says: the permit is accepted when the recovered signer is the owner named in the call
  for:
  - notes
- id: shares
  call: '0x048459e4fb3402e58d8900af7283ad574b91d742'
  fn: totalSupply()(uint256)
  is: '0'
  says: the wrapper has no shares outstanding at the block
  for:
  - evidence-3
  - notes
- id: assets
  call: '0x048459e4fb3402e58d8900af7283ad574b91d742'
  fn: totalAssets()(uint256)
  is: '0'
  says: the wrapper holds no aGHO at the block
  for:
  - evidence-3
  - notes
- id: cap-closed
  call: '0x048459e4fb3402e58d8900af7283ad574b91d742'
  fn: deposit(uint256,address)(uint256)
  args:
  - '1000000000000000000'
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'ERC4626: deposit more than max'
  says: a deposit of GHO into Aave through the wrapper reverts at the block
  for:
  - notes
- id: gho-config
  call: '0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2'
  fn: getConfiguration(address)(uint256)
  args:
  - '0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f'
  is: '7237005577332262213973186563042994240829457245289483053721248296236459491328'
  says: GHO is active and not paused in the Aave pool, and its supply cap is 1 GHO
  for:
  - notes
- id: cap-rule
  source: '0xf487b5787f79e2284ba755f094f1f8feb17b5e79'
  file: src/StaticATokenLM.sol
  line: 400
  has: 'return currentSupply > supplyCap ? 0 : supplyCap - currentSupply;'
  says: the wrapper allows deposits into Aave up to the room left under GHO's supply cap
  for:
  - notes
- id: gho-supply
  call: '0x00907f9921424583e7ffbfedf84f92b7b2be4977'
  fn: totalSupply()(uint256)
  is: '135328444285696331701168383'
  says: aGHO supply is about 135.3 million, far above the cap
  for:
  - notes
- id: team-name
  call: '0x048459e4fb3402e58d8900af7283ad574b91d742'
  fn: name()(string)
  is: Static Aave Ethereum GHO
  says: the wrapper names itself Static Aave Ethereum GHO on chain
  for:
  - project
- id: book
  ref: https://github.com/bgd-labs/aave-address-book/blob/6edf97ef912ad58688518f9acf454c92bb89d25d/src/AaveV3Ethereum.sol#L606
  says: Aave's address book lists this address as GHO_STATIC_A_TOKEN of Aave V3 Ethereum
  for:
  - project
- id: proxy-owner
  call: '0xd3cf979e676265e4f6379749dece4708b9a22476'
  fn: owner()(address)
  is: '0x5300A1a15135EA4dc7aD5a167152C01EFc9b192A'
  says: the proxy admin is owned by 0x5300...192a
  for:
  - action
  - justification
- id: acl-admin
  call: '0x2f39d218133afab8f2b819b1066c7e434ad94e9e'
  fn: getACLAdmin()(address)
  is: '0x5300A1a15135EA4dc7aD5a167152C01EFc9b192A'
  says: that owner is the ACL admin of Aave V3 Ethereum, its governance executor
  for:
  - action
  - justification
- id: atoken-no-cap
  source: '0xf487b5787f79e2284ba755f094f1f8feb17b5e79'
  file: src/StaticATokenLM.sol
  lines:
  - 467
  - 468
  has: 'if (depositToAave) {'
  says: the supply-cap limit applies only to deposits of GHO into Aave, not to deposits of aGHO
  for:
  - notes
- id: preview
  call: '0x048459e4fb3402e58d8900af7283ad574b91d742'
  fn: previewDeposit(uint256)(uint256)
  args:
  - '1000000000000000000'
  is: '1000000000000000000'
  says: a deposit of 1 aGHO gives 1 share at the block, so the nonzero-shares test passes
  for:
  - notes
- id: configurator-impl
  storage: '0x64b761d848206f447fe2dd461b0c635ec39ebb27'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xff42ce30054dce7dc7c1282a9a497aa58eabce99'
  says: Aave's PoolConfigurator runs the implementation cited below
  for:
  - notes
- id: set-supply-cap
  source: '0xff42ce30054dce7dc7c1282a9a497aa58eabce99'
  file: lib/aave-v3-origin-private/src/contracts/protocol/pool/PoolConfigurator.sol
  lines:
  - 303
  - 306
  has: onlyRiskOrPoolAdmins
  says: GHO's supply cap is raised through setSupplyCap, which only Aave's risk or pool admins can call
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: metaDeposit (StaticATokenLM.sol:155) requires depositor == ecrecover with no ERC-1271 path (selector absent, 1271 depositor refused); aGHO deposit path has no cap test and is live"
  claims: "9b3ea3018ec255cccbd9496c8b9cfc5cf9b183d9da343bf933fcc6a1d4e69d50"
related: []
---

## What happens

This wrapper turns Aave's aGHO into shares. Its signed deposit pulls the depositor's approved aGHO and mints shares to whichever receiver the signature names, and it checks the signature with ecrecover alone. Someone who can compute a depositor's key takes the aGHO that user approved to the wrapper.

## Evidence

- [metaDeposit](https://etherscan.io/address/0xf487b5787f79e2284ba755f094f1f8feb17b5e79#code) requires the depositor to equal the address ecrecover returns.
- [_deposit](https://etherscan.io/address/0xf487b5787f79e2284ba755f094f1f8feb17b5e79#code) pulls the tokens from the depositor and mints the shares to the receiver.
- [The wrapper](https://etherscan.io/address/0x048459e4fb3402e58d8900af7283ad574b91d742) has no shares outstanding and holds no aGHO at block 26,640,000.

## Reviewer notes

### Mechanism

The proxy runs StaticATokenLM (revision 2) at 0xf487...5e79, wrapping aGHO (0x0090...4977) over GHO. metaDeposit (StaticATokenLM.sol lines 116-175) builds an EIP-712 digest over depositor, receiver, amount, nonce and deadline and requires depositor == ecrecover(...) (line 155), with no ERC-1271 path. _deposit then pulls aGHO (line 479) or GHO (line 476) from the depositor and mints the shares to the receiver (line 482). A holder of a depositor's recovered key names itself as receiver and takes, as shares, whatever aGHO the depositor approved to the wrapper. That is each user's own money; nothing is pooled in the wrapper at the block. metaWithdraw (lines 178-219) checks the owner the same way (line 214); a relayer also spends its share allowance from the owner (lines 515-518). The share token's permit (ERC20.sol lines 108-140) recovers with ECDSA and compares with the owner, so a forged permit grants that allowance and the shares can then be redeemed to any receiver.

### Checks

- Header facts at block 26,640,000. The proxy admin's owner is 0x5300...192a, Aave V3 Ethereum's ACL admin, so an upgrade is a governance action.
- Live and unused at the block: no shares outstanding and no aGHO held. The aGHO deposit path has no supply-cap test; its guards are the signer's deadline and nonce, a nonzero receiver, a nonzero share amount (1 aGHO gives 1 share), the depositor's allowance, and GHO not being paused, which it is not.
- The GHO deposit path into the Aave pool reverts because GHO's supply cap of 1 GHO is below the 135.3 million aGHO supply. Aave's risk or pool admins can reopen it by raising the cap through the PoolConfigurator's setSupplyCap.
- Ruled out: an ERC-1271 path: no isValidSignature selector in the implementation, and a depositor with code that answers the ERC-1271 magic value is refused.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26640000.
- 2026-12-17: judgment written for #3208.
- 2026-12-17: confirm review for #3240: the aGHO path is live and unused rather than dormant; the setter and holders that reopen the GHO path are named; the question on allowances is dropped. MEDIUM kept.
