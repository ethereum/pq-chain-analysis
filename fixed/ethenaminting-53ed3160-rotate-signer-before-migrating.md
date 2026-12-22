---
id: ethenaminting-53ed3160-rotate-signer-before-migrating
format: 2
title: 'Dormant USDe minter: replace a delegated signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a delegated signer takes real code (an EIP-7702 delegation still works); its benefactor
  can name another.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x53ed3160c25fc42b0837f248370b4b2f3edc95f6'
  name: EthenaMinting
  code: verified
  code_url: https://etherscan.io/address/0x53ed3160c25fc42b0837f248370b4b2f3edc95f6#code
  copies: 3
  family: 1f07c5b6ac2cc5fff5a3b3a08ca37952
  upgradeable: 'no'
  admin: '0x3b0aaf6e6fcd4a7ceef8c92c32dfea9e64dc1862'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have benefactors name a new delegate with setDelegatedSigner before a delegated signer's account takes real
  code.
evidence_level: source
checks:
- id: mint-verify
  source: '0x53ed3160c25fc42b0837f248370b4b2f3edc95f6'
  file: contracts/EthenaMinting.sol
  line: 243
  has: verifyOrder(order, signature);
  says: mint checks the benefactor's order signature
  for:
  - what
- id: redeem-verify
  source: '0x53ed3160c25fc42b0837f248370b4b2f3edc95f6'
  file: contracts/EthenaMinting.sol
  line: 313
  has: verifyOrder(order, signature);
  says: redeem checks the benefactor's order signature
  for:
  - what
- id: ecdsa
  source: '0x53ed3160c25fc42b0837f248370b4b2f3edc95f6'
  file: contracts/EthenaMinting.sol
  line: 504
  has: address signer = ECDSA.recover(taker_order_hash, signature.signature_bytes);
  says: the EIP712 branch recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x53ed3160c25fc42b0837f248370b4b2f3edc95f6'
  file: contracts/EthenaMinting.sol
  lines:
  - 505
  - 508
  has: signer == order.benefactor || delegatedSigner[signer][order.benefactor] == DelegatedSignerStatus.ACCEPTED
  says: the recovered address must be the benefactor or a delegate it accepted, else the order reverts
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x53ed3160c25fc42b0837f248370b4b2f3edc95f6'
  file: contracts/EthenaMinting.sol
  lines:
  - 509
  - 514
  has: IERC1271(order.benefactor).isValidSignature(taker_order_hash, signature.signature_bytes)
  says: the EIP1271 branch asks the benefactor's own code, never a delegate
  for:
  - evidence-1
  - what
- id: wl
  source: '0x53ed3160c25fc42b0837f248370b4b2f3edc95f6'
  file: contracts/EthenaMinting.sol
  line: 518
  has: if (!_whitelistedBenefactors.contains(order.benefactor)) {
  says: only whitelisted benefactors' orders pass
  for:
  - what
- id: set-delegate
  source: '0x53ed3160c25fc42b0837f248370b4b2f3edc95f6'
  file: contracts/EthenaMinting.sol
  lines:
  - 348
  - 351
  has: delegatedSigner[_delegateTo][msg.sender] = DelegatedSignerStatus.PENDING;
  says: a benefactor proposes a delegate by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: confirm-delegate
  source: '0x53ed3160c25fc42b0837f248370b4b2f3edc95f6'
  file: contracts/EthenaMinting.sol
  lines:
  - 354
  - 360
  has: delegatedSigner[msg.sender][_delegatedBy] = DelegatedSignerStatus.ACCEPTED;
  says: the proposed delegate confirms by a direct call
  for:
  - action
  - evidence-2
- id: remove-delegate
  source: '0x53ed3160c25fc42b0837f248370b4b2f3edc95f6'
  file: contracts/EthenaMinting.sol
  lines:
  - 363
  - 366
  has: delegatedSigner[_removedSigner][msg.sender] = DelegatedSignerStatus.REJECTED;
  says: a benefactor removes a delegate by a direct call
  for:
  - action
  - evidence-2
  - justification
- id: oz-zero
  source: '0x53ed3160c25fc42b0837f248370b4b2f3edc95f6'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 140
  - 142
  has: if (signer == address(0)) {
  says: a recovery that gives no address is an invalid signature
  for:
  - justification
  - what
- id: oz-revert
  source: '0x53ed3160c25fc42b0837f248370b4b2f3edc95f6'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover then reverts, so the order reverts
  for:
  - what
- id: set-delegate-call
  call: '0x53ed3160c25fc42b0837f248370b4b2f3edc95f6'
  data: '0x53863613000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000001'
  is: 0x
  says: any address can propose a delegate at the block, with no role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: confirm-plain
  call: '0x53ed3160c25fc42b0837f248370b4b2f3edc95f6'
  data: '0x157a40280000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x7b5afc0c'
  says: an address its benefactor did not propose cannot confirm itself (DelegationNotInitiated)
  for:
  - action
  - evidence-2
- id: bf-count
  storage: '0x53ed3160c25fc42b0837f248370b4b2f3edc95f6'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the whitelisted benefactor set is empty
  for:
  - evidence-3
  - what
- id: custodian-count
  storage: '0x53ed3160c25fc42b0837f248370b4b2f3edc95f6'
  slot: '0x7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the custodian set, two slots further on, holds three addresses (the layout read is right)
  for:
  - notes
- id: usde
  call: '0x53ed3160c25fc42b0837f248370b4b2f3edc95f6'
  fn: usde()(address)
  is: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  says: the contract mints and burns USDe
  for:
  - what
- id: usde-minter
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: minter()(address)
  is: '0xe3490297a08d6fc8da46edb7b6142e4f461b62d3'
  says: USDe names another contract its minter
  for:
  - evidence-3
  - what
- id: usde-mint-plain
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  data: '0x40c10f19000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x53ed3160c25fc42b0837f248370b4b2f3edc95f6'
  reverts_with: '0x9cdc2ed5'
  says: USDe refuses a mint from this contract (OnlyMinter)
  for:
  - evidence-3
  - what
- id: admin-grant
  call: '0x53ed3160c25fc42b0837f248370b4b2f3edc95f6'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x3b0aaf6e6fcd4a7ceef8c92c32dfea9e64dc1862'
  is: 0x
  says: the admin Safe can grant the minter role at the block
  for:
  - evidence-3
- id: admin-whitelist
  call: '0x53ed3160c25fc42b0837f248370b4b2f3edc95f6'
  data: '0x16255c43000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x3b0aaf6e6fcd4a7ceef8c92c32dfea9e64dc1862'
  is: 0x
  says: the admin Safe can whitelist a benefactor at the block
  for:
  - evidence-3
- id: safe-nonce
  call: '0x3b0aaf6e6fcd4a7ceef8c92c32dfea9e64dc1862'
  fn: nonce()(uint256)
  is: '774'
  says: the admin Safe has executed 774 transactions, so its owners act
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x53ed3160c25fc42b0837f248370b4b2f3edc95f6'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-53ed3160, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EthenaMinting deployment (verified): it fills a listed benefactor''s USDe order if ECDSA recovers
    the benefactor or a signer it delegated; a benefactor with real code signs through ERC-1271. A delegated signer
    that takes real code is refused until its benefactor names another: a migration notice (PQ-17), re-rated from
    the old LOW to INFORMATIONAL, impact liveness. Dormant, not retired: it holds its own live state (mint and redeem
    limits, three custodians), no benefactor is listed and USDe''s minter is another contract, but its admin Safe
    (774 transactions) can list one and USDe''s owner can name it minter again. No project is named: nothing shows
    the deployer or the Safe are Ethena''s. The refuter agreed and checked it is in use. Read by the reader; no
    correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyOrder (EthenaMinting.sol:504-514) takes the benefactor or an accepted delegate; setDelegatedSigner/removeDelegatedSigner (348-366) let it rotate; dormancy reads (slot 4, minter) hold"
  claims: "46cd13506d5fe425e7ffe427265ba151b0d290c4c4ade9cb1cc86a3878650270"
related: []
---

## What happens

It fills a listed benefactor's USDe order if ECDSA recovers the benefactor or its delegated signer; a benefactor with real code uses ERC-1271. A delegate with real code is refused until its benefactor names another. Dormant: no benefactor is listed and USDe mints elsewhere.

## Evidence

- [verifyOrder](https://etherscan.io/address/0x53ed3160c25fc42b0837f248370b4b2f3edc95f6#code) takes an ECDSA signature of the benefactor or its accepted delegate, or the benefactor's ERC-1271 answer.
- [setDelegatedSigner](https://etherscan.io/address/0x53ed3160c25fc42b0837f248370b4b2f3edc95f6#code) and removeDelegatedSigner let a benefactor change its delegate by direct call; the new one confirms.
- [USDe](https://etherscan.io/address/0x4c9edd5852cd905f086c759e8383e09bff1e68b3#readContract) names another contract its minter, and this one whitelists no benefactor; its admin can add them.

## Reviewer notes

### Mechanism

mint and mintWETH (lines 234-297) are minter-only and redeem (304-329) redeemer-only; each calls verifyOrder (496-533). For type EIP712 it recovers the order hash with OpenZeppelin ECDSA.recover (504), which reverts when ecrecover gives no address, and requires the benefactor or a signer with delegatedSigner[signer][benefactor] == ACCEPTED (505). For type EIP1271 it asks the benefactor's own isValidSignature (509-514); a delegate is never asked that way. Under EIP-8151 a benefactor with real code keeps the ERC-1271 branch; a delegate with real code is refused until its benefactor names a new one (setDelegatedSigner 348-351, the delegate confirms 354-360) or removes it (363-366), by direct calls with no role. At the block the contract is dormant: its benefactor set is empty (slot 4 = 0; slot 7, the custodian set, holds 3), USDe's minter() is another contract (0xe349...62d3) so usde.mint from here reverts OnlyMinter, and it holds no ETH or priced tokens. Its DEFAULT_ADMIN, a Safe (0x3b0a...1862, 5 of 10, nonce 774), can grant MINTER/REDEEMER roles and whitelist benefactors (both succeed as calls from it); redeem does not need USDe's minter role.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a direct path: mint and redeem need the minter or redeemer role (lines 238, 308); a call from the admin Safe is refused for lack of MINTER_ROLE, so this is not a signed-shortcut notice.
- Ruled out: a benefactor's own signature: a benefactor with real code is asked through ERC-1271 (lines 509-514).
- Ruled out: a break with nobody migrating: OpenZeppelin ECDSA calls ecrecover with all remaining gas.
- Ruled out: use: Blockscout lists no transaction to this address since its creation at block 20,107,409 (two token transfers of a spam token only), and no MINTER_ROLE or REDEEMER_ROLE grant among its logs; USDe's MinterUpdated logs name only 0x2cc4...afc3 and 0xe349...62d3, never this address. Not backed by a check here (log range too wide); the card states only what reads show.
- Ruled out: project: the source's title names Ethena, but the deployer (0x8de5...8fae) and admin Safe are not shown to be Ethena's; left out.
- Ruled out: copies: USDe's live minter 0xe3490297a08d6fc8da46edb7b6142e4f461b62d3 runs EthenaMinting with a different code hash and has its own card; no other address with this code hash is listed.
- Ruled out: the older card rated LOW; a delegate that must move its own account to code first is a migration notice, INFORMATIONAL, as on the filed USDmMinting card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
