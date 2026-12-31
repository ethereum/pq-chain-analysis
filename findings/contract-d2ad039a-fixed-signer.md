---
id: contract-d2ad039a-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if two of three fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If two of three validators take real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xd2ad039a051109b4725951fb38fb72e7188e695d"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd2ad039a051109b4725951fb38fb72e7188e695d#code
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
  call: "0xc7aeae7064cd141d921666cc32e3fb29f0c050e5"
  data: "0xde523cf3"
  is: "0x000000000000000000000000164b72a9a4eef189e3786ffe2e4c5b9082aa066e"
  at: 26700000
  says: "the route names its own module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0x164b72a9a4eef189e3786ffe2e4c5b9082aa066e"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010009f2a4010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c7aeae7064cd141d921666cc32e3fb29f0c050e500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000003000000000000000000000000d2ad039a051109b4725951fb38fb72e7188e695d000000000000000000000000a4fd35efb064e4bdaed829b74c7ae5c0966f225d000000000000000000000000ea1096ccab2e1b34490a7d3c85bdc35f65d7e448"
  at: 26700000
  says: "0x164b72a9 wants three of its three modules, 0xd2ad039a among them"
  for: [evidence-3, what, justification]
- id: money-holds-c7aeae-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc7aeae7064cd141d921666cc32e3fb29f0c050e5"]
  is: "110000000"
  at: 26700000
  says: "the route 0xc7aeae70 holds 110.0000 USDC"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0xc7aeae7064cd141d921666cc32e3fb29f0c050e5"
  data: "0x0e72cc06000000000000000000000000d2ad039a051109b4725951fb38fb72e7188e695d"
  from: "0xe4b9ff64fd185cfc90de32e767e73ae282830227"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0xc7aeae7064cd141d921666cc32e3fb29f0c050e5"
  data: "0x0e72cc06000000000000000000000000d2ad039a051109b4725951fb38fb72e7188e695d"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: vt
  call: "0xd2ad039a051109b4725951fb38fb72e7188e695d"
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args: ["0x"]
  is: [["0x56f7ae17802e525a7a70d6ffac500bc2432b1d4a", "0xfbdd1cfa04267b573905a6bd781e17a9f67e75db", "0xf6673329896de18d8f1282eb494d246ebc389389"], 2]
  says: the clone's fixed set is 3 validators with a threshold of 2
  for: [what, justification, evidence-2]
- id: clone
  bytecode: "0xd2ad039a051109b4725951fb38fb72e7188e695d"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a14205af4"
  says: the runtime is a meta-proxy that delegatecalls this fixed implementation
  for: [what, evidence-1]
- id: noowner
  call: "0xd2ad039a051109b4725951fb38fb72e7188e695d"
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
  code: "0x56f7ae17802e525a7a70d6ffac500bc2432b1d4a"
  is: empty
  says: validator 1 has no code at the block
  for: [notes]
- id: validator-2
  code: "0xfbdd1cfa04267b573905a6bd781e17a9f67e75db"
  is: empty
  says: validator 2 has no code at the block
  for: [notes]
- id: validator-3
  code: "0xf6673329896de18d8f1282eb494d246ebc389389"
  is: empty
  says: validator 3 has no code at the block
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
  code: "0xe4b9ff64fd185cfc90de32e767e73ae282830227"
  is: delegation
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  at: 26700000
  says: "the route's owner is a key with an EIP-7702 delegation, so it still sends transactions itself"
  for: [justification, action, notes]
- id: held-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xd2ad039a051109b4725951fb38fb72e7188e695d"]
  is: 0
  says: "the module holds no ETH"
  for: [notes]
- id: actor-live
  nonce: "0xe4b9ff64fd185cfc90de32e767e73ae282830227"
  min: 68
  says: "that account is live: it has sent transactions"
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
  note: "tools/verify_card.py, another model, from --prepare: vt reads 3 fixed validators with threshold 2; the route needs this module, and only the route owner can switch it."
  claims: "e4b45569195feeb9353d4e5670dd06901facc33940e35d9f2788b77a2fa17f17"
---

## What happens

This Hyperlane module passes messages from chain 651940 only when two of its three fixed validators sign. Seven token routes rely on it alone. If two take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [verify](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers threshold ECDSA signatures and matches them to validators read from the clone's own code.
- [The clone](https://etherscan.io/address/0xd2ad039a051109b4725951fb38fb72e7188e695d#readContract) lists its validators and threshold; it has no owner and no setter.
- [A contract that relies on it](https://etherscan.io/address/0xc7aeae7064cd141d921666cc32e3fb29f0c050e5#code) accepts no message from chain 651940 that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The clone is a meta-proxy of StaticMessageIdMultisigIsm 0x5371942d; validatorsAndThreshold decodes the validators and
threshold from the clone's own code, so they cannot change, and it has no owner. AbstractMultisigIsm.verify recovers
threshold signatures with ECDSA.recover and requires them in validator order; there is no ERC-1271 path. Under
EIP-8151 a validator with real code is not recovered, so once fewer than the threshold remain, nothing verifies. Amended text: any account can deliver a message through the Mailbox (Mailbox.sol line 13115), and a relayer does. The recipient loses the message, not the validator, and neither can run the validator's own code to vouch; no function replaces a validator: unfixed third-party (patterns.md PQ-17).

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 7 reach this module. 7 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 7 by a setting of the owner's. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds nothing itself.

### Checks

- Header facts at block 26,590,000; row 482 of the post-snapshot proxy rows (#524), family `0xafbd2e31`; the six
  clones of that family each embed their own validator set, one card each. No validator has code at the block.
- eth_getCode at block 26,590,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xd2ad039a051109b4725951fb38fb72e7188e695d: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified implementation, as the registry's card for the Base ISM 0x5bdfda33 (task #561).
- 2026-12-24: moved back from fixed/ with unfixed third-party: the recipient of a message cannot make a validator vouch, and no direct call replaces one (#4920).
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
- 2026-12-29: a line that contradicted the list of routes is dropped; the owner and the holdings are now read (#6034).
- 2026-12-29: checks added for the ways to change the code and for who can act (#6034).
