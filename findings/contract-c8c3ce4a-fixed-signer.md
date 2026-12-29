---
id: contract-c8c3ce4a-fixed-signer
format: 2
title: 'Hyperlane module stops if two of three fixed validators take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If two of its three fixed validators take real code, no message passes; recipients can''t make a validator vouch.'
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc8c3ce4a7b8845520664fa3d9b1954416f9a30e8"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc8c3ce4a7b8845520664fa3d9b1954416f9a30e8#code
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
impact: liveness
unfixed: third-party
action: Route the messages this ISM secures to a new ISM before its validators move their accounts to real code.
evidence_level: source
checks:
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f764ec3569598fde1e4fda5696fffbb640cb56a6/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [notes]
- id: vt
  call: "0xc8c3ce4a7b8845520664fa3d9b1954416f9a30e8"
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args: ["0x"]
  is: [["0x774ac679b8ccd9781213432ba19e8226301732f6", "0xa2adc5fb1ecdbb65a4ffdc92a6fb6210a5181eee", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 2]
  says: the clone's fixed set is 3 validators with a threshold of 2
  for: [what, justification, evidence-2]
- id: clone
  bytecode: "0xc8c3ce4a7b8845520664fa3d9b1954416f9a30e8"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a14205af4"
  says: the runtime is a meta-proxy that delegatecalls this fixed implementation
  for: [what, evidence-1]
- id: noowner
  call: "0xc8c3ce4a7b8845520664fa3d9b1954416f9a30e8"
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
  code: "0x774ac679b8ccd9781213432ba19e8226301732f6"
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
sources:
- who: "skylenet:T-01a26094-2b55-72d6-9ba9-a70cb9b2cd6b"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Reread: a clone passes a message only on threshold ECDSA signatures of validators fixed in its code, no owner or setter; it breaks only when validators migrate and users switch ISM; matches the migration notice."
  claims: "0784f1d27d6fc43712062821316e5cbd20d3ad2f2ea9c1806bddcf31e48adfd0"
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Reread: a clone passes a message only on threshold ECDSA signatures of validators fixed in its code, no owner or setter; it breaks only when validators migrate and users switch ISM; matches the migration notice."
  claims: "29bad94a947ab424693500a7263132f2b05bdc62c12a0cc948b8a6710fd0ecd7"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run: verify recovers validators fixed in the module's code; a relayer sends, the recipient loses, and nobody but the validator can make its account vouch; no setter: third-party."
  claims: "d974937f5767eda778b742c3c59fa6fa7705cc9af7a704349575aeec14a752af"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run: verify recovers validators fixed in the module's code; a relayer sends, the recipient loses, and nobody but the validator can make its account vouch; no setter: third-party."
  claims: "c9185eb0d1df8a78195dad1cafe225be1a7a85a096f2c6c945cf96b4148aaffe"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Search named; the record has no row for this module, so none relies on it; 9 checks pass, 3 refs not re-run; INFORMATIONAL holds."
  claims: "1f7b99dfc14997e4c12c6543500f27ccf4683ec7abe2364b5f94182b0edb8f7a"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from two of its three validators, fixed in its code. Once two of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and the routes that use it must move to a new module.

## Evidence

- [verify](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers threshold ECDSA signatures and matches them to validators read from the clone's own code.
- [The clone](https://etherscan.io/address/0xc8c3ce4a7b8845520664fa3d9b1954416f9a30e8#readContract) lists its validators and threshold; it has no owner and no setter.

## Reviewer notes

### Mechanism

The clone is a meta-proxy of StaticMessageIdMultisigIsm 0x5371942d; validatorsAndThreshold decodes the validators and
threshold from the clone's own code, so they cannot change, and it has no owner. AbstractMultisigIsm.verify recovers
threshold signatures with ECDSA.recover and requires them in validator order; there is no ERC-1271 path. Under
EIP-8151 a validator with real code is not recovered, so once fewer than the threshold remain, nothing verifies. Amended text: any account can deliver a message through the Mailbox (Mailbox.sol line 13115), and a relayer does. The recipient loses the message, not the validator, and neither can run the validator's own code to vouch; no function replaces a validator: unfixed third-party (patterns.md PQ-17).

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. Searched, none found: no contract reaches this module. So no reader's funds lock for good, and the card stays INFORMATIONAL (the census on #6070).

### Checks

- Header facts at block 26,590,000; row 480 of the post-snapshot proxy rows (#524), family `0xafbd2e31`; the six
  clones of that family each embed their own validator set, one card each. No validator has code at the block.
- Not established: which Mailbox route or recipient uses this ISM; the card does not depend on it.
- eth_getCode at block 26,590,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xc8c3ce4a7b8845520664fa3d9b1954416f9a30e8: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified implementation, as the registry's card for the Base ISM 0x5bdfda33 (task #561).
- 2026-12-24: moved back from fixed/ with unfixed third-party: the recipient of a message cannot make a validator vouch, and no direct call replaces one (#4920).
- 2026-12-28: #6071: the contracts that rely on it were searched and counted; none locks funds.
