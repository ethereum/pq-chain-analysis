---
id: contract-b163367a-7702-own-key-only
format: 2
title: "Account's own-key signed calls stop if it takes this logic as real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the account takes this logic as real code; its signed calls need its own key and no other."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xb163367a0c8199f6a3cb07806f7fd45b63bf38dd"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb163367a0c8199f6a3cb07806f7fd45b63bf38dd#code
  proxy_of:
  copies: 6
  family: '0x04d8917ca0f418957bfad40c5f4709ba68fef3a984e6def888470d1fc40fe8b6'
  upgradeable:
  admin:
value:
  usd: 3
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to logic that accepts another key, before the account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xb163367a0c8199f6a3cb07806f7fd45b63bf38dd'
  is: delegation
  target: '0x538dc66906087809439fa65d09ac2c5e9b3bda43'
  says: the account's code is a delegation to the logic
  for: [what, evidence-2, action]
- id: set-and-used
  tx: '0x15f9d47388f391084bee8078a799e2d433ab3cc0ec22d15286cea42ddbd90a9b'
  ok: true
  says: a relayer's transaction that set this delegation and ran a call the account had signed
  for: [evidence-2, notes]
- id: recover
  bytecode: '0x538dc66906087809439fa65d09ac2c5e9b3bda43'
  has: '60019060a0016020604051602081039080840390855afa15'
  says: the logic recovers a signature with the precompile, with all gas
  for: [what, evidence-1, notes]
- id: no-1271
  bytecode: '0x538dc66906087809439fa65d09ac2c5e9b3bda43'
  has: 1626ba7e
  absent: true
  says: the logic holds no ERC-1271 selector
  for: [justification, notes]
- id: own-key
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  data: '0x653ce0210000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000418160ddd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412255c659da07d11c40cf8858a9a8c84c8c6d8e9dc4f5ba6108ef78cd3d11297312753d36a636c31a9b33a7f683b3bd5133f238c7097e6e37776b5e47103a5f571b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0xef0100538dc66906087809439fa65d09ac2c5e9b3bda43'
  is: '0x'
  says: a test account delegating to the logic runs a call signed by its own test key, whoever sends it
  for: [what, evidence-1, justification, whose]
- id: foreign
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  data: '0x653ce0210000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000418160ddd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419b2c5e6532c9fc5a1f9baf034d289d4cd211b6268df924e094db5161fb5cbca84f8d9cf8cd0a1d13a1f5b11422d8b2acdd2199b0c4ffd1a76631f23ff9845c5d1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0xef0100538dc66906087809439fa65d09ac2c5e9b3bda43'
  reverts_with: '0x82b42900'
  says: the same call signed by another key over the same message is refused (Unauthorized)
  for: [what, evidence-1, justification, whose]
- id: self-only
  call: '0xb163367a0c8199f6a3cb07806f7fd45b63bf38dd'
  data: '0x34fcd5be00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x82b42900'
  says: the batch entry runs only when the account itself calls it, and refuses a call from 0x...dead
  for: [justification, notes]
- id: no-caller
  call: '0xb163367a0c8199f6a3cb07806f7fd45b63bf38dd'
  fn: AUTHORIZED_CALLER()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the logic's other authorised caller is the zero address
  for: [justification, notes]
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xb163367a0c8199f6a3cb07806f7fd45b63bf38dd']
  is: 1826577320457992
  says: the account holds 1826577320457992 wei of ETH
  for: [what, action]
- id: copy-1
  code: '0x175a51bcab02b8f6f58e27802a033a6c3f883167'
  is: delegation
  target: '0x538dc66906087809439fa65d09ac2c5e9b3bda43'
  says: another account delegates to the same logic
  for: [notes]
- id: copy-2
  code: '0xe3effcd439906cd61bd666495c01a408dbe62e0e'
  is: delegation
  target: '0x538dc66906087809439fa65d09ac2c5e9b3bda43'
  says: another account delegates to the same logic
  for: [notes]
- id: copy-3
  code: '0xdebbd394dc7f2f3adf21f8e27540268aa1bcf540'
  is: delegation
  target: '0x538dc66906087809439fa65d09ac2c5e9b3bda43'
  says: another account delegates to the same logic
  for: [notes]
- id: copy-4
  code: '0xa23b8229a6aba3cbac3d0c312a4da92c512b4220'
  is: delegation
  target: '0x538dc66906087809439fa65d09ac2c5e9b3bda43'
  says: another account delegates to the same logic
  for: [notes]
- id: copy-5
  code: '0x8b3c8ec6305eb784dff7e5f53f6abb28cbd3dc11'
  is: delegation
  target: '0x538dc66906087809439fa65d09ac2c5e9b3bda43'
  says: another account delegates to the same logic
  for: [notes]
sources:
- who: "skylenet:T-01a2a8fa-20cc-7269-bf10-847ba3daf90f, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Own runs: all three signed entries take the account's key only; batch, nonce and execute refuse strangers, sweep takes nobody (caller zero); six accounts read on the node; real code locks the ETH"
  claims: "b13bd74e57b8747870deafe17201a29b48d5f73bbf7e89bbf20d39409df8ffca"
related: [contract-175a51bc-7702-own-key-only, contract-e3effcd4-7702-own-key-only]
---

## What happens

This account runs unverified logic through an EIP-7702 delegation, which keeps working. Relayers run the account's signed calls only when the signature recovers the account; no other key or ERC-1271 check exists. As real code it could neither sign nor send, and what it holds would be locked.

## Evidence

- The [logic](https://etherscan.io/address/0x538dc66906087809439fa65d09ac2c5e9b3bda43#code) recovers a signature and refuses any signer but the account it runs at; a test account's own key passes and another key is refused.
- The [account](https://etherscan.io/address/0xb163367a0c8199f6a3cb07806f7fd45b63bf38dd) delegates to it; [one transaction](https://etherscan.io/tx/0x15f9d47388f391084bee8078a799e2d433ab3cc0ec22d15286cea42ddbd90a9b) set the delegation and ran a signed call.

## Reviewer notes

### Mechanism

0x538dc669 is unverified; read from its disassembly and run. It is a newer build of the delegates 0x2852a7cc and 0x72f116ef (same selectors, plus 0xdda39d6a and NATIVE(), without 0x39b86cf8). Its signed entries 0x653ce021, 0x87b1fb43 and 0xdda39d6a check a nonce, build an EIP-712 digest whose domain names the running account, recover the signer through one helper (the code's only call to the precompile, with all gas) and revert Unauthorized unless it equals ADDRESS. executeBatch and invalidateNonces need CALLER == ADDRESS; execute(bytes,bytes) accepts only the account or AUTHORIZED_CALLER; sweep (0x62c06767) only AUTHORIZED_CALLER. That is the zero address, so nobody can call sweep. No stored signer and no ERC-1271 path. As a delegation it keeps recovering under EIP-8151; as real code ecrecover returns nothing for the account and EIP-3607 stops its own transactions, so its ETH is locked.

### Checks

- eth_getCode at block 26,700,000: 23 bytes (an EIP-7702 delegation to 0x538dc66906087809439fa65d09ac2c5e9b3bda43)
- Sourcify and Routescan for the account and the logic: not verified
- value at block 26,700,000: 0.0018 ETH + 0 priced tokens = $3
- Test key 0x1111...1111 at a test account delegating to the logic: its own signature of a 0x653ce021 call passes, and a 0x2222...2222 signature of the same digest reverts Unauthorized. The same holds for 0x87b1fb43 and 0xdda39d6a calls taken from real transactions, with nonce 0 and the deadline in force (run outside this file).
- Accounts on the logic: six at block 26,700,000 (this one and five others), from XATU's code changes since block 22,400,000, each confirmed by eth_getCode. The older delegates' cards name two of them.
- Second reader, own runs at block 26,700,000: all three signed entries pass with the account's key and revert Unauthorized with another; the batch, nonce and execute entries refuse a stranger, and sweep refuses the account too. The code reads its caller in five places, all of them these guards, and has no DELEGATECALL.
- Which account: 0x175a51bc (0.035 ETH) and 0xe3effcd4 (0.02 ETH, 3.2 LINK) hold more, but each has its own-key card already, from an older delegate. This account holds the most of the other four.
- No copies list: four of the six stand in the lists of the older delegates they used before, and an account may stand in one list only.
- The logic had no code at block 26,438,999; its row there was removed for that reason.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: the delegate's row was removed because it had no code at block 26,438,999 (#5171).
- 2026-12-24: confirmed by a second reader; sweep's caller corrected, the choice of account explained (#5176).
