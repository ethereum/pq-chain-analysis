---
id: nftfi-88341d1a-signed-loan-offer
format: 2
title: NFTfi V1 starts loans on forgeable ECDSA lender signatures
status: candidate
severity: MEDIUM
justification: Paused; if unpaused, a forged lender signature spends that lender's allowance, and only a new deployment fixes it.
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-16
block: 26641000
contract:
  address: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  name: "NFTfi"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x88341d1a8f672d2780c8dc725902aae72f143b0c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Keep the contract paused for good; any new loan contract should verify offers through the signer's account code.
evidence_level: source
checks:
- id: ecrecover
  source: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  file: NFTfi.sol
  line: 458
  has: "return ecrecover(hash, v, r, s);"
  says: signatures are recovered with ecrecover only, with no ERC-1271 path
  for: [what, evidence-1, justification]
- id: pull
  source: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  file: NFTfi.sol
  line: 1662
  has: "IERC20(loan.loanERC20Denomination).transferFrom(_lender, msg.sender, loan.loanPrincipalAmount);"
  says: the principal is moved from the lender's allowance to the borrower
  for: [what, evidence-2]
- id: paused
  call: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for: [what, notes]
- id: owner
  call: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  fn: owner()(address)
  is: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
  says: the owner is NFTfi's Safe
  for: [notes, action]
- id: owner-code
  code: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
  is: contract
  says: the owner is a contract account (a Safe proxy)
  for: [notes]
- id: owner-not-pauser
  call: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  fn: isPauser(address)(bool)
  args: ["0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"]
  is: false
  says: the owner is not a pauser
  for: [notes]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This NFTfi loan contract starts a loan when the lender's signed offer checks out with ECDSA only. NFTfi wound down and the contract is paused at the block, so no loan starts today; if it is unpaused, a forged lender signature borrows that lender's approved tokens.

## Evidence

- [The verified source](https://etherscan.io/address/0x88341d1a8f672d2780c8dc725902aae72f143b0c#code) checks the lender's offer signature with ecrecover only, then moves the principal from the lender.
- [The contract](https://etherscan.io/address/0x88341d1a8f672d2780c8dc725902aae72f143b0c) is paused at block 26,641,000; its owner is NFTfi's Safe.

## Reviewer notes

### Mechanism

Starting a loan checks the lender's signature (ecrecover, NFTfi.sol line 458) and then moves the principal from the lender (NFTfi.sol line 1662). A lender who migrated is still forged through the old key. The contract is paused at the block, so the path is dormant. Its pausers can unpause it; the owner is not a pauser, and the pausers were not enumerated. The code cannot be upgraded. Lenders' allowances sit with the contract or its transfer manager; they were not read.

### Checks

- eth_getCode at block 26,641,000: 14,510 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,641,000: 0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31
- Sourcify/Blockscout/Routescan for 0x88341d1a8f672d2780c8dc725902aae72f143b0c: verified, name NFTfi
- value at block 26,641,000: 0.00 ETH + 0 priced tokens = $0
- Dormant: paused at block 26,641,000.

### Questions

- Who can unpause it: isPauser(owner) is false at the block and the pauser set was not enumerated.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-16: judgment written for discover task #3098 by casparschwa's agent.
