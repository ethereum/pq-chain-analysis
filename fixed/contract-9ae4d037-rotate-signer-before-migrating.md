---
id: contract-9ae4d037-rotate-signer-before-migrating
format: 2
title: Quote signer key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the quote signer's account takes real code; the owner can then set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821'
  code: bytecode
  code_url: https://etherscan.io/address/0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821#code
  copies: 1
  admin: '0x44b676f425a8eb613ab8803679eefde9e42bf0f8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Have the owner replace the quote signer with setQuoteSigner before that signer's account takes real code.
evidence_level: bytecode
checks:
- id: signer-slot
  storage: '0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821'
  slot: '4'
  is: '0x000000000000000000000000bc06a2d00de7c4830f03727ef280dbf2d8e10630'
  says: slot 4 holds the stored quote signer
  for:
  - evidence-1
  - what
- id: signer-getter
  call: '0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821'
  fn: quoteSigner()(address)
  is: '0xbc06a2d00de7c4830f03727ef280dbf2d8e10630'
  says: the public getter returns the same quote signer
  for:
  - evidence-2
- id: signer-code
  code: '0xbc06a2d00de7c4830f03727ef280dbf2d8e10630'
  is: empty
  says: the quote signer has no code
  for:
  - notes
- id: signer-nonce
  nonce: '0xbc06a2d00de7c4830f03727ef280dbf2d8e10630'
  is: 0
  says: the quote signer key has never sent a transaction
  for:
  - notes
- id: owner-is
  call: '0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821'
  fn: owner()(address)
  is: '0x44b676f425a8eb613ab8803679eefde9e42bf0f8'
  says: the owner at the block
  for:
  - notes
- id: owner-slot
  storage: '0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821'
  slot: '0'
  is: '0x00000000000000000000000044b676f425a8eb613ab8803679eefde9e42bf0f8'
  says: the owner sits in slot 0, where the guard reads it
  for:
  - notes
- id: owner-code
  code: '0x44b676f425a8eb613ab8803679eefde9e42bf0f8'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x44b676f425a8eb613ab8803679eefde9e42bf0f8'
  is: 16
  says: the owner has sent sixteen transactions
  for:
  - notes
- id: setter-sel
  selector: '0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821'
  fn: setQuoteSigner(address)
  says: the code has setQuoteSigner
  for:
  - action
- id: setter-write
  bytecode: '0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821'
  has: 6001600160a01b03191617600455
  says: the setter keeps the slot's high bits and writes the new signer into slot 4
  for:
  - action
  - what
- id: setter-guard
  bytecode: '0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821'
  has: 5f546001600160a01b03163303
  says: the owner guard loads slot 0, masks it and compares it with the caller
  for:
  - notes
- id: rotate-owner-ok
  call: '0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821'
  data: '0x56ce180a00000000000000000000000000000000000000000000000000000000000beef0'
  from: '0x44b676f425a8eb613ab8803679eefde9e42bf0f8'
  is: 0x
  says: the owner can call setQuoteSigner at the block
  for:
  - action
  - justification
  - what
- id: rotate-other
  call: '0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821'
  data: '0x56ce180a00000000000000000000000000000000000000000000000000000000000beef0'
  from: '0x1a2f0c3aec1137a67bcef58087cf767b7ffed8fa'
  reverts_with: '0x118cdaa7'
  says: another caller is refused with OwnableUnauthorizedAccount
  for:
  - notes
- id: ecdsa-sbound
  bytecode: '0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821'
  has: fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the OpenZeppelin-style ECDSA s-value bound is in the code
  for:
  - justification
  - what
- id: ecdsa-call
  bytecode: '0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821'
  has: 60015afa
  says: the recovery calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: eip712
  bytecode: '0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821'
  has: 61190160f01b8352
  says: the digest is prefixed with the EIP-712 0x1901 marker
  for:
  - notes
- id: domain
  bytecode: '0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821'
  has: 6363302041756374696f6e73
  says: the signing domain name is 'cc0 Auctions'
  for:
  - what
- id: deadline
  bytecode: '0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821'
  has: 64ffffffffff42911610
  says: the signed path compares a uint40 deadline with the block timestamp
  for:
  - notes
- id: quote-expired
  bytecode: '0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821'
  has: 638727a7f960e01b5f5260045ffd
  says: an expired quote reverts with a dedicated error
  for:
  - notes
- id: signer-cmp
  bytecode: '0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821'
  has: 6004546001600160a01b0316
  says: the signed path loads the stored signer from slot 4 and masks it as an address
  for:
  - evidence-1
  - justification
- id: cmp-eq
  bytecode: '0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821'
  has: 5b6001600160a01b03161415
  says: beside it, two masked addresses are compared and a failed comparison branches
  for:
  - notes
- id: quote-invalid
  bytecode: '0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821'
  has: 6302f7924560e51b5f5260045ffd
  says: the failing branch reverts with a dedicated custom error
  for:
  - notes
- id: erc1271-absent
  bytecode: '0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821'
  has: 1626ba7e
  absent: true
  says: the code never calls ERC-1271 isValidSignature
  for:
  - what
- id: lot-event
  bytecode: '0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821'
  has: e54e1f810570f2b9e608f7a518996c3297441297735fc776657b8f02f9fd9d21
  says: the code holds an event topic that signature databases name LotCleared(uint256,address)
  for:
  - what
- id: qsignerset-event
  bytecode: '0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821'
  has: 66c4f1ffecc712ebbbcf37761827c29eb4d97d98772982815c16e37bbb2e2a17
  says: the setter emits an event that signature databases name QuoteSignerSet(address,address)
  for:
  - notes
- id: counter-zero
  storage: '0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821'
  slot: '5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: slot 5, which one signed path increments, reads zero
  for:
  - notes
- id: tx-rotate-1
  tx: '0x7eb86076ed6f808f83a0ab21637aa3e88b030ec6c017c6930afc445b87c385db'
  to: '0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821'
  ok: true
  says: the owner's latest setQuoteSigner transaction, which set the current signer
  for:
  - evidence-2
- id: tx-rotate-2
  tx: '0xe8a0650a603524205579ddce7eb792b9b0b50b3ce1e122c5b5b1d49d69c114a3'
  to: '0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821'
  ok: true
  says: the owner's first setQuoteSigner transaction, which set the signer to the owner itself
  for:
  - evidence-2
- id: tx-accept
  tx: '0xde18e6c22fc33e18d0f5d4fda7d872a44b36b566d20c8492c2cf2a3530b3aaea'
  to: '0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821'
  ok: true
  says: the current owner's acceptOwnership transaction
  for:
  - notes
- id: tx-handover
  tx: '0xeeb611892ebe4aa83c3bd042df3ffc8bcb07dde9104e253dabd5d375a21d3d54'
  to: '0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821'
  ok: true
  says: the deployer's transferOwnership transaction to the current owner
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9ae4d037, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified order-quote contract (bytecode evidence, card stays a candidate; matching TransitStation
    reference design): the signed order path verifies each quote with an inline all-gas ecrecover compared against
    the stored quote signer in slot 4 (set by the owner''s two setQuoteSigner transactions on 2026-10-22, the second
    installing the current signer — an EOA that has never sent a transaction), with the QuoteInvalid revert and
    no ERC-1271 selector in 16,499 runtime bytes; the one outside contract consulted (a patron-edition registry)
    never verifies signatures. Re-rated LOW to INFORMATIONAL: PQ-17 migration notice — the signed path reverts once
    the signer''s account takes real code (recovery returns nothing), until the owner sets a new signer; an EIP-7702
    delegation keeps working. Fresh deployment (2026-09-20): the five 90-day transactions are deployment, ownership
    handover and the two signer rotations; the order counter reads zero, so no observed on-chain use, which the
    card states. Open questions kept: who holds the signer key and who operates the project (no check can show it).
    The author flagged the recovery-to-compare operand link as resting on bytecode artifacts and the reference design;
    the refuter independently disassembled and confirmed the single recovery site and the signer comparison. Author
    and refuter agree (12 re-run checks); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok: slot-4 signer is a live code-less key; owner-gated setQuoteSigner works at the block; no 1626ba7e/20c13b0b in code; one slot-4 writer; no other card filed."
  claims: "7755af9bd2d2167c4050aaa9fce278932035099fbd48c8c099f30bb2fce3698f"
related: []
---

## What happens

The contract takes signed order quotes for its 'cc0 Auctions' flow and stores one trusted quote signer; only the owner can replace that key. If that signer's account takes real code, its signatures stop recovering until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [The contract's code](https://etherscan.io/address/0x9ae4d037da1052cd9f34c180ffbdd251b5b3f821#code) recovers each signature with the ecrecover precompile and checks it against the stored signer.
- [The owner set a new quote signer on 2026-10-22](https://etherscan.io/tx/0x7eb86076ed6f808f83a0ab21637aa3e88b030ec6c017c6930afc445b87c385db), the second of two rotations that day.

## Reviewer notes

### Mechanism

setQuoteSigner(address) passes an OpenZeppelin-style owner guard (it loads the owner from slot 0 and reverts with OwnableUnauthorizedAccount otherwise), requires a non-zero argument and writes the new address into the low 160 bits of slot 4. quoteSigner() returns slot 4 and the setter is its only writer. The signed path parses the quote (address, uint64, uint40 fields), reverts when the deadline passed, hashes the terms over the EIP-712 domain 'cc0 Auctions' v1 (the 0x1901 prefix is in the code) and recovers OpenZeppelin-style: the s-value bound is present and the precompile at 0x01 gets all remaining gas. It then loads slot 4, masks it as an address and compares two masked addresses, branching to a dedicated custom error (0x5ef248a0) on failure; a digest-used mapping guards replays, the accepted order is stored and a counter increments. At the block the owner is 0x44b676f425a8eb613ab8803679eefde9e42bf0f8 (an EOA, nonce 16, no code) and the signer is 0xbc06a2d00de7c4830f03727ef280dbf2d8e10630 (an EOA, no code, nonce 0). Under EIP-8151 the recovery returns nothing for an account with real code, so the path reverts until the owner sets another signer; a 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Fixed gas below 6,100: the recovery calls the precompile with all remaining gas, and no transaction of this address is in the replay record, so nothing fails under the change by itself.
- Ruled out: ERC-1271 for signers with code: neither selector 0x1626ba7e nor 0x20c13b0b appears in the code.
- Ruled out: A caller check instead of a signature check: the comparison region has no CALLER; the slot 4 signer is compared as a masked address beside the recovery and the error revert.
- Ruled out: Signed-path use already: the 90-day read's five transactions are the deployment (2026-09-20), the ownership handover and acceptance and the two rotations (2026-10-22); the latest traced transactions recovered no signer and counter slot 5 reads zero.
- Ruled out: A proxy or unused implementation: the address runs its own 16,499-byte code with its owner in slot 0 and its signer in slot 4, the scan found no delegatecall and nothing points here.
- Ruled out: A path closed for good: the gate is the stored signer, which the owner set last on 2026-10-22 and can set again.

### Questions

- Who operates this contract: the deployer and owner are plain keys (0xa1ab6eb729c08b774798418b95d9c00d6ec73527, 0x44b676f425a8eb613ab8803679eefde9e42bf0f8) and no source names the project, so facts.project stays empty.
- Who holds the quote signer key 0xbc06a2d00de7c4830f03727ef280dbf2d8e10630, a key that has never sent a transaction?
- Which function is the signed entry point: the code is unverified and no signature database names it; a reader with logs can answer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
