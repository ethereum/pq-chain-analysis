---
id: contract-f0c44601-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if this module's one validator takes real code"
status: confirmed
severity: HIGH
justification: "If its one validator takes real code, users' transfers are stuck unless the route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xf0c446012cb1eb2f1e6b44ab923377ea24554413"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf0c446012cb1eb2f1e6b44ab923377ea24554413#code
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
action: "Switch every contract that relies on this module to one with other validators before its validator moves to real code."
evidence_level: source
checks:
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xf0c446012cb1eb2f1e6b44ab923377ea24554413']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/a1fcd51bcb1eaa72a80526e87ab157d94b43aac9/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor
  code: '0xb3a776bfc1ba98ec9255e091aafe3aeb76d48c6b'
  is: empty
  at: 26700000
  says: "the account that can make this change is a plain key"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0xd13d97c537620ed5762343b78534c7581ed3a2fc"
  data: "0xde523cf3"
  is: "0x000000000000000000000000f0c446012cb1eb2f1e6b44ab923377ea24554413"
  at: 26700000
  says: "the contract names its own module"
  for: [evidence-3, what, justification]
- id: route-switch
  call: "0xd13d97c537620ed5762343b78534c7581ed3a2fc"
  data: "0x0e72cc06000000000000000000000000f0c446012cb1eb2f1e6b44ab923377ea24554413"
  from: "0xb3a776bfc1ba98ec9255e091aafe3aeb76d48c6b"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0xd13d97c537620ed5762343b78534c7581ed3a2fc"
  data: "0x0e72cc06000000000000000000000000f0c446012cb1eb2f1e6b44ab923377ea24554413"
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
  call: "0xf0c446012cb1eb2f1e6b44ab923377ea24554413"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xbff48c3deca205d53384c02409b44d6536e9207a"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xf0c446012cb1eb2f1e6b44ab923377ea24554413"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xf0c446012cb1eb2f1e6b44ab923377ea24554413"
  has: "000000000000000000000000bff48c3deca205d53384c02409b44d6536e9207a"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xf0c446012cb1eb2f1e6b44ab923377ea24554413"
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
  call: "0xf0c446012cb1eb2f1e6b44ab923377ea24554413"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000009e4b06541476b56f6dfc83a20057b11a7940c11451ec5575ff37f01377f52de965f60e98540de3c453b707f4b795b754a46b048400000002fe0998a4b937fc60b04311bcb2364861619a47dcf8a8cfcb64fd841acfb5423414123ce38fde6f18944e96012ee90be6a3609ba7a14d725daa64234ab12e6d271b", "0x03000000020000077f000000000000000000000000bf9569b06bcb6ccf776302b0697c79b8407d8e3f00000001000000000000000000000000d13d97c537620ed5762343b78534c7581ed3a2fc000000000000000000000000cf441f3199a5ba409ce6dd38e0ea630dd66a3918000000000000000000000000000000000000000000000000000028048c5ec000"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xf0c446012cb1eb2f1e6b44ab923377ea24554413"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000009e4b06541476b56f6dfc83a20057b11a7940c11451ec5575ff37f01377f52de965f60e98540de3c453b707f4b795b754a46b048400000002fe0998a4b937fc60b04311bcb2364861619a47dcf8a8cfcb64fd841acfb5423414123ce38fde6f18954e96012ee90be6a3609ba7a14d725daa64234ab12e6d271b", "0x03000000020000077f000000000000000000000000bf9569b06bcb6ccf776302b0697c79b8407d8e3f00000001000000000000000000000000d13d97c537620ed5762343b78534c7581ed3a2fc000000000000000000000000cf441f3199a5ba409ce6dd38e0ea630dd66a3918000000000000000000000000000000000000000000000000000028048c5ec000"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xea836fd1bfce5b9784e223cfbab3e8cbb1699d90591dd7b44bd5d3eb944d5aea"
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
  code: "0xbff48c3deca205d53384c02409b44d6536e9207a"
  is: "empty"
  says: "validator 1 has no code at the block"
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
  call: '0xd13d97c537620ed5762343b78534c7581ed3a2fc'
  fn: interchainSecurityModule()(address)
  is: '0xf0c446012cb1eb2f1e6b44ab923377ea24554413'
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 1 validators and threshold 1 are fixed in the module's code, a delivered message passes and a one-digit change is refused, and the route checks name it at the block."
  claims: "030fa3ff4a7b9cd8154ac96c104766d3447b94b1bdca5b9335b7b2512a816c95"
- who: "skylenet:T-01a2be64-ca43-7321-ba2f-02cd1f35788a, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 9b folder 07 on #6034 (comment 8164149126), for claims f9c353fbc6b4; the census (CPerezz:census-01a28342) ran the node part. The reader: Checks match: 1-of-1 validator in clone code, ECDSA-only verify, route owner can switch, no owner/upgrade."
  claims: "9cd88e4a9f58fdc325bcccf7ddb3b9e5b730b0e4cfceaf23e4fbdda40608ffc0"
---

## What happens

This Hyperlane module passes messages from Turkchain only when its one fixed validator signs. One token route relies on it alone. If it takes real code, tokens sent through it are stuck, and users can't make it vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0xf0c446012cb1eb2f1e6b44ab923377ea24554413#code) returns one validator and a threshold of one, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xea836fd1bfce5b9784e223cfbab3e8cbb1699d90591dd7b44bd5d3eb944d5aea) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A token route that relies on it](https://etherscan.io/address/0xd13d97c537620ed5762343b78534c7581ed3a2fc#code) accepts no message from Turkchain that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers one signature with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 1919 for recipient 0xd13d97c537620ed5762343b78534c7581ed3a2fc. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 1 reaches this module. 1 is a token route that can't pass a message once these validators are gone, counted by design, empty or not: 0xd13d97c5. The owner of it can name another module in one call. So most can be switched only by a live owner whom users can't make act: HIGH (the census on #6011 and #6118). The module holds no ETH or token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0xf0c446012cb1eb2f1e6b44ab923377ea24554413: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,401,269.

- Route check: Routes naming it at the block: MinimalHypNative 0xd13d97c537620ed5762343b78534c7581ed3a2fc. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path. The teams behind the routes are not established here.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by who can switch the contracts that rely on it (the census on #6118), and moved to triage/ as a candidate, without its old reviews.
- 2026-12-28: checks show who acts for the owner that can switch the module (#5805, step 7).
