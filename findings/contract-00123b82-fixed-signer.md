---
id: contract-00123b82-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if three of five fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If three of five validators take real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c#code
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
  args: ['0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor-threshold
  call: '0x47c63c94f2f4e9ee31f7f27549e1c557becaa026'
  fn: getThreshold()(uint256)
  is: '3'
  at: 26700000
  says: "the account that can make this change is a Safe that acts on 3 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-owners
  call: '0x47c63c94f2f4e9ee31f7f27549e1c557becaa026'
  fn: getOwners()(address[])
  is: ["0x45878fdf56b372d944c6fc1865b7a65462f6d1b0", "0x793979789ec179183e396e76c1e241be0c9ee899", "0x1358eacfe3a7f4feb06c0ae722072f134bce7caf", "0x471adc95e2847d371f7e7e933740f077e3a71560", "0xd2d5cfaed6a6ea4ba6fa6aa15d0fae6303739d2d"]
  at: 26700000
  says: "the Safe has 5 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0x26cba9f11119892a7540a26b67cbcb9c08f586cd"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000143454c4501010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000026cba9f11119892a7540a26b67cbcb9c08f586cd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000143454c4501010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000026cba9f11119892a7540a26b67cbcb9c08f586cd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000096638d023d65b1d296c760bcdcc86bf8cd4bc065"
  at: 26700000
  says: "for a message from Celestia, 0x5777ee08 hands the check to 0x96638d02"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0x96638d023d65b1d296c760bcdcc86bf8cd4bc065"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000143454c4501010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000026cba9f11119892a7540a26b67cbcb9c08f586cd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000123b82b27c57d32e0bd19a6e8b528425f4ec5c0000000000000000000000003516a79e417e4a4b128f8f63cf0445cb9764fb98"
  at: 26700000
  says: "0x96638d02 wants one of its two modules, 0x00123b82 among them"
  for: [evidence-3, what, justification]
- id: money-holds-26cba9-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x26cba9f11119892a7540a26b67cbcb9c08f586cd"]
  is: "29050000000000000"
  at: 26700000
  says: "the route 0x26cba9f1 holds 0.0290 ETH"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0x26cba9f11119892a7540a26b67cbcb9c08f586cd"
  data: "0x0e72cc0600000000000000000000000000123b82b27c57d32e0bd19a6e8b528425f4ec5c"
  from: "0x47c63c94f2f4e9ee31f7f27549e1c557becaa026"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x26cba9f11119892a7540a26b67cbcb9c08f586cd"
  data: "0x0e72cc0600000000000000000000000000123b82b27c57d32e0bd19a6e8b528425f4ec5c"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x21e93a81920b73c0e98aed8e6b058dae409e4909", "0x9a8e2a9726ea990b5770830bd32d27b1e0434ee4", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xa6c998f0db2b56d7a63faf30a9b677c8b9b6faab", "0xe3a63fcd0348b0caee7894664e9ce5815e21362d"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c"
  has: "00000000000000000000000021e93a81920b73c0e98aed8e6b058dae409e49090000000000000000000000009a8e2a9726ea990b5770830bd32d27b1e0434ee4000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000a6c998f0db2b56d7a63faf30a9b677c8b9b6faab000000000000000000000000e3a63fcd0348b0caee7894664e9ce5815e21362d"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c"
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
  call: "0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x726f757465725f706f73745f6469737061746368000000030000000000000000e3bf8fb6bca5a99f340329f363cc9f3eda4c1e7fa0587922247e4cf0d287bbe5000011f41707f519d0bb06f7e2b10fb59af65d2980b04cc225b1a065fca53c75ff21536d06d89527a18744d1cc1371bb7806485ba9fc030081e95c143d1b3bf38b9572001b25891eab97e21f4a2b34be82a51dbd01243d252be25533f6c4b265ba4fd9767b053c0c162c4100d6f4303a664a69cc7ab6bd6942e42bbae29e11c941894fbac21c15058de1fc18c09ed7cddefffa82fb91cbc92370edca3c35bad303305dbad8b83dbecd32bd6a2dd33831810d35aa90b99e8d3f7f5c6661687bcb0ec2bbcb9d421c", "0x03000011f343454c45726f757465725f6170700000000000000000000000000001000000000000000000000001000000000000000000000000b8fb4e8512c8272e8986058d0318c8cefcb21aa70000000000000000000000003c7f364dca4c5b4d12cba174d45c1bada51dbe000000000000000000000000000000000000000000000000000000000007735940"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x726f757465725f706f73745f6469737061746368000000030000000000000000e3bf8fb6bca5a99f340329f363cc9f3eda4c1e7fa0587922247e4cf0d287bbe5000011f41707f519d0bb06f7e2b10fb59af65d2980b04cc225b1a065fca53c75ff21536d06d89527a18744d1cd1371bb7806485ba9fc030081e95c143d1b3bf38b9572001b25891eab97e21f4a2b34be82a51dbd01243d252be25533f6c4b265ba4fd9767b053c0c162c4100d6f4303a664a69cc7ab6bd6942e42bbae29e11c941894fbac21c15058de1fc18c09ed7cddefffa82fb91cbc92370edca3c35bad303305dbad8b83dbecd32bd6a2dd33831810d35aa90b99e8d3f7f5c6661687bcb0ec2bbcb9d421c", "0x03000011f343454c45726f757465725f6170700000000000000000000000000001000000000000000000000001000000000000000000000000b8fb4e8512c8272e8986058d0318c8cefcb21aa70000000000000000000000003c7f364dca4c5b4d12cba174d45c1bada51dbe000000000000000000000000000000000000000000000000000000000007735940"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x9fc2de6a19c7c2d9f082ef72c1f4d526a4da1bf73648f152ca7f629563f41422"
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
  code: "0x21e93a81920b73c0e98aed8e6b058dae409e4909"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x9a8e2a9726ea990b5770830bd32d27b1e0434ee4"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0xa6c998f0db2b56d7a63faf30a9b677c8b9b6faab"
  is: "empty"
  says: "validator 4 has no code at the block"
  for:
  - notes
- id: "validator-5"
  code: "0xe3a63fcd0348b0caee7894664e9ce5815e21362d"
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
  claims: "ee4e40d65c204ecbfa50052783dc2c1735993588d12b9e00af344414a8365cc0"
- who: "skylenet:T-01a2be8d-b1cb-7612-86fb-45628262da92, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 10 folder 08 on #6034 (comment 8165540534), for claims 05b3387adb74; the census (CPerezz:census-01a28342) ran the node part. The reader: Checks match 3/5 threshold, route path, Safe owner and delivered message."
  claims: "3095c3d0660ad962339a0326f5da9ac4251cfe849922c54a8bf5b04c583422fc"
---

## What happens

This Hyperlane module passes messages from Celestia only when three of its five fixed validators sign. Five token routes rely on it alone. If three take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c#code) returns five validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x9fc2de6a19c7c2d9f082ef72c1f4d526a4da1bf73648f152ca7f629563f41422) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0x26cba9f11119892a7540a26b67cbcb9c08f586cd#code) accepts no message from Celestia that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 1128614981 for recipient 0xb8fb4e8512c8272e8986058d0318c8cefcb21aa7. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 6 reach this module. 5 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 5 by a setting of the owner's. 1 more rely on it alone and are other kinds of contract: 1 by a setting of the owner's. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,479,112.
- Routes at block 26,690,000: 0xb8fb4e8512c8272e8986058d0318c8cefcb21aa7 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
