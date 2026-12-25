---
id: contract-c71d3638-signature-rechecked
format: 2
title: Plasma exits fail when the signer of the exited transaction takes real code
status: confirmed
severity: HIGH
justification: "A live owner can install a module once that changes exits; without it recipients cannot exit and funds stay locked."
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  code: bytecode
  code_url: https://etherscan.io/address/0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6#code
  copies: 2
  family: 78965b68b81ae1b1c1fd83c6c8d1dc63
  admin: '0x0ee0d3f8558239fbf884d5e06bfd64c21874adc9'
value:
  usd: 1917
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before the fork, the owner installs a module with 0xcb78f233 that lets recipients exit without the re-checked
  signature; users exit first.
evidence_level: bytecode
checks:
- id: exitcaller
  bytecode: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  has: 3373ffffffffffffffffffffffffffffffffffffffff16836000015173ffffffffffffffffffffffffffffffffffffffff1614151561
  says: startExit requires the caller to be the recipient of the chosen output
  for:
  - justification
  - what
- id: recstore
  bytecode: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  has: 602060405103518b6080019073ffffffffffffffffffffffffffffffffffffffff16
  says: the transaction parser stores the address recovered from the transaction's signature
  for:
  - justification
  - what
- id: zerochk
  bytecode: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  has: 600073ffffffffffffffffffffffffffffffffffffffff168b6080015173ffffffffffffffffffffffffffffffffffffffff16141561
  says: a zero recovered address makes the parser return an empty transaction
  for:
  - justification
  - what
- id: bondsel
  selector: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  fn: startExit(uint32,uint8,bytes,bytes)
  says: startExit
  for:
  - notes
- id: fallback
  bytecode: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  has: '60066000905490610100'
  says: unknown selectors go to the fixed delegate in slot 6
  for:
  - notes
- id: slot7
  storage: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  slot: '0x7'
  is: '0x0000000000000000000000000ee0d3f8558239fbf884d5e06bfd64c21874adc9'
  says: the owner
  for:
  - notes
- id: ownercode
  code: '0x0ee0d3f8558239fbf884d5e06bfd64c21874adc9'
  is: empty
  says: the owner is a plain account
  for:
  - action
  - justification
- id: bsop
  bytecode: '0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7'
  has: 600080600160008473ffffffffffffffffffffffffffffffffffffffff16
  says: block submission looks up the recovered signer in the operator mapping
  for:
  - notes
- id: bsprefix
  bytecode: '0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7'
  has: 19457468657265756d205369676e6564204d6573736167653a0a
  says: block headers are signed as Ethereum signed messages
  for:
  - notes
- id: setop
  selector: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  fn: setOperator(address,uint256)
  says: the owner sets operators
  for:
  - notes
- id: blocks
  call: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  fn: lastBlockNumber()(uint256)
  is: 14
  says: 14 blocks submitted
  for:
  - what
- id: deps
  call: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  fn: depositCounter()(uint256)
  is: 4
  says: 4 deposits
  for:
  - what
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  is: '1062500000000000000'
  says: ETH held
  for:
  - what
  - whose
- id: tx
  tx: '0x6edc6a1ce21805b7865521d6caad4c89a95bbe7bcfe9c1584327f8d709d29476'
  to: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  ok: true
  says: a startExit that recovered a signature succeeded
  for:
  - evidence-1
- id: slot5
  storage: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the slot-5 module is not set at the block
  for:
  - action
  - justification
- id: setter5
  bytecode: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  has: 63cb78f233
  says: the plasma dispatches 0xcb78f233, the slot-5 setter
  for:
  - action
  - justification
- id: guard5
  bytecode: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  has: 6000600760009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614151561354857600080fd5b600073ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff161415151561358457600080fd5b600073ffffffffffffffffffffffffffffffffffffffff16600560
  says: 0xcb78f233 requires the caller to be the owner in slot 7, a non-zero address, and compares slot 5 with zero
    (set once)
  for:
  - action
  - justification
- id: chain6
  bytecode: '0xbde06754f9184f79227832d1621f57abed594a53'
  has: 600460009054906101000a900473ffffffffffffffffffffffffffffffffffffffff169050604051
  says: the slot-6 delegate's fallback loads slot 4 to forward the call
  for:
  - justification
- id: chain4
  bytecode: '0x06b23cce779a797feab2a2adad6840649a137728'
  has: 600560009054906101000a900473ffffffffffffffffffffffffffffffffffffffff169050604051
  says: the slot-4 delegate's fallback loads slot 5 to forward the call
  for:
  - justification
- id: ownernonce
  nonce: '0x0ee0d3f8558239fbf884d5e06bfd64c21874adc9'
  is: 27
  says: the owner is a live account
  for:
  - action
  - justification
- id: op-set
  call: '0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7'
  fn: isOperator(address)(bool)
  args:
  - '0x42ab15b96321d4ea8c0442584d2c94d01f07b5d5'
  is: true
  says: 0x42ab15b9, the account setOperator named at deployment, is the block storage's operator at the block
  for:
  - notes
- id: op-code
  code: '0x42ab15b96321d4ea8c0442584d2c94d01f07b5d5'
  is: empty
  says: the operator account has no code
  for:
  - notes
- id: ch-spent
  selector: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  fn: challengeNormalExitByShowingExitBeingSpent(bytes22,uint32,bytes,bytes,uint8)
  says: the exit challenge that shows the exited output spent is in the code
  for:
  - notes
- id: ch-double
  selector: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  fn: challengeNormalExitByShowingAnInputDoubleSpend(bytes,uint8,bytes22,uint32,bytes,bytes,uint8)
  says: the exit challenge that shows an earlier double spend is in the code
  for:
  - notes
- id: ch-mismatch
  selector: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  fn: challengeNormalExitByShowingMismatchedInput(bytes,uint8,bytes22,uint32,bytes,bytes,uint8)
  says: the exit challenge that shows a mismatched input is in the code
  for:
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c71d3638-3, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'moved: Unverified plasma contract: startExit checks only that the caller is the recipient and recovers
    again the signer of the plasma transaction that paid it, so once that payer''s account takes real code the recipient
    cannot exit. The old upgrade-only claim was wrong (slot 6 is set once). The live owner can set the unused slot-5
    module once (0xcb78f233), through which unrecognised calls run on the plasma''s funds: an update path, so LOW.
    Moved to signature-rechecked, PQ-15, LOW. Candidate: the operator, and whether the payer can cancel an exit
    (judged from a decompile), stay questions. Three refuter rounds; the last agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: "tools/verify_card.py, another model, from --prepare: Bytecode re-read at 26,438,999: startExit recovers the plasma tx signer and fails on an empty recovery; an eth_call of the real startExit with 0x01 overridden to return nothing reverts, and passes as is. Questions answered: operator 0x42ab15b9 (no code); exit challenges re-check signers too; a payer"
  claims: "066aec78604d418d2ae0ae5f447749baf3ef5bb3ae20cabcd789f6877e0feaf5"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: startExit recovers the payer's signature and checks only that the caller is the recipient (recstore, zerochk, exitcaller); the recipient loses and cannot make the payer vouch"
  claims: "a5b43bacd9190b2999e5c1d4d846b2007c226e76ad5297df6195fc51e94ebd7d"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "ef9f17b4300b12ea20ec00a14a3c482f2fcde80911120a4554a087fff8fe8745"
related: []
---

## What happens

This plasma contract holds 1.06 ETH from 4 deposits; 14 blocks were submitted. To exit, a recipient re-submits the signed plasma transaction that paid it; if its signer's account has real code, the exit cannot start. Only the payer's own code could vouch, which the recipient cannot make it do.

## Evidence

- [A startExit](https://etherscan.io/tx/0x6edc6a1ce21805b7865521d6caad4c89a95bbe7bcfe9c1584327f8d709d29476), sent by its own signer, shows the exit path recovers the transaction's signer.

## Reviewer notes

### Mechanism

startExit (0x50790907, 0.05 ETH bond) parses the submitted plasma transaction: the parser recovers the signer of its signature with the ecrecover precompile and stores it; a zero result makes it return an empty transaction, so indexing the output fails. It then checks only that msg.sender is the recipient of the chosen output, so a recipient exits on a signature the payer gave. Update path: unknown selectors go to the delegate in slot 6 (0xbde06754), whose fallback delegates to slot 4 (0x06b23cce), whose fallback delegates to slot 5. Slot 5 is empty; 0xcb78f233 lets the owner (slot 7, a plain account with 27 transactions) set it once, so the owner can add code that runs in the plasma's storage, such as an exit without the re-checked signature.

Rated HIGH (R4, the owner, 2026-12-25): recipients cannot exit and funds lock without the update.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the old claim of a key replaceable only by upgrade: the recovered address is a transaction signer, not a stored key.
- Ruled out: the operator key: a stored key the owner replaces with setOperator, a migration notice beside this finding.
- Operator: the only setOperator call (traces, from deployment to the block) named 0x42ab15b9 at block 6,525,492; isOperator(0x42ab15b9) is true at the block, an account without code.
- Challenges: the three exit challenges are in the code (0xa8c818ba, 0x0e50aaa8, 0xd0bbfd3a). In Matter Labs' published PlasmaParent.sol (commit a1e96489, a lead for this unverified code; its selectors match), each re-parses a signed plasma transaction; the spent-output challenge requires that transaction's recovered sender to be the exit's owner, and the double-spend challenge requires it to be the original payer, so a spender with real code voids those challenges the same way. Slot 6's delegate runs the buyouts and slot 4's the fraud proofs (proveDoubleSpend and others), which recover included transactions' senders too.
- Ruled out: the payer taking the exit back without migrating: in that source a payer voids a recipient's exit only with an earlier double spend the operator included, or a mismatched input, both from included blocks; no function lets the payer cancel alone, and limbo exits are off (slot 5 empty).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
- 2026-12-25: re-rated LOW to HIGH (R4, the owner, 2026-12-25): recipients cannot exit and funds lock without the update.

