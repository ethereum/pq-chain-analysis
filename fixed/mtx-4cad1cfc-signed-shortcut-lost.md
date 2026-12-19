---
id: mtx-4cad1cfc-signed-shortcut-lost
format: 2
title: MTX token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4cad1cfc1341eb064da0a7288f2afce1782b0b94'
  name: MTX
  code: verified
  code_url: https://etherscan.io/address/0xd679d1e3445791d2b3f49298a16d10f32236d8cd#code
  proxy_of: '0xd679d1e3445791d2b3f49298a16d10f32236d8cd'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd49dcb9dca7f03dbe2e38eb555ae47b47bde64a1'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell MTX holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: impl
  storage: '0x4cad1cfc1341eb064da0a7288f2afce1782b0b94'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d679d1e3445791d2b3f49298a16d10f32236d8cd'
  says: the proxy runs the MTX implementation 0xd679d1e3
  for:
  - evidence-1
  - evidence-2
  - what
- id: recover
  source: '0xd679d1e3445791d2b3f49298a16d10f32236d8cd'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0xd679d1e3445791d2b3f49298a16d10f32236d8cd'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 64
  - 69
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xd679d1e3445791d2b3f49298a16d10f32236d8cd'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 151
  has: if (signer == address(0)) {
  says: a zero result of ecrecover becomes an InvalidSignature error
  for:
  - evidence-1
  - what
- id: throw
  source: '0xd679d1e3445791d2b3f49298a16d10f32236d8cd'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an InvalidSignature error
  for:
  - evidence-1
  - what
- id: approve
  source: '0xd679d1e3445791d2b3f49298a16d10f32236d8cd'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 147
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xd679d1e3445791d2b3f49298a16d10f32236d8cd'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0xd679d1e3445791d2b3f49298a16d10f32236d8cd'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: supply
  call: '0x4cad1cfc1341eb064da0a7288f2afce1782b0b94'
  fn: totalSupply()(uint256)
  is: '4800000000000000000000000'
  says: 4,800,000 MTX (18 decimals) exist at the block
  for:
  - evidence-3
  - what
  - whose
- id: alloc
  source: '0xd679d1e3445791d2b3f49298a16d10f32236d8cd'
  file: contracts/mtx.sol
  lines:
  - 45
  - 56
  has: // 45% for echosystem
  says: initialize mints the supply to the project's ecosystem, treasury, foundation, strategic partners and grants
    addresses
  for:
  - evidence-3
  - whose
- id: bal-eco
  call: '0x4cad1cfc1341eb064da0a7288f2afce1782b0b94'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7642DF67b59B3a00Ae23AC65C0aAFaEED71ad30B'
  is: '2160000000000000000000000'
  says: the ecosystem address holds 2,160,000 MTX
  for:
  - evidence-3
  - whose
- id: bal-treasury
  call: '0x4cad1cfc1341eb064da0a7288f2afce1782b0b94'
  fn: balanceOf(address)(uint256)
  args:
  - '0xACEc27b124C242fFEAaDFa07e4893874bEfe9151'
  is: '960000000000000000000000'
  says: the treasury address holds 960,000 MTX
  for:
  - evidence-3
  - whose
- id: bal-foundation
  call: '0x4cad1cfc1341eb064da0a7288f2afce1782b0b94'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000FfE009d87824820F692f8bF145A1472e9000'
  is: '958989992204703288338520'
  says: the foundation address, also the owner, holds about 958,990 MTX
  for:
  - evidence-3
  - whose
- id: bal-partners
  call: '0x4cad1cfc1341eb064da0a7288f2afce1782b0b94'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa6bEa33201DA362C7F50133836ea7263f2BaDF1c'
  is: '720000000000000000000000'
  says: the strategic partners and grants address holds 720,000 MTX
  for:
  - evidence-3
  - whose
- id: owner
  call: '0x4cad1cfc1341eb064da0a7288f2afce1782b0b94'
  fn: owner()(address)
  is: '0x0000FfE009d87824820F692f8bF145A1472e9000'
  says: the token's owner is the foundation address 0x0000FfE0
  for:
  - what
  - whose
- id: owner-code
  code: '0x0000ffe009d87824820f692f8bf145a1472e9000'
  is: delegation
  says: the owner is an account with an EIP-7702 delegation, a live key
  for:
  - what
- id: mint
  source: '0xd679d1e3445791d2b3f49298a16d10f32236d8cd'
  file: contracts/mtx.sol
  lines:
  - 65
  - 66
  has: function mint(address to, uint256 amount) external onlyOwner {
  says: the owner can mint any amount
  for:
  - what
- id: admin-slot
  storage: '0x4cad1cfc1341eb064da0a7288f2afce1782b0b94'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000d49dcb9dca7f03dbe2e38eb555ae47b47bde64a1'
  says: the proxy's admin is the ProxyAdmin 0xd49dcb9d
  for:
  - what
- id: admin-owner
  call: '0xd49dcb9dca7f03dbe2e38eb555ae47b47bde64a1'
  fn: owner()(address)
  is: '0x0000FfE009d87824820F692f8bF145A1472e9000'
  says: the ProxyAdmin is owned by the token's owner
  for:
  - what
- id: upgrade
  source: '0x4cad1cfc1341eb064da0a7288f2afce1782b0b94'
  file: '@openzeppelin/contracts/proxy/transparent/ProxyAdmin.sol'
  lines:
  - 38
  - 42
  has: ) public payable virtual onlyOwner {
  says: the ProxyAdmin's owner can upgrade the proxy with upgradeAndCall
  for:
  - what
- id: initialized
  storage: '0x4cad1cfc1341eb064da0a7288f2afce1782b0b94'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized (version 1)
  for:
  - what
- id: hook-unset
  storage: '0x4cad1cfc1341eb064da0a7288f2afce1782b0b94'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no transfer hook is set and the hook is inactive
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-4cad1cfc, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MTX token proxy 0x4cad (added in review): OZ permit is ECDSA only (zero recovery reverts); approve
    stays open; open (only the deadline guards it). The copy in use, with Uniswap v4 trading; the sibling 0xC146
    deployed a block earlier is untouched. The initializer''s allocation addresses hold 99.98% of 4.8M MTX (whose
    = operator). The owner (EIP-7702-delegated account) also owns the ProxyAdmin. INFORMATIONAL PQ-19, liveness.
    The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit and approve code plus pinned-block proxy, initialization, balance and ownership checks support PQ-19; permit remains live and no duplicate is listed."
  claims: "db2e2bd55b2e40b122e473843214519481e5027508ad1e7ad4f55d91543db5a6"
related: []
---

## What happens

MTX sets an allowance by approve, or by permit when ECDSA recovers the holder. A holder whose account takes real code recovers as zero, so permit reverts; approve still works, as does an EIP-7702 delegation. 4,800,000 tokens exist; its owner can mint and upgrade.

## Evidence

- [permit](https://etherscan.io/address/0xd679d1e3445791d2b3f49298a16d10f32236d8cd#code) sets the allowance only when ECDSA recovers the holder named in the call; a zero recovery reverts.
- [approve](https://etherscan.io/address/0xd679d1e3445791d2b3f49298a16d10f32236d8cd#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0x4cad1cfc1341eb064da0a7288f2afce1782b0b94#readProxyContract) has 4,800,000 MTX, almost all at the allocation addresses its initializer names.

## Reviewer notes

### Mechanism

0x4cad1cfc is a transparent proxy whose EIP-1967 implementation slot holds 0xd679d1e3 (MTX). MTX inherits OpenZeppelin v5 ERC20PermitUpgradeable and does not override permit or approve. permit (ERC20PermitUpgradeable.sol lines 47-70) checks the deadline, hashes the EIP-712 permit with the owner's next nonce, recovers the signer with ECDSA.recover and reverts unless it equals the owner argument, then sets that owner's allowance. ECDSA.tryRecover (ECDSA.sol lines 128-154) calls ecrecover with all remaining gas and turns a zero result into InvalidSignature, which recover throws as ECDSAInvalidSignature (line 173). Under EIP-8151 a holder whose account has real code recovers as zero, so permit reverts for it; an EIP-7702 delegation still recovers. approve (ERC20Upgradeable.sol lines 143-147) sets the caller's own allowance with no signature. At block 26,438,999 the proxy is initialized (version 1), totalSupply is 4,800,000 MTX, the transfer hook is unset, owner() is 0x0000FfE0 (an account with an EIP-7702 delegation), which also owns the ProxyAdmin 0xd49dcb9d, so it can mint (mtx.sol line 65) and upgrade (ProxyAdmin.sol lines 38-42). The four allocation addresses of initialize (mtx.sol lines 45-56: ecosystem, treasury, foundation, partners and grants) hold 4,798,989.99 MTX together; the foundation address is the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20PermitUpgradeable.sol lines 47-70) and the implementation's runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover is called with all remaining gas (ECDSA.sol line 148), no fixed gas amount.
- Ruled out: implementation code unused on its own: this address is the proxy, initialized (version 1), with 4,800,000 MTX in supply held at the block.
- Ruled out: a second signed path: the MTX source has no recovery other than permit; mint and the transfer-hook settings are owner-only.
- Ruled out: the other MTX proxy 0xC146507f9fbAA1Cd66588F13074FF55d35f99fF8 runs the same implementation with its own state and is its own row; the implementation 0x13b9836c with the same code hash is filed separately.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
