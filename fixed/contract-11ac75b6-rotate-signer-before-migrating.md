---
id: contract-11ac75b6-rotate-signer-before-migrating
format: 2
title: CEXISWAP quote signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signed quotes stop working if the stored signer moves to real code; a setter can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11ac75b61c0974f71a6e171e1e36714c4f105e35'
  code: bytecode
  code_url: https://etherscan.io/address/0x11ac75b61c0974f71a6e171e1e36714c4f105e35#code
  proxy_of: '0x79716351946d8b61c765b4614461096c3573a665'
  copies: 2
  family: d7fbee65384576226fdd62c5fb91ceef
  upgradeable: 'yes'
value:
  usd: 47681
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the admin replace the quote signer with setPriceQuoteSigner before that signer's account moves to real
  code.
evidence_level: bytecode
checks:
- id: name
  call: '0x11ac75b61c0974f71a6e171e1e36714c4f105e35'
  fn: name()(string)
  is: CEXISWAP
  says: the contract calls itself CEXISWAP
  for:
  - what
- id: signer
  storage: '0x11ac75b61c0974f71a6e171e1e36714c4f105e35'
  slot: '0xfe'
  is: '0x00000000000000000000000019d6d5aebeae778586f73786108b04e9910b1ccd'
  says: storage slot 254 holds the quote signer address recovered in the contract's signed calls
  for:
  - evidence-1
  - justification
  - what
- id: signer-code
  code: '0x19d6d5aebeae778586f73786108b04e9910b1ccd'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: setter
  selector: '0x79716351946d8b61c765b4614461096c3573a665'
  fn: setPriceQuoteSigner(address)
  says: the implementation has a function to replace the quote signer
  for:
  - evidence-2
  - justification
- id: no-1271
  selector: '0x79716351946d8b61c765b4614461096c3573a665'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 entry point in the implementation
  for:
  - evidence-2
- id: tx-quote
  tx: '0x288d63504b9c317f3273a8954e0fe68b7c589fc72e0589f9fd1a6d7f88c2505b'
  to: '0x11ac75b61c0974f71a6e171e1e36714c4f105e35'
  ok: true
  says: a signed-quote call to this contract succeeded in January 2022
  for:
  - evidence-1
  - justification
  - what
- id: wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x11ac75b61c0974f71a6e171e1e36714c4f105e35'
  is: '74162376'
  says: the contract holds 0.74 WBTC at the block
  for:
  - what
- id: wbtc-20m
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x11ac75b61c0974f71a6e171e1e36714c4f105e35'
  is: '74162376'
  at: 20000000
  says: the same WBTC balance at block 20,000,000
  for:
  - what
- id: setter-sel
  selector: '0x79716351946d8b61c765b4614461096c3573a665'
  fn: setPriceQuoteSigner(address)
  says: the implementation has setPriceQuoteSigner
  for:
  - action
- id: admin-role-const
  bytecode: '0x79716351946d8b61c765b4614461096c3573a665'
  has: a49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775
  says: the ADMIN_ROLE constant is in the implementation's code
  for:
  - action
- id: admin-role
  call: '0x11ac75b61c0974f71a6e171e1e36714c4f105e35'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x4b339694df393ee9e1a06c422508d31529742ad2'
  is: 'true'
  says: 0x4b33…2ad2 holds ADMIN_ROLE at the block
  for:
  - action
- id: admin-eoa
  nonce: '0x4b339694df393ee9e1a06c422508d31529742ad2'
  is: 63
  says: the admin is a live account that has sent 63 transactions
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-11ac75b6, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty, but the ADMIN_ROLE holder 0x4b33…2ad2 (a live EOA) can call setPriceQuoteSigner;
    it should read like ''Have the admin replace the quote signer with a new key before the signer''s account takes
    real code.''; whose: should be operator: no per-user balances, swaps settle in one tx, the WBTC is the desk''s
    inventory withdrawable only by the deployer''s WITHDRAW_ROLE (the card was edited after this answer)'
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CEXISWAP (proxy to unverified 0x79716351): a swap fills only on a price quote whose ecrecover
    result (all gas forwarded) equals the signer stored in slot 0xfe, an account with no code; setPriceQuoteSigner
    replaces it. A signer that takes real code stops swaps: a migration notice (PQ-17), re-rated from the old LOW
    to INFORMATIONAL, a candidate on bytecode evidence. The refuter objected to the empty action and whose; the
    reader added the action (the admin, a live account holding ADMIN_ROLE, replaces the signer with setPriceQuoteSigner)
    with the refuter''s checks, and kept whose empty: no check shows whose the 0.74 WBTC is, only that the same
    account holds WITHDRAW_ROLE. The questions on the setter''s gate and on use after block 15,095,142 stay.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Implementation bytecode compares the ecrecover result with slot 0xfe (0x1656-0x16c5) and reverts otherwise; 0x7c8b0e6f writes slot 0xfe under ADMIN_ROLE; no ERC-1271."
  claims: "fb36995c075d4db1514957bbaa420488fc7250db63e115459f8ed1c117fb1dd6"
related: []
---

## What happens

CEXISWAP accepts calls carrying a price quote signed by one key kept in its storage. If that key's account takes real code, its quotes stop being accepted; an EIP-7702 delegation keeps working. Its WBTC balance equals that of mid-2024; the last known signed call is from 2022.

## Evidence

- [A signed-quote call](https://etherscan.io/tx/0x288d63504b9c317f3273a8954e0fe68b7c589fc72e0589f9fd1a6d7f88c2505b) whose signature recovers the stored signer.
- [Implementation bytecode](https://etherscan.io/address/0x79716351946d8b61c765b4614461096c3573a665#code) has setPriceQuoteSigner and no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified UUPS implementation behind an EIP-1967 proxy. Storage slot 254 holds the quote signer 0x19d6d5aebeae778586f73786108b04e9910b1ccd, the only address the study's table recovered in this contract's 24 signed calls (blocks 13,978,405 to 15,095,142). Selector 0xff7268e9 (unnamed) is a quote-gated call; the sample transaction was sent by 0x4b33...2ad2, which holds ADMIN_ROLE, UPGRADE_ROLE and WITHDRAW_ROLE at the block. setPriceQuoteSigner (0x7c8b0e6f) is in the dispatcher.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: the selector isValidSignature(bytes32,bytes) 0x1626ba7e is absent from the implementation.
- Ruled out: key-state: the signer is set (slot 254) and has no code at the block.
- Ruled out: fixed gas: the scanner recorded no constant gas for the recovery (ec_gas_const null); not confirmed from bytecode beyond that.

### Questions

- Which role may call setPriceQuoteSigner (0x7c8b0e6f)? The code is unverified; the ADMIN_ROLE constant is in the bytecode and 0x4b339694df393ee9e1a06c422508d31529742ad2 (a live account) holds ADMIN_ROLE at the block, but the gate on that function was not read line by line.
- Whose WBTC is held here (users' or the operator's)? Nothing read shows it.
- Was the signed function used after block 15,095,142? No call in the 90 days to the block is recorded; a log or trace read would settle it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
