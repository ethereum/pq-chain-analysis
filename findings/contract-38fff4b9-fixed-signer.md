---
id: contract-38fff4b9-fixed-signer
format: 2
title: 'USDC deposits here lock once two of the three signer keys take real code'
status: confirmed
severity: CRITICAL
justification: 'Only two signatures out of three fixed keys move a deposit; the depositor cannot make those keys vouch.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x38fff4b9adee4441e86344e71af680cfa1e106b7"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x38fff4b9adee4441e86344e71af680cfa1e106b7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x71901a9a8fa0a82ceb72acfe1548f1d247fab37c"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: 'Settle or refund every open deposit, and deploy a vault with new keys, before a second key''s account takes real code.'
evidence_level: bytecode
checks:
- id: sample
  tx: '0x74b0967252335fd04d6fe9a8ccb3c4676be313804d202dba881e932f34f05d6d'
  to: '0x38fff4b9adee4441e86344e71af680cfa1e106b7'
  ok: true
  says: the vault paid out USDC with two signatures
  for:
  - evidence-1
  - notes
- id: passes
  call: '0x38fff4b9adee4441e86344e71af680cfa1e106b7'
  data: '0x459eb6b384278c283b6e3e66763bdbd0610b142a528578c993f89ae41512321cb9aa98d6000000000000000000000000000000000000000000000000000000000000a4b1000000000000000000000000c11dcf1b18e0ae2870af8d9ec07895d7e1dadfb800000000000000000000000071901a9a8fa0a82ceb72acfe1548f1d247fab37c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000038fff4b9adee4441e86344e71af680cfa1e106b700000000000000000000000071901a9a8fa0a82ceb72acfe1548f1d247fab37c00000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000001388000000000000000000000000000000000000000000000000000000006ae2f2c351c98a7fab0d33949c221a4f10620b45d59925bff5ccc061920fd2c168f536f9ea84e822ebbd7e8250e60331e11a2766275e54c3293a3f75338a1fc9993875d2000000000000000000000000000000000000000000000000000000001ef3b772000000000000000000000000000000000000000000000000000000006ae2f3e700000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000412279adcd8d314ac4bd25c354297b9977c39d0c22a19a8d5e8ae2591771aef677306d83cda27f0f779ecd82f9127422e9ac968ab0e2ef3de31dc34d7af7f6f4131c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041553d7ffad654ad2da6e5cd97f3056e932542b78f522918e1792df0488e77c4430a9537dac89b05a9a6ca19a630633e2137322f58d86cc45e3d165f200731854d1b00000000000000000000000000000000000000000000000000000000000000'
  at: 26296791
  from: '0x1111111111111111111111111111111111111122'
  is: 0x
  says: one block before it was mined, that payout passes when any other account sends it
  for:
  - what
  - evidence-1
  - notes
- id: altered
  call: '0x38fff4b9adee4441e86344e71af680cfa1e106b7'
  data: '0x459eb6b384278c283b6e3e66763bdbd0610b142a528578c993f89ae41512321cb9aa98d6000000000000000000000000000000000000000000000000000000000000a4b1000000000000000000000000c11dcf1b18e0ae2870af8d9ec07895d7e1dadfb800000000000000000000000071901a9a8fa0a82ceb72acfe1548f1d247fab37c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000038fff4b9adee4441e86344e71af680cfa1e106b700000000000000000000000071901a9a8fa0a82ceb72acfe1548f1d247fab37c00000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000001388000000000000000000000000000000000000000000000000000000006ae2f2c351c98a7fab0d33949c221a4f10620b45d59925bff5ccc061920fd2c168f536f9ea84e822ebbd7e8250e60331e11a2766275e54c3293a3f75338a1fc9993875d2000000000000000000000000000000000000000000000000000000001ef3b772000000000000000000000000000000000000000000000000000000006ae2f3e700000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000412279adcd1d314ac4bd25c354297b9977c39d0c22a19a8d5e8ae2591771aef677306d83cda27f0f779ecd82f9127422e9ac968ab0e2ef3de31dc34d7af7f6f4131c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041553d7ffad654ad2da6e5cd97f3056e932542b78f522918e1792df0488e77c4430a9537dac89b05a9a6ca19a630633e2137322f58d86cc45e3d165f200731854d1b00000000000000000000000000000000000000000000000000000000000000'
  at: 26296791
  from: '0x1111111111111111111111111111111111111122'
  reverts: true
  says: with one digit of one key's signature changed it is refused
  for:
  - what
  - evidence-1
  - notes
  - justification
- id: key-1
  call: '0x38fff4b9adee4441e86344e71af680cfa1e106b7'
  fn: verifier(address)(bool)
  args:
  - '0xa687090c909dbc14c49f39d93ae525773c8fda9f'
  is: true
  says: the vault accepts this key
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: key-2
  call: '0x38fff4b9adee4441e86344e71af680cfa1e106b7'
  fn: verifier(address)(bool)
  args:
  - '0xffc0003cf1c63bff0c895fad49308d850e03303a'
  is: true
  says: the vault accepts this key
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: key-3
  call: '0x38fff4b9adee4441e86344e71af680cfa1e106b7'
  fn: verifier(address)(bool)
  args:
  - '0x71901a9a8fa0a82ceb72acfe1548f1d247fab37c'
  is: true
  says: the vault accepts this key
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: key-1-code
  code: '0xa687090c909dbc14c49f39d93ae525773c8fda9f'
  is: empty
  says: this key account has no code
  for:
  - evidence-2
- id: key-2-code
  code: '0xffc0003cf1c63bff0c895fad49308d850e03303a'
  is: empty
  says: this key account has no code
  for:
  - evidence-2
- id: key-3-code
  code: '0x71901a9a8fa0a82ceb72acfe1548f1d247fab37c'
  is: empty
  says: this key account has no code
  for:
  - evidence-2
- id: free
  call: '0x38fff4b9adee4441e86344e71af680cfa1e106b7'
  data: '0x939f30e200000000000000000000000071901a9a8fa0a82ceb72acfe1548f1d247fab37c00000000000000000000000000000000000000000000000000000000000f4240'
  from: '0x71901a9a8fa0a82ceb72acfe1548f1d247fab37c'
  is: 0x
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x6d507c0de2dd97b81c88e0bf179f0bc1dc18096e2bf47f9edbad80cd2306c744': '0x00000000000000000000000000000000000000000000000000000000000f4240'
  says: with 1 USDC put in the vault and no deposit open, the owner can take it out
  for:
  - evidence-3
  - notes
- id: reserved
  call: '0x38fff4b9adee4441e86344e71af680cfa1e106b7'
  data: '0x939f30e200000000000000000000000071901a9a8fa0a82ceb72acfe1548f1d247fab37c00000000000000000000000000000000000000000000000000000000000f4240'
  from: '0x71901a9a8fa0a82ceb72acfe1548f1d247fab37c'
  reverts_with: reserved funds
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x6d507c0de2dd97b81c88e0bf179f0bc1dc18096e2bf47f9edbad80cd2306c744': '0x00000000000000000000000000000000000000000000000000000000000f4240'
    '0x38fff4b9adee4441e86344e71af680cfa1e106b7':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x00000000000000000000000000000000000000000000000000000000000f4240'
  says: with that 1 USDC recorded as a deposit, the owner cannot
  for:
  - what
  - evidence-3
  - notes
- id: escrow
  call: '0x38fff4b9adee4441e86344e71af680cfa1e106b7'
  fn: escrowedUSDC()(uint256)
  is: 0
  says: no deposit is open at the block
  for:
  - notes
  - whose
- id: no-set
  selector: '0x38fff4b9adee4441e86344e71af680cfa1e106b7'
  fn: setVerifier(address,bool)
  absent: true
  says: the code has no function to set a key
  for:
  - justification
  - notes
- id: no-1271
  bytecode: '0x38fff4b9adee4441e86344e71af680cfa1e106b7'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - justification
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
  - action
sources:
- study: ecrecover-caller-census
  who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a178-5a3c-75c3-9849-a7a7991ee829, Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The three keys are fixed in a slot-6 mapping with no setter, the sampled payout passes from an unrelated account one block before and fails with one digit changed, and the owner cannot withdraw reserved USDC."
  claims: "4f2ba1d3cf35e3c6a12e4d22d44e6dbaf9b29e355442d200aebc6d8cf73f3c8f"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 15 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "33e1b8642ae0296010a92b456858f4051e008555664a6309776b735d866c101f"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 15 checks and header facts re-ran ok, no other card covers this issue; the keys are fixed, the owner reaches only unreserved USDC and no setter exists: CRITICAL by R3/R4."
  claims: "33e1b8642ae0296010a92b456858f4051e008555664a6309776b735d866c101f"
related: []
---

## What happens

This vault takes a user's USDC on one chain and pays on another. Two signatures out of three keys, fixed at deployment, settle or refund a deposit. Once two of the keys' accounts take real code, an open deposit stays locked: the user cannot make the keys vouch, and no function names new ones.

## Evidence

- [A call with two signatures](https://etherscan.io/tx/0x74b0967252335fd04d6fe9a8ccb3c4676be313804d202dba881e932f34f05d6d) passes from any account; with one signature changed it is refused.
- The [vault](https://etherscan.io/address/0x38fff4b9adee4441e86344e71af680cfa1e106b7#code) accepts three keys: [one](https://etherscan.io/address/0xa687090c909dbc14c49f39d93ae525773c8fda9f), [two](https://etherscan.io/address/0xffc0003cf1c63bff0c895fad49308d850e03303a) and [three](https://etherscan.io/address/0x71901a9a8fa0a82ceb72acfe1548f1d247fab37c), its owner. None has code today.
- The owner's [withdrawal](https://etherscan.io/address/0x38fff4b9adee4441e86344e71af680cfa1e106b7#code) reaches only USDC that no deposit has reserved.

## Reviewer notes

### Mechanism

The keys are a mapping (slot 6) that only the constructor writes; its last three arguments are the three keys. A deposit records an amount as escrow. The settlement of a deposit, the payout functions and the owner's cancellation each want two signatures by distinct accepted keys, and none of them checks the caller except the cancellation. withdrawInventory and withdrawFees are the owner's; the first stops at the balance less the escrow ('reserved funds'), the second at the fees. No deposit can be made without two signatures either, so what locks is a deposit open when the second key moves. Every branch of the functions was walked: none writes the mapping, and none refunds by time.

### Checks

- eth_getCode at block 26,660,000: 9,200 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,660,000: 0x71901a9a8fa0a82ceb72acfe1548f1d247fab37c
- Sourcify and Routescan for 0x38fff4b9adee4441e86344e71af680cfa1e106b7: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- This is its first version, deployed at block 26,288,617; two sister vaults with the same owner and keys have their own entries. The code differs between the three.
- The calls found so far were sent by the first key's account; the deposit in the sampled settlement was the owner's own.
- The vault holds no USDC at the block and has no open deposit.
- Ruled out: an ERC-1271 path, a setter for the keys, an upgrade, a refund by time.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: read from a real call, the bytecode and the state at the block for #4709 (census rows whose sampled call recovered its sender's own key), and filed: the key's holder also sent the sampled call, but the contract takes it from anyone.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
