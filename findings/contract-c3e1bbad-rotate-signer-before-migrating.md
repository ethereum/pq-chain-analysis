---
id: contract-c3e1bbad-rotate-signer-before-migrating
format: 2
title: "Bridge withdrawals stop if the one minter key takes real code first"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the minter's account takes real code; the live admin replaces that key by a direct call."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xc3e1bbade1bae09730850d9e21db2fa0cabb37b4"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc3e1bbade1bae09730850d9e21db2fa0cabb37b4#code
  proxy_of: "0x35d670f679955f317f00aa518e5d7009086ae173"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd2d7209ee6acc5f39d027dc59cf5e4acefd5bec3"
value:
  usd: 1004
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Have the admin set another key with setMinter before the minter's account takes real code."
evidence_level: bytecode
checks:
- id: minter
  call: "0xc3e1bbade1bae09730850d9e21db2fa0cabb37b4"
  fn: getMinter()(address)
  is: "0xd9abe192864e81c61bec7650fcd3d838643d194d"
  says: "one minter key is stored"
  for: [what, evidence-1, justification, notes]
- id: minter-code
  code: "0xd9abe192864e81c61bec7650fcd3d838643d194d"
  is: empty
  says: "the minter is an account without code"
  for: [justification, notes]
- id: withdraw
  call: "0xc3e1bbade1bae09730850d9e21db2fa0cabb37b4"
  data: "0x02e4781a000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000d2d7209ee6acc5f39d027dc59cf5e4acefd5bec300000000000000000000000000000000000000000000000000000000000dbba000000000000000000000000000000000000000000000000000000000000009290000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000087adda5fc2366e45700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000056d7575736400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416274972193d9ed090dc526f9ee16174e641ef92f57869d14e890d9e50ca3785b55f0df8e40eca7f6e978e5264a98d403d2a12a64b251a82947c9d4ad219190440000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  at: 23574239
  is: "0x"
  says: "a real signed withdrawal, replayed one block before it ran"
  for: [what, evidence-1, notes]
- id: withdraw-other
  call: "0xc3e1bbade1bae09730850d9e21db2fa0cabb37b4"
  data: "0x02e4781a000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000d2d7209ee6acc5f39d027dc59cf5e4acefd5bec300000000000000000000000000000000000000000000000000000000000dbba000000000000000000000000000000000000000000000000000000000000009290000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000087adda5fc2366e45700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000056d7575736400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416274972193d9ed090dc526f9ee16174e641ef92f57869d14e890d9e50ca3785b55f0df8e40eca7f6e978e5264a98d403d2a12a64b251a82947c9d4ad219190440000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  at: 23574239
  reverts_with: "invalid minter"
  override:
    "0xc3e1bbade1bae09730850d9e21db2fa0cabb37b4":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000002": "0x000000000000000000000000000000000000000000000000000000000000dead"
  says: "the same withdrawal is refused once another minter is stored"
  for: [what, evidence-1, justification, notes]
- id: withdraw-tx
  tx: "0x52a6d69757c61501eb85163422a4ef76a2002aa18bd2459ec0d01ad560366abe"
  to: "0xc3e1bbade1bae09730850d9e21db2fa0cabb37b4"
  ok: true
  says: "that withdrawal succeeded"
  for: [evidence-1, notes]
- id: set-minter
  call: "0xc3e1bbade1bae09730850d9e21db2fa0cabb37b4"
  data: "0xfca3b5aa000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"
  from: "0xd2d7209ee6acc5f39d027dc59cf5e4acefd5bec3"
  is: "0x"
  says: "the admin replaces the minter by a direct call"
  for: [what, evidence-2, justification, action, notes]
- id: set-minter-other
  call: "0xc3e1bbade1bae09730850d9e21db2fa0cabb37b4"
  data: "0xfca3b5aa000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "invalid sender for changing"
  says: "any other account is refused"
  for: [evidence-2, notes]
- id: admin-code
  code: "0xd2d7209ee6acc5f39d027dc59cf5e4acefd5bec3"
  is: empty
  says: "the admin is an account without code"
  for: [evidence-2, justification, action, notes]
- id: admin-live
  nonce: "0xd2d7209ee6acc5f39d027dc59cf5e4acefd5bec3"
  min: 58
  says: "and has sent transactions"
  for: [justification, action, notes]
- id: logic
  storage: "0xc3e1bbade1bae09730850d9e21db2fa0cabb37b4"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: "0x00000000000000000000000035d670f679955f317f00aa518e5d7009086ae173"
  says: "the ZeppelinOS implementation slot"
  for: [proxy_of, upgradeable, notes]
- id: proxy-admin
  storage: "0xc3e1bbade1bae09730850d9e21db2fa0cabb37b4"
  slot: "0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b"
  is: "0x000000000000000000000000d2d7209ee6acc5f39d027dc59cf5e4acefd5bec3"
  says: "the ZeppelinOS admin slot holds the same account"
  for: [admin, upgradeable, notes]
- id: usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0xc3e1bbade1bae09730850d9e21db2fa0cabb37b4"]
  is: "1004575480"
  says: "the bridge holds 1,004.58 USDC"
  for: [whose, notes, what]
- id: paid-admin
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000d2d7209ee6acc5f39d027dc59cf5e4acefd5bec3", "0x000000000000000000000000c3e1bbade1bae09730850d9e21db2fa0cabb37b4"]
  from: 23346160
  to: 23346160
  has: "0x0000000000000000000000000000000000000000000000000000000035a4e900"
  says: "the admin paid in 900 USDC"
  for: [whose, notes]
- id: paid-user
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000a79cefa21ed42d6e8a236f215d38e86f58ecd99b", "0x000000000000000000000000c3e1bbade1bae09730850d9e21db2fa0cabb37b4"]
  from: 23465504
  to: 23465504
  has: "0x0000000000000000000000000000000000000000000000000000000005de899c"
  says: "another account paid in 98.47 USDC"
  for: [whose, notes]
- id: no-1271
  selector: "0x35d670f679955f317f00aa518e5d7009086ae173"
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: "the code never asks the minter's account for an ERC-1271 answer"
  for: [what, notes]
- id: amended
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouched earlier in the transaction"
  for: [what, justification, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Withdrawals need the one stored minter's ECDSA signature, and the live admin alone replaces it by setMinter, a direct call; checks pass, so INFORMATIONAL under PQ-17."
  claims: "dce6f5ebb3883b34e5310cd464acefa7e60c4c34212e475940f252a8a40cc12d"
related:
- contract-c3e1bbad-signer-key
---

## What happens

This bridge pays a withdrawal only with the ECDSA signature of its one stored minter key. If that account takes real code, its signatures are refused and withdrawals stop until the admin stores another key by a direct call. An EIP-7702 delegation keeps working.

## Evidence

- A [real withdrawal](https://etherscan.io/tx/0x52a6d69757c61501eb85163422a4ef76a2002aa18bd2459ec0d01ad560366abe) passes with the stored minter's signature and is refused when another minter is stored.
- [setMinter](https://etherscan.io/address/0xc3e1bbade1bae09730850d9e21db2fa0cabb37b4#code) replaces the key; only the admin [0xd2d7…bec3](https://etherscan.io/address/0xd2d7209ee6acc5f39d027dc59cf5e4acefd5bec3) can call it, and the call passes at the block.

## Reviewer notes

### Mechanism

A ZeppelinOS proxy of unverified code. withdrawToken (0x02e4781a), which anyone may send, recovers the signer of its arguments with the ecrecover precompile and compares it with slot 2, the minter; a mismatch reverts 'invalid minter'. setMinter needs the caller to be slot 1, the admin, which is also the proxy's admin. Under EIP-8151 a minter with real code recovers to nothing. The admin replaces it by a direct call behind a plain caller check, before or after, so the amended text covers the card (PQ-17).

### Checks

- eth_getCode at block 26,732,540: 1,054 bytes
- ZeppelinOS implementation slot at block 26,732,540: 0x35d670f679955f317f00aa518e5d7009086ae173
- ZeppelinOS admin slot at block 26,732,540: 0xd2d7209ee6acc5f39d027dc59cf5e4acefd5bec3
- Routescan for 0xc3e1bbade1bae09730850d9e21db2fa0cabb37b4: verified, name RPGTokenProxy
- Sourcify and Etherscan for 0x35d670f679955f317f00aa518e5d7009086ae173: not verified
- value at block 26,732,540: 0.00 ETH + 1 priced token = $1,004
- Most of the USDC was paid in by the admin's own account and the rest by other accounts, so it is mixed.
- The bridge ran the code of 0xa15f647433249fd0ccfe5171df477ab3df82d0b2 (the same bytes as 0x4b7fcffb69b07347f43e433bb2da8eea6c677b7d) until block 23,365,574, when its admin moved it to the present code.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: found while answering a reader's question on #6305 (#6345).
