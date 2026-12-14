---
id: contract-38c8f07d-rotate-signer-before-migrating
format: 2
title: Purchase quotes rest on a signer key a Safe owner can replace
status: candidate
severity: INFORMATIONAL
justification: Signed purchases work until the quote signer takes real code; the owner Safe can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38c8f07d7b4594d2c6ae20517e5b4bc9edc33a72'
  code: bytecode
  code_url: https://etherscan.io/address/0x38c8f07d7b4594d2c6ae20517e5b4bc9edc33a72#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf10bdb5c58f6502ec68bd1089bc669ef34c8ddee'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Replace the quote signer with setQuoteSigner, from the owner Safe, before that signer's account takes real
  code.
evidence_level: bytecode
checks:
- id: buy
  bytecode: '0x38c8f07d7b4594d2c6ae20517e5b4bc9edc33a72'
  has: 63a741ff3b146102da57
  says: the code dispatches selector 0xa741ff3b to a function body
  for:
  - what
- id: body
  bytecode: '0x38c8f07d7b4594d2c6ae20517e5b4bc9edc33a72'
  has: 5b6101956102e83660046113c3565b6107f9565b
  says: the dispatched function decodes its arguments and runs the body at 0x7f9
  for:
  - what
- id: quotesel
  selector: '0x38c8f07d7b4594d2c6ae20517e5b4bc9edc33a72'
  fn: quoteDigest(address,uint256,uint64)
  says: the contract has a quote digest function over an address, a quantity and a deadline
  for:
  - what
- id: quote
  call: '0x38c8f07d7b4594d2c6ae20517e5b4bc9edc33a72'
  fn: quoteDigest(address,uint256,uint64)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '99999999999'
  is: '0x6f38c972b9233576987e7f59c4cf03dd80b32f0d6a0ccce1d54a73ad989245a7'
  says: the quote digest is computed on chain from those three values
  for:
  - what
- id: digest
  bytecode: '0x38c8f07d7b4594d2c6ae20517e5b4bc9edc33a72'
  has: 60006108ff338787610c93565b
  says: the purchase body computes a digest from the caller and its arguments
  for:
  - what
- id: ecdsa
  bytecode: '0x38c8f07d7b4594d2c6ae20517e5b4bc9edc33a72'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: the code recovers with OpenZeppelin ECDSA (its invalid signature error text is present)
  for:
  - what
- id: match
  bytecode: '0x38c8f07d7b4594d2c6ae20517e5b4bc9edc33a72'
  has: 5b600354604080516020601f87018190048102820181019092528581526001600160a01b03909216916109b391879087908190840183828082843760009201919091525061068f9250869150610f339050565b6001600160a01b031614610a01
  says: the purchase body requires the recovered signer to equal slot 3
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x38c8f07d7b4594d2c6ae20517e5b4bc9edc33a72'
  fn: quoteSigner()(address)
  is: '0x6df4132b066974d5C52cc9Ce880524b23915178D'
  says: the stored quote signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: slot3
  storage: '0x38c8f07d7b4594d2c6ae20517e5b4bc9edc33a72'
  slot: '0x3'
  is: '0x0000000000000000000000006df4132b066974d5c52cc9ce880524b23915178d'
  says: slot 3 holds that same signer address
  for:
  - what
- id: signercode
  code: '0x6df4132b066974d5c52cc9ce880524b23915178d'
  is: empty
  says: the signer account has no code
  for:
  - evidence-1
  - justification
  - what
- id: signernonce
  nonce: '0x6df4132b066974d5c52cc9ce880524b23915178d'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
- id: paused
  call: '0x38c8f07d7b4594d2c6ae20517e5b4bc9edc33a72'
  fn: paused()(bool)
  is: false
  says: the pause flag is off
  for:
  - what
- id: slot5
  storage: '0x38c8f07d7b4594d2c6ae20517e5b4bc9edc33a72'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: slot 5, the pause flag the purchase body reads, is zero
  for:
  - what
- id: pausecheck
  bytecode: '0x38c8f07d7b4594d2c6ae20517e5b4bc9edc33a72'
  has: 5b610801610e76565b60055460ff161561084257
  says: the purchase body reverts when the byte in slot 5 is set
  for:
  - what
- id: deadline
  bytecode: '0x38c8f07d7b4594d2c6ae20517e5b4bc9edc33a72'
  has: 5b8267ffffffffffffffff164211156108
  says: the purchase body reverts when the block time is past the quote's deadline
  for:
  - notes
- id: price
  bytecode: '0x38c8f07d7b4594d2c6ae20517e5b4bc9edc33a72'
  has: 6000846004546108ad91906114b8565b90508034146108f2
  says: the purchase body requires the payment to equal the stored price times the quantity
  for:
  - what
- id: priceread
  call: '0x38c8f07d7b4594d2c6ae20517e5b4bc9edc33a72'
  fn: priceWei()(uint256)
  is: '4000000000000000'
  says: the price is set to 0.004 ETH
  for:
  - what
- id: used
  bytecode: '0x38c8f07d7b4594d2c6ae20517e5b4bc9edc33a72'
  has: 60008181526006602052604090205490915060ff16156109
  says: the purchase body reverts when that authorization is already marked used
  for:
  - notes
- id: setter
  selector: '0x38c8f07d7b4594d2c6ae20517e5b4bc9edc33a72'
  fn: setQuoteSigner(address)
  says: setQuoteSigner is in the code
  for:
  - notes
- id: setterbody
  bytecode: '0x38c8f07d7b4594d2c6ae20517e5b4bc9edc33a72'
  has: 5b6104a2610e1c565b6001600160a01b0381166104ee57
  says: setQuoteSigner runs the owner check, then rejects the zero address
  for:
  - action
  - justification
  - what
- id: setterstore
  bytecode: '0x38c8f07d7b4594d2c6ae20517e5b4bc9edc33a72'
  has: 600380546001600160a01b0319166001600160a01b038316908117909155
  says: setQuoteSigner writes the new address into slot 3, the slot the purchase body reads
  for:
  - action
  - justification
  - what
- id: guard
  call: '0x38c8f07d7b4594d2c6ae20517e5b4bc9edc33a72'
  fn: setQuoteSigner(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can call setQuoteSigner
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x38c8f07d7b4594d2c6ae20517e5b4bc9edc33a72'
  fn: owner()(address)
  is: '0xF10BdB5C58F6502Ec68BD1089BC669Ef34C8DdEe'
  says: the owner is this address
  for:
  - action
  - justification
  - what
- id: safe
  call: '0xf10bdb5c58f6502ec68bd1089bc669ef34c8ddee'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs 2 signatures
  for:
  - action
  - justification
  - what
- id: safeowners
  call: '0xf10bdb5c58f6502ec68bd1089bc669ef34c8ddee'
  fn: getOwners()(address[])
  is:
  - '0x661722ddFB0e38b5394832812CFd9ef0388c904e'
  - '0xCC163EfCf6e082E6e78b1487dcbD3bE1D5b7ccAc'
  says: the Safe has two owners
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-38c8f07d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-84, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-17): a signed quote is checked against a stored quote
    signer the owner (a 2-of-2 Safe) replaces with setQuoteSigner; the pause flag is off and the price is set, live
    as read; unverified code, a candidate at bytecode level; the card now carries a title (the first form had none).'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Purchase body requires the recovered signer to equal slot 3 (0x6df4\u2026178d, no code); setQuoteSigner is owner-only, owner is a 2-of-2 Safe; pause off, price 0.004 ETH."
  claims: "90313d124ca8d91816d10f0154da3281f1a01dfabbc9723820d16ffa144c409f"
related: []
---

## What happens

A purchase needs a signature over a quote that recovers to the stored quote signer. It is live: the pause flag is off and the price is set. The signer account has no code. If that account takes real code, its signatures stop counting; the owner, a 2-of-2 Safe, can replace it.

## Evidence

- [The code](https://etherscan.io/address/0x38c8f07d7b4594d2c6ae20517e5b4bc9edc33a72#code) compares the recovered signer with the stored quote signer, an account with no code.

## Reviewer notes

### Mechanism

Checks match, ecdsa and slot3 show the signature recovered and compared with slot 3. Checks setterbody, setterstore, guard, owner and safe show the owner Safe replacing it. Checks pausecheck, deadline, price and used list the guards on the path; paused, slot5 and priceread show them open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: check match shows a plain equality with the stored address, no call to it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
