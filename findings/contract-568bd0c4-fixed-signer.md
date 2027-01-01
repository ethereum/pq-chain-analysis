---
id: contract-568bd0c4-fixed-signer
format: 2
title: Hyperlane module refuses all messages if its one validator takes real code
status: candidate
severity: INFORMATIONAL
justification: Only its validator moving to real code stops delivery; nothing held is stranded, and the owner can
  re-point routes.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x568bd0c465260d2c8ce20151590a8a6397a2b6d0'
  code: bytecode
  code_url: https://etherscan.io/address/0x568bd0c465260d2c8ce20151590a8a6397a2b6d0#code
  copies: 2
  family: b70491d244f7ca93a39eed09c56b4c2a
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Point the Mailbox default and the routes' modules to a new module before this validator moves its account
  to real code.
evidence_level: bytecode
checks:
- id: third-route
  call: "0xb76535cdbc796f9181023bc911dc19ecfeed4362"
  fn: "interchainSecurityModule()(address)"
  is: "0x92eb68bb9d96caac30243c5a0fceb8a243472ce4"
  at: 26700000
  says: "the third token route names its own module 0x92eb68bb"
  for: [notes]
- id: test-recipient
  call: "0xc462b90fbe05c2d9fd290bb51387ded72d65de88"
  fn: "lastSender()(bytes32)"
  is: "0x00000000000000000000000053cec83f8a1a819be828b39a2713caa493fd1d50"
  at: 26700000
  says: "0xc462b90f stores the last message it got, as a TestRecipient does"
  for: [notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [notes]
- id: vt
  call: '0x568bd0c465260d2c8ce20151590a8a6397a2b6d0'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - '0xc50eae567930171bb9450721e1c020eb32ab7ed6'
  - 1
  says: the module names 1 validator and a threshold of 1
  for:
  - evidence-1
  - justification
  - what
- id: set-in-code
  bytecode: '0x568bd0c465260d2c8ce20151590a8a6397a2b6d0'
  has: 000000000000000000000000c50eae567930171bb9450721e1c020eb32ab7ed6
  says: the validator stands in the module's own bytecode
  for:
  - evidence-1
  - justification
  - what
- id: clone
  bytecode: '0x568bd0c465260d2c8ce20151590a8a6397a2b6d0'
  has: 73d24741df8f9e2b00edc2936d021c70836afd604b5af4
  says: the module delegatecalls one fixed implementation
  for:
  - notes
- id: no-owner
  call: '0x568bd0c465260d2c8ce20151590a8a6397a2b6d0'
  fn: owner()(address)
  reverts: true
  says: the module answers no owner call
  for:
  - evidence-1
- id: recover
  bytecode: '0xd24741df8f9e2b00edc2936d021c70836afd604b'
  has: 60019060a0016020604051602081039080840390855afa
  says: the implementation calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - justification
- id: no-1271
  selector: '0xd24741df8f9e2b00edc2936d021c70836afd604b'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: validator-code
  code: '0xc50eae567930171bb9450721e1c020eb32ab7ed6'
  is: empty
  says: the validator has no code at the block
  for:
  - notes
- id: default-ism
  call: '0x7f57973dd9276b09e7d7897bcbbef36099435b7c'
  fn: defaultIsm()(address)
  is: '0x568bd0c465260d2c8ce20151590a8a6397a2b6d0'
  says: the Mailbox's default module is this module
  for:
  - evidence-2
  - what
- id: mb-owner
  call: '0x7f57973dd9276b09e7d7897bcbbef36099435b7c'
  fn: owner()(address)
  is: '0xc8bc853c09ddbbbd4f5b07e711e5a63c22b1e8f6'
  says: the Mailbox's owner is 0xc8bc853c
  for:
  - action
- id: process
  source: '0x497e1ad818ed71ef6e97a6e533c1ac678ea83cd2'
  file: contracts/Mailbox.sol
  lines:
  - 202
  - 238
  has: ism.verify(_metadata, _message),
  says: process needs no particular sender and reverts the delivery when the recipient's module refuses it
  for:
  - evidence-2
- id: setdefault
  source: '0x497e1ad818ed71ef6e97a6e533c1ac678ea83cd2'
  file: contracts/Mailbox.sol
  lines:
  - 360
  - 366
  has: function setDefaultIsm(address _module) public onlyOwner {
  says: the Mailbox owner can name another default module
  for:
  - action
  - evidence-2
- id: sw-1
  call: '0x7f57973dd9276b09e7d7897bcbbef36099435b7c'
  data: '0xf794687a000000000000000000000000568bd0c465260d2c8ce20151590a8a6397a2b6d0'
  from: '0xc8bc853c09ddbbbd4f5b07e711e5a63c22b1e8f6'
  is: 0x
  says: setDefaultIsm from the owner succeeds
  for:
  - action
  - evidence-2
  - justification
- id: sw-other
  call: '0x7f57973dd9276b09e7d7897bcbbef36099435b7c'
  data: '0xf794687a000000000000000000000000568bd0c465260d2c8ce20151590a8a6397a2b6d0'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot set the default module
  for:
  - evidence-2
- id: sw-2
  call: '0xc462b90fbe05c2d9fd290bb51387ded72d65de88'
  data: '0x0e72cc06000000000000000000000000568bd0c465260d2c8ce20151590a8a6397a2b6d0'
  from: '0xc8bc853c09ddbbbd4f5b07e711e5a63c22b1e8f6'
  is: 0x
  says: the owner can set the module of the route 0xc462b90f
  for:
  - action
  - justification
- id: direct-route
  call: '0xc462b90fbe05c2d9fd290bb51387ded72d65de88'
  fn: interchainSecurityModule()(address)
  is: '0x568bd0c465260d2c8ce20151590a8a6397a2b6d0'
  says: the route 0xc462b90f names this module
  for:
  - evidence-3
  - what
- id: route-ism
  call: '0x492d866e112d3ed4fb4ad0326e9655a6a73616e8'
  fn: interchainSecurityModule()(address)
  is: '0x45a34d603f1ffe981e5ea4c28d35337ddb6f845d'
  says: the weETH route names its own module 0x45a34d60
  for:
  - notes
- id: route-owner
  call: '0x492d866e112d3ed4fb4ad0326e9655a6a73616e8'
  fn: owner()(address)
  is: '0xc8bc853c09ddbbbd4f5b07e711e5a63c22b1e8f6'
  says: the weETH route's owner is the same account
  for:
  - action
- id: route-token
  call: '0x492d866e112d3ed4fb4ad0326e9655a6a73616e8'
  fn: wrappedToken()(address)
  is: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  says: the route's collateral is weETH
  for:
  - notes
- id: step-1
  call: '0x45a34d603f1ffe981e5ea4c28d35337ddb6f845d'
  data: '0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000e49b1010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000492d866e112d3ed4fb4ad0326e9655a6a73616e800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000019579d2048939ef7c2c0ed361d0a57adf5fbf783000000000000000000000000ca19dd067bb05d0ea8229b211d367f7e8fbb881e'
  says: 0x45a34d60 wants one of its two modules, 0x19579d20 among them, for a message from chain 936369
  for:
  - notes
- id: step-2
  call: '0x19579d2048939ef7c2c0ed361d0a57adf5fbf783'
  data: '0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000e49b1010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000492d866e112d3ed4fb4ad0326e9655a6a73616e800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000568bd0c465260d2c8ce20151590a8a6397a2b6d0'
  says: for a message from chain 936369, 0x19579d20 hands the check to this module
  for:
  - notes
- id: bal-weeth
  call: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  fn: balanceOf(address)(uint256)
  args:
  - '0x492d866e112d3ed4fb4ad0326e9655a6a73616e8'
  is: 0
  says: the weETH route holds no weETH
  for:
  - justification
- id: ez-ism
  call: '0x464b14e852868135ebf46d3df61667d30288f7c8'
  fn: interchainSecurityModule()(address)
  is: '0x502664ea040ba5162bdf1c2d5f989b6a4b11200a'
  says: the ezETH route names its own module 0x502664ea
  for:
  - notes
- id: ez-token
  call: '0x464b14e852868135ebf46d3df61667d30288f7c8'
  fn: wrappedToken()(address)
  is: '0xbf5495efe5db9ce00f80364c8b423567e58d2110'
  says: that route's collateral is ezETH
  for:
  - notes
- id: ez-path-1
  call: '0x502664ea040ba5162bdf1c2d5f989b6a4b11200a'
  data: '0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000e49b1000000000000000000000000f6b6f512870536338061a76e16bebf36a837381800000001000000000000000000000000464b14e852868135ebf46d3df61667d30288f7c8000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000'
  is: '0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000067b45408b5e7680888439d6b9b9c69e0e373d460000000000000000000000004882520d47491561f51ea96abc0397776efc6cfd'
  says: for a message from chain 936369, 0x502664ea passes the check on to 0x067b4540
  for:
  - notes
- id: ez-path-2
  call: '0x067b45408b5e7680888439d6b9b9c69e0e373d46'
  data: '0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000e49b1000000000000000000000000f6b6f512870536338061a76e16bebf36a837381800000001000000000000000000000000464b14e852868135ebf46d3df61667d30288f7c8000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000'
  is: '0x000000000000000000000000568bd0c465260d2c8ce20151590a8a6397a2b6d0'
  says: 0x067b4540 passes the check on to this module
  for:
  - notes
- id: bal-ezeth
  call: '0xbf5495efe5db9ce00f80364c8b423567e58d2110'
  fn: balanceOf(address)(uint256)
  args:
  - '0x464b14e852868135ebf46d3df61667d30288f7c8'
  is: 0
  says: the ezETH route holds no ezETH
  for:
  - justification
- id: eth-1
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x492d866e112d3ed4fb4ad0326e9655a6a73616e8'
  is: 0
  says: the weETH route holds no ETH
  for:
  - notes
- id: eth-2
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x464b14e852868135ebf46d3df61667d30288f7c8'
  is: 0
  says: the ezETH route holds no ETH
  for:
  - notes
- id: eth-3
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc462b90fbe05c2d9fd290bb51387ded72d65de88'
  is: 0
  says: 0xc462b90f holds no ETH
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code unless that account's own code vouches
  for:
  - notes
- id: agg-second-we
  call: '0xca19dd067bb05d0ea8229b211d367f7e8fbb881e'
  fn: trustedRelayer()(address)
  is: '0xc8bc853c09ddbbbd4f5b07e711e5a63c22b1e8f6'
  says: the weETH route's second module takes deliveries from its trusted relayer
  for:
  - evidence-3
  - what
- id: agg-second-ez
  call: '0x4882520d47491561f51ea96abc0397776efc6cfd'
  fn: trustedRelayer()(address)
  is: '0xc8bc853c09ddbbbd4f5b07e711e5a63c22b1e8f6'
  says: the ezETH route's second module takes the same relayer's deliveries
  for:
  - what
- id: relayer-live
  nonce: '0xc8bc853c09ddbbbd4f5b07e711e5a63c22b1e8f6'
  is: 67
  says: the trusted relayer has sent 67 transactions, a live account
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
related: []
reviews:
- who: r-568bd0c4, the row's refuter
  date: 2026-12-25
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the weETH and ezETH routes do not stall: their modules are 1-of-2 with a TrustedRelayerIsm
    of live key 0xc8bc853c, which delivers with no signature; only route 0xc462b90f and default-module recipients
    stall; evidence-3: cite route 0xc462b90f (which names this module alone) instead of the weETH route, which has
    the trusted-relayer alternative (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved: as 0x06606faf, the code shows a fixed validator (0xc50eae56) embedded in the clone, which
    is fixed-signer (PQ-17), not the row''s signed-shortcut-lost. INFORMATIONAL, impact liveness, unfixed third-party.
    The refuter showed the weETH and ezETH routes keep a second module that takes their trusted relayer''s deliveries
    (both second modules name 0xc8bc853c, a live account), so only the route 0xc462b90f that names this module alone
    and the Mailbox default stall; the draft was corrected to say that, and nothing held is stranded. The owner''s
    R3 of 2026-12-25 leaves the notice INFORMATIONAL: nothing locks for good, and the owner''s setting revives delivery.'
- who: "reader-60"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the clone fixes its one validator in code; the route that names it alone and the Mailbox default stall on it; the weETH and ezETH routes keep a second module, and nothing held is stranded"
  claims: "37633bc1800c4c61bb2b4e1c4c8f53bd7b21b81aaa2683c39bae0c5cbd7baed8"
- who: "skylenet:T-01a2acae-43ea-7059-92f3-8db447154a84, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the clone fixes its one validator in code; the route that names it alone and the Mailbox default stall on it; the weETH and ezETH routes keep a second module, and nothing held is stranded"
  claims: "37633bc1800c4c61bb2b4e1c4c8f53bd7b21b81aaa2683c39bae0c5cbd7baed8"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: all 3 token routes keep a second module taking the live relayer's deliveries; the one route relying on it alone is a TestRecipient holding nothing; relayer sends: third-party."
  claims: "bcb290df140320f25a741ba8250952ef5f71fe80859e6cdde2afacd2ac293b54"
---

## What happens

This Hyperlane module passes a message only with an ECDSA signature of its one validator, set in itself. If that account takes real code, the module refuses messages; routes reaching it only through it stall. The weETH and ezETH routes keep a second module that takes their relayer's deliveries.

## Evidence

- [The module](https://etherscan.io/address/0x568bd0c465260d2c8ce20151590a8a6397a2b6d0#code) carries one validator and a threshold of 1 in its own bytecode, and has no owner.
- [The Mailbox](https://etherscan.io/address/0x7f57973dd9276b09e7d7897bcbbef36099435b7c#code) uses it as its default module; delivery needs no particular sender, and its owner can name another.
- A [route](https://etherscan.io/address/0xc462b90fbe05c2d9fd290bb51387ded72d65de88) names this module alone for chain 936369; the weETH and ezETH routes keep a second module that takes their relayer's deliveries.

## Reviewer notes

### Mechanism

A 214-byte meta-proxy: it delegatecalls 0xd24741df (unverified) with its metadata, one validator 0xc50eae56 and threshold 1, which validatorsAndThreshold returns. verify recovers the signature by a staticcall to precompile 1 with all gas. Mailbox 0x7f57973d (implementation 0x497e1ad8, verified): process takes the recipient's module or the default, checks no sender, and reverts the delivery if verify fails, so a refused message stays deliverable once the module is replaced. At the block the Mailbox default is this module; the route 0xc462b90f names it alone; the weETH route 0x492d866e and the ezETH route 0x464b14e8 reach it through aggregation modules that want one of two sub-modules, the second of each taking deliveries from the trusted relayer 0xc8bc853c (a live account, 67 transactions), so those two routes keep a delivery path that needs no validator signature. Owner 0xc8bc853c holds the Mailbox and routes, and its setDefaultIsm and setInterchainSecurityModule calls succeed. Amended EIP-8151: a relayer sends, the recipient loses, only the validator's real code could vouch: third-party. No function replaces the validator. Both token routes hold none of their collateral and no ETH, so nothing held is stranded: INFORMATIONAL by the owner's R3 rows (no funds lost or locked for good; a live owner's setting restores delivery).

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 4 reach this module. Three are token routes (0x464b14e8 for ezETH, 0x492d866e for weETH, 0xb76535cd for 0xec53bf91), and each can still pass a message through its other module, which takes its relayer's deliveries. The fourth, 0xc462b90f, relies on it alone and is no token route: it only stores the last message (a TestRecipient). So no token route relies on it alone, and the card stays INFORMATIONAL (the census on #6118).

### Checks

- Ruled out: an ERC-1271 path: the implementation's bytecode has no isValidSignature selector 0x1626ba7e.
- Ruled out: a setter for the validator: the set is read from the clone's own bytecode and the clone answers no owner().
- Ruled out: a validator that already has code: 0xc50eae56 has no code at the block (nonce 2).
- Ruled out: a fixed gas amount: the staticcall to precompile 1 forwards all remaining gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: funds stranded on Ethereum: the weETH route holds 0 weETH and the ezETH route 0 ezETH; both and 0xc462b90f hold no ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-25: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: #6071: the contracts that rely on it were searched, and what each is was read; none is a token route that relies on it alone.
