---
id: madmangafomostone-3cab982c-fixed-signer
format: 2
title: MadMangaFOMOStone's fixed whitelist signer must not move to real code
status: confirmed
severity: INFORMATIONAL
justification: If the key takes real code, minters lose whitelist mints and cannot make it vouch; nothing replaces
  it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3cab982c10ca41f1a1992815b9185375c472cedc'
  name: MadMangaFOMOStone
  code: verified
  code_url: https://etherscan.io/address/0x3cab982c10ca41f1a1992815b9185375c472cedc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x772f9a921b942a4c4f8af9d7cc859ffa4ef8f4f5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the owner key free of real code while whitelist mints are open, or mint with mintBatch, which needs
  no signature.
evidence_level: source
checks:
- id: imm
  source: '0x3cab982c10ca41f1a1992815b9185375c472cedc'
  file: MadMangaFOMOStone.sol
  line: 1319
  has: address payable public immutable contract_owner;
  says: the signing key is immutable
  for:
  - evidence-1
  - justification
  - what
- id: set
  source: '0x3cab982c10ca41f1a1992815b9185375c472cedc'
  file: MadMangaFOMOStone.sol
  line: 1341
  has: contract_owner = _owner;
  says: it is set once, in the constructor
  for:
  - justification
  - what
- id: ver
  source: '0x3cab982c10ca41f1a1992815b9185375c472cedc'
  file: MadMangaFOMOStone.sol
  lines:
  - 1413
  - 1421
  has: a = verify(contract_owner, toString(msg.sender), _sig);
  says: mint checks a signature by contract_owner over the sender's own address
  for:
  - evidence-1
  - justification
  - what
- id: req
  source: '0x3cab982c10ca41f1a1992815b9185375c472cedc'
  file: MadMangaFOMOStone.sol
  line: 1423
  has: require(a, "You are not in the whitelist.");
  says: a failed check refuses the mint
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x3cab982c10ca41f1a1992815b9185375c472cedc'
  file: MadMangaFOMOStone.sol
  line: 1521
  has: return recover(ethSignMessageHash, _sig) == _signer;
  says: the recovered address must equal the key
  for:
  - evidence-1
  - justification
  - what
- id: rec
  source: '0x3cab982c10ca41f1a1992815b9185375c472cedc'
  file: MadMangaFOMOStone.sol
  line: 1534
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the recovery is ecrecover, with no ERC-1271 path
  for:
  - evidence-1
  - what
- id: setsig
  source: '0x3cab982c10ca41f1a1992815b9185375c472cedc'
  file: MadMangaFOMOStone.sol
  lines:
  - 1374
  - 1377
  has: signAddr = _addr;
  says: setSignAddr writes signAddr, which verify does not read
  for:
  - justification
  - what
- id: batch
  source: '0x3cab982c10ca41f1a1992815b9185375c472cedc'
  file: MadMangaFOMOStone.sol
  line: 1379
  has: function mintBatch(address account, uint256 num) external onlyOwner() {
  says: the owner mints to any account by a direct call, with no signature
  for:
  - action
- id: settime
  source: '0x3cab982c10ca41f1a1992815b9185375c472cedc'
  file: MadMangaFOMOStone.sol
  lines:
  - 1488
  - 1498
  has: saleConfig.startTime = _s;
  says: the owner can set a new round and sale window
  for:
  - what
- id: co
  call: '0x3cab982c10ca41f1a1992815b9185375c472cedc'
  fn: contract_owner()(address)
  is: '0x772f9a921b942a4c4f8af9d7cc859ffa4ef8f4f5'
  says: the signing key
  for:
  - action
  - what
- id: own
  call: '0x3cab982c10ca41f1a1992815b9185375c472cedc'
  fn: owner()(address)
  is: '0x772f9a921b942a4c4f8af9d7cc859ffa4ef8f4f5'
  says: the owner is the same address as the signing key
  for:
  - action
  - what
- id: ocode
  code: '0x772f9a921b942a4c4f8af9d7cc859ffa4ef8f4f5'
  is: empty
  says: the key's account has no code today
  for:
  - action
  - what
- id: onon
  nonce: '0x772f9a921b942a4c4f8af9d7cc859ffa4ef8f4f5'
  is: 178
  says: 'the owner key has sent transactions: it is live'
  for:
  - what
- id: sale
  call: '0x3cab982c10ca41f1a1992815b9185375c472cedc'
  fn: saleConfig()(uint8,uint32,uint32,uint32,uint256,uint256,uint256,uint256)
  is:
  - 1
  - 2
  - 4200
  - 1500
  - 1651636800
  - 1651741200
  - 100000000000000000
  - 80000000000000000
  says: round 1; the sale window ended on 2022-05-05
  for:
  - what
- id: r1
  call: '0x3cab982c10ca41f1a1992815b9185375c472cedc'
  fn: r1_num()(uint32)
  is: 1500
  says: round 1 is full (1,500 of 1,500)
  for:
  - what
- id: active
  call: '0x3cab982c10ca41f1a1992815b9185375c472cedc'
  fn: IsActive()(bool)
  is: true
  says: the sale is not switched off
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3cab982c, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-192, the reader who settled the row
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Whitelist mints need a signature of contract_owner, an immutable key; setSignAddr writes a variable
    nothing reads. Minters send the call and cannot make the key vouch: third-party, INFORMATIONAL, since only the
    refused mint is at stake. The sale is idle, but the same live key can open it again. Fix: mint with mintBatch,
    which needs no signature. The refuter agrees.'
- who: "reader-192"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify compares ecrecover with the immutable contract_owner (lines 1319, 1521); setSignAddr writes a variable verify never reads; the ended sale can be reopened by the owner"
  claims: "c269b18063031321cb89fde526752451d8cadea8f9843236f2c24a3e3a56807d"
related: []
---

## What happens

Whitelist mints need an ECDSA signature from contract_owner, a key fixed at deployment that nothing replaces. If that account takes real code, minters are refused and cannot make it vouch; an EIP-7702 delegation keeps working. The sale ended in May 2022; the owner, the same key, can reopen it.

## Evidence

- [mint](https://etherscan.io/address/0x3cab982c10ca41f1a1992815b9185375c472cedc#code) recovers the whitelist signature with ecrecover and requires the immutable contract_owner.

## Reviewer notes

### Mechanism

mint (lines 1404-1465) builds a message from msg.sender (plus 'fomostone' for type 3) and calls verify(contract_owner, ...) (lines 1416 and 1420), then requires the result (line 1423). verify (lines 1517-1522) recovers with ecrecover (line 1534) and compares with contract_owner, which is immutable (line 1319) and set in the constructor (line 1341). setSignAddr (lines 1374-1377) changes signAddr, which nothing reads: it does not replace the key. At the block contract_owner and owner() are the same EOA (nonce 178, no code). The sale is idle: round 1, window 2022-05-04 to 2022-05-05, round 1 full (1,500 of 1,500), IsActive true; the owner can reopen it with set_round and set_time. The owner can also mint to any account with mintBatch, an onlyOwner call that needs no signature and keeps working after the owner key takes real code. Amended text: minters send the owner's signature and lose the mint when it is refused; they cannot make the key vouch and no direct call replaces it: unfixed third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verify has none (lines 1517-1522).
- Ruled out: setSignAddr as a way to replace the key: it writes signAddr (line 1376), which verify never reads; contract_owner is immutable (line 1319).
- Ruled out: a path closed for good: the owner, a live EOA, can set a new round and window (set_round, set_time, lines 1488-1498).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the remaining gas (line 1534).
- Ruled out: public_mint as the minters' second path: it needs round 3, which only the owner can set (lines 1468-1470, 1488-1492).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
