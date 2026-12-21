---
id: contract-0aa4c5fc-rotate-signer-before-migrating
format: 2
title: Claim orders stop passing if the signing operator takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the operator's account takes real code, and the owner can replace the operator
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0aa4c5fc875acb0e6c67c9d69e2caecb739d371d'
  code: bytecode
  code_url: https://etherscan.io/address/0x0aa4c5fc875acb0e6c67c9d69e2caecb739d371d#code
  proxy_of: '0xe7f3ba7be0c69f2129da418383d453753255f5a4'
  copies: 2
  family: 75814b2bc24f9974801535c64a01f64a
  upgradeable: 'yes'
  admin: '0xc46e248950f036199095b862b207bdb9205d4519'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the operator with updateOperator, from the owner account, before the operator's account moves to
  real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xe7f3ba7be0c69f2129da418383d453753255f5a4'
  says: the logic contract recovers an ECDSA signer by calling the precompile with all remaining gas
  has: 612261565b6020604051602081039080840390855afa15801561191d573d6000803e3d6000fd
  for:
  - evidence-2
  - what
- id: compare
  bytecode: '0xe7f3ba7be0c69f2129da418383d453753255f5a4'
  says: the recovered address must equal the address stored in slot 0x97, or the call reverts
  has: 609760009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461
  for:
  - evidence-2
  - what
- id: operator
  call: '0x0aa4c5fc875acb0e6c67c9d69e2caecb739d371d'
  says: the stored operator is this account
  fn: operator()(address)
  is: '0xea9c6132f5a251a5ed67d4976e515c3dc0a544cc'
  for:
  - justification
  - what
- id: operator-slot
  storage: '0x0aa4c5fc875acb0e6c67c9d69e2caecb739d371d'
  says: slot 0x97 holds the operator address
  slot: '0x97'
  is: '0x000000000000000000000000ea9c6132f5a251a5ed67d4976e515c3dc0a544cc'
  for:
  - notes
- id: operator-eoa
  code: '0xea9c6132f5a251a5ed67d4976e515c3dc0a544cc'
  says: the operator is an ordinary account today, with no code
  is: empty
  for:
  - what
- id: setter
  selector: '0xe7f3ba7be0c69f2129da418383d453753255f5a4'
  says: the logic contract has updateOperator(address)
  fn: updateOperator(address)
  for:
  - action
  - justification
  - what
- id: guard
  bytecode: '0xe7f3ba7be0c69f2129da418383d453753255f5a4'
  says: updateOperator first requires the caller to be the owner
  has: 5b6106b2610c76565b73ffffffffffffffffffffffffffffffffffffffff166106d0610680565b73ffffffffffffffffffffffffffffffffffffffff1614
  for:
  - action
  - justification
  - what
- id: write
  bytecode: '0xe7f3ba7be0c69f2129da418383d453753255f5a4'
  says: updateOperator then writes the new address into slot 0x97, the operator's slot
  has: 5b6000609760009054906101000a900473ffffffffffffffffffffffffffffffffffffffff16905081609760
  for:
  - evidence-2
  - what
- id: owner
  call: '0x0aa4c5fc875acb0e6c67c9d69e2caecb739d371d'
  says: the owner that can replace the operator
  fn: owner()(address)
  is: '0x6573121603cba4b9243757603843fce8b5bd7f29'
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0x6573121603cba4b9243757603843fce8b5bd7f29'
  says: the owner account has sent transactions
  min: 1
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0x6573121603cba4b9243757603843fce8b5bd7f29'
  says: the owner is an ordinary account with no code
  is: empty
  for:
  - notes
- id: no-1271
  selector: '0xe7f3ba7be0c69f2129da418383d453753255f5a4'
  says: the logic contract has no isValidSignature(bytes32,bytes), so no ERC-1271 path
  fn: isValidSignature(bytes32,bytes)
  absent: true
  for:
  - what
- id: pays
  selector: '0xe7f3ba7be0c69f2129da418383d453753255f5a4'
  says: the logic contract pays out through an ERC-20 transfer
  fn: transfer(address,uint256)
  for:
  - what
- id: unpaused
  call: '0x0aa4c5fc875acb0e6c67c9d69e2caecb739d371d'
  says: the contract is not paused
  fn: paused()(bool)
  is: false
  for:
  - notes
- id: no-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the contract holds no USDC at the block
  fn: balanceOf(address)(uint256)
  args:
  - '0x0aa4c5fc875acb0e6c67c9d69e2caecb739d371d'
  is: 0
  for:
  - what
- id: no-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  says: the contract holds no ETH at the block
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0aa4c5fc875acb0e6c67c9d69e2caecb739d371d'
  is: 0
  for:
  - what
- id: claim-tx
  tx: '0xc51bedaefab117944a05ee311355248d4407b874cb7bc2001c903e3b7d87b812'
  says: a real claim call to this contract succeeded
  to: '0x0aa4c5fc875acb0e6c67c9d69e2caecb739d371d'
  ok: true
  for:
  - evidence-1
- id: claim-log
  logs: '0x0aa4c5fc875acb0e6c67c9d69e2caecb739d371d'
  says: that transaction emitted the contract's claim event, one claim
  topic: '0xfbcd5211c2b2a2f84a6cc8da6f1d934df6d1ba8b763989a196a5dd797aa9af58'
  from: 26189031
  to: 26189031
  count: 1
  for:
  - evidence-1
- id: claim-usdc
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the same block shows the USDC transfer from this contract to the claimant
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000aa4c5fc875acb0e6c67c9d69e2caecb739d371d'
  - '0x000000000000000000000000c2c2421f1e8c9130901519e77fa9b19fed3b9363'
  from: 26189031
  to: 26189031
  count: 1
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0aa4c5fc, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Claim orders stop passing if the signing operator takes real code. The contract pays out tokens to
    a caller who presents an order signed with ECDSA by its stored operator key. If the operator''s account takes
    real code, orders stop passing until the owner sets a new operator; an EIP-7702 delegation keeps working. It
    holds no ETH or USDC now. Replace the operator with updateOperator, from the owner account, before the operator''s
    account moves to INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

The contract pays out tokens to a caller who presents an order signed with ECDSA by its stored operator key. If the operator's account takes real code, orders stop passing until the owner sets a new operator; an EIP-7702 delegation keeps working. It holds no ETH or USDC now.

## Evidence

- [A real claim](https://etherscan.io/tx/0xc51bedaefab117944a05ee311355248d4407b874cb7bc2001c903e3b7d87b812) was paid from this contract in USDC.
- [Logic code](https://etherscan.io/address/0xe7f3ba7be0c69f2129da418383d453753255f5a4#code) compares the recovered address with a stored operator that updateOperator replaces.

## Reviewer notes

### Mechanism

The proxy delegates to an unverified logic contract (11,004 bytes). Selector b539517c takes an order of six fields and a signature. It requires: not paused (slot 0x65), caller equal to field 0x40, amount above zero, timestamp before field 0xa0, and the order hash (six fields plus chain id) not yet claimed (mapping at slot 0x98). It recovers the signer with OpenZeppelin ECDSA (ecrecover with all gas) over the eth-signed-message hash and requires it to equal the stored operator (slot 0x97), else 'bad signature'. It then marks the order claimed, transfers field 0x80 of token field 0x20 to the caller (SafeERC20) and logs fbcd5211. updateOperator(address) (ac7475ed) is guarded by the owner (slot 0x33) and writes slot 0x97. Read from bytecode, not source.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: the logic has no isValidSignature selector; the recovered address is compared directly.
- Ruled out: Fixed gas (PQ-14): the precompile call forwards all remaining gas (GAS before STATICCALL).
- Ruled out: Rechecked later (PQ-15): the signature is checked in the same call that pays, not after another party acted on it.
- Ruled out: Direct path (PQ-19): b539517c is the claim function and it needs the operator signature; the logic also has withdraw(address) (51cff8d9), whose body was not read to the end.
- Ruled out: Unused implementation: this proxy is in use (two calls in the last 90 days); its own state is read at the proxy.
- Ruled out: Copies: the dossier counts 2 addresses with this code; the other was not read here.

### Questions

- Who holds the operator key (0xea9c...) and whether it is the owner's team: not shown by any check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
