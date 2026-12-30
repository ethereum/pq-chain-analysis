---
id: contract-c9bc31a4-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if two of four fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If two of four validators take real code, users' transfers are stuck unless the route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc9bc31a423876f0866c326e6b8b21d8418a60461"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc9bc31a423876f0866c326e6b8b21d8418a60461#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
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
evidence_level: source
checks:
- id: path-route-ism
  call: "0xb58c85c143f2032a77e2c2b08603453eba6c12af"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "the contract names no module of its own, so the Mailbox's default applies"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000013b2010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000b58c85c143f2032a77e2c2b08603453eba6c12af0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "for a message from Arc, 0x9890de74 lists 0x5777ee08 among its modules"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000013b2010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000b58c85c143f2032a77e2c2b08603453eba6c12af0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000"
  is: "0x00000000000000000000000003c9f04d68d58fbf24360dcaa6444587ecf214c7"
  at: 26700000
  says: "for a message from Arc, 0x5777ee08 asks 0x03c9f04d"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0x03c9f04d68d58fbf24360dcaa6444587ecf214c7"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000013b2010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000b58c85c143f2032a77e2c2b08603453eba6c12af0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000222f5c38069c665ff04b0629ec99405bdf6e11f6000000000000000000000000c9bc31a423876f0866c326e6b8b21d8418a60461"
  at: 26700000
  says: "for a message from Arc, 0x03c9f04d lists 0xc9bc31a4 among its modules"
  for: [evidence-3, what, justification]
- id: money-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb58c85c143f2032a77e2c2b08603453eba6c12af"]
  is: "3000000"
  at: 26700000
  says: "this contract holds 3 USDC, which it pays out on a message"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0xb58c85c143f2032a77e2c2b08603453eba6c12af"
  data: "0x0e72cc06000000000000000000000000c9bc31a423876f0866c326e6b8b21d8418a60461"
  from: "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0xb58c85c143f2032a77e2c2b08603453eba6c12af"
  data: "0x0e72cc06000000000000000000000000c9bc31a423876f0866c326e6b8b21d8418a60461"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: vt
  call: "0xc9bc31a423876f0866c326e6b8b21d8418a60461"
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa2adc5fb1ecdbb65a4ffdc92a6fb6210a5181eee", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xad5f240f0187d16281f407ed8f019569a5ae6c48"], 3]
  says: the clone's fixed set is 4 validators with a threshold of 3
  for: [what, justification, evidence-2]
- id: clone
  bytecode: "0xc9bc31a423876f0866c326e6b8b21d8418a60461"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a14205af4"
  says: the runtime is a meta-proxy that delegatecalls this fixed implementation
  for: [what, evidence-1]
- id: noowner
  call: "0xc9bc31a423876f0866c326e6b8b21d8418a60461"
  fn: owner()(address)
  reverts: true
  says: the clone has no owner function
  for: [what, justification]
- id: args
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: contracts/isms/multisig/StaticMultisigIsm.sol
  line: 25
  has: "return abi.decode(MetaProxy.metadata(), (address[], uint8));"
  says: validators and threshold come from the clone's own code, so they cannot be changed
  for: [what, justification, evidence-1, action]
- id: recover
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: contracts/isms/multisig/AbstractMultisigIsm.sol
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: verify recovers threshold ECDSA signatures and matches them to validators in order
  for: [what, justification, evidence-1]
- id: validator-1
  code: "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36"
  is: empty
  says: validator 1 has no code at the block
  for: [notes]
- id: validator-2
  code: "0xa2adc5fb1ecdbb65a4ffdc92a6fb6210a5181eee"
  is: empty
  says: validator 2 has no code at the block
  for: [notes]
- id: validator-3
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  is: empty
  says: validator 3 has no code at the block
  for: [notes]
- id: validator-4
  code: "0xad5f240f0187d16281f407ed8f019569a5ae6c48"
  is: empty
  says: validator 4 has no code at the block
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: "anyone-delivers"
  source: "0x7b4d881c122a5e61adcffb56a2e3ce9927d53455"
  file: "Mailbox.sol"
  lines: [13115, 13119]
  has: "function process(bytes calldata _metadata, bytes calldata _message)"
  says: "any account can deliver a message through the Mailbox; no validator sends it"
  for:
  - what
  - justification
  - notes
- id: "amended"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 returns nothing for an account with real code unless that code vouches; an EIP-7702 delegation still recovers"
  for:
  - what
  - justification
- id: actor
  code: "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"
  is: delegation
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  at: 26700000
  says: "the route's owner is a key with an EIP-7702 delegation, so it still sends transactions itself"
  for: [justification, action, notes]
- id: held-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xc9bc31a423876f0866c326e6b8b21d8418a60461"]
  is: 0
  says: "the module holds no ETH"
  for: [notes]
- id: actor-live
  nonce: "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"
  min: 10654
  says: "that account is live: it has sent transactions"
  for: [justification, action, notes]
- id: sibling-set
  call: "0x222f5c38069c665ff04b0629ec99405bdf6e11f6"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa2adc5fb1ecdbb65a4ffdc92a6fb6210a5181eee", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xad5f240f0187d16281f407ed8f019569a5ae6c48"], 3]
  at: 26700000
  says: "the other module on this route has the same four validators and also wants three, so it is no way around them"
  for: [what, justification, notes]
- id: received
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/486a462b260f009037f976607707675d94d752ba/holdings/README.md"
  says: "every token this module ever received, and what it held of each at the block: it never received one"
  for: [notes]
sources:
- who: "skylenet:T-01a26094-2b55-72d6-9ba9-a70cb9b2cd6b"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: vt, args and noowner settle the fixed 3 of 4 set; path-step-3 and sibling-set show the only other module has the same validators; route-switch and actor-live show a live owner."
  claims: "fb9174ba35aa320883cae9c9c017626a1acd324f9c0035e6bc69c990a73a9afa"
---

## What happens

This Hyperlane module passes messages from Arc only when three of its four fixed validators sign. Two token routes rely on it alone. If two take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [verify](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers threshold ECDSA signatures and matches them to validators read from the clone's own code.
- [The clone](https://etherscan.io/address/0xc9bc31a423876f0866c326e6b8b21d8418a60461#readContract) lists its validators and threshold; it has no owner and no setter.
- [A contract that relies on it](https://etherscan.io/address/0xb58c85c143f2032a77e2c2b08603453eba6c12af#code) accepts no message from Arc that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The clone is a meta-proxy of StaticMessageIdMultisigIsm 0x5371942d; validatorsAndThreshold decodes the validators and
threshold from the clone's own code, so they cannot change, and it has no owner. AbstractMultisigIsm.verify recovers
threshold signatures with ECDSA.recover and requires them in validator order; there is no ERC-1271 path. Under
EIP-8151 a validator with real code is not recovered, so once fewer than the threshold remain, nothing verifies. Amended text: any account can deliver a message through the Mailbox (Mailbox.sol line 13115), and a relayer does. The recipient loses the message, not the validator, and neither can run the validator's own code to vouch; no function replaces a validator: unfixed third-party (patterns.md PQ-17).

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 10 reach this module. 2 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 2 by a setting of the owner's. 6 more rely on it alone and are other kinds of contract, 3 of them provers that pay solvers back: 3 by a setting of the owner's, 3 only by Hyperlane's own Safe 0x562dfaac, which owns the default routing the message passes through. 2 can still pass a message through a module with other validators. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds nothing itself.

### Checks

- Ruled out: the other module that the route would accept instead, 0x222f5c38069c665ff04b0629ec99405bdf6e11f6: the same four validators, three needed (check sibling-set).
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- Sourcify/Blockscout for 0xc9bc31a423876f0866c326e6b8b21d8418a60461: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified implementation, as the registry's card for the Base ISM 0x5bdfda33 (task #561).
- 2026-12-24: moved back from fixed/ with unfixed third-party: the recipient of a message cannot make a validator vouch, and no direct call replaces one (#4920).
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
- 2026-12-29: a line that contradicted the list of routes is dropped; the owners and the holdings are now read (#6034).
- 2026-12-29: checks added: ways to change the code, who can act, no token held (#6034).
