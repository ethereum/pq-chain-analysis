---
id: posalightclient-2802e5fa-rotate-signer-before-migrating
format: 2
title: "Tokens sent from Darwinia are stuck if three bridge relayers take real code"
status: confirmed
severity: HIGH
justification: "If three relayers take real code, tokens on their way from Darwinia lock, unless the token bridge's owner switches."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  name: POSALightClient
  project: darwinia
  code: verified
  code_url: https://etherscan.io/address/0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839#code
  copies: 2
  family: 8a07d22aaf4575a9fc9a9902426289af
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Swap each relayer key with swap_relayer, signed by three relayers, before that relayer's account moves to real code."
evidence_level: source
checks:
- id: reader-verifier
  call: "0x1829ee0c5e556d50cb4c11791777afd7ff00019a"
  fn: "LIGHT_CLIENT()(address)"
  is: "0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839"
  says: "the message verifier reads this light client"
  for: [what, justification, notes]
- id: reader-lane
  call: "0x9bd2f907b33e25126cd4e4342a75de8f8eff76bf"
  fn: "VERIFIER()(address)"
  is: "0x1829ee0c5e556d50cb4c11791777afd7ff00019a"
  says: "the inbound message lane uses that verifier"
  for: [what, justification, notes]
- id: reader-endpoint
  call: "0xe420ae2e32bd218f240fd52176267e669c0622a4"
  fn: "inboundLane()(address)"
  is: "0x9bd2f907b33e25126cd4e4342a75de8f8eff76bf"
  says: "the message endpoint takes messages from that lane"
  for: [what, justification, notes]
- id: reader-bridge
  call: "0xfbad806bdf9cec2943be281fb355da05068de925"
  fn: "messageEndpoint()(address)"
  is: "0xe420ae2e32bd218f240fd52176267e669c0622a4"
  says: "the token bridge trusts that endpoint"
  for: [what, evidence-1, justification, notes]
- id: bridge-open
  call: "0xfbad806bdf9cec2943be281fb355da05068de925"
  fn: "paused()(bool)"
  is: false
  says: "the token bridge is not paused"
  for: [what, justification, notes]
- id: bridge-mints
  source: "0x1928c29b8ecd6c877a2e6bef01bd50c72e1be0cc"
  file: "Erc20Sub2EthMappingTokenFactory.sol"
  line: 2437
  has: ') public onlyMessageEndpoint whenNotPaused {'
  says: "a transfer is paid out only when the endpoint calls"
  for: [what, justification, notes]
- id: bridge-switch
  source: "0x1928c29b8ecd6c877a2e6bef01bd50c72e1be0cc"
  file: "Erc20Sub2EthMappingTokenFactory.sol"
  line: 2353
  has: 'function setMessageEndpoint(address _messageEndpoint) external onlyAdmin {'
  says: "the token bridge's admin can name another endpoint"
  for: [what, justification, notes]
- id: bridge-admin
  call: "0xfbad806bdf9cec2943be281fb355da05068de925"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x9729b62c1a280a968a683045fd5bbd60b97be4a6b7b0a5b624c9bbc54d6f3b59", "0x4710573b853fdd3561cb4f60ec9394f0155d5105"]
  is: true
  says: "a multisig holds that admin role"
  for: [what, justification, notes]
- id: bridge-admin-owners
  call: "0x4710573b853fdd3561cb4f60ec9394f0155d5105"
  fn: "required()(uint256)"
  is: 2
  says: "the multisig needs two signatures"
  for: [what, justification, notes]
- id: recover
  source: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  file: POSALightClient.sol
  line: 437
  has: current = ECDSA.recover(dataHash, signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  file: POSALightClient.sol
  line: 438
  has: require(current > last && relayers[current] != false, "!signer");
  says: each recovered address must be a stored relayer
  for:
  - evidence-1
  - justification
  - what
- id: import
  source: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  file: POSALightClient.sol
  lines:
  - 501
  - 514
  has: _check_relayer_signatures(commitment_hash, signatures);
  says: import_message_commitment stores a new message root only after the relayer signature check
  for:
  - what
- id: swap
  source: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  file: POSALightClient.sol
  lines:
  - 342
  - 355
  has: _verify_relayer_signatures(SWAP_RELAYER_SIG, abi.encode(_prevRelayer, _oldRelayer, _newRelayer), _signatures);
  says: swap_relayer replaces a relayer when the current relayers sign it
  for:
  - action
  - justification
- id: threshold
  call: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  fn: get_threshold()(uint256)
  is: '3'
  says: three relayer signatures are required
  for:
  - action
  - evidence-1
  - justification
  - what
- id: count
  storage: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000005'
  says: the relayer count is 5
  for:
  - action
  - evidence-1
  - what
- id: lastimport
  tx: '0x09ef2aa32b2e0203db4d3a739f70c5d36060e86835611bfdcf1bc15985cbd08e'
  to: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  ok: true
  says: the transaction at block 19,437,736 that imported the current message root
  for:
  - evidence-2
  - what
- id: lastroot
  call: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  fn: block_number()(uint256)
  is: '2266720'
  says: the stored Darwinia block number is still the one that import set
  for:
  - evidence-2
  - what
- id: team
  source: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  file: POSALightClient.sol
  line: 1
  has: // Verified by Darwinia Network
  says: the verified source names Darwinia Network
  for:
  - project
- id: previmport
  call: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  fn: block_number()(uint256)
  at: 19437735
  is: '2255560'
  says: one block earlier the stored Darwinia block number was 2,255,560, so the root changed at block 19,437,736
  for:
  - evidence-2
  - what
- id: added
  logs: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  topic: '0xd68caa126e02d8ca92285deaa53a0d5d4f692e587b00422ce504661cc74361bc'
  from: 17129468
  to: 17129468
  count: 5
  says: five relayers were added at deployment
  for:
  - what
- id: nonce
  call: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  fn: nonce()(uint256)
  is: '0'
  says: 'the relayer set has never been changed: every change increments the nonce'
  for:
  - what
- id: r1
  call: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  fn: is_relayer(address)(bool)
  args:
  - '0x953d65e6054b7eb1629f996238c0aa9b4e2dbfe9'
  is: 'true'
  says: 0x953d65e6054b7eb1629f996238c0aa9b4e2dbfe9 is a relayer
  for:
  - what
- id: c1
  code: '0x953d65e6054b7eb1629f996238c0aa9b4e2dbfe9'
  is: empty
  says: relayer 0x953d65e6054b7eb1629f996238c0aa9b4e2dbfe9 has no code
  for:
  - justification
- id: r2
  call: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  fn: is_relayer(address)(bool)
  args:
  - '0x7c9b3d4cfc78c681b7460acde2801452aef073a9'
  is: 'true'
  says: 0x7c9b3d4cfc78c681b7460acde2801452aef073a9 is a relayer
  for:
  - what
- id: c2
  code: '0x7c9b3d4cfc78c681b7460acde2801452aef073a9'
  is: empty
  says: relayer 0x7c9b3d4cfc78c681b7460acde2801452aef073a9 has no code
  for:
  - justification
- id: r3
  call: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  fn: is_relayer(address)(bool)
  args:
  - '0x717c38fd5fdecb1b105a470f861b33a6b0f9f7b8'
  is: 'true'
  says: 0x717c38fd5fdecb1b105a470f861b33a6b0f9f7b8 is a relayer
  for:
  - what
- id: c3
  code: '0x717c38fd5fdecb1b105a470f861b33a6b0f9f7b8'
  is: empty
  says: relayer 0x717c38fd5fdecb1b105a470f861b33a6b0f9f7b8 has no code
  for:
  - justification
- id: r4
  call: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  fn: is_relayer(address)(bool)
  args:
  - '0x3e25247cff03f99a7d83b28f207112234fee73a6'
  is: 'true'
  says: 0x3e25247cff03f99a7d83b28f207112234fee73a6 is a relayer
  for:
  - what
- id: c4
  code: '0x3e25247cff03f99a7d83b28f207112234fee73a6'
  is: empty
  says: relayer 0x3e25247cff03f99a7d83b28f207112234fee73a6 has no code
  for:
  - justification
- id: r5
  call: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  fn: is_relayer(address)(bool)
  args:
  - '0x2eabe5c6818731e282b80de1a03f8190426e0dd9'
  is: 'true'
  says: 0x2eabe5c6818731e282b80de1a03f8190426e0dd9 is a relayer
  for:
  - what
- id: c5
  code: '0x2eabe5c6818731e282b80de1a03f8190426e0dd9'
  is: empty
  says: relayer 0x2eabe5c6818731e282b80de1a03f8190426e0dd9 has no code
  for:
  - justification
- id: "who-sends"
  source: "0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839"
  file: "POSALightClient.sol"
  line: 501
  has: "function import_message_commitment("
  says: "anyone can send an import with the relayers' signatures"
  for:
  - what
  - justification
  - notes
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: bridge-switch-run
  call: "0xfbad806bdf9cec2943be281fb355da05068de925"
  fn: "setMessageEndpoint(address)()"
  args: ["0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11"]
  from: "0x4710573b853fdd3561cb4f60ec9394f0155d5105"
  is: []
  at: 26726400
  says: "a call from that multisig names another endpoint"
  for: [what, justification, notes]
- id: bridge-switch-other
  call: "0xfbad806bdf9cec2943be281fb355da05068de925"
  fn: "setMessageEndpoint(address)"
  args: ["0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11"]
  from: "0x7777777777777777777777777777777777777713"
  reverts: true
  at: 26726400
  says: "any other account is refused"
  for: [notes]
- id: bridge-admin-list
  call: "0x4710573b853fdd3561cb4f60ec9394f0155d5105"
  fn: "getOwners()(address[])"
  is: ["0x00e3993566b34e5367d1c602439997bd08c11ff7", "0x52386be2397e8eac26298f733b390684203fb580", "0x570fca2c6f902949dbb90664be5680fec94a84f6"]
  at: 26726400
  says: "the multisig has three owners"
  for: [what, justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2802e5fa, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-109, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: refuter agrees: Darwinia light client, 3 of 5 stored relayers sign roots with ECDSA; no admin,
    the relayers can swap a key with swap_relayer; last import March 2024. Correction: dropped the author''s open
    question (who still reads merkle_root), since the card claims nothing about use and an INFORMATIONAL notice
    does not depend on it'
- who: "skylenet:T-01a2be8d-b1cb-7612-86fb-45628262da92, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks match the 3/5 relayer threshold, last imported root, unpaused bridge and 2-of-3 admin switch."
  claims: "a81194501dcb223efac544c311cae0d537e26f7066633b69361a1f7068ed980c"
related: []
---

## What happens

A token bridge pays out transfers from the Darwinia chain only on message roots that three of this light client's five relayers signed with ECDSA. If three relayers' accounts take real code, no root and no relayer change passes. Transfers then wait until its owners switch to another client.

## Evidence

- [_check_n_signatures](https://etherscan.io/address/0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839#code) recovers each signature and requires a stored relayer; 3 of 5 must sign; the [token bridge](https://etherscan.io/address/0xfbad806bdf9cec2943be281fb355da05068de925#code) reads it.
- [Last import](https://etherscan.io/tx/0x09ef2aa32b2e0203db4d3a739f70c5d36060e86835611bfdcf1bc15985cbd08e), block 19,437,736 (March 2024); the stored root is still the one it set.

## Reviewer notes

### Mechanism

import_message_commitment (lines 501-516) requires the commitment's nonce to equal the stored nonce, then _check_relayer_signatures (409-419) builds an EIP-712 hash and _check_n_signatures (426-441) recovers threshold signatures with ECDSA.recover (ecrecover, all gas forwarded) and requires each recovered address to be a stored relayer, in ascending order. The relayer set changes only through add_relayer, remove_relayer, swap_relayer and change_threshold, each approved by threshold relayer signatures through the same check (387-403). There is no owner, admin or upgrade path. At the block the threshold is 3 and the count is 5; the five relayers added at deployment (block 17,129,468) are all still relayers and are plain accounts with no code. The relayer nonce is 0, so the set was never changed. If three relayers move their accounts to real code before a swap, neither imports nor rotation can pass again. Like posalightclient-f46349a3: import_message_commitment has no gate on its sender. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Readers (check `readers`): only DarwiniaMessageVerifier 0x1829ee0c. It serves SerialInboundLane 0x9bd2f907, which serves the endpoint 0xe420ae2e, which calls the Helix token bridge 0xfbad806b (Erc20Sub2EthMappingTokenFactory). That bridge mints what was locked on Darwinia. Its admin, the 2-of-3 multisig 0x4710573b, can set another endpoint: HIGH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for relayers with code: _check_n_signatures has none (lines 426-441).
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover through Solidity, which forwards all gas (line 166).
- Ruled out: an owner or upgrade path: the contract has no owner, no admin and no DELEGATECALL; the tool read it as not upgradeable.
- Ruled out: relayers already with code: all five relayers added at deployment are plain accounts at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: INFORMATIONAL to HIGH: rated by its reader, a token bridge whose users wait on these signatures and whose admin can switch (the census on #6070, 11:59).
- 2026-12-28: the search for its readers is now cited (#6135).
- 2026-12-28: the token bridge's switch run from its 2-of-3 multisig 0x4710573b.
