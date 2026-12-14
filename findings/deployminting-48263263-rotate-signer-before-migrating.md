---
id: deployminting-48263263-rotate-signer-before-migrating
format: 2
title: 'dBTC minting: replace a delegated order signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a delegated signer moves its account to real code; its benefactor can name another
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x482632631c68b589140fdd255dde9659368949ba'
  name: DeployMinting
  code: verified
  code_url: https://etherscan.io/address/0x482632631c68b589140fdd255dde9659368949ba#code
  copies: 2
  family: 86df57281ad801e9069a766974bce7dd
  upgradeable: 'no'
  admin: '0x27150e9b3290015fdfbe43ff60cff866a124baa0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Ask benefactors to name a new delegate with setDelegatedSigner before a delegated signer's account takes
  real code.
evidence_level: source
checks:
- id: mint-role
  source: '0x482632631c68b589140fdd255dde9659368949ba'
  file: src/DeployMinting.sol
  line: 238
  has: onlyRole(MINTER_ROLE)
  says: line 238 limits mint to MINTER_ROLE
  for:
  - what
- id: mint-verify
  source: '0x482632631c68b589140fdd255dde9659368949ba'
  file: src/DeployMinting.sol
  line: 243
  has: verifyOrder(order, signature);
  says: 'line 243: mint calls verifyOrder on the order signature'
  for:
  - what
- id: redeem-role
  source: '0x482632631c68b589140fdd255dde9659368949ba'
  file: src/DeployMinting.sol
  line: 308
  has: onlyRole(REDEEMER_ROLE)
  says: line 308 limits redeem to REDEEMER_ROLE
  for:
  - what
- id: redeem-verify
  source: '0x482632631c68b589140fdd255dde9659368949ba'
  file: src/DeployMinting.sol
  line: 313
  has: verifyOrder(order, signature);
  says: 'line 313: redeem calls verifyOrder on the order signature'
  for:
  - what
- id: ecdsa
  source: '0x482632631c68b589140fdd255dde9659368949ba'
  file: src/DeployMinting.sol
  line: 504
  has: address signer = ECDSA.recover(taker_order_hash, signature.signature_bytes);
  says: 'line 504: the EIP712 branch recovers the signer with ECDSA'
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x482632631c68b589140fdd255dde9659368949ba'
  file: src/DeployMinting.sol
  lines:
  - 505
  - 508
  has: delegatedSigner[signer][order.benefactor] == DelegatedSignerStatus.ACCEPTED
  says: 'lines 505-508: the recovered address must be the benefactor or a delegate it accepted, else revert'
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x482632631c68b589140fdd255dde9659368949ba'
  file: src/DeployMinting.sol
  lines:
  - 509
  - 514
  has: IERC1271(order.benefactor).isValidSignature(taker_order_hash, signature.signature_bytes)
  says: 'lines 509-514: the EIP1271 branch asks the benefactor''s own code with the full signature, never a delegate'
  for:
  - evidence-1
  - justification
  - what
- id: set-delegate
  source: '0x482632631c68b589140fdd255dde9659368949ba'
  file: src/DeployMinting.sol
  lines:
  - 348
  - 351
  has: delegatedSigner[_delegateTo][msg.sender] = DelegatedSignerStatus.PENDING;
  says: 'lines 348-351: any caller proposes a delegate for itself, with no role'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: confirm-delegate
  source: '0x482632631c68b589140fdd255dde9659368949ba'
  file: src/DeployMinting.sol
  lines:
  - 354
  - 360
  has: delegatedSigner[msg.sender][_delegatedBy] = DelegatedSignerStatus.ACCEPTED;
  says: 'lines 354-360: the proposed delegate accepts by its own call'
  for:
  - action
  - evidence-2
- id: remove-delegate
  source: '0x482632631c68b589140fdd255dde9659368949ba'
  file: src/DeployMinting.sol
  lines:
  - 363
  - 366
  has: delegatedSigner[_removedSigner][msg.sender] = DelegatedSignerStatus.REJECTED;
  says: 'lines 363-366: a caller revokes its delegate by a direct call'
  for:
  - evidence-2
  - what
- id: oz-zero
  source: '0x482632631c68b589140fdd255dde9659368949ba'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 140
  - 141
  has: if (signer == address(0)) {
  says: 'lines 140-141: a zero recovery is an invalid signature'
  for:
  - what
- id: oz-revert
  source: '0x482632631c68b589140fdd255dde9659368949ba'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'line 27: recover reverts on an invalid signature'
  for:
  - what
- id: set-delegate-call
  call: '0x482632631c68b589140fdd255dde9659368949ba'
  data: '0x53863613000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: setDelegatedSigner succeeds from an address with no role at the block
  for:
  - action
  - evidence-2
  - justification
- id: confirm-plain
  call: '0x482632631c68b589140fdd255dde9659368949ba'
  data: '0x157a402800000000000000000000000027150e9b3290015fdfbe43ff60cff866a124baa0'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x7b5afc0c'
  says: confirmDelegatedSigner reverts DelegationNotInitiated for an unproposed delegate at the block
  for:
  - action
  - evidence-2
- id: usde
  call: '0x482632631c68b589140fdd255dde9659368949ba'
  fn: usde()(address)
  is: '0xb1378758A27d0A8E6d0Bb4C5E7B1B99b106d5ff0'
  says: usde() returns the token this contract mints
  for:
  - what
- id: dbtc-name
  call: '0xb1378758a27d0a8e6d0bb4c5e7b1b99b106d5ff0'
  fn: name()(string)
  is: dBTC
  says: that token's name() is dBTC
  for:
  - what
- id: dbtc-minter
  call: '0xb1378758a27d0a8e6d0bb4c5e7b1b99b106d5ff0'
  fn: minter()(address)
  is: '0x482632631c68B589140FDD255dDE9659368949Ba'
  says: dBTC's minter() is this contract
  for:
  - notes
- id: dbtc-supply
  call: '0xb1378758a27d0a8e6d0bb4c5e7b1b99b106d5ff0'
  fn: totalSupply()(uint256)
  is: '31500060000000000'
  says: dBTC's totalSupply() is 0.0315 dBTC
  for:
  - notes
- id: bf-count
  storage: '0x482632631c68b589140fdd255dde9659368949ba'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000006'
  says: slot 4, the whitelisted-benefactor set's length, is 6
  for:
  - what
- id: admin-role
  call: '0x482632631c68b589140fdd255dde9659368949ba'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x27150e9b3290015fdfbe43ff60cff866a124baa0'
  is: true
  says: 'hasRole: 0x27150e9b3290015fdfbe43ff60cff866a124baa0 holds the admin role'
  for:
  - notes
- id: admin-minter
  call: '0x482632631c68b589140fdd255dde9659368949ba'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x27150e9b3290015fdfbe43ff60cff866a124baa0'
  is: true
  says: 'hasRole: 0x27150e9b3290015fdfbe43ff60cff866a124baa0 holds MINTER_ROLE'
  for:
  - what
- id: admin-redeemer
  call: '0x482632631c68b589140fdd255dde9659368949ba'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x44ac9762eec3a11893fefb11d028bb3102560094137c3ed4518712475b2577cc'
  - '0x27150e9b3290015fdfbe43ff60cff866a124baa0'
  is: true
  says: 'hasRole: 0x27150e9b3290015fdfbe43ff60cff866a124baa0 holds REDEEMER_ROLE'
  for:
  - what
- id: admin-code
  code: '0x27150e9b3290015fdfbe43ff60cff866a124baa0'
  is: delegation
  says: the admin's code is an EIP-7702 delegation
  for:
  - notes
- id: admin-nonce
  nonce: '0x27150e9b3290015fdfbe43ff60cff866a124baa0'
  min: 150
  says: the admin's nonce is at least 150
  for:
  - notes
- id: cbbtc-cfg
  call: '0x482632631c68b589140fdd255dde9659368949ba'
  fn: tokenConfig(address)(uint8,bool,uint128,uint128)
  args:
  - '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  is:
  - 0
  - true
  - '5000000000000000000'
  - '5000000000000000000'
  says: 'tokenConfig: cbBTC is active with per-block limits'
  for:
  - what
- id: global
  call: '0x482632631c68b589140fdd255dde9659368949ba'
  fn: globalConfig()(uint128,uint128)
  is:
  - '5000000000000000000'
  - '5000000000000000000'
  says: 'globalConfig: the global per-block mint and redeem limits are above zero'
  for:
  - notes
- id: redeem-tx
  tx: '0x8bb9974de5e5f41f455d23498687153742bb3999c6e41c1e74f7915b3580863f'
  to: '0x482632631c68b589140fdd255dde9659368949ba'
  ok: true
  says: the transaction to this contract succeeded
  for:
  - evidence-3
  - what
- id: redeem-log
  logs: '0x482632631c68b589140fdd255dde9659368949ba'
  topic: '0x0ea36c5b7b274f8fe58654fe884bb9307dec1899e0312f40ae10d9b3d100cc0c'
  from: 23645000
  to: 23646999
  count: 1
  has: 0000000000000000000000009aaab5b443389672e913352241e50a067ae1b02b
  says: one Redeem event, for benefactor 0x9aaab5b443389672e913352241e50a067ae1b02b, in blocks 23,645,000 to 23,646,999
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x482632631c68b589140fdd255dde9659368949ba'
  is: '0'
  says: 'getEthBalance: the contract holds no ETH'
  for:
  - notes
- id: wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x482632631c68b589140fdd255dde9659368949ba'
  is: '139'
  says: 'WBTC balanceOf: the contract holds 139 satoshi'
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: mint-quiet
  logs: '0x482632631c68b589140fdd255dde9659368949ba'
  topic: '0x29ee92e51cda311463f5c9ef98c54824a4bebe45e689c37da35edc774585d437'
  from: 26437000
  to: 26438999
  count: 0
  says: no Mint event from this address in blocks 26,437,000 to 26,438,999
  for:
  - what
- id: redeem-quiet
  logs: '0x482632631c68b589140fdd255dde9659368949ba'
  topic: '0x0ea36c5b7b274f8fe58654fe884bb9307dec1899e0312f40ae10d9b3d100cc0c'
  from: 26437000
  to: 26438999
  count: 0
  says: no Redeem event from this address in blocks 26,437,000 to 26,438,999
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-48263263, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''dormant'' is backed by none of its checks (bf-count, admin-minter, admin-redeemer,
    cbbtc-cfg, redeem-tx, redeem-log all pass for a contract in daily use); add a check of no Mint or Redeem since
    the 2025-10-24 redeem, or rest it on the 0-in-90-days activity, or drop the word (the card was edited after
    this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17): Deploy dBTC minting orders need the benefactor''s key (ERC-1271 path)
    or one delegate''s ECDSA key, which the benefactor can replace; dormant. Refuter''s one objection (dormant unbacked)
    was fixed by the author.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "caa786f6156648eac80d9c6c655a5a8e2fac1c31abd86233aebd4ed104823ab2"
related: []
---

## What happens

Minters fill a dBTC order only if ECDSA recovers its benefactor or its delegate; a benefactor with real code uses ERC-1271. A delegate with real code is refused until replaced; EIP-7702 delegations still work. The path is open but dormant: no calls in 90 days; a signed redeem passed on 2025-10-24.

## Evidence

- [verifyOrder](https://etherscan.io/address/0x482632631c68b589140fdd255dde9659368949ba#code) takes an ECDSA signature of the benefactor or its accepted delegate, or the benefactor's ERC-1271 answer.
- [setDelegatedSigner](https://etherscan.io/address/0x482632631c68b589140fdd255dde9659368949ba#code) and removeDelegatedSigner let a benefactor change its delegate by direct call; the new one confirms.
- [A redeem on 2025-10-24](https://etherscan.io/tx/0x8bb9974de5e5f41f455d23498687153742bb3999c6e41c1e74f7915b3580863f) passed with a benefactor's signed order.

## Reviewer notes

### Mechanism

mint and mintWETH (lines 234-297) are minter-only, redeem (304-329) redeemer-only; each calls verifyOrder (496-535), whose signature type the submitter picks. EIP712: OpenZeppelin ECDSA.recover (504), reverting on a zero recovery, then the signer must be order.benefactor or a delegate with delegatedSigner[signer][benefactor] == ACCEPTED (505-508). EIP1271: the benefactor's isValidSignature(bytes32,bytes) gets the full signature (509-514); a delegate is never asked. Each order rests on one key: the benefactor's or one delegate's. A delegate with real code is refused until its benefactor names another (348-351, accepted 354-360) or removes it (363-366), direct calls with no admin step. At the block: 6 benefactors are whitelisted, admin 0x27150e9b3290015fdfbe43ff60cff866a124baa0 (EIP-7702 delegated) holds the admin, minter and redeemer roles, cbBTC is active, and dBTC 0xb1378758a27d0a8e6d0bb4c5e7b1b99b106d5ff0 names this contract minter, supply 0.0315 dBTC. The study's data shows no call in the 90 days to the block; the redeem of 2025-10-24 is its latest recovery.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the benefactor's own key: a benefactor with real code is asked through ERC-1271 with the full signature (509-514); benefactors 0x113128f65d830b5295cef847597f4655f3d8e47c and 0xf363153d08dc97d22c6c4ca0fe91ee60597c87f0 hold EIP-7702 delegations, which still recover.
- Ruled out: a direct path: mint and redeem need the minter or redeemer role (238, 308).
- Ruled out: a break with nobody migrating: ECDSA calls ecrecover with all gas; the dossier lists no replay.
- Ruled out: a junk signature: ECDSA.recover reverts on a zero recovery (ECDSA.sol 140-141).
- Ruled out: closed for good: benefactors are whitelisted, the live admin (nonce 150) holds both roles, global limits are 5 dBTC per block.
- Ruled out: delegates in use: not listable without DelegatedSignerAdded logs; any benefactor can add one at any time, so the notice stands.
- Ruled out: whose: no ETH and 139 satoshi of WBTC, value 0; dBTC holders rely on its redeem path.
- Ruled out: copies: the row stands for 2 addresses; the dossier lists no other. 0x861aefe51bb94cb2936cd77c5396f846a148657a (dUSD) is another code family with its own card.
- Ruled out: the older rating LOW: a holder that must move its own account to real code first is a notice, INFORMATIONAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
