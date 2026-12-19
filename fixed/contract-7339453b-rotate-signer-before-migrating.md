---
id: contract-7339453b-rotate-signer-before-migrating
format: 2
title: NFTrade party NFT claim signers must add a new key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop when the signer keys take real code; the live owner can add a new signer key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7339453b0c6947f33f95278a2589dab317612254'
  code: bytecode
  code_url: https://etherscan.io/address/0x7339453b0c6947f33f95278a2589dab317612254#code
  copies: 1
  upgradeable: 'no'
  admin: '0x40c26c6cd7092904c327bd7449dd6e7c7ccf9c43'
value:
  usd: 3970
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer key with addSigners before the current signer accounts move to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x7339453b0c6947f33f95278a2589dab317612254'
  fn: name()(string)
  is: NFTrade Breakpoint Party
  says: the token's name
  for:
  - what
- id: claim-tx
  tx: '0xe8b221b0ff460ddb19eb4d57177ad5a2df9d3721b9b93c54ab39a489d21cef1b'
  to: '0x7339453b0c6947f33f95278a2589dab317612254'
  ok: true
  says: a signed claim to this contract succeeded
  for:
  - evidence-1
  - justification
  - what
- id: signer1
  storage: '0x7339453b0c6947f33f95278a2589dab317612254'
  slot: '0xc8186a8a9190a354d8a0433abbd7093cceb2574bb79bb68402d3de832377b2dd'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x3b95e075… is on the signer list (mapping at slot 15)
  for:
  - justification
  - what
- id: signer2
  storage: '0x7339453b0c6947f33f95278a2589dab317612254'
  slot: '0x5303b3c01b791681e13fb0f5d8c076dc91bb759e5812e90560e9a5db68e31373'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x3c5a1d92… is on the signer list (mapping at slot 15)
  for:
  - evidence-1
  - what
- id: addsigners
  selector: '0x7339453b0c6947f33f95278a2589dab317612254'
  fn: addSigners(address[])
  says: addSigners is in the code
  for:
  - action
  - justification
- id: owner
  call: '0x7339453b0c6947f33f95278a2589dab317612254'
  fn: owner()(address)
  is: '0x40c26c6cd7092904c327bd7449dd6e7c7ccf9c43'
  says: the owner at the block
  for:
  - action
  - justification
  - whose
- id: owner-live
  nonce: '0x40c26c6cd7092904c327bd7449dd6e7c7ccf9c43'
  min: 368
  says: the owner has sent transactions
  for:
  - action
  - justification
- id: sale-live
  call: '0x7339453b0c6947f33f95278a2589dab317612254'
  fn: saleLive()(bool)
  is: 'true'
  says: the sale is on at the block
  for:
  - what
- id: withdraw
  selector: '0x7339453b0c6947f33f95278a2589dab317612254'
  fn: withdrawFunds()
  says: withdrawFunds is in the code
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7339453b0c6947f33f95278a2589dab317612254'
  is: '2200000000000000000'
  says: the contract holds 2.2 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7339453b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFTrade Breakpoint Party claim contract (unverified): a free claim with a signed code checks
    the ECDSA signer list (no ERC-1271, recovery with all gas); the live owner can add signers (no removal). Sale
    on (36 of 150 sold; buying without a code costs 0.1 ETH); dormant (no calls in 90 days). The 2.2 ETH is the
    owner''s (owner-only withdrawFunds). Re-rated from LOW to INFORMATIONAL PQ-17. Stays a candidate (bytecode only).
    The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims are backed: both signers are on the slot-15 list, the claim path recovers a signer with no ERC-1271 fallback (no 0x1626ba7e selector), and the live EOA owner has addSigners. PQ-17 INFORMATIONAL with liveness impact and a rotate action follows the rules."
  claims: "bff3d46ebcae32378e48034f05714f17ada30db6cda53d2378cb177cc7b2bd21"
related: []
---

## What happens

This NFTrade Breakpoint Party NFT lets accounts claim tokens with a signature from a key on its stored signer list. If a signer account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. The sale is on, but nothing called the contract in the 90 days to the block.

## Evidence

- [A claim](https://etherscan.io/tx/0xe8b221b0ff460ddb19eb4d57177ad5a2df9d3721b9b93c54ab39a489d21cef1b) passes a signature that the contract recovers and checks against its signer list.

## Reviewer notes

### Mechanism

Unverified code, read from a decompile. The claim used in the cited transaction (selector 0x90e3f041) takes recipients and a signed message; an internal check (selector 0x5a2ea928 in the decompile) recovers the signer with OpenZeppelin ECDSA (precompile called with all remaining gas: GAS STATICCALL) and returns the value of a mapping at storage slot 15 for the recovered address, after a used-hash mapping at slot 16. addSigners(address[]) (0xe8906a2d) is owner-only and sets slot-15 entries to true. No remove function was seen. The owner, 0x40c26c6c…, has no code and nonce 368. Two addresses are signers at the block: 0x3b95e075… (recovered 13 times in November 2021) and 0x3c5a1d92… withdrawFunds is owner-only and sends the contract's ETH (2.2 ETH, sale proceeds) to the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the decompiled check has none; it compares the recovered address with the signer mapping only.
- Ruled out: a fixed gas amount for the recovery: the only STATICCALL is preceded by GAS (forwards all gas).
- Ruled out: path closed: saleLive() is true and the owner is an account without code that has sent transactions, so the owner can add signers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
