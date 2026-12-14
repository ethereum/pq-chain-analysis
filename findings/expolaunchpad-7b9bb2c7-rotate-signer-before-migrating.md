---
id: expolaunchpad-7b9bb2c7-rotate-signer-before-migrating
format: 2
title: Expo Gacha launches stop if the quote signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the quote signer's account takes real code; the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b9bb2c72c2de255840b75d08e7d4c4da58d0ef2'
  name: ExpoLaunchpad
  code: verified
  code_url: https://etherscan.io/address/0x7b9bb2c72c2de255840b75d08e7d4c4da58d0ef2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcaf9e72a7d536dfa1bd268ff9afcce476cdf56ab'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the quote signer with setQuoteSigner before its account takes real code or the pool accepts launches
  from this contract.
evidence_level: source
checks:
- id: recover
  source: '0x7b9bb2c72c2de255840b75d08e7d4c4da58d0ef2'
  file: src/v3/ExpoLaunchpad.sol
  line: 122
  has: if (ECDSA.recover(quoteDigest(q), signature) != quoteSigner) revert BadSignature();
  says: launch requires ECDSA to recover the stored quoteSigner from the quote signature
  for:
  - evidence-1
  - justification
  - what
- id: creator
  source: '0x7b9bb2c72c2de255840b75d08e7d4c4da58d0ef2'
  file: src/v3/ExpoLaunchpad.sol
  line: 118
  has: if (msg.sender != q.creator) revert Unauthorized();
  says: only the quote's creator can launch it
  for:
  - what
- id: create
  source: '0x7b9bb2c72c2de255840b75d08e7d4c4da58d0ef2'
  file: src/v3/ExpoLaunchpad.sol
  line: 126
  has: configId = pool.createLaunchpadConfig(
  says: a valid launch creates a gacha configuration on the pool
  for:
  - what
- id: keyowner
  source: '0x7b9bb2c72c2de255840b75d08e7d4c4da58d0ef2'
  file: src/v3/ExpoLaunchpad.sol
  line: 35
  has: but only with economics Expo's quote key signed
  says: the source names the quote key as Expo's own
  for:
  - action
  - what
- id: setter
  source: '0x7b9bb2c72c2de255840b75d08e7d4c4da58d0ef2'
  file: src/v3/ExpoLaunchpad.sol
  line: 88
  has: quoteSigner = signer;
  says: setQuoteSigner replaces the quote signer
  for:
  - action
  - evidence-1
  - justification
- id: setterowner
  source: '0x7b9bb2c72c2de255840b75d08e7d4c4da58d0ef2'
  file: src/v3/ExpoLaunchpad.sol
  line: 86
  has: function setQuoteSigner(address signer) external onlyOwner {
  says: only the owner can replace the quote signer
  for:
  - action
  - evidence-1
  - justification
- id: ecrecover
  source: '0x7b9bb2c72c2de255840b75d08e7d4c4da58d0ef2'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - evidence-1
  - what
- id: zero
  source: '0x7b9bb2c72c2de255840b75d08e7d4c4da58d0ef2'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 149
  - 150
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is an invalid signature
  for:
  - what
- id: throw
  source: '0x7b9bb2c72c2de255840b75d08e7d4c4da58d0ef2'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature
  for:
  - what
- id: signer
  call: '0x7b9bb2c72c2de255840b75d08e7d4c4da58d0ef2'
  fn: quoteSigner()(address)
  is: '0xe3d5732b7692eadcbb03e4a712cd26a0dc36a689'
  says: the stored quote signer at the block
  for:
  - what
- id: signercode
  code: '0xe3d5732b7692eadcbb03e4a712cd26a0dc36a689'
  is: empty
  says: the quote signer has no code at the block
  for:
  - notes
- id: owner
  call: '0x7b9bb2c72c2de255840b75d08e7d4c4da58d0ef2'
  fn: owner()(address)
  is: '0xcaf9e72a7d536dfa1bd268ff9afcce476cdf56ab'
  says: the launchpad's owner at the block
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0xcaf9e72a7d536dfa1bd268ff9afcce476cdf56ab'
  is: 168
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0xcaf9e72a7d536dfa1bd268ff9afcce476cdf56ab'
  is: delegation
  target: '0x69007702764179f14f51cdce752f4f775d74e139'
  says: the owner's account holds an EIP-7702 delegation, not real code
  for:
  - justification
- id: pool
  call: '0x7b9bb2c72c2de255840b75d08e7d4c4da58d0ef2'
  fn: pool()(address)
  is: '0x2388b90321c5788f60df3941715982ed12aff803'
  says: the pool the launchpad creates gachas on
  for:
  - what
- id: usdc
  call: '0x7b9bb2c72c2de255840b75d08e7d4c4da58d0ef2'
  fn: usdc()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the fee token is WETH
  for:
  - notes
- id: fee
  call: '0x7b9bb2c72c2de255840b75d08e7d4c4da58d0ef2'
  fn: CREATION_FEE()(uint256)
  is: '1000000000000000'
  says: the launch fee is 1e15 base units at the block
  for:
  - notes
- id: configurator
  call: '0x2388b90321c5788f60df3941715982ed12aff803'
  fn: configurator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the pool has no configurator at the block
  for:
  - what
- id: poolgate
  source: '0x2388b90321c5788f60df3941715982ed12aff803'
  file: src/v3/ExpoGachaPool.sol
  line: 216
  has: if (msg.sender != configurator || configurator == address(0)) revert Unauthorized();
  says: the pool accepts launchpad configurations only from its configurator
  for:
  - what
- id: setconf
  source: '0x2388b90321c5788f60df3941715982ed12aff803'
  file: src/v3/ExpoGachaPool.sol
  lines:
  - 247
  - 248
  has: function setConfigurator(address value) external onlyOwner {
  says: the pool's owner can set the configurator
  for:
  - what
- id: setconfsel
  selector: '0x2388b90321c5788f60df3941715982ed12aff803'
  fn: setConfigurator(address)
  says: setConfigurator is in the pool's runtime code
  for:
  - what
- id: poolowner
  call: '0x2388b90321c5788f60df3941715982ed12aff803'
  fn: owner()(address)
  is: '0xcaf9e72a7d536dfa1bd268ff9afcce476cdf56ab'
  says: the pool's owner is the launchpad's owner
  for:
  - what
- id: lpeth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7b9bb2c72c2de255840b75d08e7d4c4da58d0ef2'
  is: '0'
  says: the launchpad holds no ETH
  for:
  - notes
- id: lpweth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7b9bb2c72c2de255840b75d08e7d4c4da58d0ef2'
  is: '0'
  says: the launchpad holds no WETH
  for:
  - notes
- id: pooleth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2388b90321c5788f60df3941715982ed12aff803'
  is: '0'
  says: the pool holds no ETH
  for:
  - notes
- id: poolweth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2388b90321c5788f60df3941715982ed12aff803'
  is: '0'
  says: the pool holds no WETH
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
- who: r-7b9bb2c7, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ExpoLaunchpad 0x7b9bb2c7: launch() accepts a creator''s gacha quote only if OZ ECDSA 5.1 recovers
    the stored quoteSigner 0xe3d5...a689 (no code). A zero recovery reverts with ECDSAInvalidSignature. There is
    no ERC-1271 path. setQuoteSigner is onlyOwner. The owner 0xcaf9...56ab is an EIP-7702-delegated account with
    nonce 168, so it is live. Dormant at block 26438999: configurator() on pool 0x2388...f803 is zero, so createLaunchpadConfig
    reverts. The pool''s owner is the same account and can call setConfigurator. The launchpad and the pool each
    hold 0 ETH and 0 WETH, so whose=null. Rated INFORMATIONAL as migration notice PQ-17 (rotate-signer-before-migrating).
    The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned reads confirm launch requires the replaceable quote signer; the zero configurator makes launches dormant, and the live owner can reopen them; no duplicate exists."
  claims: "953ba6d54db2b5c33487b2193241e3639aba3c18c47b5dfebc87446db8d6eb1c"
related: []
---

## What happens

ExpoLaunchpad lets a creator launch a gacha on Expo's pool only with a quote signed by one stored quote signer key. Launches are off at this block: the pool has no configurator, and its owner can set one. If the signer's account takes real code, launches revert; an EIP-7702 delegation keeps working.

## Evidence

- [launch](https://etherscan.io/address/0x7b9bb2c72c2de255840b75d08e7d4c4da58d0ef2#code) goes on only if ECDSA recovers the stored quoteSigner; the owner can replace it with setQuoteSigner.

## Reviewer notes

### Mechanism

launch (ExpoLaunchpad.sol 114-135) requires msg.sender to be the quote's creator, an unexpired quote and an unused nonce, then recovers the EIP-712 quote digest with OpenZeppelin ECDSA 5.1 (ecrecover at ECDSA.sol 148) and requires it to equal quoteSigner (line 122). It then takes CREATION_FEE (1e15 base units, read at the block, of WETH, the launchpad's usdc() token) from the creator and calls pool.createLaunchpadConfig (line 126). A zero recovery makes ECDSA.recover revert with ECDSAInvalidSignature (ECDSA.sol 149-150, 172-173). quoteSigner is 0xe3d5...a689, an account with no code; the source calls it Expo's quote key. setQuoteSigner (86-90, onlyOwner) replaces it; the owner 0xcaf9...56ab holds an EIP-7702 delegation and has sent 168 transactions. The pool 0x2388...f803 accepts createLaunchpadConfig only from its configurator (ExpoGachaPool.sol 216), which is zero at the block, so every launch reverts there; the pool's owner, the same account, can set it with setConfigurator (247-250). The launchpad holds no ETH and no WETH; the pool holds no ETH and no WETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a quote signer with code: launch uses only ECDSA.recover against the stored quoteSigner (line 122).
- Ruled out: path closed for good: the pool's configurator is unset at the block, but its owner is an account that has sent transactions and can set it with setConfigurator, so the path is dormant, not closed.
- Ruled out: a direct path for the quote signer: launch requires msg.sender to be the creator and the quote signature; the pool owner's createConfig refuses the launchpad kind (ExpoGachaPool.sol 207), so it is not the same act.
- Ruled out: breaks by itself: the recovery goes through Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
