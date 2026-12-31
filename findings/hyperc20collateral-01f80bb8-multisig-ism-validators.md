---
id: hyperc20collateral-01f80bb8-multisig-ism-validators
format: 2
title: Hyperlane LCAI route pays out its escrow on two forgeable validator keys
status: confirmed
severity: MEDIUM
justification: Two forged validator keys release all the LCAI; the owner can switch the security module once a safe one exists.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-29
block: 26738500
contract:
  address: '0x01f80bb8e78e79881e8ec7832fb6c2c59f64e353'
  name: HypERC20Collateral
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x01f80bb8e78e79881e8ec7832fb6c2c59f64e353#code
  proxy_of: '0x01c3c5f64734dae32242166899b30c77ef1ebf78'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: '0x6dbedab2ad457a955f4d7d5d9fdaf8ec2abbaddf'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Point the route at a security module that checks post-quantum signatures, once one exists.
evidence_level: executed
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the route's module path down to the multisig and its ECDSA recovery, the forged run and one-short run, and the owner's module setter with its owners and threshold, all re-read; MEDIUM by the setting with nothing to switch to"
  claims: "679b93372d3e104ae6eee0ddbffc78cc8bbccec0352650ca8812a18bb4ea8f30"
related:
- staticmessageidmultisigism-a9eee5de-fixed-signer
- contract-a9eee5de-signer-quorum
checks:
- id: token
  call: '0x01f80bb8e78e79881e8ec7832fb6c2c59f64e353'
  fn: wrappedToken()(address)
  is: '0x9ca8530ca349c966fe9ef903df17a75b8a778927'
  says: the token this route holds
  for:
  - what
  - evidence-1
  - whose
- id: symbol
  call: '0x9ca8530ca349c966fe9ef903df17a75b8a778927'
  fn: symbol()(string)
  is: LCAI
  says: that token is LCAI
  for:
  - what
  - evidence-1
- id: held
  call: '0x9ca8530ca349c966fe9ef903df17a75b8a778927'
  fn: balanceOf(address)(uint256)
  args:
  - '0x01f80bb8e78e79881e8ec7832fb6c2c59f64e353'
  is: 4849955934092658902409201229
  says: it holds 4,849,955,934 LCAI
  for:
  - what
  - evidence-1
  - justification
  - whose
  - notes
- id: supply
  call: '0x9ca8530ca349c966fe9ef903df17a75b8a778927'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000000000
  says: 10,000,000,000 LCAI exist on Ethereum
  for:
  - notes
- id: mailbox
  call: '0x01f80bb8e78e79881e8ec7832fb6c2c59f64e353'
  fn: mailbox()(address)
  is: '0x287cf56e5b1435ae59bf9ce6443f055a0321a063'
  says: the route takes messages from this Mailbox, a second one beside Hyperlane's own
  for:
  - what
  - notes
- id: handle
  source: '0x01c3c5f64734dae32242166899b30c77ef1ebf78'
  file: Router.sol
  line: 101
  has: ) external payable virtual override onlyMailbox {
  says: it acts only on a message the Mailbox delivers
  for:
  - what
  - notes
- id: mint
  source: '0x01c3c5f64734dae32242166899b30c77ef1ebf78'
  file: HypERC20Collateral.sol
  line: 113
  has: wrappedToken._transferTo(_recipient, _amount);
  says: an incoming transfer pays its receiver from what the route holds
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: route
  call: '0x01f80bb8e78e79881e8ec7832fb6c2c59f64e353'
  fn: routers(uint32)(bytes32)
  args:
  - '9200'
  is: '0x000000000000000000000000ec7096a3116ee769457c939617375ec1785aa6f1'
  says: the route has a router enrolled on Lightchain, so it accepts transfers from there
  for:
  - what
  - notes
- id: ism
  call: '0x01f80bb8e78e79881e8ec7832fb6c2c59f64e353'
  fn: interchainSecurityModule()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: it has no security module of its own, so the Mailbox's default one applies
  for:
  - what
  - evidence-2
  - notes
- id: default-ism
  call: '0x287cf56e5b1435ae59bf9ce6443f055a0321a063'
  fn: defaultIsm()(address)
  is: '0xa9eee5dea04780ce0b1b1bce0a996d21d10d910e'
  says: the Mailbox's default module is 0xa9eee5de
  for:
  - what
  - evidence-2
  - notes
- id: validators
  call: '0xa9eee5dea04780ce0b1b1bce0a996d21d10d910e'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0380000000000023f0000000000000000000000000ec7096a3116ee769457c939617375ec1785aa6f10000000100000000000000000000000001f80bb8e78e79881e8ec7832fb6c2c59f64e353000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000fabca1e0296a668aa18c64d'
  is:
  - - '0x389a41ee30dd967c4446a998cda5915016aaadc7'
    - '0x72e3bd30851320e33b775e018536ee0a4e160995'
    - '0x1a25ece52e61a16664dd233d0e834abe68d3b31a'
  - 2
  says: multisig module 0xa9eee5de needs 2 of its 3 validators
  for:
  - what
  - evidence-2
  - notes
- id: multisig-code
  bytecode: '0xa9eee5dea04780ce0b1b1bce0a996d21d10d910e'
  has: 73bf25d8d83dfc1fdd094c58b177e8d3ff37cb833b5af4
  says: that module delegates to the multisig code 0xbf25d8d8
  for:
  - evidence-2
  - notes
- id: recover
  bytecode: '0xbf25d8d83dfc1fdd094c58b177e8d3ff37cb833b'
  has: 60019060a0016020604051602081039080840390855afa
  says: that code calls ecrecover on each validator signature
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: forged
  call: '0x2222222222222222222222222222222222222222'
  data: '0x00000000'
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7f7c39d1300000000000000000000000000000000000000000000000000000000062000000527f000000400000000000000000000000000000000000000000000000000000000062000020527f000001400000000000000000000000000000000000000000000000000000000062000040527f000000c600000000000000000000000048e6c30b97748d1e2e03bf3e9fbe389062000060527fca5f8cca0707070707070707070707070707070707070707070707070707070762000080527f0707070700000005183d7c982eafaf1920a5c96998ba2dba06545434cfda5449620000a0527f8f2f9afaafa428c37407c6a405abc2f2ab8efcb00a8e97f2cbf1ab7d71c05350620000c0527fc56b0952d398f1751b1fd6c6ea6883dba723a036c835382ab0d69fb704248043620000e0527fa5302780833a32a64e7133cb37394c34d465e50a5d3c94613e5cc7c2a273de5562000100527f9c0f1acda4f5c2cce31c0000000000000000000000000000000000000000000062000120527f000000000000000000000000000000000000000000000000000000000000000062000140527f0000008d0380000000000023f0000000000000000000000000ec7096a3116ee762000160527f69457c939617375ec1785aa6f10000000100000000000000000000000001f80b62000180527fb8e78e79881e8ec7832fb6c2c59f64e353000000000000000000000000111111620001a0527f1111111111111111111111111111111111000000000000000000000000000000620001c0527f00000000000fabca1e0296a668aa18c64d000000000000000000000000000000620001e0527f000000000000000000000000000000000000000000000000000000000000000062000200525f5f620002045f5f73287cf56e5b1435ae59bf9ce6443f055a0321a0635af1507f70a08231000000000000000000000000111111111111111111111111111111115f527f111111110000000000000000000000000000000000000000000000000000000060205260205f60245f5f739ca8530ca349c966fe9ef903df17a75b8a7789275af15060205ff3'
    '0xa9eee5dea04780ce0b1b1bce0a996d21d10d910e':
      code: '0x363d3d373d3d3d3d60368038038091363936013d73bf25d8d83dfc1fdd094c58b177e8d3ff37cb833b5af43d3d93803e603457fd5bf300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000059131a4ea59dde58a18609002dc03daf35dfb60a0000000000000000000000007fe2acee1e3282997990549714d52f66eef2ecbd0000000000000000000000001a25ece52e61a16664dd233d0e834abe68d3b31a00000000000000000000000000000000000000000000000000000000000000c0'
  is: '0x00000000000000000000000000000000000000000fabca1e0296a668aa18c64d'
  says: with 2 test validator keys a forged Lightchain message passes the real Mailbox and modules and pays out all 4,849,955,934 LCAI
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: one-key-short
  call: '0x2222222222222222222222222222222222222222'
  data: '0x00000000'
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7f7c39d1300000000000000000000000000000000000000000000000000000000062000000527f000000400000000000000000000000000000000000000000000000000000000062000020527f000001400000000000000000000000000000000000000000000000000000000062000040527f000000c600000000000000000000000048e6c30b97748d1e2e03bf3e9fbe389062000060527fca5f8cca0707070707070707070707070707070707070707070707070707070762000080527f0707070700000005183d7c982eafaf1920a5c96998ba2dba06545434cfda5449620000a0527f8f2f9afaafa428c37407c6a405abc2f2ab8efcb00a8e97f2cbf1ab7d71c05350620000c0527fc56b0952d398f1751b0000000000000000000000000000000000000000000000620000e0527f000000000000000000000000000000000000000000000000000000000000000062000100527f000000000000000000000000000000000000000000000000000000000000000062000120527f000000000000000000000000000000000000000000000000000000000000000062000140527f0000008d0380000000000023f0000000000000000000000000ec7096a3116ee762000160527f69457c939617375ec1785aa6f10000000100000000000000000000000001f80b62000180527fb8e78e79881e8ec7832fb6c2c59f64e353000000000000000000000000111111620001a0527f1111111111111111111111111111111111000000000000000000000000000000620001c0527f00000000000fabca1e0296a668aa18c64d000000000000000000000000000000620001e0527f000000000000000000000000000000000000000000000000000000000000000062000200525f5f620002045f5f73287cf56e5b1435ae59bf9ce6443f055a0321a0635af1507f70a08231000000000000000000000000111111111111111111111111111111115f527f111111110000000000000000000000000000000000000000000000000000000060205260205f60245f5f739ca8530ca349c966fe9ef903df17a75b8a7789275af15060205ff3'
    '0xa9eee5dea04780ce0b1b1bce0a996d21d10d910e':
      code: '0x363d3d373d3d3d3d60368038038091363936013d73bf25d8d83dfc1fdd094c58b177e8d3ff37cb833b5af43d3d93803e603457fd5bf300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000059131a4ea59dde58a18609002dc03daf35dfb60a0000000000000000000000007fe2acee1e3282997990549714d52f66eef2ecbd0000000000000000000000001a25ece52e61a16664dd233d0e834abe68d3b31a00000000000000000000000000000000000000000000000000000000000000c0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: with one signature fewer the same message pays nothing
  for:
  - evidence-1
  - notes
- id: owner
  call: '0x01f80bb8e78e79881e8ec7832fb6c2c59f64e353'
  fn: owner()(address)
  is: '0xa95bcce605fd9a6ed570f33e5004af9de4946365'
  says: the owner of the route is 0xa95bcce6
  for:
  - justification
  - action
  - evidence-3
  - notes
- id: set-ism
  call: '0x01f80bb8e78e79881e8ec7832fb6c2c59f64e353'
  data: '0x0e72cc06000000000000000000000000a9eee5dea04780ce0b1b1bce0a996d21d10d910e'
  from: '0xa95bcce605fd9a6ed570f33e5004af9de4946365'
  is: 0x
  says: called by the owner, a change of the security module succeeds
  for:
  - justification
  - action
  - evidence-3
  - notes
- id: set-ism-stranger
  call: '0x01f80bb8e78e79881e8ec7832fb6c2c59f64e353'
  data: '0x0e72cc06000000000000000000000000a9eee5dea04780ce0b1b1bce0a996d21d10d910e'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: the same change from another account is refused
  for:
  - evidence-3
  - notes
- id: proxy-admin
  call: '0x6dbedab2ad457a955f4d7d5d9fdaf8ec2abbaddf'
  fn: owner()(address)
  is: '0xa95bcce605fd9a6ed570f33e5004af9de4946365'
  says: the same owner holds the proxy admin and can upgrade the route
  for:
  - upgradeable
  - notes
- id: safe
  call: '0xa95bcce605fd9a6ed570f33e5004af9de4946365'
  fn: getThreshold()(uint256)
  is: 2
  says: that Safe acts on 2 signatures
  for:
  - evidence-3
  - notes
- id: safe-owners
  call: '0xa95bcce605fd9a6ed570f33e5004af9de4946365'
  fn: getOwners()(address[])
  is:
  - '0xfbe810101064e326f871bf20576d8e42c75d5dd7'
  - '0x7ceda1f4d12cb1e82cb95585fda78ae05e6ea662'
  - '0x9bff7667c1619d4cf9f309f74584b192bc05513b'
  says: it has 3 owners
  for:
  - evidence-3
  - notes
- id: safe-a95b-owner-1
  code: '0xfbe810101064e326f871bf20576d8e42c75d5dd7'
  is: delegation
  says: this owner is an account with an EIP-7702 delegation; its key still signs
  for: [action, notes]
- id: safe-a95b-owner-2
  code: '0x7ceda1f4d12cb1e82cb95585fda78ae05e6ea662'
  is: empty
  says: this owner has no code, so it is a plain key
  for: [action, notes]
- id: safe-a95b-owner-3
  code: '0x9bff7667c1619d4cf9f309f74584b192bc05513b'
  is: empty
  says: this owner has no code, so it is a plain key
  for: [action, notes]
---

## What happens

This Hyperlane route holds 4,849,955,934 LCAI for users who moved theirs to Lightchain, and pays it out when a transfer message comes back. A message passes on ECDSA signatures of 2 of 3 validators. A quantum attacker who derives those keys takes all of it with one message.

## Evidence

- In a simulation, two test keys push a forged message through the real contracts, and [the route](https://etherscan.io/address/0x01f80bb8e78e79881e8ec7832fb6c2c59f64e353#code) pays out all 4,849,955,934 LCAI; with one signature fewer, nothing.
- The default modules of its Mailbox ask [this multisig](https://etherscan.io/address/0xa9eee5dea04780ce0b1b1bce0a996d21d10d910e) for 2 of 3 validators; its [code](https://etherscan.io/address/0xbf25d8d83dfc1fdd094c58b177e8d3ff37cb833b#code), not verified, calls ecrecover on each signature.
- The [owner](https://etherscan.io/address/0xa95bcce605fd9a6ed570f33e5004af9de4946365), a Safe that acts on 2 of 3 signatures, can point the route at another security module.

## Reviewer notes

### Mechanism

Mailbox.process asks the security module of the token to verify the message, then calls handle, which decodes a receiver and an amount and pays the receiver. The route names no module, so the default one of the Mailbox applies. For Lightchain the modules end in one multisig that authenticates, 0xa9eee5dea04780ce0b1b1bce0a996d21d10d910e. The run replaces 2 of its 3 validators with test keys and nothing else. Without them the same message pays nothing.

The Mailbox is 0x287cf56e; its default module applies because the route names none.

Rated MEDIUM: the owner can set another security module or upgrade the route, so its own administration can make the fix, but a module that checks a post-quantum signature has to exist first.

### Checks

- eth_getCode at block 26,738,500: 2,840 bytes
- EIP-1967 implementation slot at block 26,738,500: 0x01c3c5f64734dae32242166899b30c77ef1ebf78
- EIP-1967 admin slot at block 26,738,500: 0x6dbedab2ad457a955f4d7d5d9fdaf8ec2abbaddf
- Sourcify and Etherscan (a Similar Match only) for 0x01f80bb8e78e79881e8ec7832fb6c2c59f64e353: not verified; Etherscan shows only a Similar Match of 0xd5d8aedf73f0e453c551b8cfd722c78f05fc4279, a lead
- Etherscan for 0x01c3c5f64734dae32242166899b30c77ef1ebf78: verified, name HypERC20Collateral
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- Keys each origin needs: Lightchain 2 of 3.
- 10,000,000,000 LCAI exist on Ethereum. The token has no approved price, so value.usd is 0, though the route holds 4,849,955,934.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: judgment and checks written (#209), from a search for bridges with an open route and no card.
- 2026-12-30: the sentence on other routes that no check read is gone (#6579).
- 2026-12-30: the owners of Safe 0xa95bcce6 are read (#6579).
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands.
