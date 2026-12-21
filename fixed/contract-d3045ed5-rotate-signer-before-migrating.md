---
id: contract-d3045ed5-rotate-signer-before-migrating
format: 2
title: NFT marketplace's approved signers must rotate keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves to real code; the operator can swap the signer list first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3045ed5f97d9e2cbdd0d33787a7cd7e4744e62a'
  code: bytecode
  code_url: https://etherscan.io/address/0xd3045ed5f97d9e2cbdd0d33787a7cd7e4744e62a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the operator account moves to real code, approve a replacement signer with setSigner and name a new
  operator with changeOperator.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xd3045ed5f97d9e2cbdd0d33787a7cd7e4744e62a'
  has: 600060018787878760405160008152602001604052604051613da69493929190614aa3565b6020604051602081039080840390855afa
  says: the signature is recovered with a STATICCALL to precompile 1 that forwards all gas
  for:
  - evidence-1
  - what
- id: zero
  bytecode: '0xd3045ed5f97d9e2cbdd0d33787a7cd7e4744e62a'
  has: 5b505050602060405103519050600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415613e1757600060019250925050613e20565b
  says: a recovery that returns the zero address is flagged as an error
  for:
  - what
- id: named
  bytecode: '0xd3045ed5f97d9e2cbdd0d33787a7cd7e4744e62a'
  has: 60011515600260008373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff16151514806125cf5750836101000160208101906125a09190613f42565b73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b
  says: the recovered address must be on the signer list (mapping at slot 2) or equal the address at offset 0x100
    of the voucher
  for:
  - evidence-1
  - what
- id: set
  bytecode: '0xd3045ed5f97d9e2cbdd0d33787a7cd7e4744e62a'
  has: 5b60008054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614610fbc57600080fd5b600073ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff161415610ff657600080fd5b80600260008473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060006101000a81548160ff0219169083151502179055
  says: setSigner runs only for the operator (slot 0), refuses the zero address and sets the flag in the mapping
    at slot 2
  for:
  - action
  - evidence-2
  - justification
  - what
- id: change
  bytecode: '0xd3045ed5f97d9e2cbdd0d33787a7cd7e4744e62a'
  has: 5b60008054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461056e57600080fd5b600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614156105a857600080fd5b806000806101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055505056
  says: changeOperator runs only for the operator and refuses the zero address before writing slot 0
  for:
  - action
  - evidence-2
- id: sel-set
  selector: '0xd3045ed5f97d9e2cbdd0d33787a7cd7e4744e62a'
  fn: setSigner(address,bool)()
  says: setSigner is reachable by its selector
  for:
  - action
  - what
- id: sel-change
  selector: '0xd3045ed5f97d9e2cbdd0d33787a7cd7e4744e62a'
  fn: changeOperator(address)()
  says: changeOperator is reachable by its selector
  for:
  - action
- id: op
  call: '0xd3045ed5f97d9e2cbdd0d33787a7cd7e4744e62a'
  fn: operator()(address)
  is: '0x8c5d99676e1bd8f2f3b6bcc5edf1e707c0be2fd1'
  says: the operator is this account
  for:
  - action
  - evidence-2
  - what
- id: opsig
  call: '0xd3045ed5f97d9e2cbdd0d33787a7cd7e4744e62a'
  fn: signers(address)(bool)
  args:
  - '0x8c5d99676e1bd8f2f3b6bcc5edf1e707c0be2fd1'
  is: true
  says: the operator is on the signer list
  for:
  - evidence-2
  - justification
  - what
- id: opeoa
  code: '0x8c5d99676e1bd8f2f3b6bcc5edf1e707c0be2fd1'
  is: empty
  says: the operator is an account with no code
  for:
  - notes
- id: no1271
  selector: '0xd3045ed5f97d9e2cbdd0d33787a7cd7e4744e62a'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code has no ERC-1271 call
  for:
  - notes
- id: tx
  tx: '0x2f1cf34f3cb9adee5e757b42d9be979daccc54dfa4b13c189722d29064c25eee'
  to: '0xd3045ed5f97d9e2cbdd0d33787a7cd7e4744e62a'
  ok: true
  says: a sale in August 2022 (block 15,351,771) succeeded against this contract
  for:
  - evidence-3
- id: sel-sale
  bytecode: '0xd3045ed5f97d9e2cbdd0d33787a7cd7e4744e62a'
  has: 63cdd69bdc
  says: the code dispatches the voucher function 0xcdd69bdc
  for:
  - what
- id: sel-sale2
  bytecode: '0xd3045ed5f97d9e2cbdd0d33787a7cd7e4744e62a'
  has: 63e6c92d73
  says: the code dispatches the voucher function 0xe6c92d73
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d3045ed5, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-4: the last recovery here is block 15,876,028 (1 Nov 2022), not August 2022; the card should
    say November 2022 or drop ''last'' (the 24.7M-26.34M window is unread); direct-path: seven dispatched selectors
    are unnamed and the code is unverified, so a signature-free direct sale could not be ruled out (the card was
    edited after this answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified NFT marketplace (sale vouchers accepted when an approved signer, or the creator named
    in the voucher, signs; operator is an approved signer and the only account that can setSigner/changeOperator;
    holds about 0.72 USD; no ERC-1271 path): INFORMATIONAL PQ-17 notice, candidate (unverified). Refuter disagreed
    on two points. (1) The card''s sentence ''the last sale checked here is from August 2022'' was wrong as a ''last'':
    the dossier''s last recovery is block 15,876,028 (Nov 2022). I dropped the sentence; the evidence bullet that
    an August 2022 sale went through this contract stays (its tx check passes) and no longer claims to be the last.
    (2) A signature-free direct sale cannot be ruled out in unverified code (7 of 23 selectors unnamed): left open,
    the card claims nothing about it. The author also noted PQ-21 (entry by the creator''s own signature) as a fair
    alternative reading; I kept PQ-17 because the approved-signer list is a stored key set the operator can replace.
    whose left empty.'
related: []
---

## What happens

A sale voucher works if an approved signer or the creator named in it signs it. An account that takes real code stops counting; an EIP-7702 delegation keeps working. The operator is an approved signer and the account that edits the list.

## Evidence

- [Bytecode](https://etherscan.io/address/0xd3045ed5f97d9e2cbdd0d33787a7cd7e4744e62a#code): the voucher functions recover the signature with ecrecover and accept an approved signer or the creator named in the voucher.
- [Bytecode](https://etherscan.io/address/0xd3045ed5f97d9e2cbdd0d33787a7cd7e4744e62a#code): setSigner and changeOperator run only for the operator, who is itself an approved signer.
- [A sale in August 2022](https://etherscan.io/tx/0x2f1cf34f3cb9adee5e757b42d9be979daccc54dfa4b13c189722d29064c25eee) went through this contract.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode (selectors 0xcdd69bdc and 0xe6c92d73 take a voucher struct and a signature). Each recovers the signer with OpenZeppelin-style ECDSA (STATICCALL to precompile 1 with all gas; a zero result is an error) and requires signers[recovered] (mapping at slot 2) or recovered == the address at struct offset 0x100. setSigner(address,bool) and changeOperator(address) require caller == operator (slot 0). No signer event is emitted, so the list cannot be listed from logs. A creator whose account takes real code cannot sign its own voucher, but an approved signer's voucher is accepted for any creator.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the isValidSignature selector is absent from the code.
- Ruled out: the operator being unable to act: it is an account with no code and 28 sent transactions; setSigner needs no one else.
- Ruled out: a fixed gas amount for the recovery: the call forwards all gas, so it is not a fixed-gas-recovery case.
- Ruled out: the dossier's lead that recoveries in 2022 came back as creators: not used on the card; the 2022 sale is cited only as a successful call.
- Ruled out: pattern fit: creators sign their own vouchers with no direct-call alternative, which could also be read as PQ-21; the approved-signer path (replaceable list) is why this is PQ-17.
- Ruled out: rechecked-later: the voucher is checked in the same call that completes the sale, so it is not PQ-15.
- Ruled out: direct-path: no function that sells or mints without a voucher signature was read among the 23 dispatched selectors; the auction functions take msg.value from the caller and use no signature.

### Questions

- Does this contract still hold the right to mint or move tokens on the NFT contract 0x8DA2732EDF3c6519F516aAE55D620D73b3A4a31C? Without it no sale can complete; the card cannot say so without logs or the NFT's role list.
- No call to the contract is known in the 90 days to the block (dossier lead, not re-run); is it retired? A reader with logs can tell.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
