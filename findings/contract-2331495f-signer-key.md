---
id: contract-2331495f-signer-key
format: 2
title: "Energi bridge pays out USDC on one witness's ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged witness key pays out bridged tokens; the owner can switch witnesses, but only to other keys."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x2331495f0212017449029574f02048eb721e3fe1"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2331495f0212017449029574f02048eb721e3fe1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe844a24537f1dc5fe057b8f14f0d2841d4655f3f"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move the bridge to logic that checks post-quantum witness signatures."
evidence_level: bytecode
checks:
- id: "witness-active"
  call: "0xf661e78c9175eace70f06f097701b3dd51c44a13"
  fn: "isAllowed(address)(bool)"
  args: ["0x1cdcbb4334f800cd9299b929d206e882aeb53ce6"]
  is: true
  says: "the witness that signed the real transfer is allowed"
  for:
  - evidence-1
  - what
- id: "tx"
  tx: "0x366f55d6dd620683b32b88d3b5402ebad7da27e0ca65d61823664da02ea81588"
  to: "0x15e07a4205a448cbe206f34790679f9e042a605a"
  ok: true
  says: "a real transfer through the proxy succeeded"
  for:
  - evidence-1
- id: "release-log"
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 26374043
  to: 26374043
  topics: [null, "0x00000000000000000000000068aa62ab5e3f980ee180135b09c979d2da3fc7bf"]
  count: 1
  has: "00000000000000000000000000000000000000000000000000000000072ba1e0"
  says: "that transaction moved USDC to its recipient"
  for:
  - evidence-1
- id: "wl-owner"
  call: "0x900210e9cff071e29c1970efe9faf9b438401b0e"
  fn: "owner()(address)"
  is: "0xe844a24537f1dc5fe057b8f14f0d2841d4655f3f"
  says: "the account that can change the witness list is the same owner"
  for:
  - evidence-2
- id: "witness-count"
  call: "0xf661e78c9175eace70f06f097701b3dd51c44a13"
  data: "0x593f6969"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the witness list reports one active witness, the count the signing threshold uses"
  for:
  - evidence-2
  - what
- id: "witness-list"
  call: "0xf661e78c9175eace70f06f097701b3dd51c44a13"
  fn: "getAllItems()(address[])"
  is: ["0x127eb06b51369f58c576ce9d3e4a4d3a2ef5e459", "0x1cdcbb4334f800cd9299b929d206e882aeb53ce6"]
  says: "the list holds two entries, only one of them allowed"
  for:
  - evidence-2
- id: "add-witness"
  call: "0x900210e9cff071e29c1970efe9faf9b438401b0e"
  fn: "addWitness(address)(bool)"
  args: ["0x0000000000000000000000000000000000000001"]
  from: "0xe844a24537f1dc5fe057b8f14f0d2841d4655f3f"
  is: true
  says: "the owner's addWitness call returns true: the owner can add a witness"
  for:
  - evidence-2
- id: "settled"
  call: "0x2331495f0212017449029574f02048eb721e3fe1"
  data: "0xa9013dce0000000000000000000000000e92277a391663e042141af435a39b89206f292b000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000dc00000000000000000000000068aa62ab5e3f980ee180135b09c979d2da3fc7bf00000000000000000000000068aa62ab5e3f980ee180135b09c979d2da3fc7bf00000000000000000000000000000000000000000000000000000000072ba1e000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041dd2e3984afece85ab6af8d82aa4b497ec792e32d6e97533da00b912cdc0b795b7aaad7471b234aa70d7b2fbaa42742d2917afd933c7c1e56d33880430c42e19a0100000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "EnergiBridgeTransferValidator: transfer has been settled"
  says: "this address refuses a transfer it already settled"
  for:
  - what
- id: "not-witness"
  call: "0x2331495f0212017449029574f02048eb721e3fe1"
  data: "0xa9013dce0000000000000000000000000e92277a391663e042141af435a39b89206f292b000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000001111111100000000000000000000000068aa62ab5e3f980ee180135b09c979d2da3fc7bf00000000000000000000000068aa62ab5e3f980ee180135b09c979d2da3fc7bf00000000000000000000000000000000000000000000000000000000072ba1e000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041fdbf464f2877b47ccbb9549f0420ca79b81311b3e076aee27767ffcac5000b476d9b6282972ffe3471935001b622b47e5dee53cc83f328d74900fbccbbd2c1931c00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "EnergiBridgeTransferValidator: invalid signature"
  says: "a well-formed ECDSA signature from an account that is not a witness is refused as an invalid signature"
  for:
  - what
- id: "no-signature"
  call: "0x2331495f0212017449029574f02048eb721e3fe1"
  data: "0xa9013dce0000000000000000000000000e92277a391663e042141af435a39b89206f292b000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000001111111100000000000000000000000068aa62ab5e3f980ee180135b09c979d2da3fc7bf00000000000000000000000068aa62ab5e3f980ee180135b09c979d2da3fc7bf00000000000000000000000000000000000000000000000000000000072ba1e000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "EnergiBridgeTransferValidator: insufficient witnesses"
  says: "a transfer with no witness signature is refused"
  for:
  - what
- id: "owner"
  call: "0x2331495f0212017449029574f02048eb721e3fe1"
  fn: "owner()(address)"
  is: "0xe844a24537f1dc5fe057b8f14f0d2841d4655f3f"
  says: "the owner that can pause and reconfigure this contract"
  for:
  - justification
  - action
- id: "proxy-impl"
  storage: "0x15e07a4205a448cbe206f34790679f9e042a605a"
  slot: "0x1"
  is: "0x0000000000000000000000002331495f0212017449029574f02048eb721e3fe1"
  says: "the proxy users call holds this address as the code it runs"
  for:
  - justification
  - action
- id: "forwards"
  call: "0x15e07a4205a448cbe206f34790679f9e042a605a"
  data: "0xa9013dce0000000000000000000000000e92277a391663e042141af435a39b89206f292b000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000dc00000000000000000000000068aa62ab5e3f980ee180135b09c979d2da3fc7bf00000000000000000000000068aa62ab5e3f980ee180135b09c979d2da3fc7bf00000000000000000000000000000000000000000000000000000000072ba1e000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041dd2e3984afece85ab6af8d82aa4b497ec792e32d6e97533da00b912cdc0b795b7aaad7471b234aa70d7b2fbaa42742d2917afd933c7c1e56d33880430c42e19a0100000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "EnergiBridgeTransferValidator: transfer has been settled"
  says: "a call to the proxy reaches this address's code: the settled transfer reverts with this code's message"
  for:
  - notes
  - what
  - justification
- id: "settle-state"
  call: "0x2331495f0212017449029574f02048eb721e3fe1"
  fn: "settles(bytes32)(uint256)"
  args: ["0xe9ee88c0909c05b19a93d0a4ad41ea0c56f6e829722687c01c5771aa4a7fcba2"]
  is: "26374043"
  says: "this address recorded the real transfer as settled in block 26,374,043"
  for:
  - notes
  - what
  - justification
- id: "owner-live"
  nonce: "0xe844a24537f1dc5fe057b8f14f0d2841d4655f3f"
  says: "the owner account has sent 3 transactions, so it is a live key"
  for:
  - notes
  - what
  - justification
  min: 3
- id: "paused"
  call: "0x2331495f0212017449029574f02048eb721e3fe1"
  fn: "blockNumberWhenToUnpause()(uint256)"
  is: "0"
  says: "the pause guard is open: block.number is not below the unpause block"
  for:
  - notes
  - what
  - justification
- id: "witness-code"
  code: "0x1cdcbb4334f800cd9299b929d206e882aeb53ce6"
  is: "empty"
  says: "the active witness's account has no code at the block"
  for:
  - notes
  - what
  - justification
- id: "wl-addr"
  call: "0x832a7d123c08ac283264acf06e79d7b3dbd210bd"
  data: "0x940bc37d"
  is: "0x000000000000000000000000f661e78c9175eace70f06f097701b3dd51c44a13"
  says: "the bridge reads its witness list from 0xF661"
  for:
  - notes
  - what
  - justification
- id: "wl-impl"
  call: "0xf661e78c9175eace70f06f097701b3dd51c44a13"
  data: "0x8abf6077"
  is: "0x000000000000000000000000900210e9cff071e29c1970efe9faf9b438401b0e"
  says: "the witness list proxy runs the code at 0x900210e9"
  for:
  - notes
  - what
  - justification
- id: "witness-other"
  call: "0xf661e78c9175eace70f06f097701b3dd51c44a13"
  fn: "isAllowed(address)(bool)"
  args: ["0x127eb06b51369f58c576ce9d3e4a4d3a2ef5e459"]
  is: false
  says: "the other entry is no longer allowed, so entries can be removed"
  for:
  - notes
  - what
  - justification
- id: "add-denied"
  call: "0x900210e9cff071e29c1970efe9faf9b438401b0e"
  fn: "addWitness(address)(bool)"
  args: ["0x0000000000000000000000000000000000000001"]
  from: "0x0000000000000000000000000000000000000001"
  reverts_with: "Ownable: Not owner"
  says: "an account other than the owner cannot add a witness"
  for:
  - notes
  - what
  - justification
- id: "remove-witness"
  call: "0x900210e9cff071e29c1970efe9faf9b438401b0e"
  fn: "removeWitness(address)(bool)"
  args: ["0x1cdcbb4334f800cd9299b929d206e882aeb53ce6"]
  from: "0xe844a24537f1dc5fe057b8f14f0d2841d4655f3f"
  is: true
  says: "the owner's removeWitness call returns true: the owner can remove a witness"
  for:
  - notes
  - what
  - justification
- id: "minter"
  call: "0x2331495f0212017449029574f02048eb721e3fe1"
  fn: "minter(uint256)(address)"
  args: [0]
  is: "0x74f011a94daabc99439b08bb542c7ea8764b6701"
  says: "the contract that pays the token out for this bridge"
  for:
  - notes
  - what
  - justification
- id: "minter-balance"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x74f011a94daabc99439b08bb542c7ea8764b6701"]
  is: "3613177704"
  says: "the paying contract holds the USDC that bridge users withdraw"
  for:
  - notes
  - what
  - justification
- id: "team-code"
  bytecode: "0x2331495f0212017449029574f02048eb721e3fe1"
  has: "456e657267694272696467655472616e7366657256616c696461746f72"
  says: "the runtime code names the Energi bridge in its error strings"
  for:
  - notes
  - what
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode read: one active witness key, pause guard open, minter holds USDC; proxy upgrade path not established so rated per steps 3-4; MEDIUM."
  claims: "da90a37c9c05724e3d949b6726d3d26933c6c4cea06aa944899258260f07ad61"
related:
- contract-2331495f-rotate-signer-before-migrating
---

## What happens

This contract is the transfer logic of the Energi bridge. It pays out tokens such as USDC when more than two thirds of its active witnesses have signed with ECDSA; one is active. A quantum attacker who derives that key can pay itself.

## Evidence

- [This transfer](https://etherscan.io/tx/0x366f55d6dd620683b32b88d3b5402ebad7da27e0ca65d61823664da02ea81588) paid USDC to its recipient after one allowed witness signed it.
- [The witness list](https://etherscan.io/address/0xF661e78c9175Eace70f06F097701B3dD51c44A13) holds one active witness; its owner can add and remove witnesses.

## Reviewer notes

### Mechanism

The code's error strings name it EnergiBridgeTransferValidator. It then records the settle and calls the minter 0x74f011a9 to pay the token out. The witness list 0xF661 (implementation 0x900210e9) has two entries, one active: 0x1cDcbb. addWitness and removeWitness on 0x900210e9 are owner-only; the owner 0xE844, an EOA with nonce 3, is also this contract's owner. The proxy is an unverified governed proxy, and who can give it new logic was not established. Rated MEDIUM (exposure rubric, steps 3 and 4): rated as if nobody can change the logic, the fix is a new deployment that users move to. The proxy users call forwards to this address, which keeps the settles itself. At the block the pause guard is open, the one active witness is a key account without code, and the minter that pays out holds USDC. The owner, a live key account, adds and removes witnesses, which can only be other keys.

### Checks

- eth_getCode at block 26,700,000: 12,454 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xe844a24537f1dc5fe057b8f14f0d2841d4655f3f
- Sourcify and Etherscan for 0x2331495f0212017449029574f02048eb721e3fe1: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the proxy, the settles, the pause guard, the witness list, the minter and the owner read at the block; MEDIUM kept (exposure rubric, steps 3 and 4: who upgrades the proxy is not established, so the fix counted is a new deployment); the justification no longer claims the owner can change the logic.