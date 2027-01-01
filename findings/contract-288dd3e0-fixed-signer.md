---
id: contract-288dd3e0-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if three of six fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If three of six validators take real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x288dd3e0e85293818a3855f5fab961290f2b86d3"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x288dd3e0e85293818a3855f5fab961290f2b86d3#code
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
  args: ['0x288dd3e0e85293818a3855f5fab961290f2b86d3']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor-proposer
  call: '0xa72f2eac9e63fa5789dd46871dcce70459e63a9c'
  fn: hasRole(bytes32,address)(bool)
  args: ['0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1', '0xd9f45537829d8475893fc71ce7a95e63fc98cc7b']
  is: 'true'
  at: 26700000
  says: "a Safe may schedule the change in the timelock that owns the route"
  for: [justification, action, notes]
- id: actor-executor
  call: '0xa72f2eac9e63fa5789dd46871dcce70459e63a9c'
  fn: hasRole(bytes32,address)(bool)
  args: ['0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63', '0x0000000000000000000000000000000000000000']
  is: 'true'
  at: 26700000
  says: "anyone may execute it after the delay"
  for: [justification, action, notes]
- id: actor-delay
  call: '0xa72f2eac9e63fa5789dd46871dcce70459e63a9c'
  fn: getMinDelay()(uint256)
  is: '86400'
  at: 26700000
  says: "the timelock's delay, 24 hours"
  for: [justification, action, notes]
- id: actor-safe-threshold
  call: '0xd9f45537829d8475893fc71ce7a95e63fc98cc7b'
  fn: getThreshold()(uint256)
  is: '2'
  at: 26700000
  says: "the proposer is a Safe that acts on 2 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-safe-owners
  call: '0xd9f45537829d8475893fc71ce7a95e63fc98cc7b'
  fn: getOwners()(address[])
  is: ["0x6c3c260e03f12cf3996f511cdc6f6871c429c613", "0xe8ee742a454a5ea53c19b3e68790ee602be2e17b", "0xe94af0a0c085d40a2a2e7e928ebdd5600181495c"]
  at: 26700000
  says: "the Safe has 3 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0xba18df45758a09647f1902a06807844ea5dd47b4"
  data: "0xde523cf3"
  is: "0x000000000000000000000000e6896bbb4a70bfca240cf24e3ae9c56c4fc835fe"
  at: 26700000
  says: "the route names its own module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0xe6896bbb4a70bfca240cf24e3ae9c56c4fc835fe"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000000a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000cb0407ec7004e9017ead0975d2358c7acb862a0800000000000000000000000099e055700c437d2127b7b0dd9fb96119a7cd021a"
  at: 26700000
  says: "0xe6896bbb wants two of its two modules, 0xcb0407ec among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0xcb0407ec7004e9017ead0975d2358c7acb862a08"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000000a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000d0e8ffc4278ba6aa457da1722a14ff99d326e7d5"
  at: 26700000
  says: "for a message from Optimism, 0xcb0407ec hands the check to 0xd0e8ffc4"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0xd0e8ffc4278ba6aa457da1722a14ff99d326e7d5"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000000a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000264dc7b10a70416a83d72b524aa0c479d8e1a316000000000000000000000000288dd3e0e85293818a3855f5fab961290f2b86d3"
  at: 26700000
  says: "0xd0e8ffc4 wants one of its two modules, 0x288dd3e0 among them"
  for: [evidence-3, what, justification]
- id: money-holds-ba18df-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xba18df45758a09647f1902a06807844ea5dd47b4"]
  is: "90147586125"
  at: 26700000
  says: "the route 0xba18df45 holds 90,147.5861 USDT"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0xba18df45758a09647f1902a06807844ea5dd47b4"
  data: "0x0e72cc06000000000000000000000000288dd3e0e85293818a3855f5fab961290f2b86d3"
  from: "0xa72f2eac9e63fa5789dd46871dcce70459e63a9c"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0xba18df45758a09647f1902a06807844ea5dd47b4"
  data: "0x0e72cc06000000000000000000000000288dd3e0e85293818a3855f5fab961290f2b86d3"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x288dd3e0e85293818a3855f5fab961290f2b86d3"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x0d4c1394a255568ec0ecd11795b28d1bda183ca4", "0x1b9e5f36c4bfdb0e3f0df525ef5c888a4459ef99", "0x20349eadc6c72e94ce38268b96692b1a5c20de4f", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xd8c1ccbff28413ce6c6ebe11a3e29b0d8384edbb", "0xf9dfaa5c20ae1d84da4b2696b8dc80c919e48b12"], 4]
  says: "the module names 6 validators and a threshold of 4"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x288dd3e0e85293818a3855f5fab961290f2b86d3"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x288dd3e0e85293818a3855f5fab961290f2b86d3"
  has: "0000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca40000000000000000000000001b9e5f36c4bfdb0e3f0df525ef5c888a4459ef9900000000000000000000000020349eadc6c72e94ce38268b96692b1a5c20de4f0000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000d8c1ccbff28413ce6c6ebe11a3e29b0d8384edbb000000000000000000000000f9dfaa5c20ae1d84da4b2696b8dc80c919e48b12"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x288dd3e0e85293818a3855f5fab961290f2b86d3"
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
  call: "0x288dd3e0e85293818a3855f5fab961290f2b86d3"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000068ee9bec9b4dbb61f69d9d293ae26a5aacb2e28f84305a5be2d514873dc03869e09d7d2cd38206409464d79ffe57306ad8f5e3e80019bf6e649346b8754a1a3a9113ee9dd02d799d7ac58c78087d45e6b1ca9bcf9de8caca1fb335b17a16e920c45ae6c0161c96771bb2e498301c22a964f805184c09545b1b220dbbd2dae6921f4adfa634e8d41c6f6c785de12327ca4ec6a8d4766bf2a5231dd57e4a002d7c9806e31c2f1ad55136ed6588bbb36f0c48ecd5e4cbba62f0311bc63455e7d2d77c95f1500ce1bebe85fc06beb8dd4665c5dd7bc34a98ae883137093702d870c0166b46172450ab69bfb6b4605f51a4a52a3cad70b8d4b0f35db71b93fe28a7ccbda5effbea3c725016617b89f0bf5737757cf8dd1aa59d8ff8c0b0327dca901019eed08d657ac30d0006d457ca41f3a9249858b408611fb54ec8681b", "0x030019bf960000000a000000000000000000000000e9ef49e77c9f4751fbb0176836da70d062bbae0200000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b40000000000000000000000000c4a2e6c374cc4abd9e2265de93179f9d2b46dd900000000000000000000000000000000000000000000000000000000000f4747"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x288dd3e0e85293818a3855f5fab961290f2b86d3"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000068ee9bec9b4dbb61f69d9d293ae26a5aacb2e28f84305a5be2d514873dc03869e09d7d2cd38206409464d79ffe57306ad8f5e3e80019bf6e649346b8754a1a3a9113ee9dd02d799d7ac58c78087d45e6b1ca9bcf9de8caca1fb335b17a16e920c55ae6c0161c96771bb2e498301c22a964f805184c09545b1b220dbbd2dae6921f4adfa634e8d41c6f6c785de12327ca4ec6a8d4766bf2a5231dd57e4a002d7c9806e31c2f1ad55136ed6588bbb36f0c48ecd5e4cbba62f0311bc63455e7d2d77c95f1500ce1bebe85fc06beb8dd4665c5dd7bc34a98ae883137093702d870c0166b46172450ab69bfb6b4605f51a4a52a3cad70b8d4b0f35db71b93fe28a7ccbda5effbea3c725016617b89f0bf5737757cf8dd1aa59d8ff8c0b0327dca901019eed08d657ac30d0006d457ca41f3a9249858b408611fb54ec8681b", "0x030019bf960000000a000000000000000000000000e9ef49e77c9f4751fbb0176836da70d062bbae0200000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b40000000000000000000000000c4a2e6c374cc4abd9e2265de93179f9d2b46dd900000000000000000000000000000000000000000000000000000000000f4747"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xdcd0f5cc102309060257a83e3ef03531616c319a0a5b402b377d816e56eb933e"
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
  code: "0x0d4c1394a255568ec0ecd11795b28d1bda183ca4"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x1b9e5f36c4bfdb0e3f0df525ef5c888a4459ef99"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0x20349eadc6c72e94ce38268b96692b1a5c20de4f"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0x5450447aee7b544c462c9352bef7cad049b0c2dc"
  is: "empty"
  says: "validator 4 has no code at the block"
  for:
  - notes
- id: "validator-5"
  code: "0xd8c1ccbff28413ce6c6ebe11a3e29b0d8384edbb"
  is: "empty"
  says: "validator 5 has no code at the block"
  for:
  - notes
- id: "validator-6"
  code: "0xf9dfaa5c20ae1d84da4b2696b8dc80c919e48b12"
  is: "empty"
  says: "validator 6 has no code at the block"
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
  claims: "43ca2686d078a680cdcd6f528542b117884009d1e2e384aad7e0162b8725da9c"
- who: "skylenet:T-01a2be8d-b1cb-7612-86fb-45628262da92, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 10 folder 01 on #6034 (comment 8165540534), for claims bbc062eccf48; the census (CPerezz:census-01a28342) ran the node part. The reader: Checks match threshold 4/6, route path, owner actor, balances and delivered message."
  claims: "684797884b0fd8efb25dd3496e599ec63c094e783953b5eaaa666d2bb4ff61c8"
---

## What happens

This Hyperlane module passes messages from Optimism only when four of its six fixed validators sign. Five token routes rely on it alone. If three take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x288dd3e0e85293818a3855f5fab961290f2b86d3#code) returns six validators and a threshold of four, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xdcd0f5cc102309060257a83e3ef03531616c319a0a5b402b377d816e56eb933e) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0xba18df45758a09647f1902a06807844ea5dd47b4#code) accepts no message from Optimism that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers four signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 10 for recipient 0xba18df45758a09647f1902a06807844ea5dd47b4. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 5 reach this module. 5 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 5 by a setting of the owner's. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x288dd3e0e85293818a3855f5fab961290f2b86d3: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,563,445.
- Routes at block 26,690,000: 0xba18df45758a09647f1902a06807844ea5dd47b4 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
