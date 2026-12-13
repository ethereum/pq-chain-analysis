---
id: antv2-a117000000e3-signed-shortcut-lost
format: 2
title: 'Unused ANT v2 copy: holders whose accounts take real code lose permits'
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals and transfers stop for a holder that moves to real code; direct calls stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa117000000e374afd3689c684010fb13418a6b25'
  name: ANTv2
  code: verified
  code_url: https://etherscan.io/address/0xa117000000e374afd3689c684010fb13418a6b25#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve and transfer directly; signed permits and transfers
  stop for them.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa117000000e374afd3689c684010fb13418a6b25'
  file: ANTv2.sol
  line: 99
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa117000000e374afd3689c684010fb13418a6b25'
  file: ANTv2.sol
  line: 101
  has: require(recoveredAddress != address(0) && recoveredAddress == signer, "ANTV2:INVALID_SIGNATURE");
  says: the recovered address must equal the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0xa117000000e374afd3689c684010fb13418a6b25'
  file: ANTv2.sol
  lines:
  - 170
  - 177
  has: _validateSignedData(owner, encodedData, v, r, s);
  says: permit sets an allowance only on the owner's ECDSA signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: twa
  source: '0xa117000000e374afd3689c684010fb13418a6b25'
  file: ANTv2.sol
  lines:
  - 196
  - 202
  has: _validateSignedData(from, encodedData, v, r, s);
  says: transferWithAuthorization moves tokens only on the sender's ECDSA signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0xa117000000e374afd3689c684010fb13418a6b25'
  file: ANTv2.sol
  lines:
  - 150
  - 152
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0xa117000000e374afd3689c684010fb13418a6b25'
  file: ANTv2.sol
  lines:
  - 155
  - 157
  has: _transfer(msg.sender, to, value);
  says: transfer moves the caller's tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xa117000000e374afd3689c684010fb13418a6b25'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: minter
  call: '0xa117000000e374afd3689c684010fb13418a6b25'
  fn: minter()(address)
  is: '0xb2dbeb75051ff6eaadc485d1ff10ff788c0d567c'
  says: the minter is the migration contract
  for:
  - what
- id: migv2
  call: '0xb2dbeb75051ff6eaadc485d1ff10ff788c0d567c'
  fn: antv2()(address)
  is: '0xa117000000e374afd3689c684010fb13418a6b25'
  says: the minter is a migration contract whose ANT v2 is this address
  for:
  - what
- id: migv1
  call: '0xb2dbeb75051ff6eaadc485d1ff10ff788c0d567c'
  fn: antv1()(address)
  is: '0x960b236a07cf122663c4303350609a66a7b288c0'
  says: the migration contract's ANT v1 is the ANT v1 token
  for:
  - notes
- id: migmint
  bytecode: '0xb2dbeb75051ff6eaadc485d1ff10ff788c0d567c'
  has: 6340c10f19
  says: the migration contract's code pushes the mint(address,uint256) selector
  for:
  - notes
- id: migowner
  call: '0xb2dbeb75051ff6eaadc485d1ff10ff788c0d567c'
  fn: owner()(address)
  is: '0xbeefbeef03c7e5a1c29e0aa675f8e16aee0a5fad'
  says: the migration contract's owner
  for:
  - notes
- id: initowner
  call: '0xb2dbeb75051ff6eaadc485d1ff10ff788c0d567c'
  data: '0x66aa56c5'
  from: '0xbeefbeef03c7e5a1c29e0aa675f8e16aee0a5fad'
  is: 0x
  says: initiate() succeeds when its owner calls it
  for:
  - notes
- id: initother
  call: '0xb2dbeb75051ff6eaadc485d1ff10ff788c0d567c'
  data: '0x66aa56c5'
  reverts_with: ANTV2_MIG:NOT_INITIATOR
  says: initiate() refuses other callers
  for:
  - notes
- id: mintfn
  source: '0xa117000000e374afd3689c684010fb13418a6b25'
  file: ANTv2.sol
  line: 136
  has: function mint(address to, uint256 value) external onlyMinter returns (bool) {
  says: the minter can mint
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-a1170000, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: this ANT v2 copy''s permit and transferWithAuthorization accept only ECDSA
    (ANTv2.sol 91-102, 170-203); approve and transfer need no signature. No supply yet, but the migration contract''s
    owner can still call initiate(). LOW to INFORMATIONAL; refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: same ANT v2 ECDSA-only permit and authorization; dormant: supply 0, the migration contract's owner can still call initiate(), as the card says"
  claims: "bb1c677f60b1e4b407e7d947f51e02c5d1c4813bbee5aac7a8ef299fcc5dcadc"
related: []
---

## What happens

This copy of the ANT v2 token lets a holder approve by permit or move tokens by a signed transfer, checked with ECDSA against the holder. A holder whose account takes real code loses both; direct approve and transfer still work. No tokens exist here at the block; its minter is a migration contract.

## Evidence

- [_validateSignedData](https://etherscan.io/address/0xa117000000e374afd3689c684010fb13418a6b25#code) recovers the signer with ecrecover and requires it to equal the holder named in the call.
- [permit and transferWithAuthorization](https://etherscan.io/address/0xa117000000e374afd3689c684010fb13418a6b25#code) both use that check; approve and transfer act for the caller.

## Reviewer notes

### Mechanism

permit (lines 170-177) and transferWithAuthorization (lines 179-203) hash the request and call _validateSignedData, which recovers the signer with ecrecover (line 99) and requires it to be non-zero and equal to the owner or from address (line 101). There is no ERC-1271 branch. approve (150-153) and transfer (155-158) act for msg.sender with no signature, so a holder whose account takes real code keeps the same acts by direct call. At block 26,438,999 totalSupply() is 0. minter() is 0xb2dbeb75051ff6eaadc485d1ff10ff788c0d567c, a migration contract whose antv1() is the ANT v1 token 0x960b236a07cf122663c4303350609a66a7b288c0 and whose antv2() is this address; its bytecode holds the mint(address,uint256) selector. Its initiate() reverts with ANTV2_MIG:NOT_INITIATOR for other callers and succeeds in a call from its owner(), 0xbeefbeef03c7e5a1c29e0aa675f8e16aee0a5fad. mint (line 136) and changeMinter (line 141) are minter-only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path-closed: not closed for good. The minter is still set to the migration contract (minter() at the block), mint is open to the minter (line 136), the migration contract's code calls mint, and its owner 0xbeefbeef03c7e5a1c29e0aa675f8e16aee0a5fad can call initiate() (a call from it at the block succeeds). The path is dormant: total supply is 0, so no holder can use permit today.
- Ruled out: erc1271: _validateSignedData (lines 91-102) has no ERC-1271 or code-size branch.
- Ruled out: a rated issue: ecrecover is a plain Solidity call that forwards all gas (line 99), and no signature here is checked later on behalf of another party.
- Ruled out: the ANT v2 token in use is another address, 0xa117000000f279d81a1d3cc75430faa017fa5a2e, with different runtime code (code hash 0x1ccd87a6... against 0xfe9addad... here) and its own minter 0xdff202a4238458bf49a1eee7bc5582a45bbe0e38; it is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
