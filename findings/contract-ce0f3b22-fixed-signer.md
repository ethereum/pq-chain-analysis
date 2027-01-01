---
id: contract-ce0f3b22-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if two of three fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If two of three validators take real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xce0f3b2266b000b2f88a1917245bc91030c51049"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xce0f3b2266b000b2f88a1917245bc91030c51049#code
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
  args: ['0xce0f3b2266b000b2f88a1917245bc91030c51049']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor-threshold
  call: '0xff57a3bb6465501c993acf8f3b29125a862661c0'
  fn: getThreshold()(uint256)
  is: '3'
  at: 26700000
  says: "the account that can make this change is a Safe that acts on 3 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-owners
  call: '0xff57a3bb6465501c993acf8f3b29125a862661c0'
  fn: getOwners()(address[])
  is: ["0x721e0a5e09a6e0bf9641193a4d82901607837df9", "0xff206f46453a9dd8e1664532788f4987c15b937d", "0x3552f50ffe9517d8c6913992f3d4ba8030ca1512", "0x6f52712ae102e6b7970f1e24c83d22e5ff5e8950"]
  at: 26700000
  says: "the Safe has 4 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0x6912088890254e69970baedb03284fb3d8fbcda0"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "the route names no module of its own, so the Mailbox default applies"
  for: [evidence-3, what, justification]
- id: path-default-ism
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  data: "0x6e5f516e"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  at: 26700000
  says: "the Mailbox's default module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000011ea3cf320101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006912088890254e69970baedb03284fb3d8fbcda000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000011ea3cf320101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006912088890254e69970baedb03284fb3d8fbcda000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000b3e7472225b63556196af4bfb09fcdd4ce4953e2"
  at: 26700000
  says: "for a message from Paradex, 0x5777ee08 hands the check to 0xb3e74722"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0xb3e7472225b63556196af4bfb09fcdd4ce4953e2"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000011ea3cf320101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006912088890254e69970baedb03284fb3d8fbcda000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000ce0f3b2266b000b2f88a1917245bc91030c51049000000000000000000000000d3471cfef0b0ddaeef99eba7bd28defb1bef5fda"
  at: 26700000
  says: "0xb3e74722 wants one of its two modules, 0xce0f3b22 among them"
  for: [evidence-3, what, justification]
- id: money-holds-691208-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6912088890254e69970baedb03284fb3d8fbcda0"]
  is: "63900759705"
  at: 26700000
  says: "the route 0x69120888 holds 63,900.7597 USDC"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0x6912088890254e69970baedb03284fb3d8fbcda0"
  data: "0x0e72cc06000000000000000000000000ce0f3b2266b000b2f88a1917245bc91030c51049"
  from: "0xff57a3bb6465501c993acf8f3b29125a862661c0"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x6912088890254e69970baedb03284fb3d8fbcda0"
  data: "0x0e72cc06000000000000000000000000ce0f3b2266b000b2f88a1917245bc91030c51049"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0xce0f3b2266b000b2f88a1917245bc91030c51049"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xc36fe08e2c06ca51f6c3523e54e33505b7aaba37"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xce0f3b2266b000b2f88a1917245bc91030c51049"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xce0f3b2266b000b2f88a1917245bc91030c51049"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000c36fe08e2c06ca51f6c3523e54e33505b7aaba37"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xce0f3b2266b000b2f88a1917245bc91030c51049"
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
  call: "0xce0f3b2266b000b2f88a1917245bc91030c51049"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x02e13cb85a987a79ca4dc3ee2d65e3ea52acaccfb678767f290b8c6eca1d09e44242850da24c6e44dac31f4029d532d615b450514c23e0b6bbacf2ca8371722e000107af4c4a21358b0275a7f7a28ccc7f41003fac1e703b2aaecf39867cecc7d2a33b966b487f29018fb930b100fdd6f38b0c2e27acc564411a3ed4d716d6b5705173fb1ce31f5194216546065d526fde53080c89d2b3194eb03d8dcb21336af569ffdb096ce6047a677359f4dc064db7c895c0ed44977b7fe44bf0a2da007d156a5101231c", "0x03000107ad1ea3cf320274d8800b7f4f60a13c8cf17fda9e949b099562195ab185ce667f2e483457c5000000010000000000000000000000006912088890254e69970baedb03284fb3d8fbcda000000000000000000000000080419010bbe9e744d3d19f63fffa3fccc02e1c7b0000000000000000000000000000000000000000000000000000000002407a20"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xce0f3b2266b000b2f88a1917245bc91030c51049"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x02e13cb85a987a79ca4dc3ee2d65e3ea52acaccfb678767f290b8c6eca1d09e44242850da24c6e44dac31f4029d532d615b450514c23e0b6bbacf2ca8371722e000107af4c4a21358b0275a7f7a28ccc7f41003fac1e703b2aaecf39867cecc7d2a33b966b487f29018fb930b000fdd6f38b0c2e27acc564411a3ed4d716d6b5705173fb1ce31f5194216546065d526fde53080c89d2b3194eb03d8dcb21336af569ffdb096ce6047a677359f4dc064db7c895c0ed44977b7fe44bf0a2da007d156a5101231c", "0x03000107ad1ea3cf320274d8800b7f4f60a13c8cf17fda9e949b099562195ab185ce667f2e483457c5000000010000000000000000000000006912088890254e69970baedb03284fb3d8fbcda000000000000000000000000080419010bbe9e744d3d19f63fffa3fccc02e1c7b0000000000000000000000000000000000000000000000000000000002407a20"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xdb58983ee0732b0ee2b37fdd63ef6563ff38ca42c5cfc7e8b4e16dd85ef57d12"
  to: "0xc005dc82818d67af737725bd4bf75435d065d239"
  ok: true
  says: "the transaction that delivered the message succeeded"
  for:
  - evidence-2
- id: "anyone-delivers"
  source: "0x7b4d881c122a5e61adcffb56a2e3ce9927d53455"
  file: "Mailbox.sol"
  lines: [13115, 13119]
  has: "function process(bytes calldata _metadata, bytes calldata _message)"
  says: "any account can deliver a message through the Mailbox; no validator sends it"
  for:
  - what
  - justification
- id: "validator-1"
  code: "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0xc36fe08e2c06ca51f6c3523e54e33505b7aaba37"
  is: "empty"
  says: "validator 3 has no code at the block"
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
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: defaultIsm()(address)
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: the route sets no module of its own, so the Mailbox default applies
  for:
  - notes
- id: route-step-1
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x03000107ad1ea3cf320274d8800b7f4f60a13c8cf17fda9e949b099562195ab185ce667f2e483457c5000000010000000000000000000000006912088890254e69970baedb03284fb3d8fbcda000000000000000000000000080419010bbe9e744d3d19f63fffa3fccc02e1c7b0000000000000000000000000000000000000000000000000000000002407a20'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: the module's tree includes 0x5777ee08c03e71a7381166d263bd67319a323adf for this origin
  for:
  - notes
- id: route-step-2
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x03000107ad1ea3cf320274d8800b7f4f60a13c8cf17fda9e949b099562195ab185ce667f2e483457c5000000010000000000000000000000006912088890254e69970baedb03284fb3d8fbcda000000000000000000000000080419010bbe9e744d3d19f63fffa3fccc02e1c7b0000000000000000000000000000000000000000000000000000000002407a20'
  is: '0xb3e7472225b63556196af4bfb09fcdd4ce4953e2'
  says: the routing module sends this origin to 0xb3e7472225b63556196af4bfb09fcdd4ce4953e2
  for:
  - notes
- id: route-step-3
  call: '0xb3e7472225b63556196af4bfb09fcdd4ce4953e2'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x03000107ad1ea3cf320274d8800b7f4f60a13c8cf17fda9e949b099562195ab185ce667f2e483457c5000000010000000000000000000000006912088890254e69970baedb03284fb3d8fbcda000000000000000000000000080419010bbe9e744d3d19f63fffa3fccc02e1c7b0000000000000000000000000000000000000000000000000000000002407a20'
  is:
  - - '0xce0f3b2266b000b2f88a1917245bc91030c51049'
    - '0xd3471cfef0b0ddaeef99eba7bd28defb1bef5fda'
  - 1
  says: the module's tree includes 0xce0f3b2266b000b2f88a1917245bc91030c51049 for this origin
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 3 validators and threshold 2 are fixed in the module's code, a delivered message passes and a one-digit change is refused, and the route checks name it at the block."
  claims: "c4c0031c9d5f84c880c5602a03d1e4ed1d0f227e16fc1425f96b8d3bc4d87890"
- who: "skylenet:T-01a2bf21-c5ae-76ea-aa91-eafe6e56c8b3, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Two of three validators are fixed in code; verify recovers two ECDSA signatures on an open Mailbox path, so two taking code locks transfers; unfixed third-party; the PQ-5 card is key forgery."
  claims: "6780721390ced4144c8d3295625bd6375aee6c891ee776edd133fb8090db436c"
---

## What happens

This Hyperlane module passes messages from Paradex only when two of its three fixed validators sign. Four token routes rely on it alone. If two take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0xce0f3b2266b000b2f88a1917245bc91030c51049#code) returns three validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xdb58983ee0732b0ee2b37fdd63ef6563ff38ca42c5cfc7e8b4e16dd85ef57d12) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0x6912088890254e69970baedb03284fb3d8fbcda0#code) accepts no message from Paradex that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers two signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 514051890 for recipient 0x6912088890254e69970baedb03284fb3d8fbcda0. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 5 reach this module. 4 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 4 by a setting of the owner's. 1 more rely on it alone and are other kinds of contract: 1 by a setting of the owner's. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,695,663.

- Route check: Routes naming it at the block: hyperc20collateral-69120888-multisig-ism-validators; HypNative 0x2bbdc933196334c6cd3f16f131b62f7c567bb27d; HypERC20Collateral 0x7396b724a43c1d654a89b44996da84d1e1a9b568. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
- 2026-12-28: a line on the routes' teams dropped (#6034).
