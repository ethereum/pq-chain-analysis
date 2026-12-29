---
id: contract-985f3f7d-rotate-signer-before-migrating
format: 2
title: Voucher signers of an NFT marketplace must rotate before taking real code
status: candidate
severity: INFORMATIONAL
justification: A signer's key stops counting once its account takes real code; the operator can approve another
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x985f3f7d918464c135b926791c31438dcc0a1cfe'
  code: bytecode
  code_url: https://etherscan.io/address/0x985f3f7d918464c135b926791c31438dcc0a1cfe#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve a replacement signer before moving the operator's account to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x985f3f7d918464c135b926791c31438dcc0a1cfe'
  has: 600060018787878760405160008152602001604052604051611e6f949392919061285b565b6020604051602081039080840390855afa
  says: the code recovers a signature through the ecrecover precompile (address 1) with all gas forwarded
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x985f3f7d918464c135b926791c31438dcc0a1cfe'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - evidence-1
  - what
- id: no1271b
  selector: '0x985f3f7d918464c135b926791c31438dcc0a1cfe'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is not in the code
  for:
  - evidence-1
  - what
- id: signer-test
  bytecode: '0x985f3f7d918464c135b926791c31438dcc0a1cfe'
  has: 5b905060011515600260008373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff16151514806111a1575082610100016020810190611172919061207f565b73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b
  says: the signer must be flagged in the mapping at slot 2 or equal an address in the voucher, else the call reverts
  for:
  - what
- id: voucher-ok
  call: '0x985f3f7d918464c135b926791c31438dcc0a1cfe'
  data: '0xce5cdd7700000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000300d00000000000000000000000000000000000000000000000000005af3107a40000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000433a7da454d6ceec16f3094d523bd8353eda4e4800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000433a7da454d6ceec16f3094d523bd8353eda4e480000000000000000000000005d5788c0e748542d50be32a12020d881d3bb7578000000000000000000000000000000000000000000000000000000000000005268747470733a2f2f71706f6e6261792e6d7970696e6174612e636c6f75642f697066732f516d566272726e6651734c767a53734e475468614552557864706235567553755178734a4c4c5a6e663443675338000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e54294223c81927f2ed6fb6b0678d116ccb8526bcd1158cf20c7e6cfac4fd9ca21444a09be7222397526da4ac53b42a9ca15d73603309e75b7b1fe6133887e431b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: Insufficient funds to redeem
  says: the 2022 voucher passes the signer test and fails only on payment, so its creator's signature is still accepted
  for:
  - evidence-2
  - what
- id: voucher-bad
  call: '0x985f3f7d918464c135b926791c31438dcc0a1cfe'
  data: '0xce5cdd7700000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000300e00000000000000000000000000000000000000000000000000005af3107a40000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000433a7da454d6ceec16f3094d523bd8353eda4e4800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000433a7da454d6ceec16f3094d523bd8353eda4e480000000000000000000000005d5788c0e748542d50be32a12020d881d3bb7578000000000000000000000000000000000000000000000000000000000000005268747470733a2f2f71706f6e6261792e6d7970696e6174612e636c6f75642f697066732f516d566272726e6651734c767a53734e475468614552557864706235567553755178734a4c4c5a6e663443675338000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e54294223c81927f2ed6fb6b0678d116ccb8526bcd1158cf20c7e6cfac4fd9ca21444a09be7222397526da4ac53b42a9ca15d73603309e75b7b1fe6133887e431b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: Invalid signer
  says: the same voucher with one changed field recovers another signer and is refused as an invalid signer
  for:
  - what
- id: creator-unapproved
  storage: '0x985f3f7d918464c135b926791c31438dcc0a1cfe'
  slot: '0x61f5f43763084148e4416e6bda7d9f9c3aed1902313491f7c57324920752164a'
  is: 0
  says: the creator who signed that voucher is not in the approved mapping, so its signature passes as the creator
  for:
  - evidence-2
  - what
- id: approved-op
  storage: '0x985f3f7d918464c135b926791c31438dcc0a1cfe'
  slot: '0xc328a1040ec31bbfb38662e92be51b03cb43d28688d2efd2f076cf27bdb822e3'
  is: 1
  says: the operator's address is in the approved mapping
  for:
  - evidence-3
  - what
- id: operator
  call: '0x985f3f7d918464c135b926791c31438dcc0a1cfe'
  data: '0x570ca735'
  is: '0x0000000000000000000000008c5d99676e1bd8f2f3b6bcc5edf1e707c0be2fd1'
  says: the operator stored at slot 0 is that address
  for:
  - action
  - evidence-3
  - justification
  - what
- id: opcode
  code: '0x8c5d99676e1bd8f2f3b6bcc5edf1e707c0be2fd1'
  is: empty
  says: the operator is a plain account with no code at the block
  for:
  - action
  - evidence-3
  - what
- id: approve
  bytecode: '0x985f3f7d918464c135b926791c31438dcc0a1cfe'
  has: 5b60008054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16146105a557600080fd5b600073ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff161415610615576040517f08c379a000000000000000000000000000000000000000000000000000000000815260040161060c90612980565b60405180910390fd5b80600260008473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060006101000a81548160ff021916908315150217905550505056
  says: the approval function requires the caller to be the operator in slot 0 and a nonzero address, then writes
    the flag in the mapping at slot 2
  for:
  - action
  - justification
  - what
- id: saletx
  tx: '0xd45426dd7dbfac087df1349216a249bcdf9f3bb5b13995893f3e579fac166652'
  to: '0x985f3f7d918464c135b926791c31438dcc0a1cfe'
  ok: true
  says: a sale of that voucher succeeded in July 2022
  for:
  - evidence-2
- id: opnonce-old
  nonce: '0x8c5d99676e1bd8f2f3b6bcc5edf1e707c0be2fd1'
  at: 24000000
  is: 27
  says: the operator had sent 27 transactions at block 24,000,000
  for:
  - evidence-3
- id: opnonce
  nonce: '0x8c5d99676e1bd8f2f3b6bcc5edf1e707c0be2fd1'
  is: 28
  says: the operator has sent 28 transactions at the block, so it is a live key
  for:
  - evidence-3
- id: bal-operator
  storage: '0x985f3f7d918464c135b926791c31438dcc0a1cfe'
  slot: '0xc25c07550be8f49a21eaad40c1146c1d5e37aecd7ea34f17b33625f76516fc67'
  is: '0x5af3107a4000'
  says: the operator has 0.0001 ETH pending withdrawal in the contract
  for:
  - whose
- id: bal-creator
  storage: '0x985f3f7d918464c135b926791c31438dcc0a1cfe'
  slot: '0xf7e0f76ca367287a121b81428c32ddb9d9e69919f787b075381856cf308b4856'
  is: '0xb5e620f48000'
  says: the creator has 0.0001998 ETH pending withdrawal in the contract
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x985f3f7d918464c135b926791c31438dcc0a1cfe'
  is: 300000000000000
  says: the contract holds 0.0003 ETH, the sum of those balances and a small fee
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified NFT marketplace (same shape as d3045ed5 filed in this review): function ce5cdd77 recovers
    a voucher signer with ecrecover (all gas forwarded, no ERC-1271 selector) and accepts it if approved[signer]
    (slot 2, set by the operator) or it equals the creator named in the voucher; the operator, a plain account with
    nonce 28, is approved and replaces approvals with setSigner; holds about 0.0003 ETH; two uses, both in 2022:
    INFORMATIONAL PQ-17 notice, candidate (unverified, bytecode). Refuter unsure, no sentence false; could not check
    path-closed and callee targets (20+ call opcodes not traced) without source. The creator-signs-own-voucher path
    is a second notice (PQ-21) on this contract, left in ruled-out for the owner, as for d3045ed5; the approved-signer
    list is not enumerable without logs (a question on the card).'
related: []
---

## What happens

This NFT marketplace accepts a sale voucher signed by its creator or by a signer the operator approved. The operator's own key is approved now; the operator can approve another by a direct call. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [The contract](https://etherscan.io/address/0x985f3f7d918464c135b926791c31438dcc0a1cfe#code) recovers each voucher signature with ecrecover and has no ERC-1271 path.
- [A 2022 sale](https://etherscan.io/tx/0xd45426dd7dbfac087df1349216a249bcdf9f3bb5b13995893f3e579fac166652) sold a voucher signed by its creator, not an approved signer; it still passes the signer test.
- [The operator](https://etherscan.io/address/0x8c5d99676e1bd8f2f3b6bcc5edf1e707c0be2fd1) is approved, is a plain account with no code, and sent a transaction after block 24,000,000.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. Function ce5cdd77(voucher, signature) hashes the voucher (EIP-712 style struct), recovers the signer through ecrecover (STATICCALL to address 1 with all gas, OpenZeppelin-style tryRecover, no ERC-1271 or code-size branch), then requires approved[signer] (mapping at slot 2) or signer == the creator address inside the voucher (word at offset 0x100), else reverts 'Invalid signer'. After that it requires msg.value >= price and caller != creator, mints through the NFT contract named in the voucher, and credits pending balances (slot 6) that holders withdraw with a direct call. Function 31cb6105(address,bool) sets approved[address]; it requires caller == slot 0, the operator, which changeOperator (06394c9b) can replace, again only by the operator. Slot 0 is 0x8c5d... (no code), approved[operator] is true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: selectors 0x1626ba7e and 0x20c13b0b are absent; the only recovery is the ecrecover STATICCALL (check ecdsa).
- Ruled out: Fixed gas (PQ-14): the STATICCALL is preceded by GAS, so all remaining gas is forwarded; nothing below 6,100 is fixed.
- Ruled out: Same issue by another path: a creator whose voucher is signed by its own key (not approved) is a second notice on this contract, entry by own signature (PQ-21); the reader may add it as its own card.
- Ruled out: State: study tables list 0 calls in 90 days and two recoveries in 2022; the contract is not paused, the operator is live (nonce 27 at block 24,000,000, 28 at the block), so the contract is dormant but can restart.
- Ruled out: Funds: pending balances sit in a mapping read by a direct withdraw call, so migrating a signer locks no funds here.

### Questions

- Which other signers the operator approved: the approval mapping has no getter and only event logs list them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: the signer setter (selector 0x31cb6105) is gated to the stored operator (slot 0), a live account (nonce 28), already documented; the mechanical pass's probed call (0xce5cdd77) is the signed voucher-redemption function, not the setter. Holds.
