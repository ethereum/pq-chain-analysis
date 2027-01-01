---
id: contract-fcb5e07c-fixed-signer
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
  address: "0xfcb5e07cb29ea6840ef01852113bfba6b556bbda"
  name: StaticMerkleRootMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfcb5e07cb29ea6840ef01852113bfba6b556bbda#code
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
  args: ['0xfcb5e07cb29ea6840ef01852113bfba6b556bbda']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor-threshold
  call: '0x64f6c20eaeaf8418f73e1d399d8b86b9ea26e6f2'
  fn: getThreshold()(uint256)
  is: '3'
  at: 26700000
  says: "the account that can make this change is a Safe that acts on 3 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-owners
  call: '0x64f6c20eaeaf8418f73e1d399d8b86b9ea26e6f2'
  fn: getOwners()(address[])
  is: ["0x74643ea165f3bd9c5a77a09534f3d6b7a82c43bf", "0xbb619449cff5b92e2b015f36e7ec0e93ff77221e", "0xa74ef9155b578c0b00b388ac10304fa14ff363d3", "0x3929cf510cb9cb40ad18af8f79cf24c0c9634ce0", "0x6810a7e5c2ab3fb8c406309590af8b4b93602c3e", "0xfa9ccce21c8f5e5c00a19ebe2674b22e5f5c04d4", "0x0c65e69fdd89b607114455a77fe93c4977c3238c", "0x47b668b880a003465d0d33161a02067680ba3df2"]
  at: 26700000
  says: "the Safe has 8 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0x8918b0186136130fe8e02bfb221f23cbbbcdde07"
  data: "0xde523cf3"
  is: "0x000000000000000000000000b94e8e80cf43429fb0857037c4d6de6f3be77458"
  at: 26700000
  says: "the route names its own module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0xb94e8e80cf43429fb0857037c4d6de6f3be77458"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000000a0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000008918b0186136130fe8e02bfb221f23cbbbcdde0700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000fcb5e07cb29ea6840ef01852113bfba6b556bbda000000000000000000000000f9fc8804062c3b0ab37fb99646c6bed1c19fa0c8"
  at: 26700000
  says: "0xb94e8e80 wants two of its two modules, 0xfcb5e07c among them"
  for: [evidence-3, what, justification]
- id: money-holds-8918b0-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8918b0186136130fe8e02bfb221f23cbbbcdde07"]
  is: "4842817"
  at: 26700000
  says: "the route 0x8918b018 holds 4.8428 USDC"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0x8918b0186136130fe8e02bfb221f23cbbbcdde07"
  data: "0x0e72cc06000000000000000000000000fcb5e07cb29ea6840ef01852113bfba6b556bbda"
  from: "0x64f6c20eaeaf8418f73e1d399d8b86b9ea26e6f2"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x8918b0186136130fe8e02bfb221f23cbbbcdde07"
  data: "0x0e72cc06000000000000000000000000fcb5e07cb29ea6840ef01852113bfba6b556bbda"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0xfcb5e07cb29ea6840ef01852113bfba6b556bbda"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x3af684f021e283fcdace9097180ed85bcf49064b", "0x4df6ab97d7757069a03684cf09f5d1f2e5857278", "0x51e4a13dd12c94fec9ca72203f08db158de57c79"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xfcb5e07cb29ea6840ef01852113bfba6b556bbda"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xfcb5e07cb29ea6840ef01852113bfba6b556bbda"
  has: "0000000000000000000000003af684f021e283fcdace9097180ed85bcf49064b0000000000000000000000004df6ab97d7757069a03684cf09f5d1f2e585727800000000000000000000000051e4a13dd12c94fec9ca72203f08db158de57c79"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xfcb5e07cb29ea6840ef01852113bfba6b556bbda"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - what
  - evidence-1
  - admin
  - upgradeable
- id: "args"
  source: "0xd4dacca08737d2a910b4ad401f805f83d0c170f3"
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
  source: "0xd4dacca08737d2a910b4ad401f805f83d0c170f3"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "verify recovers one signature per threshold step and wants each to match a listed validator"
  for:
  - what
  - notes
  - justification
- id: "zero"
  source: "0xd4dacca08737d2a910b4ad401f805f83d0c170f3"
  file: "../node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  lines: [152, 153]
  has: "if (signer == address(0)) {"
  says: "an empty answer from ecrecover is an invalid signature"
  for:
  - what
  - justification
- id: "real"
  call: "0xfcb5e07cb29ea6840ef01852113bfba6b556bbda"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000007947b7fe737b4bd1d3387153f32148974066e59100000ee209391e19430f3948536def5ddc4b707c4daaf213837c01a6430ff923faad3adf0000000000000000000000000000000000000000000000000000000000000000154aaf1275891bb29fa8e9fe436585794571728f15040f3bad25cef4fd60af3cb4c11951957c6f8f642c4af61cd6b24640fec6dc7fc607ee8206a99e92410d3021ddb9a356815c3fac1026b6dec5df3124afbadb485c9ba5a3e3398a04b7ba85e58769b32a1beaf1ea27375a44095a0d1fb664ce2dd358e7fcbfb78c26a19344f7ec73173d30cb2a7aec1cb80b1e1c203bddc9fd38df864e303a660262d1001a1dcd1aaae4409ecd4a5c2d2d48995b54df9e78afccc2259aae664d9f4b77d3a2dc44d44360fc7fa1dfbbb79c2408e3d8f27175ac7f2dd2d56aad0c68d88c5e409867cc5f7f196b93bae1e27e6320742445d290f2263827498b54fec539f756af09825fe8e3ed589a52012cbcc042930ad9a4471d8c86ddb15aa7e2baf73533df040e4bbada99cfd8ccb102587e39141047ace67b83defa90ee5ee24da07e98402fbafbe5ae51b0bbf04ca3b41f8be7d85e34d76615e28c807818cc7116fa742d3490c6ceeb450aecdc82e28293031d10c7d73bf85e57bf041a97360aa2c5d99cc1df82d9c4b87413eae2ef048f94b4d3554cea73d92b0f7af96e0271c691e2bb5c67add7c6caf302256adedf7ab114da0acfe870d449a3a489f781d659e8beccda7bce9f4e8618b6bd2f4132ce798cdc7a60e7e1460a7299e3c6342a579626d22733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981fe1d3b5c807b281e4683cc6d6315cf95b9ade8641defcb32372f1c126e398ef7a5a2dce0a8a7f68bb74560f8f71837c2c2ebbcbf7fffb42ae1896f13f7c7479a0b46a28b6f55540f89444f63de0378e3d121be09e06cc9ded1c20e65876d36aa0c65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e2f4418588ed35a2458cffeb39b93d26f18d2ab13bdce6aee58e7b99359ec2dfd95a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a900000ee262df02687d0970bd1bda16d3944f28ceb299d959d36efa7be41773f2cb3a05082a21b3dc43bfc224916db6641a0d60f83621c95cd7acc4861a927806b5f17cf71b63a2d675fea9aee9e05a2e23876e9d9d5997c7f6725823c8e492a5c57f6e73a673b241a9fcbbdda32f8a6033ef4444ff8ed5bbcb88481ef4e45effda3e3ab28a1b", "0x0300000ee200005e250000000000000000000000003e425317db7bac8077093117081b40d9b46f29cb00000001000000000000000000000000accd04ac22bddc7e262d507d6f2ffca540dadd42000000000000000000000000d309640ee42761e6d28625d7022f20d010fdd4e1000000000000000000000000000000000000000000000000002386f26fc10000"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xfcb5e07cb29ea6840ef01852113bfba6b556bbda"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000007947b7fe737b4bd1d3387153f32148974066e59100000ee209391e19430f3948536def5ddc4b707c4daaf213837c01a6430ff923faad3adf0000000000000000000000000000000000000000000000000000000000000000154aaf1275891bb29fa8e9fe436585794571728f15040f3bad25cef4fd60af3cb4c11951957c6f8f642c4af61cd6b24640fec6dc7fc607ee8206a99e92410d3021ddb9a356815c3fac1026b6dec5df3124afbadb485c9ba5a3e3398a04b7ba85e58769b32a1beaf1ea27375a44095a0d1fb664ce2dd358e7fcbfb78c26a19344f7ec73173d30cb2a7aec1cb80b1e1c203bddc9fd38df864e303a660262d1001a1dcd1aaae4409ecd4a5c2d2d48995b54df9e78afccc2259aae664d9f4b77d3a2dc44d44360fc7fa1dfbbb79c2408e3d8f27175ac7f2dd2d56aad0c68d88c5e409867cc5f7f196b93bae1e27e6320742445d290f2263827498b54fec539f756af09825fe8e3ed589a52012cbcc042930ad9a4471d8c86ddb15aa7e2baf73533df040e4bbada99cfd8ccb102587e39141047ace67b83defa90ee5ee24da07e98402fbafbe5ae51b0bbf04ca3b41f8be7d85e34d76615e28c807818cc7116fa742d3490c6ceeb450aecdc82e28293031d10c7d73bf85e57bf041a97360aa2c5d99cc1df82d9c4b87413eae2ef048f94b4d3554cea73d92b0f7af96e0271c691e2bb5c67add7c6caf302256adedf7ab114da0acfe870d449a3a489f781d659e8beccda7bce9f4e8618b6bd2f4132ce798cdc7a60e7e1460a7299e3c6342a579626d22733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981fe1d3b5c807b281e4683cc6d6315cf95b9ade8641defcb32372f1c126e398ef7a5a2dce0a8a7f68bb74560f8f71837c2c2ebbcbf7fffb42ae1896f13f7c7479a0b46a28b6f55540f89444f63de0378e3d121be09e06cc9ded1c20e65876d36aa0c65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e2f4418588ed35a2458cffeb39b93d26f18d2ab13bdce6aee58e7b99359ec2dfd95a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a900000ee262df02687d0970bd1bda16d3944f28ceb299d959d36efa7be41773f2cb3a05082a21b3dc43bfc224906db6641a0d60f83621c95cd7acc4861a927806b5f17cf71b63a2d675fea9aee9e05a2e23876e9d9d5997c7f6725823c8e492a5c57f6e73a673b241a9fcbbdda32f8a6033ef4444ff8ed5bbcb88481ef4e45effda3e3ab28a1b", "0x0300000ee200005e250000000000000000000000003e425317db7bac8077093117081b40d9b46f29cb00000001000000000000000000000000accd04ac22bddc7e262d507d6f2ffca540dadd42000000000000000000000000d309640ee42761e6d28625d7022f20d010fdd4e1000000000000000000000000000000000000000000000000002386f26fc10000"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xbaa515d591b9b49a4cc1a655f22d3eece102eef6700fadea02a6e3e42431bdc1"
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
  code: "0x3af684f021e283fcdace9097180ed85bcf49064b"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x4df6ab97d7757069a03684cf09f5d1f2e5857278"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0x51e4a13dd12c94fec9ca72203f08db158de57c79"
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
  call: '0xaccd04ac22bddc7e262d507d6f2ffca540dadd42'
  fn: interchainSecurityModule()(address)
  is: '0xb94e8e80cf43429fb0857037c4d6de6f3be77458'
  says: the route names its own security module
  for:
  - notes
- id: route-step-1
  call: '0xb94e8e80cf43429fb0857037c4d6de6f3be77458'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000ee200005e250000000000000000000000003e425317db7bac8077093117081b40d9b46f29cb00000001000000000000000000000000accd04ac22bddc7e262d507d6f2ffca540dadd42000000000000000000000000d309640ee42761e6d28625d7022f20d010fdd4e1000000000000000000000000000000000000000000000000002386f26fc10000'
  is:
  - - '0xfcb5e07cb29ea6840ef01852113bfba6b556bbda'
    - '0xf9fc8804062c3b0ab37fb99646c6bed1c19fa0c8'
  - 2
  says: the module's tree includes 0xfcb5e07cb29ea6840ef01852113bfba6b556bbda for this origin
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
  claims: "26e35d9da21c9f867e59c250f5ccbc59d864898b4cc6e9a07d360e4e1b77c71a"
- who: "skylenet:T-01a2bf21-c5ae-76ea-aa91-eafe6e56c8b3, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Two validators and threshold 2 are fixed in code; verify recovers two ECDSA signatures on an open Mailbox path, so both taking code locks transfers; unfixed third-party, route owners can switch."
  claims: "dfb8f5ec43d700a91ca537b243a754ba36144ac52ebcbd276d00cdba67d17bfc"
---

## What happens

This Hyperlane module passes messages from other chains only when two of its three fixed validators sign. Five token routes rely on it alone. If two take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0xfcb5e07cb29ea6840ef01852113bfba6b556bbda#code) returns three validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xbaa515d591b9b49a4cc1a655f22d3eece102eef6700fadea02a6e3e42431bdc1) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0x8918b0186136130fe8e02bfb221f23cbbbcdde07#code) accepts no message from some chains that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0xd4dacca08737d2a910b4ad401f805f83d0c170f3 (StaticMerkleRootMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by merkle root: it recovers two signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 24101 for recipient 0xaccd04ac22bddc7e262d507d6f2ffca540dadd42. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 5 reach this module. 5 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 5 by a setting of the owner's. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,692,778.

- Route check: Routes naming it at the block: HypERC4626OwnerCollateral 0xaccd04ac22bddc7e262d507d6f2ffca540dadd42; HypERC4626OwnerCollateral 0x7a1e026306164e22e0746d0097b92afcfcc45ba6; HypERC20Collateral 0x8918b0186136130fe8e02bfb221f23cbbbcdde07; and 1 more in the referenced record. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
- 2026-12-28: origin-chain count dropped: no check read it; a line on the routes' teams dropped (#6034).
