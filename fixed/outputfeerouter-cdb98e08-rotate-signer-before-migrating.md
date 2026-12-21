---
id: outputfeerouter-cdb98e08-rotate-signer-before-migrating
format: 2
title: Router stops executing quotes if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Quotes stop until the owner sets a new signer; nothing breaks unless the signer's account takes real
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcdb98e08c6fe14eda0642667b2e1ff818518c54c'
  name: OutputFeeRouter
  code: bytecode
  code_url: https://etherscan.io/address/0xcdb98e08c6fe14eda0642667b2e1ff818518c54c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x94f6503e9dd7d81d85fde450f34abd4f08cd849e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the quote signer with a fresh key before that signer's account takes real code; the owner can do
  it in one call.
evidence_level: bytecode
checks:
- id: ec
  bytecode: '0xcdb98e08c6fe14eda0642667b2e1ff818518c54c'
  has: 60015afa1561129357
  says: The code calls the ecrecover precompile with all the gas it has left.
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xcdb98e08c6fe14eda0642667b2e1ff818518c54c'
  has: 6005546001600160a01b039081169116036115a457
  says: The code compares the recovered address with the one in storage slot 5 and jumps to the InvalidSignature
    revert when they differ.
  for:
  - evidence-1
  - justification
  - what
- id: qs
  call: '0xcdb98e08c6fe14eda0642667b2e1ff818518c54c'
  fn: quoteSigner()(address)
  is: '0xfe25736fff2f7a3202c0e607ed386841d9d152c3'
  says: The quote signer stored at the block is 0xFe25736fFF2F7A3202C0E607eD386841d9D152c3.
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: slot5
  storage: '0xcdb98e08c6fe14eda0642667b2e1ff818518c54c'
  slot: 5
  is: '0x000000000000000000000005fe25736fff2f7a3202c0e607ed386841d9d152c3'
  says: Slot 5 holds the default fee in its top bits and the quote signer in its low 20 bytes.
  for:
  - evidence-2
  - what
- id: setter
  selector: '0xcdb98e08c6fe14eda0642667b2e1ff818518c54c'
  fn: setQuoteSigner(address)
  says: The contract has a function that installs another quote signer.
  for:
  - action
  - what
- id: owneronly
  call: '0xcdb98e08c6fe14eda0642667b2e1ff818518c54c'
  data: '0x56ce180a0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7'
  says: A call from any address but the owner reverts with OwnableUnauthorizedAccount.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownersets
  call: '0xcdb98e08c6fe14eda0642667b2e1ff818518c54c'
  data: '0x56ce180a0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x94f6503e9dd7d81d85fde450f34abd4f08cd849e'
  is: 0x
  says: The owner's call to install a new quote signer succeeds at the block.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xcdb98e08c6fe14eda0642667b2e1ff818518c54c'
  fn: owner()(address)
  is: '0x94f6503e9dd7d81d85fde450f34abd4f08cd849e'
  says: The owner that can replace the signer is 0x94f6503E9dD7D81D85FDe450F34Abd4F08cd849E.
  for:
  - action
  - evidence-2
  - what
- id: ownernonce
  nonce: '0x94f6503e9dd7d81d85fde450f34abd4f08cd849e'
  min: 1
  says: The owner account has sent transactions, so its key is live.
  for:
  - notes
- id: signercode
  code: '0xfe25736fff2f7a3202c0e607ed386841d9d152c3'
  is: empty
  says: The quote signer's account holds no code at the block.
  for:
  - what
- id: no1271
  selector: '0xcdb98e08c6fe14eda0642667b2e1ff818518c54c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: The code has no ERC-1271 check, so a signer contract would never be asked.
  for:
  - notes
- id: tx
  tx: '0x2e1ebdd879c76d1aea1559f432d3df0e03ef23ab585ef83eaab62edf822a75e4'
  to: '0xcdb98e08c6fe14eda0642667b2e1ff818518c54c'
  ok: true
  says: A real quote was executed by this router.
  for:
  - evidence-3
  - what
- id: fee0
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcdb98e08c6fe14eda0642667b2e1ff818518c54c'
  at: 26134255
  is: 0
  says: The router held no USDC just before that quote.
  for:
  - evidence-3
  - what
- id: fee1
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcdb98e08c6fe14eda0642667b2e1ff818518c54c'
  is: 268
  says: The router has held the fee from that quote since.
  for:
  - evidence-3
  - what
- id: fee
  call: '0xcdb98e08c6fe14eda0642667b2e1ff818518c54c'
  fn: defaultFeeBps()(uint16)
  is: 5
  says: The default fee is 5 basis points.
  for:
  - what
- id: name
  call: '0xcdb98e08c6fe14eda0642667b2e1ff818518c54c'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - OutputFeeRouter
  - '1'
  - 1
  - '0xcdb98e08c6fe14eda0642667b2e1ff818518c54c'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: The contract's EIP-712 domain names it OutputFeeRouter.
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cdb98e08, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'agree: facts: the card''s name comes from the EIP-712 domain rather than verified source and contract.project
    stays empty although the code hard-codes LI.FI''s diamond; neither is false, but the team that has to act is
    left as an open question.'
- who: reader-90, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The router at 0xcdb98e08 executes signed quotes and keeps a fee in the output token. A quote is accepted
    only when its signature recovers with the ecrecover precompile to the quote signer stored in slot 5, reverting
    InvalidSignature otherwise; setQuoteSigner passes from the owner 0x94f6…849E and reverts for anyone else, and
    the signer 0xfe25736f holds no code. The cited transaction executed a quote through this router and the fee
    it kept is still held here. The code is unverified and its name comes from the EIP-712 domain, so the card is
    a candidate and names no project: PQ-17 migration notice, INFORMATIONAL. A signer whose account takes real code
    stops recovering, so quotes fail until the owner sets a new signer.'
- who: "reader-90"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds. The quote function recovers the quote signer with the ecrecover precompile and reverts InvalidSignature unless the result is the signer stored in slot 5; the stored signer 0xfe25736f holds no code, and setQuoteSigner passes from the owner 0x94f6\u2026849E and reverts for anyone else. The cited transaction executed a quote through this router and the fee it kept is still held here, which the fee checks read. A signer whose account takes real code stops recovering, so quotes fail until the owner sets a new one: PQ-17 migration notice, INFORMATIONAL, a candidate because the code is unverified."
  claims: "4ab42b04b4ca2903d260d2d043fbdd7b0375f13d8a7253cba96ef7ccbc11e012"
related: []
---

## What happens

This router executes signed quotes and keeps a fee in the output token. A quote is accepted only when its signature recovers to the stored quote signer, whom the owner can replace. If that signer's account takes real code, no address recovers and quotes fail until a new signer is set.

## Evidence

- [The code](https://etherscan.io/address/0xcdb98e08c6fe14eda0642667b2e1ff818518c54c#code) recovers each quote's signer with ecrecover and reverts with InvalidSignature unless it is the stored signer.
- The stored signer is [0xFe25…52c3](https://etherscan.io/address/0xfe25736fff2f7a3202c0e607ed386841d9d152c3); the owner 0x94f6…849E can replace it, and a call from anyone else reverts.
- [Transaction 0x2e1e…](https://etherscan.io/tx/0x2e1ebdd879c76d1aea1559f432d3df0e03ef23ab585ef83eaab62edf822a75e4) executed a quote through this router, and the fee it kept is still held here.

## Reviewer notes

### Mechanism

executeQuote (selector 0x82afc832) takes the quote's fields and a 65-byte signature. The decompile reads its checks as caller equals the quote's sender (InvalidQuote), deadline not passed (QuoteExpired), fee at most 100 bps (FeeTooHigh), nonce (InvalidNonce) and msg.value equal to the quote's value (InvalidValue): a call without value reverts 0xaa7feadc. The contract's EIP-712 domain names it OutputFeeRouter, version 1, chain 1 (check name), which is where the card's name comes from. It then recovers the signer with ecrecover, all gas forwarded to 0x01, and compares the result with the address in storage slot 5: the runtime code loads slot 5, masks it to an address, subtracts the recovered one and jumps to the InvalidSignature revert (0x8baa579f), in one straight-line block (check cmp). Slot 5 packs defaultFeeBps in its top bits and the quote signer in its low 20 bytes; quoteSigner() and defaultFeeBps() read it. setQuoteSigner(address) is onlyOwner (the modifier at 0x1ca3) and has no pause gate: it checks the new address is not zero and not this contract, then rewrites the low 20 bytes of slot 5. The owner is 0x94f6503e9dd7d81d85fde450f34abd4f08cd849e, an account with no code that has sent 636 transactions. A real quote executed at block 26,134,256; the router's USDC balance went from 0 to 268 in that block and is still 268.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, so a signer with real code is never asked through it.
- Ruled out: a fixed gas amount on the recovery: the call forwards all gas (PUSH1 0x01, GAS, STATICCALL), so only the 'account has real code' half of the change reaches this contract, not the higher price.
- Ruled out: the signer being unset or a contract: quoteSigner() is 0xFe25736fFF2F7A3202C0E607eD386841d9D152c3, an account with no code at the block.
- Ruled out: a dead quote path: a real quote executed at block 26,134,256 and the fee it took is still held here.
- Ruled out: the comparison being with something else: in a state override that replaces slot 5, the real quote's calldata reverts with InvalidSignature (0x8baa579f), while the same call on the real state succeeds.
- Ruled out: the owner being unreachable: the owner account has sent transactions (nonce 636 at the block) and its setQuoteSigner call succeeds there.

### Questions

- Which team runs this router, and who holds the quote signer key? The chain shows only the owner account 0x94f6503e9dd7d81d85fde450f34abd4f08cd849e and an EIP-712 domain named OutputFeeRouter; no verified source, label or name ties them to a project.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
