---
id: cover-88ef6f23-rotate-signer-before-migrating
format: 2
title: InsurAce cover signer key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Cover sales stop if the signer's account takes real code; the owner can enable a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88ef6f235a4790292068646e79ee563339c796a0'
  name: Cover
  project: insurace
  code: verified
  code_url: https://etherscan.io/address/0xe70ff248cc0820c17ee6602719ff53f58f3bdb97#code
  proxy_of: '0xe70ff248cc0820c17ee6602719ff53f58f3bdb97'
  copies: 2
  family: 38477218aa953cb197067bc3bcc7f4ae
  upgradeable: 'yes'
  admin: '0x1161e866e4bc69e3109c0721f13569b235e219b7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Enable a new quote signer with setBuyCoverSigner and disable the old one before that signer's account takes
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe70ff248cc0820c17ee6602719ff53f58f3bdb97'
  file: contracts/cover/Cover.sol
  lines:
  - 326
  - 329
  has: address signer = ecrecover(prefixedHash, v, r, s);
  says: the quote signature is recovered with ecrecover over a personal-sign hash
  for:
  - evidence-1
  - justification
  - what
- id: flag
  source: '0xe70ff248cc0820c17ee6602719ff53f58f3bdb97'
  file: contracts/cover/Cover.sol
  line: 329
  has: return buyCoverSignerFlagMap[signer];
  says: the recovered address passes only if it is flagged as a buy-cover signer
  for:
  - evidence-1
  - justification
  - what
- id: buy
  source: '0xe70ff248cc0820c17ee6602719ff53f58f3bdb97'
  file: contracts/cover/Cover.sol
  lines:
  - 164
  - 224
  has: 'require(_checkSignature(msgHash, v[0], r[0], s[0]), "BCV3: 1");'
  says: buyCover, buyCoverV2 and buyCoverV3 each require that signer check
  for:
  - justification
  - what
- id: buy1
  source: '0xe70ff248cc0820c17ee6602719ff53f58f3bdb97'
  file: contracts/cover/Cover.sol
  line: 169
  has: 'require(_checkSignature(msgHash, v[0], r[0], s[0]), "BCV1: 1");'
  says: buyCover requires the signer check on its quote
  for:
  - what
- id: buy2
  source: '0xe70ff248cc0820c17ee6602719ff53f58f3bdb97'
  file: contracts/cover/Cover.sol
  line: 197
  has: 'require(_checkSignature(msgHash, v[0], r[0], s[0]), "BCV2: 1");'
  says: buyCoverV2 requires the signer check on its quote
  for:
  - what
- id: text
  source: '0xe70ff248cc0820c17ee6602719ff53f58f3bdb97'
  file: contracts/cover/Cover.sol
  line: 298
  has: 'require(_checkSignature(msgHash, v[0], r[0], s[0]), "ACFT: 4");'
  says: addCoverFreeText also requires the signer check
  for:
  - notes
- id: no1271
  selector: '0xe70ff248cc0820c17ee6602719ff53f58f3bdb97'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the Cover code has no ERC-1271 isValidSignature call
  for:
  - what
- id: zero
  call: '0x88ef6f235a4790292068646e79ee563339c796a0'
  fn: buyCoverSignerFlagMap(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address is not a signer, so a signature that recovers nothing fails
  for:
  - what
- id: setter
  source: '0xe70ff248cc0820c17ee6602719ff53f58f3bdb97'
  file: contracts/cover/Cover.sol
  lines:
  - 394
  - 397
  has: function setBuyCoverSigner(address signer, bool enabled) external override onlyOwner
  says: the owner enables or disables any signer key with setBuyCoverSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x88ef6f235a4790292068646e79ee563339c796a0'
  fn: owner()(address)
  is: '0x345c9ae61ff6e68b319d61082a017ba854892488'
  says: the Cover owner at the block is account 0x345c9ae6
  for:
  - action
  - what
- id: ownereoa
  code: '0x345c9ae61ff6e68b319d61082a017ba854892488'
  is: empty
  says: the owner account holds no code
  for:
  - notes
- id: ownernonce
  nonce: '0x345c9ae61ff6e68b319d61082a017ba854892488'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
- id: setok
  call: '0x88ef6f235a4790292068646e79ee563339c796a0'
  data: '0x7894b7790000000000000000000000005ab2ce08a47195873eb0189a4fdfd1d65322da6d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x345c9ae61ff6e68b319d61082a017ba854892488'
  is: 0x
  says: called from the owner, setBuyCoverSigner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setno
  call: '0x88ef6f235a4790292068646e79ee563339c796a0'
  data: '0x7894b7790000000000000000000000005ab2ce08a47195873eb0189a4fdfd1d65322da6d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ab2ce08a47195873eb0189a4fdfd1d65322da6d'
  reverts_with: 'Ownable: caller is not the owner'
  says: 'called by the signer itself, setBuyCoverSigner reverts: only the owner sets signers'
  for:
  - evidence-2
- id: signer
  call: '0x88ef6f235a4790292068646e79ee563339c796a0'
  fn: buyCoverSignerFlagMap(address)(bool)
  args:
  - '0x5ab2ce08a47195873eb0189a4fdfd1d65322da6d'
  is: true
  says: account 0x5ab2ce08 is an enabled buy-cover signer at the block
  for:
  - what
- id: signerlog
  logs: '0x88ef6f235a4790292068646e79ee563339c796a0'
  topic: '0xd326b7ceeb8e8f511f9e85adedac8271ff0c316822de1ec8f73765a5a5532e26'
  topics:
  - '0x0000000000000000000000005ab2ce08a47195873eb0189a4fdfd1d65322da6d'
  from: 12322000
  to: 12323999
  count: 1
  says: SetBuyCoverSignerEvent enabled account 0x5ab2ce08 at block 12,323,431
  for:
  - notes
- id: signercode
  code: '0x5ab2ce08a47195873eb0189a4fdfd1d65322da6d'
  is: empty
  says: the enabled signer account holds no code at the block
  for:
  - notes
- id: paused
  call: '0x88ef6f235a4790292068646e79ee563339c796a0'
  fn: paused()(bool)
  is: false
  says: the Cover contract is not paused at the block
  for:
  - what
- id: latency
  call: '0x88ef6f235a4790292068646e79ee563339c796a0'
  fn: buyCoverMaxBlkNumLatency()(uint256)
  is: 560
  says: a quote stays valid for 560 blocks after the block it names
  for:
  - what
- id: live
  call: '0x88ef6f235a4790292068646e79ee563339c796a0'
  data: '0xaaef41b9000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008a20dcda3c05e510a9ff86af4fe7de7e738bafef00000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000000000000000000000000000000000000000036000000000000000000000000000000000000000000000000000000000000003c000000000000000000000000000000000000000000000000000000000000003e000000000000000000000000000000000000000000000000000000000000004200000000000000000000000000000000000000000000000000000000000000460000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000bc0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000005a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000003b3b6bf00000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000bb000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000003b3b6bf0000000000000000000000000000000000000000000000000000012df1e93a700000000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000001936d57000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000001a73a472855ebf3f6d9a33641b88f36a3fe5e14baa51d1a59a59b54138b99625d00000000000000000000000000000000000000000000000000000000000000012e5364b2df5097f35cc52bfe1976f5fbdcdb1ad389b5569302063dcfc8515bd5'
  from: '0x00000000000000000000000000000000000000bb'
  override:
    '0x88ef6f235a4790292068646e79ee563339c796a0':
      stateDiff:
        '0x6a2698436ca8be4a2c40496e2a93a949b0b4c421997893e02c33eaba3f990dd4': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with a test key flagged as signer, a fresh quote it signed buys cover through buyCoverV3 at the block
  for:
  - what
- id: liveno
  call: '0x88ef6f235a4790292068646e79ee563339c796a0'
  data: '0xaaef41b9000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008a20dcda3c05e510a9ff86af4fe7de7e738bafef00000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000000000000000000000000000000000000000036000000000000000000000000000000000000000000000000000000000000003c000000000000000000000000000000000000000000000000000000000000003e000000000000000000000000000000000000000000000000000000000000004200000000000000000000000000000000000000000000000000000000000000460000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000bc0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000005a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000003b3b6bf00000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000bb000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000003b3b6bf0000000000000000000000000000000000000000000000000000012df1e93a700000000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000001936d57000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000001a73a472855ebf3f6d9a33641b88f36a3fe5e14baa51d1a59a59b54138b99625d00000000000000000000000000000000000000000000000000000000000000012e5364b2df5097f35cc52bfe1976f5fbdcdb1ad389b5569302063dcfc8515bd5'
  from: '0x00000000000000000000000000000000000000bb'
  reverts_with: 'BCV3: 1'
  says: the same signed call without the test key flagged reverts on the signer check
  for:
  - what
- id: project
  source: '0xe70ff248cc0820c17ee6602719ff53f58f3bdb97'
  file: contracts/cover/Cover.sol
  line: 2
  has: Copyright (C) 2020 InsurAce.io
  says: the verified Cover source names InsurAce.io as its author
  for:
  - project
  - what
- id: insur
  call: '0x544c42fbb96b39b21df61cf322b5edc285ee7429'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88ef6f235a4790292068646e79ee563339c796a0'
  is: 78319741308937138495696
  says: the contract holds INSUR reward tokens at the block
  for:
  - notes
- id: sweep
  source: '0xe70ff248cc0820c17ee6602719ff53f58f3bdb97'
  file: contracts/cover/Cover.sol
  lines:
  - 380
  - 382
  has: function removeINSURRewardBalance(address toAddress, uint256 amount) external override onlyOwner
  says: the owner can withdraw INSUR from the contract with removeINSURRewardBalance
  for:
  - notes
- id: sweepok
  call: '0x88ef6f235a4790292068646e79ee563339c796a0'
  data: '0x57776aa5000000000000000000000000345c9ae61ff6e68b319d61082a017ba8548924880000000000000000000000000000000000000000000000000000000000000001'
  from: '0x345c9ae61ff6e68b319d61082a017ba854892488'
  is: 0x
  says: called from the owner, removeINSURRewardBalance succeeds at the block
  for:
  - notes
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88ef6f235a4790292068646e79ee563339c796a0'
  is: 0
  says: the contract holds no DAI at the block
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88ef6f235a4790292068646e79ee563339c796a0'
  is: 0
  says: the contract holds no USDC at the block
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88ef6f235a4790292068646e79ee563339c796a0'
  is: 0
  says: the contract holds no USDT at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x88ef6f235a4790292068646e79ee563339c796a0'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: premium
  source: '0xe70ff248cc0820c17ee6602719ff53f58f3bdb97'
  file: contracts/cover/Cover.sol
  lines:
  - 337
  - 345
  has: safeTransfer(premiumPool, premiumAmount);
  says: premiums are passed on to the premium pool, not kept in Cover
  for:
  - notes
- id: padmin
  call: '0x1161e866e4bc69e3109c0721f13569b235e219b7'
  fn: owner()(address)
  is: '0x345c9ae61ff6e68b319d61082a017ba854892488'
  says: the proxy admin contract is owned by the same account as Cover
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
- who: r-88ef6f23, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only quote check against enabled signers, live at the block, and the owner
    key can enable a new signer; PQ-17 INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _checkSignature (Cover.sol:320-330) gates all buy paths on ecrecover and a flag map; signer flagged, not paused, test buy succeeds; owner-only setBuyCoverSigner succeeds from owner"
  claims: "da3c1ecfdcc5c349e82dbfca4f4cfcda73e6e7ffb0bf5ca8942bbc5835d495a8"
related: []
---

## What happens

InsurAce's Cover sells cover only on quotes signed by an enabled signer, checked by ECDSA, not ERC-1271. It is live: not paused, a signer enabled, and a signed test purchase succeeds. If the signer's account takes real code, sales fail until the owner enables a new key; EIP-7702 delegation works.

## Evidence

- [_checkSignature](https://etherscan.io/address/0xe70ff248cc0820c17ee6602719ff53f58f3bdb97#code) recovers the quote signer with ecrecover and accepts it only if flagged as a signer.
- [setBuyCoverSigner](https://etherscan.io/address/0xe70ff248cc0820c17ee6602719ff53f58f3bdb97#code) lets the owner enable or disable signer keys.

## Reviewer notes

### Mechanism

The proxy runs Cover. buyCover, buyCoverV2 and buyCoverV3 (lines 164-224) and addCoverFreeText (line 298) call _checkSignature (lines 320-330), which recovers the quote signer with ecrecover over a personal-sign hash and returns buyCoverSignerFlagMap[signer]. Account 0x5ab2ce08, enabled by SetBuyCoverSignerEvent at block 12,323,431, is flagged at the block and holds no code; the zero address is not flagged. Guards read at the block: not paused, quote window 560 blocks. A test key flagged by a storage override signs a fresh buyCoverV3 quote that succeeds at the block; without the override the same call reverts BCV3: 1. setBuyCoverSigner (lines 394-397) is onlyOwner; the owner is an account with no code that has sent transactions, and the call succeeds from it and reverts from the signer. The proxy admin contract has the same owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: _checkSignature has none and the Cover code has no isValidSignature selector.
- Ruled out: funds stuck by the change: Cover passes premiums on to the premium pool and holds no ETH, DAI, USDC or USDT; the INSUR it holds can be withdrawn by the owner with removeINSURRewardBalance, which succeeds from the owner.
- Ruled out: a break with nobody migrating: the enabled signer account holds no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
