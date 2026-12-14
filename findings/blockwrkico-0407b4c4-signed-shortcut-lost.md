---
id: blockwrkico-0407b4c4-signed-shortcut-lost
format: 2
title: BlockWRK pre-signed transfers stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a holder's account takes real code; a direct transfer keeps working, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0407b4c4eaed35ce3c5b852bdfa1640b09eeedf4'
  name: BlockWRKICO
  code: verified
  code_url: https://etherscan.io/address/0x0407b4c4eaed35ce3c5b852bdfa1640b09eeedf4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcea29574697a97a5eda6ad6b203bee1731800366'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders to call transfer directly instead of a pre-signed transfer before moving their signing account
  to real code.
evidence_level: source
checks:
- id: code-here
  code: '0x0407b4c4eaed35ce3c5b852bdfa1640b09eeedf4'
  is: contract
  bytes: 16797
  says: 'the address runs its own 16,797 bytes of code: not a proxy and not a delegation'
  for:
  - notes
- id: handler
  source: '0x0407b4c4eaed35ce3c5b852bdfa1640b09eeedf4'
  file: BlockWRKICO.sol
  line: 758
  has: function transactionHandler(
  says: the relayer entry point that carries a pre-signed transfer
  for:
  - evidence-1
  - what
- id: recover
  source: '0x0407b4c4eaed35ce3c5b852bdfa1640b09eeedf4'
  file: BlockWRKICO.sol
  line: 328
  has: address from = _recover(hashedTx, _signature);
  says: the holder is recovered from the signature
  for:
  - evidence-1
  - what
- id: compare
  source: '0x0407b4c4eaed35ce3c5b852bdfa1640b09eeedf4'
  file: BlockWRKICO.sol
  line: 329
  has: require(from == _from);
  says: the recovered address must equal the from address in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x0407b4c4eaed35ce3c5b852bdfa1640b09eeedf4'
  file: BlockWRKICO.sol
  line: 439
  has: "function transfer(\r"
  says: the transfer the deployed contract runs moves msg.sender's own balance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x0407b4c4eaed35ce3c5b852bdfa1640b09eeedf4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry point
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0407b4c4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: the transfer check cites BasicToken.transfer at line 143, which the deployed BlockWRKICO
    overrides with TaxedToken.transfer at lines 439-459; cite 439 and its body so the check backs the function that
    runs. (the card was edited after this answer)'
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BlockWRK moves tokens on a pre-signed transfer: transactionHandler (BlockWRKICO.sol line 758,
    onlyAuthorized) calls _transferPreSigned (line 310), which recovers the holder with ecrecover (lines 328, 415)
    and requires it to equal the from argument (line 329). PQ-19, INFORMATIONAL (the row was LOW): a holder whose
    account takes real code loses the pre-signed path, and the contract''s own taxed transfer (lines 439-459) keeps
    working, so nothing is locked. The refuter agreed on the mechanism and objected that the direct-path check cited
    the base transfer at line 143; I moved it to the overriding transfer at line 439 and said so in ruled_out. Its
    checks stand in refute-before-edit.json.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the pre-signed transfer recovers the holder with ecrecover and requires the from argument (BlockWRKICO.sol:328-329), and the taxed transfer at 439 keeps the direct path."
  claims: "0421b7fc7844ebd6242a7d2bbad1b502dd6faa5e74c5a074746cfc0034add9bc"
related: []
---

## What happens

BlockWRK moves tokens when a holder signs a transfer and an authorised relayer submits it. transactionHandler recovers the holder's signature and requires it to equal the from address. A holder whose account takes real code loses that path; calling transfer directly keeps working.

## Evidence

- [transactionHandler](https://etherscan.io/address/0x0407b4c4eaed35ce3c5b852bdfa1640b09eeedf4#code) recovers the signer and requires it to equal the from address in the call.
- [transfer](https://etherscan.io/address/0x0407b4c4eaed35ce3c5b852bdfa1640b09eeedf4#code) moves the caller's own tokens with no signature.

## Reviewer notes

### Mechanism

transactionHandler (BlockWRKICO.sol line 758, onlyAuthorized) calls _transferPreSigned (line 310), which hashes the transfer (line 325), recovers the holder with _recover (line 328, ecrecover at line 415) and requires the recovered address to equal the from argument (line 329). transfer (line 143) moves msg.sender's own balance with no signature. The contract has no isValidSignature path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: _recover calls ecrecover from Solidity, which forwards all gas.
- Ruled out: A stored signer compared with the recovered address: the comparison is against the from argument of the same call.
- Ruled out: An ERC-1271 path: the code has no isValidSignature selector.
- Ruled out: A signature another party holds and the contract checks later: _transferPreSigned recovers and spends the signature in the same call.
- Ruled out: The direct path is the contract's own taxed transfer (BlockWRKICO.sol lines 439-459), which overrides the base transfer the source bundle also contains.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
