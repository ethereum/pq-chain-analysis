---
id: allforeverwrapper-18e869b7-sender-gas-limits
format: 2
title: 'AllForeverWrapper: tight gas limits on archival purchases fail under EIP-8151'
status: candidate
severity: LOW
justification: 'A sender''s gas limit: the code fixes no gas amount for the recovery, so a new estimate after activation
  fixes it.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x18e869b7911653fe5519b14c1d3d0b5916e6ee2f'
  name: AllForeverWrapper
  code: verified
  code_url: https://etherscan.io/address/0x18e869b7911653fe5519b14c1d3d0b5916e6ee2f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x46b96a80ccac629f8b6b3f067af0c10255296c93'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 324
impact: liveness
action: 'Tell callers to re-estimate the gas limit for archiveRequest after activation: one real purchase already
  runs out of gas.'
evidence_level: executed
checks:
- id: name
  source: '0x18e869b7911653fe5519b14c1d3d0b5916e6ee2f'
  file: AllForeverWrapper.sol
  line: 2018
  has: ERC721("FND 1/1s - Forever Wrapper", "WFND1OF1")
  says: the token this contract mints is the Foundation 1/1 wrapper
  for:
  - what
- id: fnd
  source: '0x18e869b7911653fe5519b14c1d3d0b5916e6ee2f'
  file: AllForeverWrapper.sol
  line: 1891
  has: Foundation shared 721
  says: the source names the Foundation shared 721 collection
  for:
  - what
- id: fn
  source: '0x18e869b7911653fe5519b14c1d3d0b5916e6ee2f'
  file: AllForeverWrapper.sol
  line: 2120
  has: function archiveRequest(
  says: archiveRequest is the paid, signed entry point
  for:
  - what
- id: payer
  source: '0x18e869b7911653fe5519b14c1d3d0b5916e6ee2f'
  file: AllForeverWrapper.sol
  line: 2132
  has: if (msg.value != totalWei) revert WrongValue();
  says: the caller sends the payment the quote prices
  for:
  - action
  - what
  - whose
- id: forward
  source: '0x18e869b7911653fe5519b14c1d3d0b5916e6ee2f'
  file: AllForeverWrapper.sol
  line: 2173
  has: '(bool ok,) = paymentReceiver.call{value: msg.value}("");'
  says: the payment is the caller's, forwarded on to the payment receiver
  for:
  - whose
- id: recover
  source: '0x18e869b7911653fe5519b14c1d3d0b5916e6ee2f'
  file: AllForeverWrapper.sol
  line: 2134
  has: quoteDigest(collections, tokenIds, totalWei, deadline).recover(quoteSignature)
  says: the quote's signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x18e869b7911653fe5519b14c1d3d0b5916e6ee2f'
  file: AllForeverWrapper.sol
  line: 2135
  has: '!= quoteSigner'
  says: the recovered address must be the stored quote signer
  for:
  - evidence-1
  - what
- id: revert
  source: '0x18e869b7911653fe5519b14c1d3d0b5916e6ee2f'
  file: AllForeverWrapper.sol
  line: 2137
  has: revert BadSignature();
  says: a signature that does not match reverts the call
  for:
  - notes
- id: ecrecover
  source: '0x18e869b7911653fe5519b14c1d3d0b5916e6ee2f'
  file: AllForeverWrapper.sol
  line: 1312
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: gas-call
  bytecode: '0x18e869b7911653fe5519b14c1d3d0b5916e6ee2f'
  has: 60019060a0016020604051602081039080840390855afa
  says: the precompile at 0x01 is called with GAS, not a fixed amount
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x18e869b7911653fe5519b14c1d3d0b5916e6ee2f'
  fn: quoteSigner()(address)
  is: '0x4050bfa913c0a041d7bd8abddaa2c62909cd7264'
  says: the quote signer stored at the block
  for:
  - evidence-3
- id: signer-code
  code: '0x4050bfa913c0a041d7bd8abddaa2c62909cd7264'
  is: empty
  says: the quote signer's account has no code at the block
  for:
  - evidence-3
- id: setter
  source: '0x18e869b7911653fe5519b14c1d3d0b5916e6ee2f'
  file: AllForeverWrapper.sol
  line: 2072
  has: function setQuoteSigner(address next) external onlyOwner {
  says: only the owner can replace the quote signer
  for:
  - notes
- id: not-paused
  call: '0x18e869b7911653fe5519b14c1d3d0b5916e6ee2f'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: paid
  call: '0x18e869b7911653fe5519b14c1d3d0b5916e6ee2f'
  fn: paid(address,uint256)(bool)
  args:
  - '0xc44a7b3f45708c2fae8e5999680ffad4f29f0a77'
  - 1
  is: true
  says: the first token of the replayed purchase is marked paid at the block
  for:
  - what
- id: tx-tight
  tx: '0x584e6327c1e82ed6bfc2a3a5490bd95503af3e99c872f872f65bc13babfd3c83'
  to: '0x18e869b7911653fe5519b14c1d3d0b5916e6ee2f'
  ok: true
  says: a real archiveRequest transaction to this address succeeded as sent
  for:
  - action
  - evidence-2
  - what
- id: r-today
  replay: '0x584e6327c1e82ed6bfc2a3a5490bd95503af3e99c872f872f65bc13babfd3c83'
  run: today
  ok: true
  says: replayed at today's price it passes as sent
  for:
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0x584e6327c1e82ed6bfc2a3a5490bd95503af3e99c872f872f65bc13babfd3c83'
  run: eip8151
  ok: false
  says: under EIP-8151 alone it runs out of gas
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx-other
  tx: '0x329fd0074d0a973a2d17a0c1398a01aa31657571d1732332fe22965643a3337f'
  to: '0x18e869b7911653fe5519b14c1d3d0b5916e6ee2f'
  ok: true
  says: a second real archiveRequest transaction to this address succeeded
  for:
  - notes
- id: r-other-8151
  replay: '0x329fd0074d0a973a2d17a0c1398a01aa31657571d1732332fe22965643a3337f'
  run: eip8151
  ok: true
  says: that one still passes under EIP-8151 alone, using exactly 3,100 gas more
  for:
  - notes
- id: r-signer-code
  replay: '0x329fd0074d0a973a2d17a0c1398a01aa31657571d1732332fe22965643a3337f'
  run: eip8151_signer_code
  ok: false
  says: 'with code at the quote signer it fails: the separate migration notice on this contract'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-18e869b7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: AllForeverWrapper, verified. A real archiveRequest purchase (tx 0x584e6327, block 26,341,708) fits
    its sender''s 130,539-gas limit today (least that passes 130,127 by the author''s eth_call bisect) and runs
    out of gas under EIP-8151 in the dossier''s replay, so only the sender''s limit fails; the recovery is given
    GAS. The quote signer 0x923720b4 is code-less, so its own migration is a separate notice named in ruled out.
    PQ-18, LOW, candidate: no eip8151_more_gas run exists, so the card gives no extra-gas figure. Refuter tried
    every attempt and agreed.'
- who: "reader-62"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified wrapper: a real archiveRequest purchase fits its sender's 130,539 limit today (least that passes 130,127) and fails under EIP-8151 in the study's replay; the recovery is given GAS. LOW PQ-18, candidate; the quote signer is code-less and its own notice is separate."
  claims: "b9981b6e7de9aff072439a3f0ce65f6eb668b079b9c07c29fb8944734aa1f409"
related: []
---

## What happens

AllForeverWrapper takes payment to archive Foundation 1/1 tokens when the caller brings a quote signed by its quote signer. The signature check gets no fixed gas, so the caller's gas limit bounds the call. A real purchase fits its sender's limit today and runs out of gas under the change.

## Evidence

- [archiveRequest](https://etherscan.io/address/0x18e869b7911653fe5519b14c1d3d0b5916e6ee2f#code) recovers the quote with ECDSA and requires its quote signer; no fixed gas is given to the recovery.
- [A real purchase](https://etherscan.io/tx/0x584e6327c1e82ed6bfc2a3a5490bd95503af3e99c872f872f65bc13babfd3c83) succeeds as sent and runs out of gas replayed under EIP-8151.
- The [quote signer](https://etherscan.io/address/0x4050bfa913c0a041d7bd8abddaa2c62909cd7264) has no code at the block, so nothing about this failure needs a migration.

## Reviewer notes

### Mechanism

archiveRequest (AllForeverWrapper.sol line 2120, selector 0xb0a2146c) requires msg.value == totalWei (2132), recovers quoteDigest(collections, tokenIds, totalWei, deadline).recover(quoteSignature) (2134) and reverts BadSignature unless the result equals quoteSigner (2135, 2137). quoteSigner is storage (1931), set by setQuoteSigner (2072, onlyOwner), and was 0x4050bfa913c0a041d7bd8abddaa2c62909cd7264 at the block. The recovery is OZ ECDSA.recover (1261) over ecrecover (1312), which compiles to a STATICCALL to 0x01 given GAS, so no gas amount is fixed in the code. Transaction 0x584e6327c1e82ed6bfc2a3a5490bd95503af3e99c872f872f65bc13babfd3c83 (block 26,341,708, to this address, selector 0xb0a2146c, sender 0xa38e82f9b1a078fd964e206431ac8b0e722b4f81, an EIP-7702 account) succeeded with gasUsed 125,164 of its 130,539 limit; its today replay reproduces the receipt and its eip8151 replay runs out of gas at 130,539 (OutOfGasError). eth_call at block 26,341,707 with the same calldata passes at 130,127 gas and fails at 130,126, so the limit sat 412 above the least that passes today, below the 3,100 a cold recovery adds. The other replay, 0x329fd0074d0a973a2d17a0c1398a01aa31657571d1732332fe22965643a3337f, passes today and under EIP-8151 (3,100 gas more).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in the code: the recovery is a STATICCALL given GAS (all but 1/64 of what is left), so the fault is the sender's limit.
- Ruled out: Another step of the transaction that checks the same signer: the transaction is one call to this address with selector 0xb0a2146c; inside it the only signature check is the quote's, the rest are extcodesize and code reads, ownerOf, and the payment forward.
- Ruled out: A signer that has code: the quote signer has no code at the block, and the eip8151 replay changes nothing but the precompile's price.
- Ruled out: The quote signer's own migration: if that account takes real code its quotes stop recovering and archiveRequest reverts (the study's signer-code replay of 0x329fd007 fails, where the same transaction passes under EIP-8151 alone); that is a separate migration notice on this contract, not folded into this card.
- Ruled out: A closed path: paused() is false at the block and the address took 324 calls in the 90 days before it.
- Ruled out: The old card's claim that the transaction passes with more gas: the dossier has no more-gas run for it, so this card gives no figure for it.
- Ruled out: Other copies: this address runs its own code (no proxy, no delegation); its family holds one address.

### Questions

- Replay 0x584e6327c1e82ed6bfc2a3a5490bd95503af3e99c872f872f65bc13babfd3c83 with run eip8151_more_gas: the dossier has no more-gas run, so how much more gas this purchase needs under EIP-8151 is not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
