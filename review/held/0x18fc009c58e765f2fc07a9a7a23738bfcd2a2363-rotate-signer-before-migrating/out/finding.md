---
id: sale-18fc009c-rotate-signer-before-migrating
format: 2
title: Cuties sale refuses rate-signed bids if its signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; an owner can replace the key with setSigner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363'
  name: Sale
  project: blockchain-cuties
  code: verified
  code_url: https://etherscan.io/address/0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: bid
  source: '0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363'
  file: Sale.sol
  line: 538
  has: require(isValidSignature(rate, expireAt, _v, _r, _s));
  says: bid requires the signed rate to be valid
  for:
  - evidence-1
  - what
- id: compare
  source: '0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363'
  file: Sale.sol
  line: 554
  has: return getSigner(rate, expireAt, _v, _r, _s) == signerAddress;
  says: the recovered address must equal the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363'
  file: Sale.sol
  line: 560
  has: return ecrecover(msgHash, _v, _r, _s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363'
  file: Sale.sol
  lines:
  - 548
  - 549
  has: signerAddress = _newSigner;
  says: an owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363'
  fn: isOwner(address)(bool)
  args:
  - '0x45f254fd3fef54f3a5a8d601d291f2a5bf9d8d67'
  is: true
  says: the deployer is still an owner at the block
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x45f254fd3fef54f3a5a8d601d291f2a5bf9d8d67'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: signer
  call: '0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363'
  fn: signerAddress()(address)
  is: '0x04ff7c9dcc4b711f5991350b7ca92223f9b148e8'
  says: the stored signer at the block
  for:
  - action
- id: signercode
  code: '0x04ff7c9dcc4b711f5991350b7ca92223f9b148e8'
  is: empty
  says: the signer has no code today
  for:
  - notes
- id: paused
  call: '0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363'
  fn: paused()(bool)
  is: false
  says: the sale is not paused
  for:
  - notes
- id: team
  source: '0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363'
  file: Sale.sol
  line: 5
  has: interface BlockchainCutiesERC1155Interface
  says: the verified source names Blockchain Cuties as the token it sells
  for:
  - project
- id: lot0
  call: '0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363'
  fn: isAvailable(uint32)(bool)
  args:
  - 0
  is: false
  says: lot 0 is not available at the block
  for:
  - what
- id: lot1
  call: '0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363'
  fn: isAvailable(uint32)(bool)
  args:
  - 1
  is: false
  says: lot 1 is not available at the block
  for:
  - what
- id: setlot
  source: '0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363'
  file: Sale.sol
  lines:
  - 274
  - 283
  has: emit LotChange(lotId);
  says: an owner opens a lot with setLot, which emits LotChange
  for:
  - what
- id: ctor
  source: '0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363'
  file: Sale.sol
  lines:
  - 61
  - 64
  has: ownerAddress[msg.sender] = true;
  says: the constructor only sets the deployer as owner and opens no lot
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-18fc009c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Blockchain Cuties sale: rate-priced bids pass only when ecrecover returns the stored signer (no
    code, live), with no ERC-1271 path and no unsigned route to a rate-priced lot (bidNative sells native-priced
    lots, bidWithPlugin is operator-only). Bids stop only if that signer moves to real code: a migration notice,
    INFORMATIONAL, PQ-17 (was LOW). An owner (the deployer, no code, 616 transactions) replaces the key with setSigner
    first. Whether any lot is open is not established (lots probed were closed; an owner can open one with setLot),
    so the card stays a candidate; holds $0, whose stays empty. Project from the interface name in the verified
    source; I ask the lead to confirm it. Refuter agreed; no corrections.'
- who: "skylenet:T-01a279ee-a373-77c4-ba6b-41a00411e77f, Anthropic Claude"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bid needs ecrecover to equal signerAddress (Sale.sol:538,554,560), no ERC-1271 or unsigned rate path; signer has no code; owner (no code) can setSigner (548)"
  claims: "ab320c430ca63daac65632560f9262d51b2644c0079f2276e44720fc6771b42c"
related: []
---

## What happens

For a rate-priced lot, the buyer sends a rate signed by the stored signer key, checked with ECDSA. If that key's account takes real code, those bids fail until an owner replaces it. The sale is dormant: the lots read are closed, and an owner can open one with setLot.

## Evidence

- [bid](https://etherscan.io/address/0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363#code) accepts a rate only when ecrecover returns the stored signerAddress; setSigner lets an owner replace it.

## Reviewer notes

### Mechanism

bid (lines 533-546) requires the lot's kind to be RATE_SIGN and isValidSignature(rate, expireAt, v, r, s) (line 538). isValidSignature compares getSigner with the stored signerAddress (line 554); getSigner calls ecrecover on keccak256(abi.encode(rate, expireAt)) (line 560). setSigner (line 548) is onlyOwner, which requires ownerAddress[msg.sender] (line 68). At the block signerAddress is 0x04ff7c9dcc4b711f5991350b7ca92223f9b148e8, an account with no code and 16,851 sent transactions. The deployer 0x45f254fd3fef54f3a5a8d601d291f2a5bf9d8d67 (creation tx 0xa01df39a2067274a64434de25dedc85645b615545baf5a82da6fc332af3fbf63, block 7,944,915) is still an owner and has no code. The contract is not paused. An explorer survey of this address finds no logs at all from deployment to the block (no LotChange, no Bid), and the constructor opens no lot, so no lot has ever been opened; every lot setter emits LotChange.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature only compares the ecrecover result (lines 552-561).
- Ruled out: a rated issue: the recovery is a plain ecrecover in Solidity 0.5 that forwards all gas, and the signed rate is fresh for each bid (expireAt), not a signature another party holds and acts on later.
- Ruled out: other paths: bidNative (line 524) needs no signature but only for NATIVE lots (line 528); bidWithPlugin (line 446) is operator-only. Neither helps a rate-signed lot.
- Ruled out: a key-state disproof: the signer is set and has no code at the block; the contract is not paused.

### Questions

- Whether the contract holds unpriced tokens (the Cuties ERC-1155 at token1155 0x56e3cea51769d9a21f68c85bd78145245dd74b73): not read, so the card says nothing about holdings beyond the priced value.
- Who besides the deployer is an owner: ownerAddress is a mapping with no events, so the full owner set is not listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
