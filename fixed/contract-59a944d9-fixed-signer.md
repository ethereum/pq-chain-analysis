---
id: contract-59a944d9-fixed-signer
format: 2
title: Owner must free the gas reserve before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the fixed owner account takes real code; the ETH reserved for gas then stays locked here.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x59a944d96b4d8f95444e91b2c0290aca2267f965'
  code: bytecode
  code_url: https://etherscan.io/address/0x59a944d96b4d8f95444e91b2c0290aca2267f965#code
  copies: 1
  admin: '0x2d03f2b283fc90da454383afa8080293c8336448'
value:
  usd: 14
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: 'Accept that the reserve is lost before moving the owner to real code: each signed withdrawal frees less
  than its own fee.'
evidence_level: bytecode
checks:
- id: owner
  call: '0x59a944d96b4d8f95444e91b2c0290aca2267f965'
  fn: owner()(address)
  is: '0x2d03f2b283fc90da454383afa8080293c8336448'
  says: the stored owner is 0x2d03…6448
  for:
  - action
  - evidence-2
  - what
  - whose
- id: owner-code
  code: '0x2d03f2b283fc90da454383afa8080293c8336448'
  is: delegation
  target: '0x03a8a3ae0b496f6988f467798beb60bd3c81f4ac'
  says: the owner account holds an EIP-7702 delegation, not real code
  for:
  - evidence-2
- id: gas-balance
  call: '0x59a944d96b4d8f95444e91b2c0290aca2267f965'
  fn: gasBalance()(uint256)
  is: 7760000000000000
  says: the gas reserve is 0.00776 ETH
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x59a944d96b4d8f95444e91b2c0290aca2267f965'
  is: 7760000000000000
  says: the contract holds 0.00776 ETH, all of it the reserve
  for:
  - evidence-2
  - what
- id: reserve
  call: '0x59a944d96b4d8f95444e91b2c0290aca2267f965'
  fn: withdrawFunds(uint256)()
  args:
  - 1
  from: '0x2d03f2b283fc90da454383afa8080293c8336448'
  reverts_with: Insufficient balance
  says: the owner cannot withdraw even 1 wei past the reserve
  for:
  - justification
  - what
- id: free-zero
  call: '0x59a944d96b4d8f95444e91b2c0290aca2267f965'
  fn: withdrawFunds(uint256)()
  args:
  - 0
  from: '0x2d03f2b283fc90da454383afa8080293c8336448'
  is: 0x
  says: withdrawFunds runs for the owner when the amount fits above the reserve
  for:
  - what
- id: only-owner
  call: '0x59a944d96b4d8f95444e91b2c0290aca2267f965'
  fn: withdrawFunds(uint256)()
  args:
  - 0
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Only owner
  says: only the owner can withdraw the ETH
  for:
  - whose
- id: sig-other
  call: '0x59a944d96b4d8f95444e91b2c0290aca2267f965'
  data: '0x8f7f4fe500000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000416ec40d95c458e436abcb9e77c50c9aa6059687cb407b15f4811c91ce03b451c824eaf248df4ecd2d683fce1cc04729f517ce41667e6a2ec8c502e8e2f1f6110f1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Invalid signature
  says: a correctly formed signature by a key other than the owner is rejected
  for:
  - evidence-1
  - justification
  - what
- id: sig-owner
  call: '0x59a944d96b4d8f95444e91b2c0290aca2267f965'
  data: '0x8f7f4fe500000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000416ec40d95c458e436abcb9e77c50c9aa6059687cb407b15f4811c91ce03b451c824eaf248df4ecd2d683fce1cc04729f517ce41667e6a2ec8c502e8e2f1f6110f1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  override:
    '0x59a944d96b4d8f95444e91b2c0290aca2267f965':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x000000000000000000000000fcad0b19bb29d4674531d6f115237e16afce377c'
  is: 0x
  says: 'the same signature succeeds once the owner slot holds its signer: the signed withdrawal is live and accepts
    exactly the owner''s ECDSA key'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-transfer
  selector: '0x59a944d96b4d8f95444e91b2c0290aca2267f965'
  fn: transferOwnership(address)
  absent: true
  says: the code has no function to hand the owner role to another key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-renounce
  selector: '0x59a944d96b4d8f95444e91b2c0290aca2267f965'
  fn: renounceOwnership()
  absent: true
  says: the code has no ownable renounce function either
  for:
  - evidence-1
  - what
- id: vecrv-call
  call: '0x59a944d96b4d8f95444e91b2c0290aca2267f965'
  fn: votingEscrow()(address)
  is: '0x5f3b5dfeb7b28cdbd7faba78963ee202a494e2a2'
  says: the contract works with Curve's veCRV
  for:
  - notes
- id: gas-deduct
  bytecode: '0x59a944d96b4d8f95444e91b2c0290aca2267f965'
  has: 5af19150503d805f811461083a576040519150601f19603f3d011682016040523d82523d5f602084013e61083f565b606091505b5050905080610883576040517f08c379a000000000000000000000000000000000000000000000000000000000815260040161087a906118e5565b60405180910390fd5b5f5a90505f6113885a836108979190611903565b6108a191906114eb565b90505f3a826108b09190611936565b905080600554106108d4578060055f8282546108cc9190611903565b92505081905550
  says: after the veCRV call, (gasleft + 5,000) x gas price is subtracted from slot 5; no ETH is sent
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-59a944d9, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the ''gas reserve'' pays no gas. It is a counter that each signed withdrawal lowers by
    about 5,000 gas x gasprice, because gasleft() is read after the veCRV call, and no ETH moves.; action: drawing
    the reserve down costs the sender more than 4x the freed ETH in fees (at least 21,000 gas paid vs about 5,000
    credited). The card should say the reserve is already uneconomic to recover, rather than advise draining it.
    (the card was edited after this answer)'
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: An unverified GasSponsoredVeCRVWithdraw contract (not the Legion sale template the old note named):
    withdrawWithSignature calls veCRV withdraw only when ECDSA recovers the owner in slot 3, which no function changes.
    All 0.00776 ETH it holds is counted as gasBalance, which only signed withdrawals lower, and the owner''s withdrawFunds
    may take only ETH above it. Moved from rotate-signer-before-migrating to fixed-signer (PQ-17, INFORMATIONAL,
    funds-locked, was LOW): the owner key cannot be replaced, so if it takes real code the counted ETH stays. Bytecode
    evidence, so the card stays a candidate. Author and refuter agree on the mechanism and rating; reader''s corrections
    on the refuter''s objections: the reserve is a counter that pays no gas, each signed withdrawal frees about
    5,000 gas worth while costing its sender at least 21,000, so the action no longer advises draining it and says
    the reserve is effectively lost; backed by the refuter''s bytecode check.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed withdrawal recovers against fixed slot 3 (sig-other/sig-owner) and the bytecode subtracts ((gas before - gas after) + 5000) x gasprice from slot 5; withdrawFunds(1) reverts"
  claims: "034b910e500c87def46e01179a311dff4784d633e2438af1f2dd603f35a460b1"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever submits a signed withdrawal calls the owner''s account first, whose code vouches for the withdrawal signature it made, so the reserve frees as before; the owner can also withdraw the freed ETH by the plain owner-only call, so nothing else locks'
related: []
---

## What happens

This contract counts its ETH as a gas reserve that pays nothing out; the owner can withdraw only ETH above that count, which is zero at the block. Only a withdrawal signed by the fixed owner key lowers the count, by about 5,000 gas each; if that account takes real code, the ETH stays locked.

## Evidence

- The [code](https://etherscan.io/address/0x59a944d96b4d8f95444e91b2c0290aca2267f965#code) rejects a withdrawal signed by any key but the stored owner and has no function to replace the owner.
- The [owner](https://etherscan.io/address/0x2d03f2b283fc90da454383afa8080293c8336448) holds an EIP-7702 delegation, which keeps signing; all 0.00776 ETH held is reserved for gas.

## Reviewer notes

### Mechanism

Unverified code; read from its disassembly. withdrawWithSignature(deadline, sig) checks the deadline and the nonce (slot 6, 0 at the block), builds an EIP-712 digest (domain GasSponsoredVeCRVWithdraw 1.0.0), recovers the signer with ECDSA (staticcall to the precompile) and requires it to equal owner (slot 3), else reverts 'Invalid signature'. It then bumps the nonce, calls votingEscrow (slot 4, veCRV) withdraw() for this contract and, if gasBalance (slot 5) covers it, reads gasleft() right after the veCRV call, adds 5,000 and subtracts that times the gas price from gasBalance, skipping it when gasBalance is smaller; no ETH moves, so a signed withdrawal frees about 5,000 gas worth of the reserve while its sender pays at least the 21,000-gas base fee. depositGasFunds adds msg.value to gasBalance. withdrawFunds(amount) is owner-only and requires the ETH balance to be at least amount plus gasBalance, then sends amount to the owner with all gas. At the block gasBalance equals the whole balance, so only signed withdrawals can free any ETH. Slots 3 and 4 have no setter: the dispatcher holds eight selectors (withdrawFunds, votingEscrow, gasBalance, depositGasFunds, eip712Domain, owner, withdrawWithSignature, getGasBalance). A call with slot 3 replaced by a test key's address and that key's signature succeeds, so the path is live for the owner's key; the same signature against the real owner reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old note's Legion sale template: the code here is a veCRV gas-sponsored withdrawal contract (EIP-712 domain name), with no Legion registry.
- Ruled out: an ERC-1271 path for an owner with code: the only comparison is the recovered address against slot 3; a signature by another key reverts 'Invalid signature'.
- Ruled out: a direct owner exit around the reserve: withdrawFunds(1) from the owner reverts 'Insufficient balance' while withdrawFunds(0) succeeds.
- Ruled out: a rated break under EIP-8151 alone: the precompile call forwards all gas, and the veCRV lock of this contract is empty (locked is 0, 0), so withdraw() succeeds and moves nothing.
- Ruled out: a CRV balance held here: balanceOf is 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
