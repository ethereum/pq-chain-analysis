---
id: echoswaprouter-41a301d9-rotate-signer-before-migrating
format: 2
title: EchoSwap router orders stop settling if its relayer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the relayer account takes real code; the admin can grant the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x41a301d95804bb8ca49b22fcc5ee7e77832c6ba7'
  name: EchoSwapRouter
  project: echoswap
  code: verified
  code_url: https://etherscan.io/address/0x41a301d95804bb8ca49b22fcc5ee7e77832c6ba7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 8
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the relayer role to a new key and revoke the old one before moving the relayer account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x41a301d95804bb8ca49b22fcc5ee7e77832c6ba7'
  file: src/EchoSwapRouter.sol
  line: 1235
  has: address signer = ecrecover(hash, v, r, s);
  says: the order signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x41a301d95804bb8ca49b22fcc5ee7e77832c6ba7'
  file: src/EchoSwapRouter.sol
  line: 1237
  has: require(hasRole(RELAYER_ROLE, signer), "Signer not authorized");
  says: the recovered signer must hold the relayer role
  for:
  - evidence-1
  - justification
  - what
- id: cow
  source: '0x41a301d95804bb8ca49b22fcc5ee7e77832c6ba7'
  file: src/EchoSwapRouter.sol
  line: 1205
  has: Validates an ECDSA signature for CoW Protocol orders using EIP-1271.
  says: the signature check serves CoW Protocol orders through ERC-1271
  for:
  - what
- id: grant
  source: '0x41a301d95804bb8ca49b22fcc5ee7e77832c6ba7'
  file: lib/openzeppelin-contracts/contracts/access/AccessControl.sol
  line: 120
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin can grant the relayer role to a new key
  for:
  - action
  - justification
- id: revoke
  source: '0x41a301d95804bb8ca49b22fcc5ee7e77832c6ba7'
  file: lib/openzeppelin-contracts/contracts/access/AccessControl.sol
  line: 135
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin can revoke the old key
  for:
  - action
- id: roleadmin
  call: '0x41a301d95804bb8ca49b22fcc5ee7e77832c6ba7'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the relayer role is administered by the default admin role
  for:
  - action
  - justification
- id: admin
  call: '0x41a301d95804bb8ca49b22fcc5ee7e77832c6ba7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xdcc5b564d3931d60e399ba85dca53d84a048c238'
  is: true
  says: 0xdcc5…c238 holds the default admin role at the block
  for:
  - action
  - justification
- id: admincode
  code: '0xdcc5b564d3931d60e399ba85dca53d84a048c238'
  is: empty
  says: the admin account has no code
  for:
  - notes
- id: relayer
  call: '0x41a301d95804bb8ca49b22fcc5ee7e77832c6ba7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4'
  - '0x2413a8ad159a57179d5ea5a03008e69ad7106d1d'
  is: true
  says: 0x2413…6d1d holds the relayer role at the block
  for:
  - notes
- id: relayercode
  code: '0x2413a8ad159a57179d5ea5a03008e69ad7106d1d'
  is: empty
  says: the relayer account has no code yet
  for:
  - notes
- id: backend
  source: '0x41a301d95804bb8ca49b22fcc5ee7e77832c6ba7'
  file: src/EchoSwapRouter.sol
  line: 265
  has: '@param _relayer Backend relayer address (limited permissions)'
  says: the relayer key is the team's backend
  for:
  - action
- id: team
  source: '0x41a301d95804bb8ca49b22fcc5ee7e77832c6ba7'
  file: src/EchoSwapRouter.sol
  line: 16
  has: '@author EchoSwap Team'
  says: the verified source names the EchoSwap team
  for:
  - project
- id: trade
  logs: '0x9008d19f58aabd9ed0d60971565aa8510560ab41'
  topic: '0xa07a543ab8a018198e99ca0184c93fe9050a79400a0a723441f84de1d972cc17'
  topics:
  - '0x00000000000000000000000041a301d95804bb8ca49b22fcc5ee7e77832c6ba7'
  from: 23598108
  to: 23598108
  count: 1
  says: CoW's settlement recorded one trade owned by this router in that block
  for:
  - evidence-2
  - what
- id: settletx
  tx: '0xbb16a9e8229b06ee19f895603eb20d8a6bcd08bda0d95a29b94db737d221505d'
  to: '0x9008d19f58aabd9ed0d60971565aa8510560ab41'
  ok: true
  says: the settlement transaction succeeded
  for:
  - evidence-2
- id: pending
  call: '0x41a301d95804bb8ca49b22fcc5ee7e77832c6ba7'
  fn: totalPendingValue()(uint256)
  is: 0
  says: no user swap is pending
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x41a301d95804bb8ca49b22fcc5ee7e77832c6ba7'
  is: 2950000000000000
  says: the router holds 0.00295 ETH
  for:
  - whose
- id: gasreserve
  call: '0x41a301d95804bb8ca49b22fcc5ee7e77832c6ba7'
  fn: gasReserve()(uint256)
  is: 2875000000000000
  says: 0.002875 ETH of it is the relayer's gas reserve
  for:
  - whose
- id: fees
  call: '0x41a301d95804bb8ca49b22fcc5ee7e77832c6ba7'
  fn: withdrawableFees()(uint256)
  is: 75000000000000
  says: 0.000075 ETH of it is platform fees
  for:
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x41a301d95804bb8ca49b22fcc5ee7e77832c6ba7'
  is: 1207886019666180
  says: the router holds 0.001207886019666180 WETH
  for:
  - whose
- id: intent5
  call: '0x41a301d95804bb8ca49b22fcc5ee7e77832c6ba7'
  fn: intents(uint256)(address,address,address,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bytes32,bytes32,uint8)
  args:
  - 5
  is:
  - '0x732694c8a23b8c022aa949fe2e31b191774f247c'
  - '0x0000000000000000000000000000000000000000'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - 50000000000000000
  - 171377441
  - 500
  - 75000000000000
  - 575000000000000
  - 0
  - 1760712215
  - 1760798615
  - 1760712899
  - '0x454a68cff51f0590cf6429fbd28bbe37e6f2ef9e0ebe57d3a74d3f12f4ea09c5'
  - '0xa350588b867dc7e4fe115beb285d7be0206db4991dcf160462a918fda86eb588'
  - 2
  says: intent 5 of user 0x7326…247c put in 0.05 ETH with 0.000075 fee and 0.000575 gas, leaving 0.04935 to swap
  for:
  - whose
- id: tradesold
  logs: '0x9008d19f58aabd9ed0d60971565aa8510560ab41'
  topic: '0xa07a543ab8a018198e99ca0184c93fe9050a79400a0a723441f84de1d972cc17'
  topics:
  - '0x00000000000000000000000041a301d95804bb8ca49b22fcc5ee7e77832c6ba7'
  from: 23598108
  to: 23598108
  has: 00000000000000000000000000000000000000000000000000ab08ff6288befc
  says: the trade of intent 5's order sold 0.048142113980333820 WETH, leaving 0.001207886019666180 of the user's
    deposit
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-41a301d9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the router''s 0.0012 WETH (~$2.2 of $7.5) is the unsold remainder of a user''s intent-5
    deposit, never refunded, so the value is mixed, not ''the operator''s own'' (the card was edited after this
    answer)'
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EchoSwapRouter: approves its CoW orders through its own ERC-1271 check, which uses ecrecover
    and accepts only a relayer-role key; the admin can grant and revoke the role. INFORMATIONAL PQ-17 notice, not
    LOW. Refuter objected that 0.0012 WETH is a user''s unsold deposit: reader had whose set to mixed with checks.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (EchoSwapRouter.sol:1235-1237) needs ecrecover to return a RELAYER_ROLE holder; node: relayer and DEFAULT_ADMIN holder have no code, role admin is 0, no swap pending"
  claims: "307b5b86d9e3234bd6293197141724edcae2ed97a1fe08c40c66ef2e179d78d3"
related: []
---

## What happens

This router approves its CoW Protocol swap orders through its own signature check, which accepts an ECDSA signature from a key holding the relayer role. If that key's account takes real code, its orders stop being accepted; an EIP-7702 delegation keeps working. No swap is pending at this block.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x41a301d95804bb8ca49b22fcc5ee7e77832c6ba7#code) recovers the signer with ecrecover and requires that it holds the relayer role.
- [A CoW settlement](https://etherscan.io/tx/0xbb16a9e8229b06ee19f895603eb20d8a6bcd08bda0d95a29b94db737d221505d) filled an order of this router approved this way.

## Reviewer notes

### Mechanism

isValidSignature (EchoSwapRouter.sol, lines 1210-1240) is the ERC-1271 hook CoW Protocol's settlement calls for orders owned by this router. It reads r, s, v from the first 65 bytes, calls ecrecover (line 1235) and requires hasRole(RELAYER_ROLE, signer) (line 1237). Under EIP-8151 ecrecover returns nothing for a signer whose account has real code, so require(signer != address(0)) fails and no new order of the router settles. The relayer role at the block is held by 0x2413a8ad159a57179d5ea5a03008e69ad7106d1d, an account with no code. Its role admin is DEFAULT_ADMIN_ROLE (getRoleAdmin returns 0), held by 0xdcc5b564d3931d60e399ba85dca53d84a048c238, an account with no code, which can grantRole and revokeRole (AccessControl lines 120 and 135). The relayer's other duties (submitSwap, claimSettlement, confirmSettlement) check msg.sender and are not affected. A user whose swap does not settle can call emergencyRecover after the settlement deadline plus the recovery period, and the admin can call adminRescueIntent, so nothing is locked; totalPendingValue is 0 at the block. The ETH held (0.00295) equals gasReserve plus withdrawableFees, the operator's. The WETH held (0.001207886019666180) is the unsold rest of intent 5's deposit: 0.05 in, minus 0.000075 fee and 0.000575 gas, leaves 0.04935 wrapped, of which the CoW trade sold 0.048142113980333820; it was never refunded to user 0x7326…247c and is in none of the operator's accounts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a second path for signers with code: isValidSignature has only the ECDSA branch (lines 1218-1239), and the router has no function that pre-signs orders on CoW.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin (line 1235), which forwards the available gas.
- Ruled out: a rated issue under EIP-8151 alone: the dossier lists no replay for this code, and the signature is produced by the relayer for each order, not held by another party for a later check.
- Ruled out: the relayer or admin already having code: both have empty code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
