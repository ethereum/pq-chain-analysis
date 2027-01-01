---
id: contract-ee3a7cbf-fixed-signer
format: 2
title: "Hyperlane module stops if two of three fixed validators take real code"
status: confirmed
severity: INFORMATIONAL
justification: "Its three validators are fixed in its code; if two take real code, none passes; recipients can't make them vouch."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xee3a7cbf5a28faa173d346a4b7dd4904218710d4"
  name: StaticMerkleRootMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xee3a7cbf5a28faa173d346a4b7dd4904218710d4#code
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
impact: liveness
unfixed: third-party
action: "Move the routes that use this module to a new one before its validators' accounts take real code."
evidence_level: source
checks:
- id: reader-names
  call: "0xe0e96a39f70c5026d5e12c496129655eae62e17e"
  data: "0xde523cf3"
  is: "0x000000000000000000000000ee3a7cbf5a28faa173d346a4b7dd4904218710d4"
  at: 26700000
  says: "the one contract that names this module"
  for: [notes]
- id: reader-size
  code: "0xe0e96a39f70c5026d5e12c496129655eae62e17e"
  is: "contract"
  bytes: 416
  at: 26700000
  says: "it is a small contract that records an event for each message"
  for: [notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [notes]
- id: "vt"
  call: "0xee3a7cbf5a28faa173d346a4b7dd4904218710d4"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x7177e97c220ddcfe2dfa73d1add1929c4b033832", "0xb6d0caa8e08da05a3543e163c998ae6e5ef2ffce", "0xeffb8d9b7666cf85dd5b45b0cb90ef76d7cb6128"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xee3a7cbf5a28faa173d346a4b7dd4904218710d4"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xee3a7cbf5a28faa173d346a4b7dd4904218710d4"
  has: "0000000000000000000000007177e97c220ddcfe2dfa73d1add1929c4b033832000000000000000000000000b6d0caa8e08da05a3543e163c998ae6e5ef2ffce000000000000000000000000effb8d9b7666cf85dd5b45b0cb90ef76d7cb6128"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xee3a7cbf5a28faa173d346a4b7dd4904218710d4"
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
  - evidence-3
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
  call: "0xee3a7cbf5a28faa173d346a4b7dd4904218710d4"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000007947b7fe737b4bd1d3387153f32148974066e59100000ee044bc375c880a66565e501dc0586e689da30232e594a89cbf4f813e991a2396830000000000000000000000000000000000000000000000000000000000000000ad3228b676f7d3cd4284a5443f17f1962b36e491b30a40b2405849e597ba5fb5b4c11951957c6f8f642c4af61cd6b24640fec6dc7fc607ee8206a99e92410d3021ddb9a356815c3fac1026b6dec5df3124afbadb485c9ba5a3e3398a04b7ba85e58769b32a1beaf1ea27375a44095a0d1fb664ce2dd358e7fcbfb78c26a19344f7ec73173d30cb2a7aec1cb80b1e1c203bddc9fd38df864e303a660262d1001a1dcd1aaae4409ecd4a5c2d2d48995b54df9e78afccc2259aae664d9f4b77d3a2dc44d44360fc7fa1dfbbb79c2408e3d8f27175ac7f2dd2d56aad0c68d88c5e409867cc5f7f196b93bae1e27e6320742445d290f2263827498b54fec539f756af09825fe8e3ed589a52012cbcc042930ad9a4471d8c86ddb15aa7e2baf73533df040e4bbada99cfd8ccb102587e39141047ace67b83defa90ee5ee24da07e98402fbafbe5ae51b0bbf04ca3b41f8be7d85e34d76615e28c807818cc7116fa742d3490c6ceeb450aecdc82e28293031d10c7d73bf85e57bf041a97360aa2c5d99cc1df82d9c4b87413eae2ef048f94b4d3554cea73d92b0f7af96e0271c691e2bb5c67add7c6caf302256adedf7ab114da0acfe870d449a3a489f781d659e8beccda7bce9f4e8618b6bd2f4132ce798cdc7a60e7e1460a7299e3c6342a579626d22733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981fe1d3b5c807b281e4683cc6d6315cf95b9ade8641defcb32372f1c126e398ef7a5a2dce0a8a7f68bb74560f8f71837c2c2ebbcbf7fffb42ae1896f13f7c7479a0b46a28b6f55540f89444f63de0378e3d121be09e06cc9ded1c20e65876d36aa0c65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e2f4418588ed35a2458cffeb39b93d26f18d2ab13bdce6aee58e7b99359ec2dfd95a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a900000ee033a91a4a04887f9c88e815439de214a6f91f73fed9b07d34da73e18a4178f6146141c2e3aaa46d2b208c443e2063dad40bf907a68ddfe59257c99275856bc1ac1c6a21f42a0ab656701b542106ca17d6bdef6bfc4581d1237469550d910256278e080be3259b59c434981336c10ce8cb74c73284b14e3be17e3ef62b6e935ecaf31c", "0x0300000ee000005e2500000000000000000000000023958cba555ac52c9495df9b121ff73003e39dbb00000001000000000000000000000000bbde7efb7a1ab3ed9122a14b33dc5c07d982367e000000000000000000000000dbefdd695fdbc9af04bcca5f0ae86e531ca7052400000000000000000000000000000000000000000000000ad78ebc5ac6200000"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xee3a7cbf5a28faa173d346a4b7dd4904218710d4"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000007947b7fe737b4bd1d3387153f32148974066e59100000ee044bc375c880a66565e501dc0586e689da30232e594a89cbf4f813e991a2396830000000000000000000000000000000000000000000000000000000000000000ad3228b676f7d3cd4284a5443f17f1962b36e491b30a40b2405849e597ba5fb5b4c11951957c6f8f642c4af61cd6b24640fec6dc7fc607ee8206a99e92410d3021ddb9a356815c3fac1026b6dec5df3124afbadb485c9ba5a3e3398a04b7ba85e58769b32a1beaf1ea27375a44095a0d1fb664ce2dd358e7fcbfb78c26a19344f7ec73173d30cb2a7aec1cb80b1e1c203bddc9fd38df864e303a660262d1001a1dcd1aaae4409ecd4a5c2d2d48995b54df9e78afccc2259aae664d9f4b77d3a2dc44d44360fc7fa1dfbbb79c2408e3d8f27175ac7f2dd2d56aad0c68d88c5e409867cc5f7f196b93bae1e27e6320742445d290f2263827498b54fec539f756af09825fe8e3ed589a52012cbcc042930ad9a4471d8c86ddb15aa7e2baf73533df040e4bbada99cfd8ccb102587e39141047ace67b83defa90ee5ee24da07e98402fbafbe5ae51b0bbf04ca3b41f8be7d85e34d76615e28c807818cc7116fa742d3490c6ceeb450aecdc82e28293031d10c7d73bf85e57bf041a97360aa2c5d99cc1df82d9c4b87413eae2ef048f94b4d3554cea73d92b0f7af96e0271c691e2bb5c67add7c6caf302256adedf7ab114da0acfe870d449a3a489f781d659e8beccda7bce9f4e8618b6bd2f4132ce798cdc7a60e7e1460a7299e3c6342a579626d22733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981fe1d3b5c807b281e4683cc6d6315cf95b9ade8641defcb32372f1c126e398ef7a5a2dce0a8a7f68bb74560f8f71837c2c2ebbcbf7fffb42ae1896f13f7c7479a0b46a28b6f55540f89444f63de0378e3d121be09e06cc9ded1c20e65876d36aa0c65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e2f4418588ed35a2458cffeb39b93d26f18d2ab13bdce6aee58e7b99359ec2dfd95a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a900000ee033a91a4a04887f9c88e815439de214a6f91f73fed9b07d34da73e18a4178f6146141c2e3aaa46d2b218c443e2063dad40bf907a68ddfe59257c99275856bc1ac1c6a21f42a0ab656701b542106ca17d6bdef6bfc4581d1237469550d910256278e080be3259b59c434981336c10ce8cb74c73284b14e3be17e3ef62b6e935ecaf31c", "0x0300000ee000005e2500000000000000000000000023958cba555ac52c9495df9b121ff73003e39dbb00000001000000000000000000000000bbde7efb7a1ab3ed9122a14b33dc5c07d982367e000000000000000000000000dbefdd695fdbc9af04bcca5f0ae86e531ca7052400000000000000000000000000000000000000000000000ad78ebc5ac6200000"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x4f263b1cbc1c173817b8690d0d4ac5693e5737a064cc12aff6bcc1f92758d13e"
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
  code: "0x7177e97c220ddcfe2dfa73d1add1929c4b033832"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0xb6d0caa8e08da05a3543e163c998ae6e5ef2ffce"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0xeffb8d9b7666cf85dd5b45b0cb90ef76d7cb6128"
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 3 validators and threshold 2 are fixed in the module's code, a delivered message passes and a one-digit change is refused; no route names it at the block, so it is dormant."
  claims: "8ceb36aea58048ff12bd565e52ea08ab90f6b379f5907e57f2c04aa6d7660fae"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Sole reader 0xe0e96a39 matches routes.tsv (95092ddc, 'token route' empty, 416 bytes, I read its code: one handle() that logs an event, no CALL or SSTORE); checks ok; action set; no Questions"
  claims: "334008f8addaec90bf63ceac426f3cdfb35a924b223c090dd095d5bad72ea495"
---

## What happens

This Hyperlane module passes a message only with signatures from two of its three validators, fixed in its code. Once two of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0xee3a7cbf5a28faa173d346a4b7dd4904218710d4#code) returns three validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x4f263b1cbc1c173817b8690d0d4ac5693e5737a064cc12aff6bcc1f92758d13e) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0xd4dacca08737d2a910b4ad401f805f83d0c170f3#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0xd4dacca08737d2a910b4ad401f805f83d0c170f3 (StaticMerkleRootMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by merkle root: it recovers two signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 24101 for recipient 0xbbde7efb7a1ab3ed9122a14b33dc5c07d982367e. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 1 reaches this module, 0xe0e96a39, and it is no token route: its code (416 bytes) has one function for a message, which only records an event, and no owner. No user's tokens cross through it, so the card stays INFORMATIONAL (the census on #6118).

### Checks

- eth_getCode at block 26,690,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0xee3a7cbf5a28faa173d346a4b7dd4904218710d4: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,659,569.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: its claims hold.
- 2026-12-28: #6071: the contracts that rely on it were searched, and what each is was read; none is a token route that relies on it alone.
