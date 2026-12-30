---
id: contract-7b24d80f-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if three of five fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If three of five validators take real code, users' transfers are stuck unless the route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0x7b24d80f1a610e2549d196263166915230206575"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7b24d80f1a610e2549d196263166915230206575#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Switch every contract that relies on this module to one with other validators before they move to real code."
evidence_level: bytecode
checks:
- id: path-route-ism
  call: "0x20e2ae0fd98e6506284da95398909c4025c75746"
  data: "0xde523cf3"
  is: "0x0000000000000000000000007b24d80f1a610e2549d196263166915230206575"
  at: 26700000
  says: "the route names this module as its own module"
  for: [evidence-3, what, justification]
- id: path-default-ism
  call: "0x2a100bf6b03f5b63c2850e19d1a106f3ba9cb51a"
  data: "0x6e5f516e"
  is: "0x0000000000000000000000007b24d80f1a610e2549d196263166915230206575"
  at: 26700000
  says: "the Mailbox's default module"
  for: [evidence-3, what, justification]
- id: money-holds-20e2ae
  call: "0x74950fc112473caba58193c6bf6412a6f1e4d7d2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x20e2ae0fd98e6506284da95398909c4025c75746"]
  is: "6331642033732028852159955"
  at: 26700000
  says: "the route 0x20e2ae0f holds 6,331,642.03 wVTRS"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0x20e2ae0fd98e6506284da95398909c4025c75746"
  data: "0x0e72cc060000000000000000000000007b24d80f1a610e2549d196263166915230206575"
  from: "0x88999248a629a7db08e6f68991e0a4757402841b"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x20e2ae0fd98e6506284da95398909c4025c75746"
  data: "0x0e72cc060000000000000000000000007b24d80f1a610e2549d196263166915230206575"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: clone
  bytecode: "0x7b24d80f1a610e2549d196263166915230206575"
  has: 363d3d373d3d3d3d60368038038091363936013d7375dce5ce0da64c6fd77a10689cd045391388e47c5af43d3d93803e603457fd5bf3
  says: the runtime is a Hyperlane meta-proxy delegating to 0x75dce5ce, with its validator set in the appended code
  for:
  - what
  - evidence-1
  - upgradeable
- id: tail
  bytecode: "0x7b24d80f1a610e2549d196263166915230206575"
  has: 000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000050000000000000000000000006f173fd479df968314d55ea7f53ea883235a6cfc
  says: the code tail encodes threshold 3, five validators and the first of them
  for:
  - what
  - evidence-1
  - justification
- id: tail-rest
  bytecode: "0x7b24d80f1a610e2549d196263166915230206575"
  has: 000000000000000000000000334d60ffdef4e3b5b4b99a5311fa89fd37aa682300000000000000000000000067891a75654761b513188b835234e32f45b9269d000000000000000000000000657b019b19578d8a3ef30b88c4d3873d1b5acd80000000000000000000000000ab15c194a1cf7d09587be2ec7adf39a2014a415f
  says: the code tail encodes the other four validators
  for:
  - what
  - evidence-1
- id: vt
  call: "0x7b24d80f1a610e2549d196263166915230206575"
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - "0x6f173fd479df968314d55ea7f53ea883235a6cfc"
    - "0x334d60ffdef4e3b5b4b99a5311fa89fd37aa6823"
    - "0x67891a75654761b513188b835234e32f45b9269d"
    - "0x657b019b19578d8a3ef30b88c4d3873d1b5acd80"
    - "0xab15c194a1cf7d09587be2ec7adf39a2014a415f"
  - 3
  says: validatorsAndThreshold returns the five fixed validators and threshold 3
  for:
  - what
  - evidence-1
  - justification
  - action
- id: mod
  call: "0x7b24d80f1a610e2549d196263166915230206575"
  fn: moduleType()(uint8)
  is: 4
  says: the ISM reports module type 4
  for:
  - notes
- id: recover
  bytecode: "0x75dce5ce0da64c6fd77a10689cd045391388e47c"
  has: 60408301526060820152600093849182805260015afa15
  says: the implementation calls ecrecover
  for:
  - what
  - evidence-2
  - justification
- id: threshold
  bytecode: "0x75dce5ce0da64c6fd77a10689cd045391388e47c"
  has: 217468726573686f6c64
  says: the implementation holds the !threshold revert string
  for:
  - what
  - evidence-2
  - justification
- id: noowner
  selector: "0x75dce5ce0da64c6fd77a10689cd045391388e47c"
  fn: owner()
  absent: true
  says: the implementation has no owner function
  for:
  - evidence-2
- id: noset
  selector: "0x75dce5ce0da64c6fd77a10689cd045391388e47c"
  fn: setValidators(address[],uint8)
  absent: true
  says: the implementation has no validator setter
  for:
  - evidence-2
  - action
- id: noupgrade
  selector: "0x75dce5ce0da64c6fd77a10689cd045391388e47c"
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgrade function
  for:
  - evidence-2
  - upgradeable
- id: no1271
  selector: "0x75dce5ce0da64c6fd77a10689cd045391388e47c"
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code that has not vouched, and only the signer's own code can vouch
  for:
  - what
  - justification
- id: route-ism
  call: "0x20e2ae0fd98e6506284da95398909c4025c75746"
  fn: interchainSecurityModule()(address)
  is: "0x7b24d80f1a610e2549d196263166915230206575"
  says: the wVTRS warp route checks its inbound messages with this ISM
  for:
  - what
  - notes
  - action
  - notes
- id: default-ism
  call: "0x2a100bf6b03f5b63c2850e19d1a106f3ba9cb51a"
  fn: defaultIsm()(address)
  is: "0x7b24d80f1a610e2549d196263166915230206575"
  says: the Mailbox also uses it as its default ISM
  for:
  - notes
- id: route-holds
  call: "0x74950fc112473caba58193c6bf6412a6f1e4d7d2"
  fn: balanceOf(address)(uint256)
  args:
  - "0x20e2ae0fd98e6506284da95398909c4025c75746"
  is: "5983334141890942936311228"
  says: the route holds 5,983,334.14 wVTRS of collateral
  for:
  - notes
- id: sample
  tx: "0xc88709d585557271b9f00657ad76b6d24cafeab4964d540d621d600442f9c097"
  to: "0x2a100bf6b03f5b63c2850e19d1a106f3ba9cb51a"
  ok: true
  says: a relayer delivered a message to the route through the Mailbox, checked by this ISM
  for:
  - what
  - notes
- id: v1-empty
  code: "0x6f173fd479df968314d55ea7f53ea883235a6cfc"
  is: empty
  says: the first validator has no code at the block
  for:
  - notes
- id: real-call
  call: '0x2a100bf6b03f5b63c2850e19d1a106f3ba9cb51a'
  data: '0x7c39d13000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000580000000000000000000000000000000000000000000000000000000000000050b00000000000000000000000093149e463fb75dc1202df10f0f7df7d37a2ad4ed0000001d3edc92d88cbb40e9c6ab06af2abdb84e1cac37101b0ae4525a91d10ba02c977a1c7483f7350e09c02ace4b0b96a0d2f92f7c9bee9df2a4bb179462db38e16a95ad3228b676f7d3cd4284a5443f17f1962b36e491b30a40b2405849e597ba5fb586ebf600380e87e9a34cc787a83ce48265dded111201437a924a2ae16371f105f6c6206ffede08b60c87c7b6c8f669227f2cb94806d5b4c7e363d5571b59492f3714f78e95d11ac02f0285b674792cefe86c9fd6bc732f06cfcbad02616221a10eb01ebfc9ed27500cd4dfc979272d1f0913cc9f66540d7e8005811109e1cf2d887c22bd8750d34016ac3c66b5ff102dacdd73f6b014e710b51e8022af9a1968ffd70157e48063fc33c97a050f7f640233bf646cc98d9524c6b92bcf3ab56f839867cc5f7f196b93bae1e27e6320742445d290f2263827498b54fec539f756afcefad4e508c098b9a7e1d8feb19955fb02ba9675585078710969d3440f5054e0f9dc3e7fe016e050eff260334f18a5d4fe391d82092319f5964f2e2eb7c1c3a5f8b13a49e282f609c317a833fb8d976d11517c571d1221a265d25af778ecf8923490c6ceeb450aecdc82e28293031d10c7d73bf85e57bf041a97360aa2c5d99cc1df82d9c4b87413eae2ef048f94b4d3554cea73d92b0f7af96e0271c691e2bb5c67add7c6caf302256adedf7ab114da0acfe870d449a3a489f781d659e8beccda7bce9f4e8618b6bd2f4132ce798cdc7a60e7e1460a7299e3c6342a579626d22733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981fe1d3b5c807b281e4683cc6d6315cf95b9ade8641defcb32372f1c126e398ef7a5a2dce0a8a7f68bb74560f8f71837c2c2ebbcbf7fffb42ae1896f13f7c7479a0b46a28b6f55540f89444f63de0378e3d121be09e06cc9ded1c20e65876d36aa0c65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e2f4418588ed35a2458cffeb39b93d26f18d2ab13bdce6aee58e7b99359ec2dfd95a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a90000001d01a176d7404929574ca82bb71b37c80f8d5c810efc39bfac1a699ccc679ccd2d743e03506e547998b88fa76697362ee692c8d39b09d13100d0dd4ec32e6e95e41c0f5e62ad5c9279c605a6a3181f24944cd7a03a750bb1a5de116ae95341387bf3703de4c63f6b2f72df8198119ed8260470e410b2cb758a629241f9f4a040df321cb0054353a977bb4442e091d92bd118fe5885058603c29ff614df4bc48125b1024463f4147fa3831b91047914d13b9e7794190e99bb324ac5f4acf7ab604a56501c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008d030000001d00000797000000000000000000000000f01c78d1101098f691286ed04acb7082da0358590000000100000000000000000000000020e2ae0fd98e6506284da95398909c4025c7574600000000000000000000000091698066d0292a59d32a2f8b2021be1b7391f22e000000000000000000000000000000000000000000006adfd757e923a1e1000000000000000000000000000000000000000000'
  at: 26602127
  from: '0x1111111111111111111111111111111111111122'
  is: 0x
  says: the relayed message passes from any account one block before it was mined
  for:
  - what
  - notes
- id: altered
  call: '0x2a100bf6b03f5b63c2850e19d1a106f3ba9cb51a'
  data: '0x7c39d13000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000580000000000000000000000000000000000000000000000000000000000000050b00000000000000000000000093149e463fb75dc1202df10f0f7df7d37a2ad4ed0000001d3edc92d88cbb40e9c6ab06af2abdb84e1cac37101b0ae4525a91d10ba02c977a1c7483f7350e09c02ace4b0b96a0d2f92f7c9bee9df2a4bb179462db38e16a95ad3228b676f7d3cd4284a5443f17f1962b36e491b30a40b2405849e597ba5fb586ebf600380e87e9a34cc787a83ce48265dded111201437a924a2ae16371f105f6c6206ffede08b60c87c7b6c8f669227f2cb94806d5b4c7e363d5571b59492f3714f78e95d11ac02f0285b674792cefe86c9fd6bc732f06cfcbad02616221a10eb01ebfc9ed27500cd4dfc979272d1f0913cc9f66540d7e8005811109e1cf2d887c22bd8750d34016ac3c66b5ff102dacdd73f6b014e710b51e8022af9a1968ffd70157e48063fc33c97a050f7f640233bf646cc98d9524c6b92bcf3ab56f839867cc5f7f196b93bae1e27e6320742445d290f2263827498b54fec539f756afcefad4e508c098b9a7e1d8feb19955fb02ba9675585078710969d3440f5054e0f9dc3e7fe016e050eff260334f18a5d4fe391d82092319f5964f2e2eb7c1c3a5f8b13a49e282f609c317a833fb8d976d11517c571d1221a265d25af778ecf8923490c6ceeb450aecdc82e28293031d10c7d73bf85e57bf041a97360aa2c5d99cc1df82d9c4b87413eae2ef048f94b4d3554cea73d92b0f7af96e0271c691e2bb5c67add7c6caf302256adedf7ab114da0acfe870d449a3a489f781d659e8beccda7bce9f4e8618b6bd2f4132ce798cdc7a60e7e1460a7299e3c6342a579626d22733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981fe1d3b5c807b281e4683cc6d6315cf95b9ade8641defcb32372f1c126e398ef7a5a2dce0a8a7f68bb74560f8f71837c2c2ebbcbf7fffb42ae1896f13f7c7479a0b46a28b6f55540f89444f63de0378e3d121be09e06cc9ded1c20e65876d36aa0c65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e2f4418588ed35a2458cffeb39b93d26f18d2ab13bdce6aee58e7b99359ec2dfd95a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a90000001d01a176d7404929574ca82bb71b37c80f8d5c810efc39bfac1a699ccc679ccd2d743e03506e547998b88fa76697362ee692c8d39b09d13100d0dd4ec32e6e95e41c0f5e62ad5c9279c605a6a3181f24944cd7a03a750bb1a5de116ae95341387bf3703de4c63f6b2f72df8198119ed8260470e410b2cb758a629241f9f4a040df121cb0054353a977bb4442e091d92bd118fe5885058603c29ff614df4bc48125b1024463f4147fa3831b91047914d13b9e7794190e99bb324ac5f4acf7ab604a56501c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008d030000001d00000797000000000000000000000000f01c78d1101098f691286ed04acb7082da0358590000000100000000000000000000000020e2ae0fd98e6506284da95398909c4025c7574600000000000000000000000091698066d0292a59d32a2f8b2021be1b7391f22e000000000000000000000000000000000000000000006adfd757e923a1e1000000000000000000000000000000000000000000'
  at: 26602127
  from: '0x1111111111111111111111111111111111111122'
  reverts: true
  says: with one digit of a validator signature changed, the message is refused
  for:
  - what
  - justification
  - notes
- id: actor
  code: "0x88999248a629a7db08e6f68991e0a4757402841b"
  is: empty
  at: 26700000
  says: "the route's owner is a plain account without code"
  for: [justification, action, notes]
- id: held-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x7b24d80f1a610e2549d196263166915230206575"]
  is: 0
  says: "the module holds no ETH"
  for: [notes]
- id: v2-empty
  code: "0x334d60ffdef4e3b5b4b99a5311fa89fd37aa6823"
  is: empty
  says: "validator 2 has no code at the block"
  for: [notes]
- id: v3-empty
  code: "0x67891a75654761b513188b835234e32f45b9269d"
  is: empty
  says: "validator 3 has no code at the block"
  for: [notes]
- id: v4-empty
  code: "0x657b019b19578d8a3ef30b88c4d3873d1b5acd80"
  is: empty
  says: "validator 4 has no code at the block"
  for: [notes]
- id: v5-empty
  code: "0xab15c194a1cf7d09587be2ec7adf39a2014a415f"
  is: empty
  says: "validator 5 has no code at the block"
  for: [notes]
- id: actor-live
  nonce: "0x88999248a629a7db08e6f68991e0a4757402841b"
  min: 33
  says: "that account is live: it has sent transactions"
  for: [justification, action, notes]
- id: received
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/486a462b260f009037f976607707675d94d752ba/holdings/README.md"
  says: "every token this module ever received, and what it held of each at the block: it never received one"
  for: [notes]
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a021-e907-7568-ab1b-066251840959"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: clone, tail and vt settle the fixed 3 of 5 set; route-ism and default-ism show the route uses it; real-call and altered show the check; route-switch and actor-live show a live owner."
  claims: "73497870a1989ae9b14b52477f0360a1a413c920bf7d85e057d9e5f496fa3654"
---

## What happens

This Hyperlane module passes messages from chain 1943 only when three of its five fixed validators sign. One token route relies on it alone. If three take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The clone](https://etherscan.io/address/0x7b24d80f1a610e2549d196263166915230206575#code) holds 5 validators and threshold 3 in its own code; nothing can change them.
- [Its implementation](https://etherscan.io/address/0x75dce5ce0da64c6fd77a10689cd045391388e47c#code) recovers each signature with ecrecover and has no owner, setter, upgrade or ERC-1271 function.
- [A contract that relies on it](https://etherscan.io/address/0x20e2ae0fd98e6506284da95398909c4025c75746#code) accepts no message from chain 1943 that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The 342-byte code is a Hyperlane meta-proxy: a 54-byte prefix delegatecalls 0x75dce5ce with the code tail, abi.encode(address[] validators, uint8 threshold), appended. validatorsAndThreshold returns 5 validators and threshold 3; moduleType() is 4 (merkle-root multisig). The implementation verifies the message id's merkle proof, then recovers threshold signatures with ecrecover in validator order (!threshold on failure). It has no SSTORE, so nothing here can replace the set. It is the ISM of warp route 0x20e2ae0f and the default ISM of Mailbox 0x2a100bf6; relayers call process, not the validators. A validator whose account takes real code recovers to nothing; only its own code could vouch, which a relayer cannot run first: unfixed third-party. The route owner 0x88999248 can point the route at another ISM; until it does, delivery stops.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 1 reaches this module. 1 is a token route that can't pass a message once these validators are gone, counted by design, empty or not. It can get another module: 1 by a setting of the owner's. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds nothing itself.

### Checks


- owner() and admin() at block 26,680,000: no answer
- The route's collateral is wVTRS, unpriced: not in value.usd. Bridgers from domain 1943 wait on this ISM.
- Ruled out: a set that can change: the code tail is part of the runtime and the implementation writes no storage.
- Ruled out: ERC-1271 or another path for a validator with code: none in the implementation.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: filed for task #4674 on the lead's ruling for fixed validator sets: it is the family member the census sample ran through.
- 2026-12-23: confirmed for task #4736 (parithosh:01a25a43-beea): the set is part of the clone's code and the implementation reads no storage, so nothing at the verifier or in a registry it reads replaces it (the 03:35 UTC ruling on #4674). A real message was replayed with a validator signature changed and refused. The Mailbox and the route have used this ISM since blocks 25,422,898 and 25,422,897.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
- 2026-12-29: the notes follow the rating; the other four validators, the owner and the holdings are now read (#6034).
- 2026-12-29: checks added: ways to change the code, who can act, no token held (#6034).
