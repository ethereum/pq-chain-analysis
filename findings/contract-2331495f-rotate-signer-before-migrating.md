---
id: contract-2331495f-rotate-signer-before-migrating
format: 2
title: Bridge withdrawals stop if a witness key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a witness moves its account to real code; the owner can replace that witness
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2331495f0212017449029574f02048eb721e3fe1'
  code: bytecode
  code_url: https://etherscan.io/address/0x2331495f0212017449029574f02048eb721e3fe1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe844a24537f1dc5fe057b8f14f0d2841d4655f3f'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 68
impact: liveness
action: Replace any witness whose account takes real code with addWitness and removeWitness before it migrates.
evidence_level: bytecode
checks:
- id: proxy-impl
  storage: '0x15e07a4205a448cbe206f34790679f9e042a605a'
  slot: '0x1'
  is: '0x0000000000000000000000002331495f0212017449029574f02048eb721e3fe1'
  says: the proxy users call holds this address as the code it runs
  for:
  - notes
- id: forwards
  call: '0x15e07a4205a448cbe206f34790679f9e042a605a'
  data: '0xa9013dce0000000000000000000000000e92277a391663e042141af435a39b89206f292b000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000dc00000000000000000000000068aa62ab5e3f980ee180135b09c979d2da3fc7bf00000000000000000000000068aa62ab5e3f980ee180135b09c979d2da3fc7bf00000000000000000000000000000000000000000000000000000000072ba1e000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041dd2e3984afece85ab6af8d82aa4b497ec792e32d6e97533da00b912cdc0b795b7aaad7471b234aa70d7b2fbaa42742d2917afd933c7c1e56d33880430c42e19a0100000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'EnergiBridgeTransferValidator: transfer has been settled'
  says: 'a call to the proxy reaches this address''s code: the settled transfer reverts with this code''s message'
  for:
  - notes
- id: settled
  call: '0x2331495f0212017449029574f02048eb721e3fe1'
  data: '0xa9013dce0000000000000000000000000e92277a391663e042141af435a39b89206f292b000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000dc00000000000000000000000068aa62ab5e3f980ee180135b09c979d2da3fc7bf00000000000000000000000068aa62ab5e3f980ee180135b09c979d2da3fc7bf00000000000000000000000000000000000000000000000000000000072ba1e000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041dd2e3984afece85ab6af8d82aa4b497ec792e32d6e97533da00b912cdc0b795b7aaad7471b234aa70d7b2fbaa42742d2917afd933c7c1e56d33880430c42e19a0100000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'EnergiBridgeTransferValidator: transfer has been settled'
  says: this address refuses a transfer it already settled
  for:
  - notes
- id: settle-hash
  call: '0x2331495f0212017449029574f02048eb721e3fe1'
  fn: generateKey(address,address,uint256,address,address,uint256)(bytes32)
  args:
  - '0x0e92277a391663e042141af435a39b89206f292b'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 220
  - '0x68aa62ab5e3f980ee180135b09c979d2da3fc7bf'
  - '0x68aa62ab5e3f980ee180135b09c979d2da3fc7bf'
  - 120300000
  is: '0xe9ee88c0909c05b19a93d0a4ad41ea0c56f6e829722687c01c5771aa4a7fcba2'
  says: the hash this code builds from the transfer's six arguments is the one the real transfer used
  for:
  - notes
- id: settle-state
  call: '0x2331495f0212017449029574f02048eb721e3fe1'
  fn: settles(bytes32)(uint256)
  args:
  - '0xe9ee88c0909c05b19a93d0a4ad41ea0c56f6e829722687c01c5771aa4a7fcba2'
  is: 26374043
  says: this address recorded the real transfer as settled in block 26,374,043
  for:
  - notes
- id: owner
  call: '0x2331495f0212017449029574f02048eb721e3fe1'
  fn: owner()(address)
  is: '0xe844a24537f1dc5fe057b8f14f0d2841d4655f3f'
  says: the owner that can pause and reconfigure this contract
  for:
  - justification
  - what
- id: owner-live
  nonce: '0xe844a24537f1dc5fe057b8f14f0d2841d4655f3f'
  says: the owner account has sent 3 transactions, so it is a live key
  is: 3
  for:
  - action
- id: paused
  call: '0x2331495f0212017449029574f02048eb721e3fe1'
  fn: blockNumberWhenToUnpause()(uint256)
  is: 0
  says: 'the pause guard is open: block.number is not below the unpause block'
  for:
  - what
- id: witness-code
  code: '0x1cdcbb4334f800cd9299b929d206e882aeb53ce6'
  is: empty
  says: the active witness's account has no code at the block
  for:
  - what
- id: wl-addr
  call: '0x832a7d123c08ac283264acf06e79d7b3dbd210bd'
  data: '0x940bc37d'
  is: '0x000000000000000000000000f661e78c9175eace70f06f097701b3dd51c44a13'
  says: the bridge reads its witness list from 0xF661
  for:
  - notes
- id: wl-impl
  call: '0xf661e78c9175eace70f06f097701b3dd51c44a13'
  data: '0x8abf6077'
  is: '0x000000000000000000000000900210e9cff071e29c1970efe9faf9b438401b0e'
  says: the witness list proxy runs the code at 0x900210e9
  for:
  - notes
- id: wl-owner
  call: '0x900210e9cff071e29c1970efe9faf9b438401b0e'
  fn: owner()(address)
  is: '0xe844a24537f1dc5fe057b8f14f0d2841d4655f3f'
  says: the account that can change the witness list is the same owner
  for:
  - evidence-2
- id: witness-count
  call: '0xf661e78c9175eace70f06f097701b3dd51c44a13'
  data: '0x593f6969'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the witness list reports one active witness, the count the signing threshold uses
  for:
  - evidence-2
- id: witness-list
  call: '0xf661e78c9175eace70f06f097701b3dd51c44a13'
  fn: getAllItems()(address[])
  is:
  - '0x127eb06b51369f58c576ce9d3e4a4d3a2ef5e459'
  - '0x1cdcbb4334f800cd9299b929d206e882aeb53ce6'
  says: the list holds two entries, only one of them allowed
  for:
  - evidence-2
- id: witness-active
  call: '0xf661e78c9175eace70f06f097701b3dd51c44a13'
  fn: isAllowed(address)(bool)
  args:
  - '0x1cdcbb4334f800cd9299b929d206e882aeb53ce6'
  is: true
  says: the witness that signed the real transfer is allowed
  for:
  - evidence-1
  - what
- id: witness-other
  call: '0xf661e78c9175eace70f06f097701b3dd51c44a13'
  fn: isAllowed(address)(bool)
  args:
  - '0x127eb06b51369f58c576ce9d3e4a4d3a2ef5e459'
  is: false
  says: the other entry is no longer allowed, so entries can be removed
  for:
  - notes
- id: add-denied
  call: '0x900210e9cff071e29c1970efe9faf9b438401b0e'
  fn: addWitness(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: Not owner'
  says: an account other than the owner cannot add a witness
  for:
  - notes
- id: not-witness
  call: '0x2331495f0212017449029574f02048eb721e3fe1'
  data: '0xa9013dce0000000000000000000000000e92277a391663e042141af435a39b89206f292b000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000001111111100000000000000000000000068aa62ab5e3f980ee180135b09c979d2da3fc7bf00000000000000000000000068aa62ab5e3f980ee180135b09c979d2da3fc7bf00000000000000000000000000000000000000000000000000000000072ba1e000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041fdbf464f2877b47ccbb9549f0420ca79b81311b3e076aee27767ffcac5000b476d9b6282972ffe3471935001b622b47e5dee53cc83f328d74900fbccbbd2c1931c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'EnergiBridgeTransferValidator: invalid signature'
  says: a well-formed ECDSA signature from an account that is not a witness is refused as an invalid signature
  for:
  - what
- id: no-signature
  call: '0x2331495f0212017449029574f02048eb721e3fe1'
  data: '0xa9013dce0000000000000000000000000e92277a391663e042141af435a39b89206f292b000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000001111111100000000000000000000000068aa62ab5e3f980ee180135b09c979d2da3fc7bf00000000000000000000000068aa62ab5e3f980ee180135b09c979d2da3fc7bf00000000000000000000000000000000000000000000000000000000072ba1e000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'EnergiBridgeTransferValidator: insufficient witnesses'
  says: a transfer with no witness signature is refused
  for:
  - what
- id: isallowed-call
  selector: '0x2331495f0212017449029574f02048eb721e3fe1'
  fn: isAllowed(address)
  says: this address's code calls the witness list's isAllowed
  for:
  - what
- id: no-1271
  bytecode: '0x2331495f0212017449029574f02048eb721e3fe1'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector, so a witness with code is never asked for its own signature check
  for:
  - what
- id: tx
  tx: '0x366f55d6dd620683b32b88d3b5402ebad7da27e0ca65d61823664da02ea81588'
  to: '0x15e07a4205a448cbe206f34790679f9e042a605a'
  ok: true
  says: a real transfer through the proxy succeeded
  for:
  - evidence-1
  - what
  - whose
- id: release-log
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26374043
  to: 26374043
  topics:
  - null
  - '0x00000000000000000000000068aa62ab5e3f980ee180135b09c979d2da3fc7bf'
  count: 1
  has: 00000000000000000000000000000000000000000000000000000000072ba1e0
  says: that transaction moved USDC to its recipient
  for:
  - evidence-1
  - what
  - whose
- id: minter
  call: '0x2331495f0212017449029574f02048eb721e3fe1'
  fn: minter(uint256)(address)
  args:
  - 0
  is: '0x74f011a94daabc99439b08bb542c7ea8764b6701'
  says: the contract that pays the token out for this bridge
  for:
  - what
  - whose
- id: minter-balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x74f011a94daabc99439b08bb542c7ea8764b6701'
  is: 3010051215
  says: the paying contract holds the USDC that bridge users withdraw
  for:
  - what
  - whose
- id: replay-today
  replay: '0x366f55d6dd620683b32b88d3b5402ebad7da27e0ca65d61823664da02ea81588'
  run: today
  ok: true
  says: the recorded transfer succeeds unchanged
  for:
  - notes
- id: replay-code
  replay: '0x366f55d6dd620683b32b88d3b5402ebad7da27e0ca65d61823664da02ea81588'
  run: eip8151_signer_code
  ok: false
  says: the same transfer fails once the witness's account has real code
  for:
  - evidence-3
  - justification
  - what
- id: replay-delegated
  replay: '0x366f55d6dd620683b32b88d3b5402ebad7da27e0ca65d61823664da02ea81588'
  run: eip8151_signer_delegated
  ok: true
  says: the same transfer still succeeds when the witness's account holds an EIP-7702 delegation
  for:
  - evidence-3
  - what
- id: team-code
  bytecode: '0x2331495f0212017449029574f02048eb721e3fe1'
  has: 456e657267694272696467655472616e7366657256616c696461746f72
  says: the runtime code names the Energi bridge in its error strings
  for:
  - notes
- id: add-witness
  call: '0x900210e9cff071e29c1970efe9faf9b438401b0e'
  fn: addWitness(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0xe844a24537f1dc5fe057b8f14f0d2841d4655f3f'
  is: true
  says: 'the owner''s addWitness call returns true: the owner can add a witness'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove-witness
  call: '0x900210e9cff071e29c1970efe9faf9b438401b0e'
  fn: removeWitness(address)(bool)
  args:
  - '0x1cdcbb4334f800cd9299b929d206e882aeb53ce6'
  from: '0xe844a24537f1dc5fe057b8f14f0d2841d4655f3f'
  is: true
  says: 'the owner''s removeWitness call returns true: the owner can remove a witness'
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2331495f-3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EnergiBridgeTransferValidator 0x2331495f, unverified code read at the block: it is initialized
    and in use at its own address (owner 0xe844a245, settled state recorded, the SporkProxy 0x15e07a42 holds it
    in slot 1 with an empty slot 0), pays out bridged tokens on ECDSA signatures that must recover to an allowed
    witness, and is not paused. A witness whose account takes real code stops counting and its transfers fail until
    the owner replaces it; the witness list the bridge reads (0xF661) is a call-forwarding proxy to 0x900210e9,
    where the same owner''s addWitness and removeWitness return true, so a replacement is available; an EIP-7702
    delegation keeps working. PQ-17 migration notice, INFORMATIONAL rather than the study''s LOW. One correction
    round: I first read the reverting addWitness on 0xF661 as a frozen list and changed the action; a fresh refuter
    showed the list is forwarded to 0x900210e9, where the setters work, so I restored the original text and a third
    refuter read it cold and agreed. The code is unverified, so the card stays a candidate at bytecode evidence.
    Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the validator recovers each witness with ecrecover and matches the allowed list with no ERC-1271 path, the path is live at the block, and the owner can replace a witness through the forwarding proxy."
  claims: "040eb6abc07b5f11760b9f00ef3f34a250937d33a19312f631184c72d38c2f90"
related: []
---

## What happens

The bridge pays out users' bridged tokens on witness signatures and is not paused. It recovers each signer with ECDSA and accepts only allowed witnesses. A witness whose account takes real code stops counting, so its transfers fail until the owner replaces it; an EIP-7702 delegation works.

## Evidence

- [This transfer](https://etherscan.io/tx/0x366f55d6dd620683b32b88d3b5402ebad7da27e0ca65d61823664da02ea81588) paid USDC to its recipient after one allowed witness signed it.
- [The witness list](https://etherscan.io/address/0xF661e78c9175Eace70f06F097701B3dD51c44A13) holds one active witness; its owner can add and remove witnesses.
- In [the replay](https://etherscan.io/tx/0x366f55d6dd620683b32b88d3b5402ebad7da27e0ca65d61823664da02ea81588) the same transfer fails with real code at the witness and works with a delegation.

## Reviewer notes

### Mechanism

This address is the logic behind the proxy 0x15E0, which calls it with the same calldata; the proxy's slot 1 holds this address, and the settled transfer reverts here with this code's message, so the state read here is live. The code's error strings name it EnergiBridgeTransferValidator. Its transfer entry point 0xa9013dce checks the reentrancy slot, requires block.number >= blockNumberWhenToUnpause (0 at the block), requires a signature length that is a multiple of 65, hashes the six arguments with generateKey, refuses a hash already marked settled (storage 0x832a7d, selector 0x9dcd8afe), recovers each 65-byte signature with ecrecover (v 0/1 or 27/28), requires the witness list's isAllowed(recovered) (0xbabcc539), rejects duplicate witnesses, then requires signatures * 3 > witnessCount * 2 (0x1809-0x1811); one witness is active, so one signature suffices. It then records the settle and calls the minter 0x74f011a9 to pay the token out. The witness list 0xF661 (implementation 0x900210e9) has two entries, one active: 0x1cDcbb. addWitness and removeWitness on 0x900210e9 are owner-only; the owner 0xE844, an EOA with nonce 3, is also this contract's owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a witness with code: no 0x1626ba7e or 0x20c13b0b selector is in the code, and the replay with code at the witness fails.
- Ruled out: a closed or dormant path: blockNumberWhenToUnpause is 0, the one active witness has no code, and the transfer 0x366f55d6 succeeded in block 26,374,043.
- Ruled out: a rated gas failure with nobody migrating: the dossier's eip8151 run of the same transfer succeeds (197,370 gas today, 199,850 under the change).
- Ruled out: that this address is unused implementation code: the proxy 0x15E0 forwards every call to it (slot 1), and the settled transfer reverts here with this code's message.
- Ruled out: other copies: the study's family holds this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
