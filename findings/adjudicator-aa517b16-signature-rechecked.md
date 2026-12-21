---
id: adjudicator-aa517b16-signature-rechecked
format: 2
title: any.sender Adjudicator rejects receipts once its receipt key takes real code
status: confirmed
severity: MEDIUM
justification: The receipt key has no setter; the contract holds no ETH, so a dead claim path locks nothing here.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaa517b16caadc44b542c843aafcaf274f6965016'
  name: Adjudicator
  code: verified
  code_url: https://etherscan.io/address/0xaa517b16caadc44b542c843aafcaf274f6965016#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Deploy a new Adjudicator that asks a receipt signer with real code through ERC-1271 before the receipt key
  moves to real code.
evidence_level: source
checks:
- id: recheck
  source: '0xaa517b16caadc44b542c843aafcaf274f6965016'
  file: Adjudicator.sol
  line: 687
  has: require(receiptSigner == relayTxId.toEthSignedMessageHash().recover(_sig), "Relayer did not sign the receipt.");
  says: a compensation claim requires the relayer's receipt signature to recover to receiptSigner
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: ecrecover
  source: '0xaa517b16caadc44b542c843aafcaf274f6965016'
  file: Adjudicator.sol
  line: 559
  has: return ecrecover(hash, v, r, s);
  says: the receipt signature is recovered with ecrecover
  for:
  - evidence-1
- id: from
  source: '0xaa517b16caadc44b542c843aafcaf274f6965016'
  file: Adjudicator.sol
  lines:
  - 647
  - 648
  has: User can submit a receipt (relay tx + relayer sig) by the relayer
  says: the customer submits the relayer's signed receipt
  for:
  - what
  - whose
- id: lock
  source: '0xaa517b16caadc44b542c843aafcaf274f6965016'
  file: Adjudicator.sol
  lines:
  - 746
  - 753
  has: require(compensationRecords[relayTxId].status == CompensationStatus.PENDING, "CompensationStatus must still
    be PENDING.");
  says: the relayer's deposit is locked only after a claim is PENDING and unpaid
  for:
  - notes
- id: init
  source: '0xaa517b16caadc44b542c843aafcaf274f6965016'
  file: Adjudicator.sol
  lines:
  - 639
  - 643
  has: receiptSigner = _receiptSigner;
  says: receiptSigner is set only by the one-time initializer
  for:
  - action
  - justification
- id: signer
  call: '0xaa517b16caadc44b542c843aafcaf274f6965016'
  fn: receiptSigner()(address)
  is: '0x02111C619c5B7E2AA5c1f5e09815BE264d925422'
  says: the receipt key is 0x02111c61… at the block
  for:
  - justification
- id: signer-code
  code: '0x02111c619c5b7e2aa5c1f5e09815be264d925422'
  is: empty
  says: 'the receipt key''s account has no code: an ECDSA key controls it'
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaa517b16caadc44b542c843aafcaf274f6965016'
  is: '0'
  says: the Adjudicator holds no ETH
  for:
  - justification
- id: relay
  call: '0xaa517b16caadc44b542c843aafcaf274f6965016'
  fn: relay()(address)
  is: '0x9b4FA5A1D9f6812e2B56B36fBde62736Fa82c2a7'
  says: the Adjudicator is initialized with a Relay
  for:
  - notes
- id: not-locked
  call: '0xaa517b16caadc44b542c843aafcaf274f6965016'
  fn: isLocked()(bool)
  is: 'false'
  says: the lock flag is not set
  for:
  - notes
- id: relay-no-islocked
  bytecode: '0x9b4fa5a1d9f6812e2b56b36fbde62736fa82c2a7'
  has: a4e2d634
  absent: true
  says: the Relay never calls isLocked, so it holds no deposit this flag locks
  for:
  - notes
- id: relay-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9b4fa5a1d9f6812e2b56b36fbde62736fa82c2a7'
  is: '0'
  says: the Relay holds no ETH
  for:
  - notes
- id: no-1271
  bytecode: '0xaa517b16caadc44b542c843aafcaf274f6965016'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 call in the code
  for:
  - what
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
  rating: MEDIUM
  pattern: PQ-15
reviews:
- who: r-aa517b16, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: lock() only sets the Adjudicator''s own flag; no contract holding a relayer deposit that
    reads it is shown (no dependents, Relay lacks isLocked and holds 0 ETH). It should say customers cannot open
    a claim or set the lock flag, and drop ''the relayer''s deposit'' unless a deposit contract that reads isLocked
    is shown. (the card was edited after this answer)'
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: any.sender Adjudicator (verified): a customer''s compensation claim needs a receipt the relayer signed
    earlier, re-recovered on chain against receiptSigner, set once at initialization with no setter. Kept MEDIUM
    PQ-15 (no update path; the claim function dies but nothing is locked: the Adjudicator holds no ETH). Candidate:
    which deposit contract, if any, reads isLocked. Reader correction from the refuter: what-2 no longer says a
    claim locks the relayer''s deposit, since no contract shown reads the flag (refuter''s checks added).'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: requestCompensation requires the receipt to recover to receiptSigner (Adjudicator.sol:687) after customers relied on it; receiptSigner is set only in initialize (639-643), and the key has no code"
  claims: "150d103043446ca6a58f05176c9c7c802024018fd42177144ef96f14f7d33198"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: "tools/verify_card.py, another model, from --prepare: Source re-read at 26,438,999: requestCompensation recovers the relayer's receipt signature and requires the fixed receiptSigner (set only in initialize). Question answered: no contract reads isLocked (only call ever is initialize; factory and Relay lack the selector), so nothing is locked: MEDIUM, l"
  claims: "d6758f0e15fed5949ae963b18e90e40e2d113548013bf6f345f1558433460bb3"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recheck/ecrecover: customers submit the receipt key's ECDSA receipt with all gas; only that key's code could vouch; signer, signer-code, balance, relay checks back the shortened notes"
  claims: "9c1912ebc921c4e87135ad67a7cb602026dec8f157fb97c9cabb0dea43cb8374"
related: []
---

## What happens

Customers claim compensation for missed deadlines with receipts the relayer signed. If the receipt key's account takes real code, they can no longer claim; a delegation keeps working. Only the receipt key's own code could vouch, which the party who relied on it cannot make it do.

## Evidence

- [requestCompensation](https://etherscan.io/address/0xaa517b16caadc44b542c843aafcaf274f6965016#code) recovers the relayer's receipt signature and requires it to equal the stored receiptSigner.

## Reviewer notes

### Mechanism

requestCompensation (lines 649-696) takes a RelayTx and the relayer's signature on its id, after the job deadline. It recovers the signature with ECDSA (recover, line 559) and requires the result to equal receiptSigner (line 687). If the relay has no record of the job before its deadline, the claim becomes PENDING; if the relayer does not pay through issueCompensation in time, anyone calls lock (lines 746-753), which sets the Adjudicator's own locked flag; no contract shown reads it (the Relay has no isLocked call and holds no ETH). receiptSigner is written only in initialize (lines 639-643), guarded by the initializer modifier; the contract is already initialized (slot 0) and has no owner or setter. At the block the receipt key 0x02111c619c5b7e2aa5c1f5e09815be264d925422 has no code, the relay is 0x9b4fa5a1d9f6812e2b56b36fbde62736fa82c2a7, the contract is not locked and holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Who reads isLocked: the Relay holds no isLocked selector; so no deposit shown sits behind the flag, and a failed claim costs only the customer's compensation path (impact liveness).
- Ruled out: another way to set or change receiptSigner: it is assigned only in initialize (line 642), and the initializer has run (slot 0 is 1).
- Ruled out: an ERC-1271 path for a receipt signer with code: recover calls ecrecover only (line 559).
- Ruled out: the relayer taking back a receipt without migrating: nothing in the contract revokes a receipt; only a record in the relay before the deadline defeats a claim (lines 690, 702-722).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
