---
id: contract-bac19c37-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if three of five fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If three of five validators take real code, users' transfers are stuck unless the route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xbac19c3718192b47db574adaaf0a02ec82c0b95d"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbac19c3718192b47db574adaaf0a02ec82c0b95d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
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
evidence_level: source
checks:
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xbac19c3718192b47db574adaaf0a02ec82c0b95d']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/a1fcd51bcb1eaa72a80526e87ab157d94b43aac9/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor
  code: '0x24a9267ce9e0a8f4467b584fdda12baf1df772b5'
  is: empty
  at: 26700000
  says: "the account that can make this change is a plain key"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0xe7935104c9670015b21c6300e5b95d2f75474cda"
  data: "0xde523cf3"
  is: "0x000000000000000000000000bac19c3718192b47db574adaaf0a02ec82c0b95d"
  at: 26700000
  says: "the contract names its own module"
  for: [evidence-3, what, justification]
- id: route-switch
  call: "0xe7935104c9670015b21c6300e5b95d2f75474cda"
  data: "0x0e72cc06000000000000000000000000bac19c3718192b47db574adaaf0a02ec82c0b95d"
  from: "0x24a9267ce9e0a8f4467b584fdda12baf1df772b5"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0xe7935104c9670015b21c6300e5b95d2f75474cda"
  data: "0x0e72cc06000000000000000000000000bac19c3718192b47db574adaaf0a02ec82c0b95d"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: "vt"
  call: "0xbac19c3718192b47db574adaaf0a02ec82c0b95d"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x3f869c36110f00d10dc74cca3ac1fb133cf019ad", "0x754be770231c9313db0cb348ba06358b50de996c", "0xa98a3ab77f627642b1c8c98ba3199b25a1b72ed3", "0xb4d0604b49de7843a2caabfc5a194c2bc43bb158", "0xf54982134e52eb7253236943fbffe0886c5bde0c"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xbac19c3718192b47db574adaaf0a02ec82c0b95d"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xbac19c3718192b47db574adaaf0a02ec82c0b95d"
  has: "0000000000000000000000003f869c36110f00d10dc74cca3ac1fb133cf019ad000000000000000000000000754be770231c9313db0cb348ba06358b50de996c000000000000000000000000a98a3ab77f627642b1c8c98ba3199b25a1b72ed3000000000000000000000000b4d0604b49de7843a2caabfc5a194c2bc43bb158000000000000000000000000f54982134e52eb7253236943fbffe0886c5bde0c"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xbac19c3718192b47db574adaaf0a02ec82c0b95d"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - what
  - evidence-1
  - admin
  - upgradeable
- id: "args"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "contracts/isms/multisig/StaticMultisigIsm.sol"
  line: 25
  has: "return abi.decode(MetaProxy.metadata(), (address[], uint8));"
  says: "validators and threshold are read from the module's own code"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "recover"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "verify recovers one signature per threshold step and wants each to match a listed validator"
  for:
  - what
  - notes
  - justification
- id: "zero"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "../node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  lines: [152, 153]
  has: "if (signer == address(0)) {"
  says: "an empty answer from ecrecover is an invalid signature"
  for:
  - what
  - justification
- id: "real"
  call: "0xbac19c3718192b47db574adaaf0a02ec82c0b95d"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x8920e062ee5ed8afccbc155d13ea9049296399ee41403655864fcd243edc73886909df505f3aa21601087fde9f3c409ce87f9537a29f0836017b2f5cc4c7129800003199a9ef2c38c08d73ee35ace1b45eeac161c5b515b84a46defa8903300efe46b91f4888803c233eefaa1915ff1f9df2a70ba1be0a2fc76ece73de0d123943c166e71bc7a7031b6bb12a7dd235b72cc262ba3b3a05d4c16aa756f9f5976d574a2225173dad5c8da7d194160cdc5c492ceefc7927287ed3316a05ba8caec9a5a37d82331b3c56065dce503d094fdb2b342b009a925ecc40d5fae1211c32d4458b13c222842023a4659ae1da769b287f9ca677c38455f8dbe309ffbcdb51c5aeb58edf5e131c", "0x030000319d0000036b61235f857417e5e2f9de101abec40901e35b742639c0b471a4f491f90972a6bd00000001000000000000000000000000e7935104c9670015b21c6300e5b95d2f75474cda00000000000000000000000000b3399f360f75911f52a636a56f86c995ca5cae6a5e64a8fdc609ebd08173cf20440ee0417486fed89aebe66e51bed08de0822d444f52854a4f1b930f4b5b0e7030809f1ace0e601a46da9949be6e295021ae3b1c2fd9397922bb6efa403c16ef0327491637b178f43aeb21e10c81368f7f3f50e162ccf028ac0b193c68f0089e2d29f800f8c50ceaf450e3981fcff42f6a63316cd6946c6b59e71acb723e30f0290bcfa7e642663f58bf36672262bfb305322797f41908439876a0359f5c67faeeae67df9fb3885f91eb74f56412553a28a217a7e0ae1a00e2d121ebaab60db7c28eb33175076d940f41843543b0ac07275413ff958ceaa288ed61139f4108812bade7a6add802344d470635f020afae7ca669ab"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xbac19c3718192b47db574adaaf0a02ec82c0b95d"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x8920e062ee5ed8afccbc155d13ea9049296399ee41403655864fcd243edc73886909df505f3aa21601087fde9f3c409ce87f9537a29f0836017b2f5cc4c7129800003199a9ef2c38c08d73ee35ace1b45eeac161c5b515b84a46defa8903300efe46b91f4888803c233eefaa1815ff1f9df2a70ba1be0a2fc76ece73de0d123943c166e71bc7a7031b6bb12a7dd235b72cc262ba3b3a05d4c16aa756f9f5976d574a2225173dad5c8da7d194160cdc5c492ceefc7927287ed3316a05ba8caec9a5a37d82331b3c56065dce503d094fdb2b342b009a925ecc40d5fae1211c32d4458b13c222842023a4659ae1da769b287f9ca677c38455f8dbe309ffbcdb51c5aeb58edf5e131c", "0x030000319d0000036b61235f857417e5e2f9de101abec40901e35b742639c0b471a4f491f90972a6bd00000001000000000000000000000000e7935104c9670015b21c6300e5b95d2f75474cda00000000000000000000000000b3399f360f75911f52a636a56f86c995ca5cae6a5e64a8fdc609ebd08173cf20440ee0417486fed89aebe66e51bed08de0822d444f52854a4f1b930f4b5b0e7030809f1ace0e601a46da9949be6e295021ae3b1c2fd9397922bb6efa403c16ef0327491637b178f43aeb21e10c81368f7f3f50e162ccf028ac0b193c68f0089e2d29f800f8c50ceaf450e3981fcff42f6a63316cd6946c6b59e71acb723e30f0290bcfa7e642663f58bf36672262bfb305322797f41908439876a0359f5c67faeeae67df9fb3885f91eb74f56412553a28a217a7e0ae1a00e2d121ebaab60db7c28eb33175076d940f41843543b0ac07275413ff958ceaa288ed61139f4108812bade7a6add802344d470635f020afae7ca669ab"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x8f1769893a6df5539f695b112a7e7c4d9a6ddeb7652b7da5c52ce3f364c95c27"
  to: "0xb3399f360f75911f52a636a56f86c995ca5cae6a"
  ok: true
  says: "the transaction that delivered the message succeeded"
  for:
  - evidence-2
- id: "validator-1"
  code: "0x3f869c36110f00d10dc74cca3ac1fb133cf019ad"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x754be770231c9313db0cb348ba06358b50de996c"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0xa98a3ab77f627642b1c8c98ba3199b25a1b72ed3"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0xb4d0604b49de7843a2caabfc5a194c2bc43bb158"
  is: "empty"
  says: "validator 4 has no code at the block"
  for:
  - notes
- id: "validator-5"
  code: "0xf54982134e52eb7253236943fbffe0886c5bde0c"
  is: "empty"
  says: "validator 5 has no code at the block"
  for:
  - notes
- id: "change"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 returns nothing for an account with real code unless that code vouches; an EIP-7702 delegation still recovers"
  for:
  - what
  - justification
- id: route-scan
  ref: https://github.com/skylenet/pq-chain-analysis/blob/8ce174bbdb7ee78ae7527d79de1295b720f4abfa/routes-4983.json
  says: the recipients of this module's verified messages in blocks 26,046,000-26,696,000 and which of their ISM trees name
    it at block 26,690,000
  for:
  - notes
- id: route-ism
  call: '0xe7935104c9670015b21c6300e5b95d2f75474cda'
  fn: interchainSecurityModule()(address)
  is: '0xbac19c3718192b47db574adaaf0a02ec82c0b95d'
  says: the route names its own security module
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "skylenet:T-01a2a5c3-1cb5-7452-89e3-032accb68578, Ergo"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 5 validators and threshold 3 are fixed in the module's code, a delivered message passes and a one-digit change is refused, and the route checks name it at the block."
  claims: "f9ac22c1bbe958330559d1818ee4feba49cdc885ce3c7d6d3c9843358b2094e9"
- who: "skylenet:T-01a2be64-ca43-7321-ba2f-02cd1f35788a, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 9b folder 23 on #6034 (comment 8164149126), for claims 5d3d38b2491b; the census (CPerezz:census-01a28342) ran the node part. The reader: Checks match: 3-of-5 validators in clone code, ECDSA-only verify, gateway owner can switch, no owner/upgrade."
  claims: "e36763b5ab1ac861b684792d7a77a83096716ee4f70d6ed7354d012b588ff978"
---

## What happens

This Hyperlane module passes messages from Osmosis only when three of its five fixed validators sign. One transfer gateway relies on it alone. If three take real code, tokens sent through it are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0xbac19c3718192b47db574adaaf0a02ec82c0b95d#code) returns five validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x8f1769893a6df5539f695b112a7e7c4d9a6ddeb7652b7da5c52ce3f364c95c27) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A transfer gateway that relies on it](https://etherscan.io/address/0xe7935104c9670015b21c6300e5b95d2f75474cda#code) accepts no message from Osmosis that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: verify is a view that any contract or account can call; a relayer delivers the messages; the recipient is who loses. The message re-run here came from domain 875 for recipient 0xe7935104c9670015b21c6300e5b95d2f75474cda. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 1 reaches this module. 1 is a transfer gateway that can't pass a message once these validators are gone, counted by design, empty or not: 0xe7935104. The owner of it can name another module in one call. So most can be switched only by a live owner whom users can't make act: HIGH (the census on #6011 and #6118). The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0xbac19c3718192b47db574adaaf0a02ec82c0b95d: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,456,283.

- Route check: Routes naming it at the block: FastTransferGateway 0xe7935104c9670015b21c6300e5b95d2f75474cda. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path. The teams behind the routes are not established here.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by who can switch the contracts that rely on it (the census on #6118), and moved to triage/ as a candidate, without its old reviews.
- 2026-12-28: checks of the owner added (#5805).
