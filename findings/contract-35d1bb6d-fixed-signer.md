---
id: contract-35d1bb6d-fixed-signer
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
  address: "0x35d1bb6d2f02c2d028faac590b4986ee99ded6cb"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x35d1bb6d2f02c2d028faac590b4986ee99ded6cb#code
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
  args: ['0x35d1bb6d2f02c2d028faac590b4986ee99ded6cb']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor-threshold
  call: '0x995a921d333029512aa166885856c8af760e9381'
  fn: getThreshold()(uint256)
  is: '2'
  at: 26700000
  says: "the account that can make this change is a Safe that acts on 2 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-owners
  call: '0x995a921d333029512aa166885856c8af760e9381'
  fn: getOwners()(address[])
  is: ["0xf834b606657f775ed603bd32ef8507505c3d1dd6", "0x4489f440220e196c7790f1ed873d1c0a8dc8e09d", "0xb2fb5d71ea173f59af5ffdc1e4b6c8a6e6f578ac"]
  at: 26700000
  says: "the Safe has 3 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0x67899664446ccfadf75e0d3f5668be262acd1069"
  data: "0xde523cf3"
  is: "0x000000000000000000000000a076bf16992ef5e54a52b4002e3a1b5353a5f14f"
  at: 26700000
  says: "the route names its own module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0xa076bf16992ef5e54a52b4002e3a1b5353a5f14f"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000161646a5c01010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd106900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000030000000000000000000000003ede2f2e4ba434242eb1865f52d279da43cbfd02000000000000000000000000435e9f0e54af1e0c37a6075233059f7625f2cfc900000000000000000000000052d10c47e9e4a20e4561271a8440e32c44c00f45"
  at: 26700000
  says: "0xa076bf16 wants three of its three modules, 0x3ede2f2e among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x3ede2f2e4ba434242eb1865f52d279da43cbfd02"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000161646a5c01010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd106900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  at: 26700000
  says: "for a message from Radix, 0x3ede2f2e hands the check to 0x9890de74"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000161646a5c01010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd106900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for: [evidence-3, what, justification]
- id: path-step-4
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000161646a5c01010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd106900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000007954665de081393266ce512464635ae49193667b"
  at: 26700000
  says: "for a message from Radix, 0x5777ee08 hands the check to 0x7954665d"
  for: [evidence-3, what, justification]
- id: path-step-5
  call: "0x7954665de081393266ce512464635ae49193667b"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000161646a5c01010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd106900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000035d1bb6d2f02c2d028faac590b4986ee99ded6cb000000000000000000000000e50d5fc69b9eda8697d1d4233796971503f62943"
  at: 26700000
  says: "0x7954665d wants one of its two modules, 0x35d1bb6d among them"
  for: [evidence-3, what, justification]
- id: money-holds-678996-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x67899664446ccfadf75e0d3f5668be262acd1069"]
  is: "180395117332"
  at: 26700000
  says: "the route 0x67899664 holds 180,395.1173 USDC"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0x67899664446ccfadf75e0d3f5668be262acd1069"
  data: "0x0e72cc0600000000000000000000000035d1bb6d2f02c2d028faac590b4986ee99ded6cb"
  from: "0x995a921d333029512aa166885856c8af760e9381"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x67899664446ccfadf75e0d3f5668be262acd1069"
  data: "0x0e72cc0600000000000000000000000035d1bb6d2f02c2d028faac590b4986ee99ded6cb"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x35d1bb6d2f02c2d028faac590b4986ee99ded6cb"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xc61209c6b133791c729d0cbe49d6da96c30a515f"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x35d1bb6d2f02c2d028faac590b4986ee99ded6cb"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x35d1bb6d2f02c2d028faac590b4986ee99ded6cb"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000c61209c6b133791c729d0cbe49d6da96c30a515f"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x35d1bb6d2f02c2d028faac590b4986ee99ded6cb"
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
  call: "0x35d1bb6d2f02c2d028faac590b4986ee99ded6cb"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000c0ab87f029ce4571fa664ae868b51e7551bbb5a4d29b4efa2fff07d13ad6a972184b1f17571212edf0e53bf001bd71aeb378def83ff600caeb340518b9a9000011cdd710397eafda226b72ef21c6cf146cc767e05928dc8f6c4485bd394e6ced87a22311a717b52093fe7b3efa5f71c2bbb34756336a0d712a480c1a612d3c10d4431b49e14fd4cb3c838bcf4f0e550dae8220f530634c65cf425aaa7f63249be060df4730fbfc2f174e8b863c9e67bef87cdf50b6fa57feacb25dc89dce037199cf941c", "0x03000011cd61646a5c0000c0c72aa90f3d29298589869655a52aa31608ff6a2a911bbfc61cc45fd4bb0000000100000000000000000000000094a766ebdfbbff21428b6c504be7405e74c027740000000000000000000000004fe8bb17ec20a2f6cb776a93b4960792105aecb8000000000000000000000000000000000000000000002fa54641bae8aaa00000"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x35d1bb6d2f02c2d028faac590b4986ee99ded6cb"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000c0ab87f029ce4571fa664ae868b51e7551bbb5a4d29b4efa2fff07d13ad6a972184b1f17571212edf0e53bf001bd71aeb378def83ff600caeb340518b9a9000011cdd710397eafda226b72ef21c6cf146cc767e05928dc8f6c4485bd394e6ced87a22311a717b52093fe7a3efa5f71c2bbb34756336a0d712a480c1a612d3c10d4431b49e14fd4cb3c838bcf4f0e550dae8220f530634c65cf425aaa7f63249be060df4730fbfc2f174e8b863c9e67bef87cdf50b6fa57feacb25dc89dce037199cf941c", "0x03000011cd61646a5c0000c0c72aa90f3d29298589869655a52aa31608ff6a2a911bbfc61cc45fd4bb0000000100000000000000000000000094a766ebdfbbff21428b6c504be7405e74c027740000000000000000000000004fe8bb17ec20a2f6cb776a93b4960792105aecb8000000000000000000000000000000000000000000002fa54641bae8aaa00000"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xad6eecbe94a93a11babf6d429491235f1d05789a80da83e40047780b2cf7c24a"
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
  code: "0xc61209c6b133791c729d0cbe49d6da96c30a515f"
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
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "skylenet:T-01a2a5c3-139a-74a1-97d4-4b4f0916af8e, Ergo"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at the block: the validators and threshold are fixed in the module's code, the re-run message passes and an altered signature is refused, and the third-party reading follows; no other finding covers it."
  claims: "7f1c4ad6953bdb8943b44d2eeb82f1e093f5454cf502478a946a69f38d686858"
- who: "skylenet:T-01a2bed1-b697-7384-8082-a2de7777a176, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 19 folder 16 on #6034 (comment 8167365860), for claims d32eb9ae05d0; the census (CPerezz:census-01a28342) ran the node part. The reader: vt returns 3 validators/threshold 2; path reaches 0x35d1bb6d; replay, owner switch and counts match."
  claims: "f246c2c189819ee57a55f99b86eef6528326eda4a3bab1cd6ac04393e5db1b95"
---

## What happens

This Hyperlane module passes messages from Radix only when two of its three fixed validators sign. Five token routes rely on it alone. If two take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x35d1bb6d2f02c2d028faac590b4986ee99ded6cb#code) returns three validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xad6eecbe94a93a11babf6d429491235f1d05789a80da83e40047780b2cf7c24a) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0x67899664446ccfadf75e0d3f5668be262acd1069#code) accepts no message from Radix that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers two signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 1633970780 for recipient 0x94a766ebdfbbff21428b6c504be7405e74c02774. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. The routes of `hyperc20collateral-67899664-multisig-ism-validators` name this module. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 15 reach this module. 5 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 5 by a setting of the owner's. 10 more rely on it alone and are other kinds of contract: 10 by a setting of the owner's. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,686,489.
- Routes at block 26,690,000: 0x94a766ebdfbbff21428b6c504be7405e74c02774, 0x67899664446ccfadf75e0d3f5668be262acd1069, 0x20d0159c2369d115a7e430516e635267c08ace19, 0x0e993e49df1b7412ded493eaaf806730b74378b9 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
