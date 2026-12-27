---
id: contract-568bd0c4-signer-quorum
format: 2
title: "Hyperlane module for chain 936369 trusts one ECDSA validator key"
status: confirmed
severity: MEDIUM
justification: "One forged key passes any message; one owner can switch every route, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x568bd0c465260d2c8ce20151590a8a6397a2b6d0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x568bd0c465260d2c8ce20151590a8a6397a2b6d0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 0
  whose:
  basis: "escrow"
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the routes to a module that checks post-quantum validator signatures."
evidence_level: bytecode
checks:
- id: "vt"
  call: "0x568bd0c465260d2c8ce20151590a8a6397a2b6d0"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xc50eae567930171bb9450721e1c020eb32ab7ed6"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x568bd0c465260d2c8ce20151590a8a6397a2b6d0"
  has: "000000000000000000000000c50eae567930171bb9450721e1c020eb32ab7ed6"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0xd24741df8f9e2b00edc2936d021c70836afd604b"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0x568bd0c465260d2c8ce20151590a8a6397a2b6d0"
  has: "73d24741df8f9e2b00edc2936d021c70836afd604b"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x568bd0c465260d2c8ce20151590a8a6397a2b6d0"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x492d866e112d3ed4fb4ad0326e9655a6a73616e8"
  data: "0xde523cf3"
  is: "0x00000000000000000000000045a34d603f1ffe981e5ea4c28d35337ddb6f845d"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x45a34d603f1ffe981e5ea4c28d35337ddb6f845d"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000e49b1010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000492d866e112d3ed4fb4ad0326e9655a6a73616e800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000019579d2048939ef7c2c0ed361d0a57adf5fbf783000000000000000000000000ca19dd067bb05d0ea8229b211d367f7e8fbb881e"
  says: "0x45a34d60 wants one of its two modules, 0x19579d20 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x19579d2048939ef7c2c0ed361d0a57adf5fbf783"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000e49b1010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000492d866e112d3ed4fb4ad0326e9655a6a73616e800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000568bd0c465260d2c8ce20151590a8a6397a2b6d0"
  says: "for a message from chain 936369, 0x19579d20 hands the check to 0x568bd0c4"
  for:
  - evidence-2
- id: "can-change"
  call: "0x492d866e112d3ed4fb4ad0326e9655a6a73616e8"
  fn: "owner()(address)"
  is: "0xc8bc853c09ddbbbd4f5b07e711e5a63c22b1e8f6"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0x492d866e112d3ed4fb4ad0326e9655a6a73616e8"
  data: "0x0e72cc06000000000000000000000000568bd0c465260d2c8ce20151590a8a6397a2b6d0"
  is: "0x"
  from: "0xc8bc853c09ddbbbd4f5b07e711e5a63c22b1e8f6"
  says: "the owner of the route 0x492d866e names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x492d866e112d3ed4fb4ad0326e9655a6a73616e8"
  data: "0x0e72cc06000000000000000000000000568bd0c465260d2c8ce20151590a8a6397a2b6d0"
  reverts: true
  from: "0x2222222222222222222222222222222222222222"
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0xc462b90fbe05c2d9fd290bb51387ded72d65de88"
  data: "0x0e72cc06000000000000000000000000568bd0c465260d2c8ce20151590a8a6397a2b6d0"
  is: "0x"
  from: "0xc8bc853c09ddbbbd4f5b07e711e5a63c22b1e8f6"
  says: "the owner of the route 0xc462b90f names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-ism"
  call: "0x464b14e852868135ebf46d3df61667d30288f7c8"
  fn: "interchainSecurityModule()(address)"
  is: "0x502664ea040ba5162bdf1c2d5f989b6a4b11200a"
  says: "the route 0x464b14e8 names its own module"
  for:
  - notes
- id: "sw-path-1"
  call: "0x502664ea040ba5162bdf1c2d5f989b6a4b11200a"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000e49b1000000000000000000000000f6b6f512870536338061a76e16bebf36a837381800000001000000000000000000000000464b14e852868135ebf46d3df61667d30288f7c8000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000067b45408b5e7680888439d6b9b9c69e0e373d460000000000000000000000004882520d47491561f51ea96abc0397776efc6cfd"
  says: "for a message from chain 936369 to it, 0x502664ea passes the check on to 0x067b4540"
  for:
  - notes
- id: "sw-path-2"
  call: "0x067b45408b5e7680888439d6b9b9c69e0e373d46"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000e49b1000000000000000000000000f6b6f512870536338061a76e16bebf36a837381800000001000000000000000000000000464b14e852868135ebf46d3df61667d30288f7c8000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000568bd0c465260d2c8ce20151590a8a6397a2b6d0"
  says: "for a message from chain 936369 to it, 0x067b4540 passes the check on to 0x568bd0c4, the Mailbox's default module"
  for:
  - notes
- id: "owner-2"
  call: "0xc462b90fbe05c2d9fd290bb51387ded72d65de88"
  fn: "owner()(address)"
  is: "0xc8bc853c09ddbbbd4f5b07e711e5a63c22b1e8f6"
  says: "the owner of the route 0xc462b90f, one account"
  for:
  - justification
  - notes
- id: "owner-3"
  call: "0x464b14e852868135ebf46d3df61667d30288f7c8"
  fn: "owner()(address)"
  is: "0xc8bc853c09ddbbbd4f5b07e711e5a63c22b1e8f6"
  says: "the owner of the route 0x464b14e8, one account"
  for:
  - justification
  - notes
- id: "owner-4"
  call: "0xb76535cdbc796f9181023bc911dc19ecfeed4362"
  fn: "owner()(address)"
  is: "0xc8bc853c09ddbbbd4f5b07e711e5a63c22b1e8f6"
  says: "the owner of the route 0xb76535cd, one account"
  for:
  - justification
  - notes
- id: "sw-3"
  call: "0xc462b90fbe05c2d9fd290bb51387ded72d65de88"
  data: "0x0e72cc06000000000000000000000000568bd0c465260d2c8ce20151590a8a6397a2b6d0"
  is: "0x"
  from: "0xc8bc853c09ddbbbd4f5b07e711e5a63c22b1e8f6"
  says: "the owner of the route 0xc462b90f names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-4"
  call: "0xc462b90fbe05c2d9fd290bb51387ded72d65de88"
  data: "0x0e72cc06000000000000000000000000568bd0c465260d2c8ce20151590a8a6397a2b6d0"
  reverts: true
  from: "0x2222222222222222222222222222222222222222"
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-5"
  call: "0x464b14e852868135ebf46d3df61667d30288f7c8"
  data: "0x0e72cc06000000000000000000000000568bd0c465260d2c8ce20151590a8a6397a2b6d0"
  is: "0x"
  from: "0xc8bc853c09ddbbbd4f5b07e711e5a63c22b1e8f6"
  says: "the owner of the route 0x464b14e8 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-6"
  call: "0x464b14e852868135ebf46d3df61667d30288f7c8"
  data: "0x0e72cc06000000000000000000000000568bd0c465260d2c8ce20151590a8a6397a2b6d0"
  reverts: true
  from: "0x2222222222222222222222222222222222222222"
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-7"
  call: "0xb76535cdbc796f9181023bc911dc19ecfeed4362"
  data: "0x0e72cc06000000000000000000000000568bd0c465260d2c8ce20151590a8a6397a2b6d0"
  is: "0x"
  from: "0xc8bc853c09ddbbbd4f5b07e711e5a63c22b1e8f6"
  says: "the owner of the route 0xb76535cd names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-8"
  call: "0xb76535cdbc796f9181023bc911dc19ecfeed4362"
  data: "0x0e72cc06000000000000000000000000568bd0c465260d2c8ce20151590a8a6397a2b6d0"
  reverts: true
  from: "0x2222222222222222222222222222222222222222"
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "w-492d"
  call: "0x492d866e112d3ed4fb4ad0326e9655a6a73616e8"
  fn: "wrappedToken()(address)"
  is: "0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee"
  says: "the route 0x492d866e releases weETH on a passing message"
  for:
  - what
  - evidence-2
  - notes
- id: "h-492d"
  call: "0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee"
  fn: "balanceOf(address)(uint256)"
  args: ["0x492d866e112d3ed4fb4ad0326e9655a6a73616e8"]
  is: "0"
  says: "the route 0x492d866e holds no weETH"
  for:
  - what
  - evidence-2
  - notes
- id: "src-492d"
  source: "0xab902b10ac549dfb675c408c615f5f7c36075bfe"
  file: "HypERC20Collateral.sol"
  line: 63
  has: "wrappedToken.safeTransfer(address(uint160(uint256(_recipient))), _amount);"
  says: "on a message the route 0x492d866e releases weETH to the recipient"
  for:
  - what
  - evidence-2
  - notes
- id: "w-464b"
  call: "0x464b14e852868135ebf46d3df61667d30288f7c8"
  fn: "wrappedToken()(address)"
  is: "0xbf5495efe5db9ce00f80364c8b423567e58d2110"
  says: "the route 0x464b14e8 releases ezETH on a passing message"
  for:
  - what
  - evidence-3
  - notes
- id: "h-464b"
  call: "0xbf5495efe5db9ce00f80364c8b423567e58d2110"
  fn: "balanceOf(address)(uint256)"
  args: ["0x464b14e852868135ebf46d3df61667d30288f7c8"]
  is: "0"
  says: "the route 0x464b14e8 holds no ezETH"
  for:
  - what
  - evidence-3
  - notes
- id: "src-464b"
  source: "0x8bf17893f08c570fba78e9268d3afc61f42557f1"
  file: "HypERC20Collateral.sol"
  line: 63
  has: "wrappedToken.safeTransfer(address(uint160(uint256(_recipient))), _amount);"
  says: "on a message the route 0x464b14e8 releases ezETH to the recipient"
  for:
  - what
  - evidence-3
  - notes
- id: "w-b765"
  call: "0xb76535cdbc796f9181023bc911dc19ecfeed4362"
  fn: "wrappedToken()(address)"
  is: "0xec53bf9167f50cdeb3ae105f56099aaab9061f83"
  says: "the route 0xb76535cd releases EIGEN on a passing message"
  for:
  - what
  - evidence-3
  - notes
- id: "h-b765"
  call: "0xec53bf9167f50cdeb3ae105f56099aaab9061f83"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb76535cdbc796f9181023bc911dc19ecfeed4362"]
  is: "0"
  says: "the route 0xb76535cd holds no EIGEN"
  for:
  - what
  - evidence-3
  - notes
- id: "src-b765"
  source: "0xc22942349b87e27ebafd7992c831a4f3f1f139fd"
  file: "HypERC20Collateral.sol"
  line: 63
  has: "wrappedToken.safeTransfer(address(uint160(uint256(_recipient))), _amount);"
  says: "on a message the route 0xb76535cd releases EIGEN to the recipient"
  for:
  - what
  - evidence-3
  - notes
- id: "demo"
  call: "0xc462b90fbe05c2d9fd290bb51387ded72d65de88"
  fn: "lastSender()(address)"
  is: "0x53cec83f8a1a819be828b39a2713caa493fd1d50"
  says: "the test route 0xc462b90f records the sender of the last message it got"
  for:
  - what
  - evidence-3
  - notes
- id: "demo-handle"
  call: "0xc462b90fbe05c2d9fd290bb51387ded72d65de88"
  data: "0x56d5d4750000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  is: "0x"
  from: "0x2222222222222222222222222222222222222222"
  says: "the test route accepts a message from another account and records it"
  for:
  - notes
- id: "b765-step1"
  call: "0x92eb68bb9d96caac30243c5a0fceb8a243472ce4"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000e49b1010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000b76535cdbc796f9181023bc911dc19ecfeed436200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000001e7c3b771b27a29116e4df5a2dcc54fdaac902db0000000000000000000000004417613c0fe034f7d333bf8a6247eaaaf1d51965"
  says: "0x92eb68bb wants one of its two modules, 0x1e7c3b77 among them"
  for:
  - evidence-3
  - notes
- id: "b765-step2"
  call: "0x1e7c3b771b27a29116e4df5a2dcc54fdaac902db"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000e49b1010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000b76535cdbc796f9181023bc911dc19ecfeed436200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000568bd0c465260d2c8ce20151590a8a6397a2b6d0"
  says: "for a message from chain 936369, 0x1e7c3b77 hands the check to 0x568bd0c4"
  for:
  - evidence-3
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2acae-3170-728f-930e-ac7887de72ce, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: the module names 1 validator with threshold 1; four routes, three hold none and one is a test contract; one owner switches all four by setters."
  claims: "04bfda9d10cdbc82e7683897e33bea6d2f30dc33bf42c105ef79231b4db7242c"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (all four routes answer to one owner, 0xc8bc853c, who can name another module on each with setInterchainSecurityModule); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "d32e201483c23ef8f6ccf555c2851502ac6d893586d784ae59ab63e2129be3fd"
related: []
---

## What happens

This Hyperlane module decides whether a message from chain 936369 is genuine: its one validator must have signed it with ECDSA. Four contracts trust it; three release tokens they hold none of, one is a test contract. A quantum attacker who derives one key can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0x568bd0c465260d2c8ce20151590a8a6397a2b6d0#code) names its one validator in its own code, so nothing can change it.
- [One of them](https://etherscan.io/address/0x492d866e112d3ed4fb4ad0326e9655a6a73616e8) accepts messages from chain 936369 through this module.
- [Another](https://etherscan.io/address/0xb76535cdbc796f9181023bc911dc19ecfeed4362) accepts messages from chain 936369 through this module and releases EIGEN; it holds none.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants it to match a listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 4 of them reach this module: 0x492d866e (weETH), 0x464b14e8 (ezETH) and 0xb76535cd (EIGEN) release their token on a passing message and hold none; 0xc462b90f is a test contract that records the last message. Each route's aggregation module wants one of two: a routing module that hands a message from chain 936369 to this module, or a TrustedRelayerIsm (0xca19dd06 on 0x492d866e, 0x4882520d on 0x464b14e8 and 0x4417613c on 0xb76535cd). One validator key is enough for each route. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): all four routes answer to one owner, 0xc8bc853c, who can name another module on each with setInterchainSecurityModule. But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 214 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x568bd0c465260d2c8ce20151590a8a6397a2b6d0: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- the routes 0x492d866e, 0xc462b90f, 0x464b14e8 and 0xb76535cd: owner 0xc8bc853c; the three token routes hold none of weETH, ezETH and EIGEN; 0xc462b90f is a test contract
- 0xb76535cd's aggregation 0x92eb68bb wants one of two: routing module 0x1e7c3b77 (which hands chain 936369 to this module) or TrustedRelayerIsm 0x4417613c

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner, 0xc8bc853c, owns all four routes and can switch each with a setting.
- 2026-12-25: confirmed by a second reader (#5309): checks re-run at the block; LOW by the route owner's setter (#5229).
- 2026-12-25: stands under the owner's answers of 2026-12-25: one owner, no route left unfixed.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
