---
id: ustbminting-7f6aef2d-rotate-signer-before-migrating
format: 2
title: 'UStb minting: replace a delegated order signer before it takes real code'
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
  address: '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  name: UStbMinting
  project: ethena
  code: verified
  code_url: https://etherscan.io/address/0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa#code
  copies: 2
  family: 961cee28c1c1092c41bf6408b27be476
  upgradeable: 'no'
  admin: '0x19bcc1039684e2dbcc1ade0e260caeb88a903d45'
value:
  usd: 569
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Ask benefactors to name a new delegate with setDelegatedSigner before a delegated signer's account takes
  real code.
evidence_level: source
checks:
- id: doc
  source: '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  file: contracts/ustb/UStbMinting.sol
  line: 19
  has: '@notice This contract mints and redeems UStb'
  says: the contract mints and redeems UStb
  for:
  - what
- id: team
  source: '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  file: contracts/ustb/UStbMinting.sol
  line: 55
  has: keccak256("EthenaUStbMinting")
  says: the contract's EIP-712 name is EthenaUStbMinting
  for:
  - project
- id: mint-role
  source: '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  file: contracts/ustb/UStbMinting.sol
  line: 220
  has: onlyRole(MINTER_ROLE)
  says: only a minter may call mint
  for:
  - what
- id: mint-verify
  source: '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  file: contracts/ustb/UStbMinting.sol
  line: 225
  has: verifyOrder(order, signature);
  says: mint checks the benefactor's order signature
  for:
  - what
- id: redeem-role
  source: '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  file: contracts/ustb/UStbMinting.sol
  line: 255
  has: onlyRole(REDEEMER_ROLE)
  says: only a redeemer may call redeem
  for:
  - what
- id: redeem-verify
  source: '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  file: contracts/ustb/UStbMinting.sol
  line: 260
  has: verifyOrder(order, signature);
  says: redeem checks the benefactor's order signature
  for:
  - what
- id: ecdsa
  source: '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  file: contracts/ustb/UStbMinting.sol
  line: 453
  has: address signer = ECDSA.recover(taker_order_hash, signature.signature_bytes);
  says: the EIP712 branch recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  file: contracts/ustb/UStbMinting.sol
  lines:
  - 454
  - 457
  has: delegatedSigner[signer][order.benefactor] == DelegatedSignerStatus.ACCEPTED
  says: the recovered address must be the benefactor or a delegate the benefactor has, else the order reverts
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  file: contracts/ustb/UStbMinting.sol
  lines:
  - 458
  - 463
  has: IERC1271(order.benefactor).isValidSignature(taker_order_hash, signature.signature_bytes)
  says: the EIP1271 branch asks the benefactor's own code, never a delegate
  for:
  - evidence-1
  - justification
  - what
- id: set-delegate
  source: '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  file: contracts/ustb/UStbMinting.sol
  lines:
  - 298
  - 301
  has: delegatedSigner[_delegateTo][msg.sender] = DelegatedSignerStatus.PENDING;
  says: a benefactor proposes a delegate by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: confirm-delegate
  source: '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  file: contracts/ustb/UStbMinting.sol
  lines:
  - 304
  - 310
  has: delegatedSigner[msg.sender][_delegatedBy] = DelegatedSignerStatus.ACCEPTED;
  says: the proposed delegate confirms by a direct call
  for:
  - action
  - evidence-2
- id: remove-delegate
  source: '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  file: contracts/ustb/UStbMinting.sol
  lines:
  - 313
  - 316
  has: delegatedSigner[_removedSigner][msg.sender] = DelegatedSignerStatus.REJECTED;
  says: a benefactor removes a delegate by a direct call
  for:
  - action
  - evidence-2
  - justification
- id: oz-zero
  source: '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 141
  has: if (signer == address(0)) {
  says: a recovery that gives no address is an invalid signature
  for:
  - what
- id: oz-throw
  source: '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 90
  has: _throwError(error);
  says: recover throws on an invalid signature
  for:
  - what
- id: oz-revert
  source: '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: so the order reverts
  for:
  - what
- id: set-delegate-call
  call: '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  data: '0x53863613000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x3aa3fd1b762cac519d405297ce630bed30430b00'
  is: 0x
  says: a whitelisted benefactor can propose a new delegate at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove-delegate-call
  call: '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  data: '0x40e49216000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x3aa3fd1b762cac519d405297ce630bed30430b00'
  is: 0x
  says: a whitelisted benefactor can remove a delegate at the block
  for:
  - action
  - evidence-2
- id: confirm-plain
  call: '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  data: '0x157a40280000000000000000000000003aa3fd1b762cac519d405297ce630bed30430b00'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x7b5afc0c'
  says: an address the benefactor did not propose cannot confirm itself (DelegationNotInitiated)
  for:
  - action
  - evidence-2
- id: global
  call: '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  fn: globalConfig()(uint128,uint128)
  is:
  - '2500000000000000000000000'
  - '2500000000000000000000000'
  says: minting and redeeming are not disabled at the block
  for:
  - what
- id: minter
  call: '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xe7a9db2d1781aec9d5de0aa17c31efc987c14b96'
  is: true
  says: the sender of the latest mint still holds the minter role
  for:
  - what
- id: redeemer
  call: '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x44ac9762eec3a11893fefb11d028bb3102560094137c3ed4518712475b2577cc'
  - '0xe7a9db2d1781aec9d5de0aa17c31efc987c14b96'
  is: true
  says: the same account holds the redeemer role
  for:
  - what
- id: minter-code
  code: '0xe7a9db2d1781aec9d5de0aa17c31efc987c14b96'
  is: empty
  says: the minter is an account without code
  for:
  - notes
- id: token-role
  call: '0xfcade2b8fb2cb84a2983d201b5b23b66b3ad415e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x5e60f7acd354195c64e1c2c1e3ac5d68aea74bb6f1bf6b3a464c08e4b2fce804'
  - '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  is: true
  says: the UStb token still lets this contract mint
  for:
  - what
- id: last-tx
  tx: '0xb019cdf9456b52410db2f7159a8163481f603e361cf24364f2df94afa733bd81'
  to: '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  ok: true
  says: a mint on 2024-11-14 at block 21,186,514, the latest call the explorer lists
  for:
  - evidence-3
  - what
- id: bf-count
  storage: '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: two benefactors are whitelisted
  for:
  - evidence-3
- id: bf0
  storage: '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  slot: '0x036b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db0'
  is: '0x00000000000000000000000019bcc1039684e2dbcc1ade0e260caeb88a903d45'
  says: the first whitelisted benefactor, also the admin
  for:
  - evidence-3
- id: bf1
  storage: '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  slot: '0x036b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db1'
  is: '0x0000000000000000000000003aa3fd1b762cac519d405297ce630bed30430b00'
  says: the second whitelisted benefactor
  for:
  - evidence-3
- id: bf0-code
  code: '0x19bcc1039684e2dbcc1ade0e260caeb88a903d45'
  is: empty
  says: 0x19bc...3d45 has no code
  for:
  - evidence-3
- id: bf1-code
  code: '0x3aa3fd1b762cac519d405297ce630bed30430b00'
  is: empty
  says: 0x3aa3...0b00 has no code
  for:
  - evidence-3
- id: mint-hash
  call: '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  fn: hashOrder((string,uint8,uint120,uint128,address,address,address,uint128,uint128))(bytes32)
  args:
  - - RFQ-E4C74XENA0JH1
    - '0'
    - '1731594352'
    - '1731594352'
    - '0x3aa3fd1b762cac519d405297ce630bed30430b00'
    - '0x3aa3fd1b762cac519d405297ce630bed30430b00'
    - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
    - '35000000'
    - '15022872400000000000'
  is: '0x01cb701b6dedca0d9c8bd51d275af0e6e94352641724736f669eb99a166c8b8f'
  says: the hash of the latest mint's order, with benefactor and beneficiary 0x3aa3...0b00
  for:
  - evidence-3
- id: mint-recover
  call: '0x0000000000000000000000000000000000000001'
  data: '0x01cb701b6dedca0d9c8bd51d275af0e6e94352641724736f669eb99a166c8b8f000000000000000000000000000000000000000000000000000000000000001be623c31596b1dfa179621e93a82d11262553664ab42c0b4562df99fd078680fc24cc8985c7bea4ade1f81fd22658b1619a958735b764f56f05c1a024f21461d9'
  is: '0x0000000000000000000000003aa3fd1b762cac519d405297ce630bed30430b00'
  says: that order's EIP712 signature recovers the benefactor itself
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  is: '568774429'
  says: the contract holds 568.77 USDC
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7f6aef2d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ethena''s UStbMinting (verified): minters fill a benefactor''s order only if ECDSA recovers the
    benefactor or a delegate it named and the delegate confirmed; a benefactor with real code signs through ERC-1271.
    A delegate that takes real code is refused until its benefactor names another by a direct call: a migration
    notice (PQ-17), re-rated from the old LOW to INFORMATIONAL, impact liveness. Dormant but not closed: minter
    and redeemer roles are held, global limits are non-zero and the UStb token still grants this contract its mint
    role. The refuter agreed. The reader reworded ''unused since November 2024'' to its latest known use, as the
    latest call rests on the explorer''s list. One other address runs this code; the dossier does not name it.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyOrder (UStbMinting.sol:453-463) takes ECDSA from the benefactor or an ACCEPTED delegate, ERC-1271 only from the benefactor; delegates change by direct call (298-316)"
  claims: "c86ac3bd96c6a7a2e4be1a87532b1506a3a838d8a4099b27f87fb9106fefe115"
related: []
---

## What happens

Minters fill a benefactor's UStb order only if ECDSA recovers it or its delegate; a benefactor with code uses ERC-1271. A delegate with real code (not an EIP-7702 delegation) is refused until another is named. Its latest known use is a mint of November 2024; minting is still enabled.

## Evidence

- [verifyOrder](https://etherscan.io/address/0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa#code) takes an ECDSA signature of the benefactor or its accepted delegate, or the benefactor's ERC-1271 answer.
- [setDelegatedSigner](https://etherscan.io/address/0x7f6aef2d4b160dd2524fa57cff9d661cb82779fa#code) and removeDelegatedSigner let a benefactor change its delegate by direct call; the new one confirms.
- The [latest mint](https://etherscan.io/tx/0xb019cdf9456b52410db2f7159a8163481f603e361cf24364f2df94afa733bd81), in November 2024, was signed by its benefactor, one of two whitelisted; neither has real code.

## Reviewer notes

### Mechanism

mint (lines 216-244) is minter-only and redeem (251-276) redeemer-only; each calls verifyOrder (445-484). For type EIP712 it recovers the order hash with OpenZeppelin ECDSA.recover (453), which reverts when ecrecover gives no address, and requires the benefactor or a delegate with delegatedSigner[signer][benefactor] == ACCEPTED (454-457). For type EIP1271 it asks the benefactor's own isValidSignature (458-463); a delegate is never asked that way. Under EIP-8151 a benefactor with real code keeps the ERC-1271 branch; a delegate with real code is refused until its benefactor names a new delegate (setDelegatedSigner 298-301, the delegate confirms 304-310) or removes it (313-316), by direct calls with no admin step. Two benefactors are whitelisted (slot 5): 0x19bc...3d45, also the admin, and 0x3aa3...0b00, both without code. The minter and redeemer 0xe7a9...4b96 still holds both roles, the global limits are 2.5M UStb per block, and this contract still holds the UStb token's MINTER_CONTRACT role, so the minter could resume at any time.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the benefactor's own signature: a benefactor with real code is asked through ERC-1271 (lines 458-463); the observed signers are benefactors signing for themselves (0x3aa3...0b00 in the latest mint, 0x19bc...3d45 once in the public table).
- Ruled out: delegates in use: Blockscout lists 17 transactions and 19 events for this address (deployment at block 21,170,530 to the latest mint at 21,186,514); none sets, confirms or removes a delegate, so no delegate is named today. The notice holds for the open feature: any address can propose a delegate at the block (set-delegate-call).
- Ruled out: a direct path: mint and redeem need the minter or redeemer role (lines 220, 255), held by 0xe7a9...4b96 and not by a benefactor, so this is not a signed-shortcut notice.
- Ruled out: a break with nobody migrating: OpenZeppelin ECDSA calls ecrecover with all remaining gas (line 139); the family has no replays.
- Ruled out: path closed: the contract is dormant (no call in the 90 days to the block, last mint 2024-11-14) but not closed: the minter key is an account without code that still holds its roles, the limits are not zero, and the token still lets this contract mint.
- Ruled out: whose: the 568.77 USDC held is collateral routed here, since this contract is one of its own custodians in the latest mint's route; whether it belongs to the team or backs UStb holders is not shown, so whose is empty.
- Ruled out: copies: two addresses run this code; the other is not read here.
- Ruled out: the older card rated LOW; a key holder that must move its own account to code first is a migration notice, INFORMATIONAL, as on the filed USDm minting card with the same order check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
