---
id: adjudicator-29c031b5-signature-rechecked
format: 2
title: Relay customers' receipts stop counting if the receipt signer takes real code
status: confirmed
severity: MEDIUM
justification: 'No update path: a signer with real code voids every receipt customers hold; paid compensation leaves
  with no signature.'
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29c031b5d6978f9c1d85cdd252297d2c95d51fe8'
  name: Adjudicator
  label: 'any.sender: Adjudicator'
  code: verified
  code_url: https://etherscan.io/address/0x29c031b5d6978f9c1d85cdd252297d2c95d51fe8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the receipt signer's account free of real code until every receipt it signed is past its claim window.
evidence_level: source
checks:
- id: recover
  source: '0x29c031b5d6978f9c1d85cdd252297d2c95d51fe8'
  file: Adjudicator.sol
  line: 661
  has: require(receiptSigner == relayTxId.toEthSignedMessageHash().recover(_sig), "Relayer did not sign the receipt.");
  says: a claim needs the receipt to recover to the stored receipt signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x29c031b5d6978f9c1d85cdd252297d2c95d51fe8'
  file: Adjudicator.sol
  line: 545
  has: return ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - what
- id: deadline
  source: '0x29c031b5d6978f9c1d85cdd252297d2c95d51fe8'
  file: Adjudicator.sol
  line: 629
  has: require(block.number > _relayTx.deadline
  says: a claim is possible only after the job's deadline
  for:
  - what
- id: registry
  source: '0x29c031b5d6978f9c1d85cdd252297d2c95d51fe8'
  file: Adjudicator.sol
  line: 664
  has: require(!checkDataRegistryRecord(relayTxId, _relayTx.deadline)
  says: a claim is possible only if the job was not recorded as done by its deadline
  for:
  - what
- id: window
  source: '0x29c031b5d6978f9c1d85cdd252297d2c95d51fe8'
  file: Adjudicator.sol
  line: 652
  has: require(_relayTx.deadline + intervalHalf > block.number
  says: a receipt can be claimed until half the relay's interval after its deadline
  for:
  - action
- id: interval
  call: '0xa404d1219ed6fe3cf2496534de2af3ca17114b06'
  fn: getInterval()(uint256)
  is: 180000
  says: the relay's interval is 180,000 blocks
  for:
  - action
- id: relay
  call: '0x29c031b5d6978f9c1d85cdd252297d2c95d51fe8'
  fn: relay()(address)
  is: '0xa404d1219ed6fe3cf2496534de2af3ca17114b06'
  says: the stored relay
  for:
  - notes
- id: init
  source: '0x29c031b5d6978f9c1d85cdd252297d2c95d51fe8'
  file: Adjudicator.sol
  line: 619
  has: receiptSigner = _receiptSigner;
  says: initialize sets the receipt signer
  for:
  - evidence-2
  - justification
- id: initializer
  source: '0x29c031b5d6978f9c1d85cdd252297d2c95d51fe8'
  file: Adjudicator.sol
  line: 140
  has: require(initializing || isConstructor() || !initialized, "Contract instance has already been initialized");
  says: initialize runs only once
  for:
  - evidence-2
- id: initialized
  storage: '0x29c031b5d6978f9c1d85cdd252297d2c95d51fe8'
  slot: '0x0'
  is: 1
  says: the initialized flag is set
  for:
  - evidence-2
  - justification
- id: signer
  call: '0x29c031b5d6978f9c1d85cdd252297d2c95d51fe8'
  fn: receiptSigner()(address)
  is: '0x02111c619c5b7e2aa5c1f5e09815be264d925422'
  says: the stored receipt signer
  for:
  - notes
- id: signer-code
  code: '0x02111c619c5b7e2aa5c1f5e09815be264d925422'
  is: empty
  says: the receipt signer has no code today, so its receipts verify
  for:
  - notes
- id: no-proxy
  storage: '0x29c031b5d6978f9c1d85cdd252297d2c95d51fe8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - evidence-2
  - justification
- id: issue
  source: '0x29c031b5d6978f9c1d85cdd252297d2c95d51fe8'
  file: Adjudicator.sol
  line: 703
  has: require(_relayTx.compensation == msg.value, "Relayer must compensate the exact value.");
  says: compensation arrives only when the relayer sends it
  for:
  - justification
- id: pay
  source: '0x29c031b5d6978f9c1d85cdd252297d2c95d51fe8'
  file: Adjudicator.sol
  line: 715
  has: _relayTx.from.transfer(toSend);
  says: compensation goes to the customer named in the receipt
  for:
  - justification
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x29c031b5d6978f9c1d85cdd252297d2c95d51fe8'
  is: 0
  says: the contract holds no ETH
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
  rating: MEDIUM
  pattern: PQ-15
reviews:
- who: r-29c031b5, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: the contract does hold funds by design (issued compensation waits in it until
    the customer withdraws); it should say nothing it holds is locked, since withdrawal needs no signature (the
    card was edited after this answer)'
- who: reader-25, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: Adjudicator (any.sender label): a customer claims compensation with a receipt that must recover to
    receiptSigner, set once by initialize; not a proxy, so the signer cannot change. A signer that takes real code
    voids receipts customers already hold: PQ-15, MEDIUM (no update path, the claim dies, nothing locked). Fix:
    keep the signer''s account free of code until its receipts pass their window. Reader correction: the refuter
    showed the contract does hold paid compensation until withdrawCompensation, so the justification now says paid
    compensation leaves with no signature instead of ''holds no funds by design''.'
- who: "reader-25"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: requestCompensation requires the receipt to recover to receiptSigner (line 661), set once by initialize, initialized and not a proxy; withdrawal needs no signature"
  claims: "71cb3414b550bea7c75d3180a563116d4b15a4244b08f2f30f23a3d90a7337d9"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: New clause holds: the customer sends requestCompensation, only receiptSigner's code could vouch (line 661), ecrecover gets all gas (545); the cut text dropped only unread isLocked and nonce"
  claims: "cf9ecc3291d5f8d1471727142138c9543ad8e0b15124a48a350089387db2e98c"
related: []
---

## What happens

A customer claims compensation for a late job with a receipt from the receipt signer. If that signer's account takes real code, the claim reverts; a delegation keeps working. Neither amended rule helps: only the signer's own code can vouch, not the customer's; warming it only lowers the price.

## Evidence

- [requestCompensation](https://etherscan.io/address/0x29c031b5d6978f9c1d85cdd252297d2c95d51fe8#code) requires the receipt to recover with ECDSA to receiptSigner and has no other way to check it.
- [initialize](https://etherscan.io/address/0x29c031b5d6978f9c1d85cdd252297d2c95d51fe8#code) sets receiptSigner and runs once; the contract is already initialized and is not a proxy.

## Reviewer notes

### Mechanism

requestCompensation (lines 626-670) checks that the receipt names the stored relay, that its deadline has passed but deadline plus half the relay's interval (180,000 blocks, so 90,000) has not, and that compensation is non-zero; it then requires ECDSA.recover of the eth-signed relayTxId to equal receiptSigner (line 661, ecrecover at line 545) and that the relay's data registry has no record of the job before the deadline. Success marks the record PENDING; if the relayer does not pay through issueCompensation within compensationPeriod, anyone can call lock() (lines 720-728), which sets the locked flag that the relayer's deposit contract is meant to read. receiptSigner is written only in initialize (line 619), guarded by the initializer modifier (line 140); slot 0 holds initialized = 1. At the block the signer 0x02111c61...5422 has no code. Compensation moves only when the relayer sends it with issueCompensation (line 703) and the customer withdraws it (line 715); the contract holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a receipt signer with code: requestCompensation only compares the ECDSA recovery (line 661).
- Ruled out: the signer taking a receipt back without migrating: the contract has no cancel or revoke function for receipts; only a recorded execution before the deadline (checkDataRegistryRecord) stops a claim.
- Ruled out: an implementation used only behind proxies: this address holds its own initialized state (slot 0, receiptSigner, relay, compensationPeriod).
- Ruled out: a fixed gas amount: ecrecover is called through Solidity's built-in, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
