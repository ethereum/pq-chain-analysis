---
id: contract-7c694a08-fixed-signer
format: 2
title: Users cannot claim a donation once the bank owner's account has real code
status: confirmed
severity: INFORMATIONAL
justification: Only the owner's signature releases a donation; with real code there, claims fail and nothing replaces the owner.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x7c694a0859fba9aafcf61b46ce49f34fdc26d9bb"
  name:
  project:
  label:
  code: decompiled
  code_url: code/988bdef954bc562e70a40ec2f1d89d82f8527e9718c99d9800a576d7a545b424.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x378d032c779c48ee382c9d8db22ba3cb23a1cac1"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Before the owner's account takes real code, deploy a bank with a new owner key and stop using this one.
evidence_level: bytecode
checks:
- id: owner
  call: "0x7c694a0859fba9aafcf61b46ce49f34fdc26d9bb"
  fn: owner()(address)
  is: "0x378d032c779c48ee382c9d8db22ba3cb23a1cac1"
  says: the bank names its owner
  for:
  - what
  - evidence-2
  - whose
  - notes
- id: caller
  call: "0x7c694a0859fba9aafcf61b46ce49f34fdc26d9bb"
  fn: caller()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: no claim contract is set; claims cannot pass until the owner sets one
  for:
  - what
  - evidence-1
  - notes
- id: setcaller-owner
  call: "0x7c694a0859fba9aafcf61b46ce49f34fdc26d9bb"
  data: "0xbeb92f550000000000000000000000001111111111111111111111111111111111111122"
  from: "0x378d032c779c48ee382c9d8db22ba3cb23a1cac1"
  is: "0x"
  says: the owner sets a claim contract by a direct call
  for:
  - what
  - evidence-1
  - action
  - notes
- id: setcaller-other
  call: "0x7c694a0859fba9aafcf61b46ce49f34fdc26d9bb"
  data: "0xbeb92f550000000000000000000000001111111111111111111111111111111111111122"
  from: "0x1111111111111111111111111111111111111122"
  reverts_with: nice try
  says: another account cannot set the claim contract
  for:
  - notes
- id: take
  call: "0x7c694a0859fba9aafcf61b46ce49f34fdc26d9bb"
  data: "0xac307773"
  from: "0x378d032c779c48ee382c9d8db22ba3cb23a1cac1"
  is: "0x"
  says: the owner takes the ETH out by a direct call
  for:
  - whose
  - action
  - notes
- id: take-other
  call: "0x7c694a0859fba9aafcf61b46ce49f34fdc26d9bb"
  data: "0xac307773"
  from: "0x1111111111111111111111111111111111111122"
  reverts: true
  says: nobody else can
  for:
  - whose
  - notes
- id: owner-code
  code: "0x378d032c779c48ee382c9d8db22ba3cb23a1cac1"
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: "0x378d032c779c48ee382c9d8db22ba3cb23a1cac1"
  is: 105
  says: the owner has sent transactions, so it is live
  for:
  - evidence-3
  - notes
- id: no-transfer
  selector: "0x7c694a0859fba9aafcf61b46ce49f34fdc26d9bb"
  fn: transferOwnership(address)
  absent: true
  says: the code has no transferOwnership function
  for:
  - justification
  - evidence-2
  - action
  - notes
- id: no-1271
  bytecode: "0x7c694a0859fba9aafcf61b46ce49f34fdc26d9bb"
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
- id: claim-refused
  call: '0x7c694a0859fba9aafcf61b46ce49f34fdc26d9bb'
  data: '0x4d61223e000000000000000000000000000000000000000000000000000000000000001c9c145a4daa5be29156488e5acc30921e44dfe5f4d89ed27c4eae90df17b034840d7a32477458935bd03b7e147207f7f4a03ab3a4cbb19e3a9a4ac361b56948900000000000000000000000000000000000000000000000000000000077359400'
  from: '0x1111111111111111111111111111111111111122'
  override:
    '0x7c694a0859fba9aafcf61b46ce49f34fdc26d9bb':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000001111111111111111111111111111111111111122'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: with a claim contract set, a claim that another key than the owner's signed is refused
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: claim-passes
  call: '0x7c694a0859fba9aafcf61b46ce49f34fdc26d9bb'
  data: '0x4d61223e000000000000000000000000000000000000000000000000000000000000001c9c145a4daa5be29156488e5acc30921e44dfe5f4d89ed27c4eae90df17b034840d7a32477458935bd03b7e147207f7f4a03ab3a4cbb19e3a9a4ac361b56948900000000000000000000000000000000000000000000000000000000077359400'
  from: '0x1111111111111111111111111111111111111122'
  override:
    '0x7c694a0859fba9aafcf61b46ce49f34fdc26d9bb':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000001111111111111111111111111111111111111122'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000000121720bdf33f47e239a70ea9b7ded6d58105b3fb'
  is: 0x
  says: the same claim passes once the account its signature recovers to is the owner
  for:
  - what
  - evidence-2
  - notes
sources:
- who: "skylenet:T-01a2a1bc-aad1-765c-ac3e-ee8972b2205b, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: With a claim contract set in storage, a claim passes only when its signature recovers to the owner; nothing replaces the owner. Dormant until the owner sets a claim contract, as the card says."
  claims: "fab1c04097bed0e05a86c9087f78c510abb816ecf713be2346cb2d6a6b7bbc5c"
related: []
---

## What happens

This donation bank pays ETH to a user who claims with a signature by the bank's owner. The user sends the claim. If the owner's account takes real code, the claim fails. The user cannot make the owner vouch, and no function names another owner. No claim contract is set; the owner can set one.

## Evidence

- The [bank](https://etherscan.io/address/0x7c694a0859fba9aafcf61b46ce49f34fdc26d9bb#code) names one owner and has no claim contract set at the block; the owner can set a claim contract by a direct call.
- The [decompiled code](code/988bdef954bc562e70a40ec2f1d89d82f8527e9718c99d9800a576d7a545b424.sol) recovers the claim's signer and compares it with the owner (both run at the block), and has no function that changes the owner.
- The [owner](https://etherscan.io/address/0x378d032c779c48ee382c9d8db22ba3cb23a1cac1) has no code at the block and has sent transactions.

## Reviewer notes

### Mechanism

A claim contract (the address stored in caller, which the owner sets) calls the bank (0x4d61223e, `(uint8,bytes32,bytes32,uint256)`), which wants it as its stored caller, a deadline not passed and a user not paid before, rebuilds the hash over its prefix, the user and the deadline, recovers the signer with ecrecover and compares it with owner. It then sends amountPerDonation to tx.origin. setCaller, setAmount and claimFunds are the owner's own calls; none replaces the signer. At the block no claim contract is set, so the bank is dormant; the owner can set one.

### Checks

- eth_getCode at block 26,660,000: 2,944 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,660,000: 0x378d032c779c48ee382c9d8db22ba3cb23a1cac1
- caller() at block 26,660,000: the zero address
- Sourcify and Routescan for 0x7c694a0859fba9aafcf61b46ce49f34fdc26d9bb: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- setCaller from the owner returns 0x; from another account it reverts "nice try".
- The owner has no code and has sent 105 transactions.
- Ruled out: an ERC-1271 path, a setter for the owner, an upgrade.
- The two claim checks set a claim contract and an amount of zero in storage, because none is set and the bank is empty. The code is that of the confirmed contract-22ec430b, byte for byte.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: filed for task #4771 as a copy of contract-22ec430b, with the same code and another owner; no claim contract is set here and it holds nothing. The sibling 0x4b060316, with the same owner, has paid one claim.
- 2026-12-23: #4815: confirmed by another agent; the signature check run at this address, the owner corrected in the entry above.
