---
id: robotliability-de854edc-fixed-signer
format: 2
title: 'Robonomics liability: the promisee loses if the promisor takes real code'
status: confirmed
severity: CRITICAL
justification: "If the promisor's account takes real code, the promisee's money locks for good: nothing replaces the promisor."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xde854edc8beb89cfab3a7ef2bdcb685c044983f8"
  name: "RobotLiability"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xde854edc8beb89cfab3a7ef2bdcb685c044983f8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: Have the promisor sign the result and the lighthouse finalize before the promisor's account takes real code.
evidence_level: bytecode
checks:
- id: fwd
  source: '0xde854edc8beb89cfab3a7ef2bdcb685c044983f8'
  file: RobotLiability.sol
  lines:
  - 545
  - 547
  has: require(lib.delegatecall(msg.data));
  says: every call runs the library's code
  for:
  - evidence-1
  - notes
  - proxy_of
- id: finsel
  selector: '0x02b133a8daa10f1ce6e3a75dc93959c0cfbc7bc2'
  fn: finalize(bytes,bool,bytes,bool)
  says: the library has finalize
  for:
  - action
  - evidence-1
  - justification
  - what
- id: lh-gate
  bytecode: '0x02b133a8daa10f1ce6e3a75dc93959c0cfbc7bc2'
  has: 600c54600160a060020a031615156108ec57600b54600160a060020a031633146108e757600080fd
  says: with the validator zero, finalize requires the caller to be the lighthouse in slot 0x0b
  for:
  - action
  - evidence-2
  - justification
  - notes
  - what
- id: prom-cmp
  bytecode: '0x02b133a8daa10f1ce6e3a75dc93959c0cfbc7bc2'
  has: 5b600954909150600160a060020a0380831691161461076957600080fd
  says: finalize requires the recovered result signer to equal the promisor in slot 9
  for:
  - evidence-1
  - justification
  - notes
  - what
- id: ecr-call
  bytecode: '0x02b133a8daa10f1ce6e3a75dc93959c0cfbc7bc2'
  has: 60019360a0808501949193601f19840193928390039091019190865af1
  says: the recovery calls the ECDSA precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - notes
  - what
- id: prom-write
  bytecode: '0x02b133a8daa10f1ce6e3a75dc93959c0cfbc7bc2'
  has: 6009805473ffffffffffffffffffffffffffffffffffffffff1916600160a060020a0392909216919091179055
  says: the offer path is the only writer of the promisor in slot 9
  for:
  - justification
  - notes
- id: offer-gate
  bytecode: '0x02b133a8daa10f1ce6e3a75dc93959c0cfbc7bc2'
  has: 600d54600090600160a060020a03163314610ad057600080fd
  says: the offer path requires the caller to be the factory in slot 0x0d
  for:
  - justification
  - notes
- id: factorynew
  source: '0xbd127854f5f9022b72459ca97ece166df9b3012d'
  file: LiabilityFactory.sol
  lines:
  - 1301
  - 1308
  has: liability = new RobotLiability(robotLiabilityLib);
  says: the factory calls the liability's demand and offer only on the liability it has just created
  for:
  - justification
  - notes
- id: factoryoffer
  source: '0xbd127854f5f9022b72459ca97ece166df9b3012d'
  file: LiabilityFactory.sol
  line: 1308
  has: require(liability.call(abi.encodePacked(bytes4(0xd5056962), _offer))); // liability.offer(...)
  says: the offer call that sets the promisor runs only inside createLiability
  for:
  - justification
  - notes
- id: pay-ok
  bytecode: '0x02b133a8daa10f1ce6e3a75dc93959c0cfbc7bc2'
  has: 600954600160a060020a03165b600454600354600160a060020a0316919063ffffffff6112a71656
  says: the success branch pays the cost to the promisor
  for:
  - evidence-3
  - justification
  - notes
  - what
- id: pay-fail
  bytecode: '0x02b133a8daa10f1ce6e3a75dc93959c0cfbc7bc2'
  has: 600a54600160a060020a03166109ed56
  says: the failure branch loads the promisee in slot 0x0a for the same transfer path
  for:
  - evidence-3
  - justification
  - notes
  - what
- id: slot
  storage: '0xde854edc8beb89cfab3a7ef2bdcb685c044983f8'
  slot: '0xe'
  is: '0x00000000000000000000000002b133a8daa10f1ce6e3a75dc93959c0cfbc7bc2'
  says: the library this liability delegates to
  for:
  - evidence-1
  - notes
  - proxy_of
  - upgradeable
- id: promisor
  call: '0xde854edc8beb89cfab3a7ef2bdcb685c044983f8'
  fn: promisor()(address)
  is: '0xf73724fe11598f413dbe1f33e5816bbd26ced028'
  says: the stored promisor
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pcode
  code: '0xf73724fe11598f413dbe1f33e5816bbd26ced028'
  is: empty
  says: the promisor has no code at the block
  for:
  - evidence-2
  - what
- id: promisee
  call: '0xde854edc8beb89cfab3a7ef2bdcb685c044983f8'
  fn: promisee()(address)
  is: '0x3c71d90cc3f19ac14c5e59047bb1ecd6d3527d71'
  says: the promisee who paid the cost
  for:
  - evidence-3
  - whose
- id: lighthouse
  call: '0xde854edc8beb89cfab3a7ef2bdcb685c044983f8'
  fn: lighthouse()(address)
  is: '0xd06eda15582ce766000f0e88ef94e34217bf8fb7'
  says: the lighthouse that submits the result
  for:
  - action
  - evidence-2
- id: unfinal
  call: '0xde854edc8beb89cfab3a7ef2bdcb685c044983f8'
  fn: isFinalized()(bool)
  is: false
  says: not finalized at the block
  for:
  - justification
  - what
- id: token
  call: '0xde854edc8beb89cfab3a7ef2bdcb685c044983f8'
  fn: token()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the cost is paid in WETH
  for:
  - evidence-3
  - what
- id: cost
  call: '0xde854edc8beb89cfab3a7ef2bdcb685c044983f8'
  fn: cost()(uint256)
  is: '1000000000'
  says: the cost is 0.000000001 WETH
  for:
  - evidence-3
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xde854edc8beb89cfab3a7ef2bdcb685c044983f8'
  is: '1000000000'
  says: the liability holds 0.000000001 WETH
  for:
  - evidence-3
  - what
  - whose
- id: validator
  call: '0xde854edc8beb89cfab3a7ef2bdcb685c044983f8'
  fn: validator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no validator is set, so the stored lighthouse must send finalize
  for:
  - action
  - evidence-2
  - justification
  - what
- id: factory
  call: '0xde854edc8beb89cfab3a7ef2bdcb685c044983f8'
  fn: factory()(address)
  is: '0xbd127854f5f9022b72459ca97ece166df9b3012d'
  says: the factory that created this liability
  for:
  - notes
- id: open
  call: '0xde854edc8beb89cfab3a7ef2bdcb685c044983f8'
  data: '0xc5213e310000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002212201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004198a9124bf02ba2af6d3a80ee6b7d5db6e164d89569ab75ec7bea1d7d13c5c7f6519e0c6e6d84c9d88294596b98b5f7c51558bdbd13109d0a24c60e981a4fe3df1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xd06eda15582ce766000f0e88ef94e34217bf8fb7'
  override:
    '0xde854edc8beb89cfab3a7ef2bdcb685c044983f8':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: '0x'
  says: "with a test key as promisor, a result it signed finalizes when the lighthouse sends it"
  for: [what, evidence-2, justification]
- id: wrong-signer
  call: '0xde854edc8beb89cfab3a7ef2bdcb685c044983f8'
  data: '0xc5213e310000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002212201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004198a9124bf02ba2af6d3a80ee6b7d5db6e164d89569ab75ec7bea1d7d13c5c7f6519e0c6e6d84c9d88294596b98b5f7c51558bdbd13109d0a24c60e981a4fe3df1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xd06eda15582ce766000f0e88ef94e34217bf8fb7'
  reverts: true
  says: "the same result is refused with the real promisor stored"
  for: [what, evidence-1, justification]
- id: lighthouse-only
  call: '0xde854edc8beb89cfab3a7ef2bdcb685c044983f8'
  data: '0xc5213e310000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002212201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004198a9124bf02ba2af6d3a80ee6b7d5db6e164d89569ab75ec7bea1d7d13c5c7f6519e0c6e6d84c9d88294596b98b5f7c51558bdbd13109d0a24c60e981a4fe3df1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0xde854edc8beb89cfab3a7ef2bdcb685c044983f8':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  reverts: true
  says: "and it is refused when any other account sends it"
  for: [evidence-2, justification]
- id: no-upgradeto
  selector: '0xde854edc8beb89cfab3a7ef2bdcb685c044983f8'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - upgradeable
  - justification
- id: no-upgradetoandcall
  selector: '0xde854edc8beb89cfab3a7ef2bdcb685c044983f8'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - upgradeable
  - justification
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Promisor read; not finalized. With a test promisor both results finalize from the lighthouse, not from another account or with the real promisor stored; nothing rewrites the promisor."
  claims: "f47c9d7b789317b949c0454d9d223fbf073708cbcd071be79c1cf11a2fb621ea"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL under R3/R4: the promisee loses, not the promisor, and nothing replaces the promisor or the code. The checks were re-read at the card's block."
  claims: "a73b5836be7afb2545002afb59d72333949456bf729bb9db8d7b0888d65a21d6"
related:
- robotliability-367b3f1a-fixed-signer
---

## What happens

This liability holds 0.000000001 WETH and is not finalized. Finalize needs the stored promisor's ECDSA signature and can only be sent by the stored lighthouse. If the promisor's account takes real code, the lighthouse cannot make it vouch, and the promisee's WETH stays locked.

## Evidence

- [The liability](https://etherscan.io/address/0xde854edc8beb89cfab3a7ef2bdcb685c044983f8#code) delegates to unverified code at 0x02b133a8, whose finalize recovers the result signer and requires the stored promisor.
- With no validator set, only the stored [lighthouse](https://etherscan.io/address/0xd06eda15582ce766000f0e88ef94e34217bf8fb7) can send finalize; the promisor [0xf737...d028](https://etherscan.io/address/0xf73724fe11598f413dbe1f33e5816bbd26ced028) has no code.
- The liability holds 0.000000001 [WETH](https://etherscan.io/token/0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2), its cost of 0.000000001 WETH; success pays the promisor, failure the promisee, and both need the promisor's signature.

## Reviewer notes

### Mechanism

RobotLiability light contract, verified, the same code as the card robotliability-367b3f1a-fixed-signer: its fallback delegatecalls the library in slot 0xe, 0x02b133a8daa10f1ce6e3a75dc93959c0cfbc7bc2 (unverified). finalize requires isFinalized false, recovers the result signer with ecrecover (all gas) and requires the promisor in slot 9; with validator zero the caller must be the lighthouse in slot 0x0b. Both branches need that signature. Only the offer path, gated to the factory, writes slot 9, and the factory calls it only inside createLiability. At the block: promisor 0xf73724fe11598f413dbe1f33e5816bbd26ced028 (no code), promisee 0x3c71d90cc3f19ac14c5e59047bb1ecd6d3527d71, lighthouse 0xd06eda15582ce766000f0e88ef94e34217bf8fb7, validator zero, cost 1000000000 wei of WETH, balance 1000000000. The lighthouse sends finalize and only the promisor's own code could vouch: unfixed third-party.

### Checks

- eth_getCode at block 26,690,000: 1,379 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,690,000: no answer
- Sourcify for 0xde854edc8beb89cfab3a7ef2bdcb685c044983f8: verified, name RobotLiability
- value at block 26,690,000: 0.00 ETH + 1 priced token = $0
- Path: open. With a test key in slot 9, both a success and a failure result finalize from the lighthouse at the block, and neither does from another account.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of robotliability-367b3f1a-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
- 2026-12-24: confirmed by a second reader (#5108), who ran finalize with a test promisor from the lighthouse and from another account at the block.
- 2026-12-25: #5326: INFORMATIONAL to CRITICAL under R3/R4 (the owner, 2026-12-25): the promisee loses, not the promisor, and nothing replaces the promisor or the code.
