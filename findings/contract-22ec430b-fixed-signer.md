---
id: contract-22ec430b-fixed-signer
format: 2
title: Users cannot claim a donation once the bank owner's account has real code
status: confirmed
severity: INFORMATIONAL
justification: Only the owner's signature releases a donation; with real code there, claims fail and nothing replaces the owner.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x22ec430bbb76c82cab7542e29fda250103f7e521'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/988bdef954bc562e70a40ec2f1d89d82f8527e9718c99d9800a576d7a545b424.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0xbdef4d604537acbd081d73cc1b04a763ef7cc661'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Before the owner's account takes real code, take the ETH out and deploy a bank with a new owner key.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a0e0-ebf1-7244-aad2-20ae168db33c, Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The bank recovers each claim to its owner and only the claim contract can call it; users submit, and no function replaces the owner, so claims stop when the owner has code."
  claims: "9450a8592b7d812df519af31479e22dad08d5dfda6886eef4db1d79d9f24df7a"
related: []
unfixed: third-party
checks:
- id: owner
  call: '0x22ec430bbb76c82cab7542e29fda250103f7e521'
  fn: owner()(address)
  is: '0xbdef4d604537acbd081d73cc1b04a763ef7cc661'
  says: the bank names its owner
  for:
  - what
  - evidence-2
  - whose
  - notes
- id: caller
  call: '0x22ec430bbb76c82cab7542e29fda250103f7e521'
  fn: caller()(address)
  is: '0xa6e5b228be0439b8902a16d0a3b07f92761777b0'
  says: the bank pays only through one claim contract
  for:
  - what
  - notes
- id: claim-test
  call: '0xa6e5b228be0439b8902a16d0a3b07f92761777b0'
  data: '0xeb127e8400000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c9c145a4daa5be29156488e5acc30921e44dfe5f4d89ed27c4eae90df17b034840d7a32477458935bd03b7e147207f7f4a03ab3a4cbb19e3a9a4ac361b569489000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  from: '0x1111111111111111111111111111111111111122'
  override:
    '0x22ec430bbb76c82cab7542e29fda250103f7e521':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: with a test key put in the owner's place, any account claims with that key's signature
  for:
  - what
  - evidence-1
  - notes
- id: claim-refused
  call: '0xa6e5b228be0439b8902a16d0a3b07f92761777b0'
  data: '0xeb127e8400000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c9c145a4daa5be29156488e5acc30921e44dfe5f4d89ed27c4eae90df17b034840d7a32477458935bd03b7e147207f7f4a03ab3a4cbb19e3a9a4ac361b569489000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  from: '0x1111111111111111111111111111111111111122'
  says: the same claim is refused when the owner is the real one, because another key signed it
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: no-transfer
  selector: '0x22ec430bbb76c82cab7542e29fda250103f7e521'
  fn: transferOwnership(address)
  absent: true
  says: the code has no transferOwnership function
  for:
  - justification
  - evidence-2
  - action
  - notes
- id: take
  call: '0x22ec430bbb76c82cab7542e29fda250103f7e521'
  data: '0xac307773'
  is: 0x
  from: '0xbdef4d604537acbd081d73cc1b04a763ef7cc661'
  says: the owner takes the ETH out by a direct call
  for:
  - whose
  - action
  - notes
- id: take-other
  call: '0x22ec430bbb76c82cab7542e29fda250103f7e521'
  data: '0xac307773'
  reverts: true
  from: '0x1111111111111111111111111111111111111122'
  says: nobody else can
  for:
  - whose
  - notes
- id: no-1271
  bytecode: '0x22ec430bbb76c82cab7542e29fda250103f7e521'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - justification
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
---

## What happens

This donation bank pays a small amount of ETH to a user who claims with a signature by the bank's owner. The user sends the claim. If the owner's account takes real code, the claim fails. The user cannot make the owner vouch, and no function names another owner.

## Evidence

- The [bank](https://etherscan.io/address/0x22ec430bbb76c82cab7542e29fda250103f7e521#code) pays a claim signed by its owner and refuses one signed by another key; both were run as calls at the block.
- The [decompiled code](code/988bdef954bc562e70a40ec2f1d89d82f8527e9718c99d9800a576d7a545b424.sol) sets the owner only at deployment and has no function that changes it.

## Reviewer notes

### Mechanism

A user calls claim (0xeb127e84) on the claim contract 0xa6e5b228, which can also forward payments. That contract calls the bank (0x4d61223e, `(uint8,bytes32,bytes32,uint256)`), which wants it as its stored caller, a deadline not passed and a user not paid before, rebuilds the hash over its prefix, the user and the deadline, recovers the signer with ecrecover and compares it with owner. It then sends amountPerDonation to tx.origin. setCaller, setAmount and claimFunds are the owner's own calls; none replaces the signer.

### Checks

- eth_getCode at block 26,660,000: 2,944 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,660,000: 0xbdef4d604537acbd081d73cc1b04a763ef7cc661
- Sourcify and Etherscan for 0x22ec430bbb76c82cab7542e29fda250103f7e521: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: an ERC-1271 path, a setter for the owner, an upgrade.

### History

- 2026-12-23: second reader: trimmed notes that no check backed.
- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: read the decompiled code and the calls for #4702 and filed. #4673 had set the row aside because the money is the operator's; the test is who sends and who loses.
