---
id: contract-85bac54a-rotate-signer-before-migrating
format: 2
title: Fee-collection signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signed fee collection stops if the signer's account takes real code; the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x85bac54a46f98521d688e6677df97568d5d71ed5'
  code: bytecode
  code_url: https://etherscan.io/address/0x85bac54a46f98521d688e6677df97568d5d71ed5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xec3016a2c615e4fbe7a13850ce20e0ea8be55100'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Replace the stored signer with the owner-only setter before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: sigfn
  bytecode: '0x85bac54a46f98521d688e6677df97568d5d71ed5'
  has: 630faa936d
  says: the dispatcher routes the signed fee-collection selector 0x0faa936d
  for:
  - what
- id: ecrec
  bytecode: '0x85bac54a46f98521d688e6677df97568d5d71ed5'
  has: 60019060a0016020604051602081039080840390855afa
  says: a staticcall to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x85bac54a46f98521d688e6677df97568d5d71ed5'
  has: 6010549091506001600160a01b038083169116146121be5760405162461bcd60e51b8152602060048201526011602482015270496e76616c6964207369676e617475726560
  says: the recovered address is compared with storage slot 16, else the call reverts with 'Invalid signature'
  for:
  - evidence-1
  - justification
  - what
- id: slot16
  storage: '0x85bac54a46f98521d688e6677df97568d5d71ed5'
  slot: '0x10'
  is: '0x000000000000000000000000d18214fc7d2a7f99254071bdca8845f9fbd786de'
  says: the stored signer is 0xd18214fc7d2a7f99254071bdca8845f9fbd786de
  for:
  - evidence-1
  - justification
  - what
- id: signer-code
  code: '0xd18214fc7d2a7f99254071bdca8845f9fbd786de'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: no1271
  bytecode: '0x85bac54a46f98521d688e6677df97568d5d71ed5'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - what
- id: setter
  bytecode: '0x85bac54a46f98521d688e6677df97568d5d71ed5'
  has: 5b600e80546001600160a01b039485166001600160a01b0319918216179091556010805493851693821693909317909255
  says: the setter writes its arguments to slots 14, 16 and 15
  for:
  - action
  - justification
- id: setter-owner
  call: '0x85bac54a46f98521d688e6677df97568d5d71ed5'
  data: '0xb0c84fda000000000000000000000000d919a4a022555f3431f7abcb50f4380c187c29d8000000000000000000000000d18214fc7d2a7f99254071bdca8845f9fbd786de00000000000000000000000075656235bf949211354a62ef3a5df436df7564ac'
  from: '0xec3016a2c615e4fbe7a13850ce20e0ea8be55100'
  is: 0x
  says: the owner can call the setter
  for:
  - action
  - justification
- id: setter-other
  call: '0x85bac54a46f98521d688e6677df97568d5d71ed5'
  data: '0xb0c84fda000000000000000000000000d919a4a022555f3431f7abcb50f4380c187c29d8000000000000000000000000d18214fc7d2a7f99254071bdca8845f9fbd786de00000000000000000000000075656235bf949211354a62ef3a5df436df7564ac'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused
  for:
  - action
  - justification
- id: owner
  call: '0x85bac54a46f98521d688e6677df97568d5d71ed5'
  fn: owner()(address)
  is: '0xec3016a2c615e4fbe7a13850ce20e0ea8be55100'
  says: the owner at the block
  for:
  - action
- id: owner-nonce
  nonce: '0xec3016a2c615e4fbe7a13850ce20e0ea8be55100'
  is: 43
  says: the owner is a live account
  for:
  - notes
- id: tx
  tx: '0x8968bb71d2ed547136e4a7e46eb9e98af9f1e4424a50342e9935b3658d2838e0'
  to: '0x85bac54a46f98521d688e6677df97568d5d71ed5'
  ok: true
  says: a real call of the signed function that succeeded
  for:
  - evidence-2
  - what
- id: txlog
  logs: '0x85bac54a46f98521d688e6677df97568d5d71ed5'
  topic: '0x97ec513e3f974a3d243c860ff796462745bc8e5ba9e7ae76df2914894eb6c4e4'
  from: 24501367
  to: 24501367
  has: dca41091f2cf8aebcf6d51fb5b714b931b61e799
  says: the contract's event in that transaction names the token and the caller
  for:
  - evidence-2
- id: collect
  logs: '0xc36442b4a4522e871399cd717abdd847ab11fe88'
  topic: '0x40d0efd1a53d60ecbf40971b9daf7dc90178c3aadc7aab1765632738fa8b8f01'
  from: 24501367
  to: 24501367
  has: 85bac54a46f98521d688e6677df97568d5d71ed5
  says: in that transaction the Uniswap V3 position manager collected fees to this contract
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-85bac54a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified fee collector (bytecode, decompile as a lead): selector 0x0faa936d collects a launched
    token''s Uniswap fees for a caller bringing a signature from the signer in slot 16, recovered with all-gas ecrecover,
    no ERC-1271 path; the owner-only setter 0xb0c84fda replaces that signer, and the owner 0xec30 is live (EIP-7702
    delegated). The old note''s claim that the signer is the owner was wrong: the signer 0xd18214 is a separate
    codeless key. A signer moving to real code is a migration notice: PQ-17, INFORMATIONAL, rotate first. Refuter
    agreed on every part. Candidate: bytecode evidence, whose fees open. No corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode compares the all-gas ecrecover result with slot 16 (signer 0xd18214, codeless), no ERC-1271 selector in any form; owner-only setter 0xb0c84fda passes for the live owner and refuses others"
  claims: "964ad12359422940d73746ef6084ffc007550e68c79eb0d9a7bd829218ac075d"
related: []
---

## What happens

This contract collects a launched token's Uniswap fees when a caller brings a signature from one stored signer address. If that signer's account takes real code, its signatures stop matching and the signed collection fails; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x85bac54a46f98521d688e6677df97568d5d71ed5#code) recovers the signer with ecrecover and reverts with "Invalid signature" unless it equals the stored signer.
- A [real collection](https://etherscan.io/tx/0x8968bb71d2ed547136e4a7e46eb9e98af9f1e4424a50342e9935b3658d2838e0) went through this signed function; the contract's event names the token and the caller.

## Reviewer notes

### Mechanism

Selector 0x0faa936d(address token, bytes signature) hashes the token with msg.sender, wraps it in the Ethereum Signed Message prefix, recovers the signer through the ecrecover precompile with all remaining gas (no fixed gas amount), and compares it with the address in storage slot 16; a mismatch reverts with 'Invalid signature'. It then collects the token's Uniswap V3 position fees through the position manager, unwraps WETH and emits an event naming the token and the caller. Selector 0xb0c84fda(address,address,address), guarded by the owner check, writes its first argument to slot 14, its second to slot 16 (the signer) and its third to slot 15. At the block the owner is 0xec3016a2c615e4fbe7a13850ce20e0ea8be55100, an account with 43 transactions and an EIP-7702 delegation, so owner-only calls (checked against msg.sender, not ecrecover) still work. The signer 0xd18214fc7d2a7f99254071bdca8845f9fbd786de has no code and has never sent a transaction; it is the address the 17 known recoveries returned.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code does not contain the selector 0x1626ba7e.
- Ruled out: a fixed gas amount for the recovery: the precompile call at 0x2d0b passes GAS, all remaining gas.
- Ruled out: the earlier note that the signer is the owner: the owner (slot 0) and the signer (slot 16) are different addresses.
- Ruled out: a closed path: the signer slot is set and the owner can replace it; the latest known recovery was at block 24,636,999.
- Ruled out: a second path for shared-fee tokens: the decompiled owner-gated sharedCreatorCollectFees appears to collect without a signature; not relied on in the card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
