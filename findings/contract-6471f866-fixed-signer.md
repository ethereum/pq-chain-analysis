---
id: contract-6471f866-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if three of five fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If three of five validators take real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6471f866fdbfbaf0ea8260e167bc07b0afc388e0"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6471f866fdbfbaf0ea8260e167bc07b0afc388e0#code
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
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x6471f866fdbfbaf0ea8260e167bc07b0afc388e0']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/a1fcd51bcb1eaa72a80526e87ab157d94b43aac9/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor-threshold
  call: '0x400e7d720785d2d18c32e65db7133708d2e650a1'
  fn: getThreshold()(uint256)
  is: '2'
  at: 26700000
  says: "the account that can make this change is a Safe that acts on 2 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-owners
  call: '0x400e7d720785d2d18c32e65db7133708d2e650a1'
  fn: getOwners()(address[])
  is: ["0xe8464c60b518e86091a10f9a6c4dd7a5a1c21dbd", "0x1f85aefff38a3f84c563b848fff08c11fd19b16f", "0x930c6193ce6654257b7f8eff613137b077c62d2c"]
  at: 26700000
  says: "the Safe has 3 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0x2a1a585ee56afab42ca3b92ed136657638949afe"
  data: "0xde523cf3"
  is: "0x0000000000000000000000007436ca3c3b95d57cee12a9bed1d1a122678648e6"
  at: 26700000
  says: "the contract names its own module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0x7436ca3c3b95d57cee12a9bed1d1a122678648e6"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001007696810101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000002a1a585ee56afab42ca3b92ed136657638949afe00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000062be4e7780b83add1ec832610a16253e8472fc10000000000000000000000006471f866fdbfbaf0ea8260e167bc07b0afc388e0"
  at: 26700000
  says: "0x7436ca3c wants one of its two modules, 0x6471f866 among them"
  for: [evidence-3, what, justification]
- id: route-switch
  call: "0x2a1a585ee56afab42ca3b92ed136657638949afe"
  data: "0x0e72cc060000000000000000000000006471f866fdbfbaf0ea8260e167bc07b0afc388e0"
  from: "0x400e7d720785d2d18c32e65db7133708d2e650a1"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x2a1a585ee56afab42ca3b92ed136657638949afe"
  data: "0x0e72cc060000000000000000000000006471f866fdbfbaf0ea8260e167bc07b0afc388e0"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: vt
  call: "0x6471f866fdbfbaf0ea8260e167bc07b0afc388e0"
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args: ["0x"]
  is: [["0x1c0b14cba165a6ee6fcdd7cc5eb77e7fd75b49a8", "0x46a9781108593c95b289dc3e1cd4f13ac93c4089", "0x5957a112fd0c75077a3028c6f8c97da4717dd756", "0x8ccf761bfcfa583f7cee2ada990de3a953d1f37a", "0xb9d04a459072170beb13e7b5fcbcfcd3c097bcda"], 3]
  says: the clone's fixed set is 5 validators with a threshold of 3
  for: [what, justification, evidence-2]
- id: clone
  bytecode: "0x6471f866fdbfbaf0ea8260e167bc07b0afc388e0"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a14205af4"
  says: the runtime is a meta-proxy that delegatecalls this fixed implementation
  for: [what, evidence-1]
- id: noowner
  call: "0x6471f866fdbfbaf0ea8260e167bc07b0afc388e0"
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
  code: "0x1c0b14cba165a6ee6fcdd7cc5eb77e7fd75b49a8"
  is: empty
  says: validator 1 has no code at the block
  for: [notes]
- id: validator-2
  code: "0x46a9781108593c95b289dc3e1cd4f13ac93c4089"
  is: empty
  says: validator 2 has no code at the block
  for: [notes]
- id: validator-3
  code: "0x5957a112fd0c75077a3028c6f8c97da4717dd756"
  is: empty
  says: validator 3 has no code at the block
  for: [notes]
- id: validator-4
  code: "0x8ccf761bfcfa583f7cee2ada990de3a953d1f37a"
  is: empty
  says: validator 4 has no code at the block
  for: [notes]
- id: validator-5
  code: "0xb9d04a459072170beb13e7b5fcbcfcd3c097bcda"
  is: empty
  says: validator 5 has no code at the block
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
- id: actor-live
  call: "0x400e7d720785d2d18c32e65db7133708d2e650a1"
  fn: "nonce()(uint256)"
  is: 4
  says: "that multisig has carried out 4 transactions"
  for: [justification, action, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: vt reads 5 fixed validators with threshold 3; the alternative route module uses the same validators, and only the route owner can switch."
  claims: "5043f632d31b4489f47e03e3b6e782d364b9ed8ca0f5063e69c6649f053392a4"
---

## What happens

This Hyperlane module passes messages from chain 7771777 only when three of its five fixed validators sign. Two token routes rely on it alone. If three take real code, tokens sent through them are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [verify](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers threshold ECDSA signatures and matches them to validators read from the clone's own code.
- [The clone](https://etherscan.io/address/0x6471f866fdbfbaf0ea8260e167bc07b0afc388e0#readContract) lists its validators and threshold; it has no owner and no setter.
- [A token route that relies on it](https://etherscan.io/address/0x2a1a585ee56afab42ca3b92ed136657638949afe#code) accepts no message from chain 7771777 that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The clone is a meta-proxy of StaticMessageIdMultisigIsm 0x5371942d; validatorsAndThreshold decodes the validators and
threshold from the clone's own code, so they cannot change, and it has no owner. AbstractMultisigIsm.verify recovers
threshold signatures with ECDSA.recover and requires them in validator order; there is no ERC-1271 path. Under
EIP-8151 a validator with real code is not recovered, so once fewer than the threshold remain, nothing verifies. Amended text: any account can deliver a message through the Mailbox (Mailbox.sol line 13115), and a relayer does. The recipient loses the message, not the validator, and neither can run the validator's own code to vouch; no function replaces a validator: unfixed third-party (patterns.md PQ-17).

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 2 reach this module. 2 are token routes that can't pass a message once these validators are gone, counted by design, empty or not: 0x2a1a585e, 0x9a8f7e13. The owner of each can name another module in one call. So most can be switched only by a live owner whom users can't make act: HIGH (the census on #6011 and #6118). The module holds no ETH and was never sent a token.

### Checks

- Header facts at block 26,590,000; row 478 of the post-snapshot proxy rows (#524), family `0xafbd2e31`; the six
  clones of that family each embed their own validator set, one card each. No validator has code at the block.
- eth_getCode at block 26,590,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x6471f866fdbfbaf0ea8260e167bc07b0afc388e0: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified implementation, as the registry's card for the Base ISM 0x5bdfda33 (task #561).
- 2026-12-24: moved back from fixed/ with unfixed third-party: the recipient of a message cannot make a validator vouch, and no direct call replaces one (#4920).
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by who can switch the contracts that rely on it (the census on #6118), and moved to triage/ as a candidate, without its old reviews.
- 2026-12-28: checks show who acts for the owner that can switch the module (#5805, step 7).
- 2026-12-29: checks added for the ways to change the code and for who can act (#6034).
