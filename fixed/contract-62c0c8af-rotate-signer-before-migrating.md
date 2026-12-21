---
id: contract-62c0c8af-rotate-signer-before-migrating
format: 2
title: Item shop quote signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Quotes keep working until the signer account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x62c0c8af3f8fb504c38cacc184b634cc27c00001'
  code: bytecode
  code_url: https://etherscan.io/address/0x62c0c8af3f8fb504c38cacc184b634cc27c00001#code
  copies: 3
  family: c70338d483151deb314b5098debfc534
  upgradeable: 'no'
  admin: '0x01226ce9ed4c29963e413ea4db64b9d28ed6842a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Call setQuoteSigner with a new key before the current quote signer's account takes real code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x62c0c8af3f8fb504c38cacc184b634cc27c00001'
  has: 019060a0016020604051602081039080840390855afa1580
  says: the code makes a staticcall with all gas forwarded to a precompile to recover the signer
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x62c0c8af3f8fb504c38cacc184b634cc27c00001'
  has: 01549091506001600160a01b038083169116146105
  says: the recovered address is compared with the address in storage slot 1
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x62c0c8af3f8fb504c38cacc184b634cc27c00001'
  fn: quoteSigner()(address)
  is: '0x9eF7c039234fF043C2a32253a379B30235e55c4F'
  says: slot 1 is the quote signer
  for:
  - evidence-1
  - justification
  - what
- id: signercode
  code: '0x9ef7c039234ff043c2a32253a379b30235e55c4f'
  is: empty
  says: the quote signer is a plain account at the block
  for:
  - what
- id: purchase
  bytecode: '0x62c0c8af3f8fb504c38cacc184b634cc27c00001'
  has: 63e2ac9349
  says: the dispatcher has the signed purchase selector 0xe2ac9349
  for:
  - what
- id: owner
  call: '0x62c0c8af3f8fb504c38cacc184b634cc27c00001'
  fn: owner()(address)
  is: '0x01226ce9Ed4c29963e413EA4Db64B9D28ED6842A'
  says: the owner is this address
  for:
  - action
  - justification
  - what
- id: setter
  call: '0x62c0c8af3f8fb504c38cacc184b634cc27c00001'
  fn: setQuoteSigner(address)()
  args:
  - '0x9eF7c039234fF043C2a32253a379B30235e55c4F'
  from: '0x01226ce9Ed4c29963e413EA4Db64B9D28ED6842A'
  is: ''
  says: the owner can call setQuoteSigner without reverting
  for:
  - action
  - justification
  - what
- id: nosetter
  call: '0x62c0c8af3f8fb504c38cacc184b634cc27c00001'
  fn: setQuoteSigner(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0x82b42900'
  says: another caller is refused
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-62c0c8af, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Item shop: the signed purchase needs the stored quote signer, which the owner replaces with setQuoteSigner
    (unverified code, bytecode evidence, candidate). PQ-17 INFORMATIONAL, was LOW. Refuter agreed, reviewer accepted;
    no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show ecrecover staticcall compared with slot 1 quoteSigner (plain account), owner-only setQuoteSigner (non-owner reverts), so PQ-17 rotate-before-migrating INFORMATIONAL holds."
  claims: "a1f50a07bf4c6920bdf089887d3db43b3e8ebf068bface71e6eb1cfad35e97cc"
related: []
---

## What happens

The shop checks an ECDSA signature on each purchase against one stored quote signer. If that signer's account takes real code, its quotes stop counting; an EIP-7702 delegation keeps working. The owner can replace the signer with setQuoteSigner.

## Evidence

- [Bytecode](https://etherscan.io/address/0x62c0c8af3f8fb504c38cacc184b634cc27c00001#code) recovers the signer with the ecrecover precompile and requires it to equal the stored quote signer.

## Reviewer notes

### Mechanism

The purchase function (selector 0xe2ac9349) hashes chain id, this address, the caller and the item data, recovers the signer with a staticcall to precompile 1 (OpenZeppelin-style ECDSA, 65-byte signatures only, no ERC-1271 branch) and reverts unless the result equals storage slot 1 (quoteSigner). setQuoteSigner (0x56ce180a) is owner-only (slot 0). Read from bytecode; the code is not verified.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271 path: the disassembled recovery has no code-size branch and no second signature check.
- Ruled out: Direct purchase without a signature: the other state-changing selectors are the owner-only item setter, setTreasury and transferOwnership; not shown beyond that read of the dispatcher.
- Ruled out: Holdings: the contract holds 0 ETH and 0 TATSU at the block; I did not list other tokens, so no claim is made that it holds nothing else.
- Ruled out: Fixed-gas or gas-limit issue: the recovery forwards all gas, so no PQ-14 card here.

### Questions

- Who holds the quote signer key (0x9ef7c039...), and has any purchase been made yet? The latest traced calls are owner setup calls with no recoveries.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
