---
id: robotliability-f7999122-fixed-signer
format: 2
title: 'Robonomics liability: promisor must sign its result before taking real code'
status: candidate
severity: CRITICAL
justification: "If the promisor's account takes real code, the promisee's money locks for good: nothing replaces the promisor."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf79991225b57c3113a841647ac8a05c4a3662750'
  name: RobotLiability
  project: robonomics
  code: bytecode
  code_url: https://etherscan.io/address/0xf79991225b57c3113a841647ac8a05c4a3662750#code
  proxy_of: '0x3da3987500da899a06796950f248c124c0f5cb6b'
  copies: 1
  upgradeable: "no"
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Have the promisor sign the result and a registered lighthouse finalize this liability before the promisor's
  account takes real code.
evidence_level: bytecode
checks:
- id: proxy
  storage: '0xf79991225b57c3113a841647ac8a05c4a3662750'
  slot: '0xd'
  is: '0x0000000000000000000000003da3987500da899a06796950f248c124c0f5cb6b'
  says: the library address this liability delegates to
  for:
  - evidence-1
  - justification
  - proxy_of
- id: fwd
  source: '0xf79991225b57c3113a841647ac8a05c4a3662750'
  file: RobotLiability.sol
  lines:
  - 59
  - 61
  has: require(lib.delegatecall(msg.data));
  says: the fallback delegatecalls the library address stored in slot 13
  for:
  - evidence-1
  - proxy_of
- id: ctor
  source: '0xf79991225b57c3113a841647ac8a05c4a3662750'
  file: RobotLiability.sol
  lines:
  - 55
  - 57
  has: lib = _library;
  says: the library address is set once in the constructor
  for:
  - justification
  - upgradeable
- id: fin-sel
  selector: '0x3da3987500da899a06796950f248c124c0f5cb6b'
  fn: finalize(bytes,bytes,bool)
  says: the library has finalize(bytes,bytes,bool), selector 0x8580563c
  for:
  - evidence-1
- id: fin-cmp
  bytecode: '0x3da3987500da899a06796950f248c124c0f5cb6b'
  has: 5b600954909150600160a060020a03808316911614610b9657600080fd5b
  says: finalize loads slot 9 (promisor) and requires the recovered signer to equal it
  for:
  - evidence-1
  - justification
  - what
- id: ecr-call
  bytecode: '0x3da3987500da899a06796950f248c124c0f5cb6b'
  has: 905260808301869052925160019360a0808501949193601f19840193928390039091019190865af1
  says: ecrecover is called with all remaining gas, not a fixed amount
  for:
  - evidence-1
  - justification
  - what
- id: ecr-prefix
  bytecode: '0x3da3987500da899a06796950f248c124c0f5cb6b'
  has: 604080517f19457468657265756d205369676e6564204d6573736167653a0a33320000000060
  says: the recovery helper hashes the Ethereum signed message prefix
  for:
  - evidence-1
  - what
- id: lh-gate
  bytecode: '0x3da3987500da899a06796950f248c124c0f5cb6b'
  has: 600c54604080517fbbb6630f0000000000000000000000000000000000000000000000000000000081523360048201529051600160a060020a039092169163bb
  says: with no validator, finalize requires factory.isLighthouse(msg.sender)
  for:
  - action
  - evidence-1
  - what
- id: prom-write
  bytecode: '0x3da3987500da899a06796950f248c124c0f5cb6b'
  has: 5b6009805473ffffffffffffffffffffffffffffffffffffffff1916600160a060020a0392909216919091179055
  says: a store to slot 9 writes the recovered address as promisor
  for:
  - justification
- id: gate-ask
  bytecode: '0x3da3987500da899a06796950f248c124c0f5cb6b'
  has: 5b600c54600090600160a060020a0316331461085f57600080fd
  says: the ask path requires the caller to be the factory
  for:
  - justification
- id: gate-bid
  bytecode: '0x3da3987500da899a06796950f248c124c0f5cb6b'
  has: 5b600c54600090600160a060020a0316331461056c57600080fd
  says: the bid path requires the caller to be the factory
  for:
  - justification
- id: pay-ok
  bytecode: '0x3da3987500da899a06796950f248c124c0f5cb6b'
  has: 600354600954600480546040805160e060020a63
  says: the success branch reads token, promisor and cost for the transfer
  for:
  - justification
  - what
- id: pay-fail
  bytecode: '0x3da3987500da899a06796950f248c124c0f5cb6b'
  has: 5b600354600a54600480546040805160e060020a63a9059cbb
  says: the failure branch reads token, promisee and cost for the transfer
  for:
  - justification
  - what
- id: lh-callable
  bytecode: '0xc99bbf4c6feb29d8a4ed4f360e09f56a21fd611b'
  has: 82600160a060020a03168282604051808383808284378201915050925050506000604051808303816000865af1
  says: a Lighthouse function calls a given address with given calldata and all gas
  for:
  - action
- id: lh-create
  source: '0xf79991225b57c3113a841647ac8a05c4a3662750'
  file: RobotLiability.sol
  lines:
  - 1234
  - 1237
  has: isLighthouse[lighthouse] = true;
  says: createLighthouse registers the new Lighthouse in the factory
  for:
  - action
- id: paid
  source: '0xf79991225b57c3113a841647ac8a05c4a3662750'
  file: RobotLiability.sol
  lines:
  - 1194
  - 1197
  has: require(token.transferFrom(liability.promisee(),
  says: the factory pulls the cost from the promisee into the liability
  for:
  - evidence-3
  - whose
- id: team
  source: '0xf79991225b57c3113a841647ac8a05c4a3662750'
  file: RobotLiability.sol
  line: 1072
  has: '* @dev Robonomics dutch auction contract'
  says: the verified source names Robonomics
  for:
  - project
- id: validator
  call: '0xf79991225b57c3113a841647ac8a05c4a3662750'
  fn: validator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no validator is set at the block
  for:
  - action
  - justification
  - what
- id: promisor
  call: '0xf79991225b57c3113a841647ac8a05c4a3662750'
  fn: promisor()(address)
  is: '0x199941a15011f7382a3e3d147ca273cb68ac0d95'
  says: the stored promisor is 0x199941a15011f7382a3e3d147ca273cb68ac0d95
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pcode
  code: '0x199941a15011f7382a3e3d147ca273cb68ac0d95'
  is: empty
  says: the promisor account has no code today
  for:
  - action
  - evidence-2
  - what
- id: pnonce
  nonce: '0x199941a15011f7382a3e3d147ca273cb68ac0d95'
  is: 0
  says: the promisor has sent no transaction
  for:
  - evidence-2
- id: promisee
  call: '0xf79991225b57c3113a841647ac8a05c4a3662750'
  fn: promisee()(address)
  is: '0xdc36f3db296c6c8e29ed356bb97c16aa9adfbd62'
  says: the promisee is 0xdc36f3db296c6c8e29ed356bb97c16aa9adfbd62
  for:
  - evidence-3
  - whose
- id: cost
  call: '0xf79991225b57c3113a841647ac8a05c4a3662750'
  fn: cost()(uint256)
  is: '10'
  says: the liability's cost is 10 base units
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: token
  call: '0xf79991225b57c3113a841647ac8a05c4a3662750'
  fn: token()(address)
  is: '0xbd949595ee52346c225a19724084ce517b2cb735'
  says: the payment token is 0xbd949595ee52346c225a19724084ce517b2cb735
  for:
  - evidence-3
  - what
- id: bal
  call: '0xbd949595ee52346c225a19724084ce517b2cb735'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf79991225b57c3113a841647ac8a05c4a3662750'
  is: '10'
  says: the liability holds 10 base units of its payment token
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: sym
  call: '0xbd949595ee52346c225a19724084ce517b2cb735'
  fn: symbol()(string)
  is: XRT
  says: the payment token's symbol is XRT
  for:
  - evidence-3
  - what
- id: dec
  call: '0xbd949595ee52346c225a19724084ce517b2cb735'
  fn: decimals()(uint8)
  is: 9
  says: the payment token has 9 decimals
  for:
  - what
- id: isfin
  call: '0xf79991225b57c3113a841647ac8a05c4a3662750'
  fn: isFinalized()(bool)
  is: false
  says: the liability is not finalized at the block
  for:
  - evidence-2
  - justification
  - what
- id: fac
  call: '0xf79991225b57c3113a841647ac8a05c4a3662750'
  fn: factory()(address)
  is: '0x15e90976b01cbc38e203cf9f367fba6f3462b5ff'
  says: the factory that created this liability
  for:
  - what
- id: gasrec
  call: '0x15e90976b01cbc38e203cf9f367fba6f3462b5ff'
  fn: gasUtilizing(address)(uint256)
  args:
  - '0xf79991225b57c3113a841647ac8a05c4a3662750'
  is: '853998'
  says: the factory has recorded 853,998 gas for this liability
  for:
  - notes
- id: lh-prom
  call: '0x15e90976b01cbc38e203cf9f367fba6f3462b5ff'
  fn: isLighthouse(address)(bool)
  args:
  - '0x199941a15011f7382a3e3d147ca273cb68ac0d95'
  is: false
  says: the promisor is not a registered lighthouse
  for:
  - action
  - justification
- id: fin-sim
  call: '0xf79991225b57c3113a841647ac8a05c4a3662750'
  data: '0x8580563c000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002123400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000414d8c8dd6afa768ee4cc582944365658e445210351947f4849f43b3d5098bfc577a849e5f19d50ea7e49f3f04aaced0b907cc68e5bccbee23c4bd3b677c72bcfe1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  is: 0x
  override:
    '0xf79991225b57c3113a841647ac8a05c4a3662750':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
    '0x15e90976b01cbc38e203cf9f367fba6f3462b5ff':
      stateDiff:
        '0xdefc616d12233f8945661e7bc3df9b8730c5d0804c953ef75f8af389bc0ce955': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with the promisor slot set to the signer and the sender marked a lighthouse, finalize succeeds
  for:
  - action
  - justification
  - what
- id: fin-noprom
  call: '0xf79991225b57c3113a841647ac8a05c4a3662750'
  data: '0x8580563c000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002123400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000414d8c8dd6afa768ee4cc582944365658e445210351947f4849f43b3d5098bfc577a849e5f19d50ea7e49f3f04aaced0b907cc68e5bccbee23c4bd3b677c72bcfe1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  is: 0x
  reverts: true
  override:
    '0x15e90976b01cbc38e203cf9f367fba6f3462b5ff':
      stateDiff:
        '0xdefc616d12233f8945661e7bc3df9b8730c5d0804c953ef75f8af389bc0ce955': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with the real promisor, the same result signature reverts
  for:
  - justification
  - what
- id: fin-nolh
  call: '0xf79991225b57c3113a841647ac8a05c4a3662750'
  data: '0x8580563c000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002123400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000414d8c8dd6afa768ee4cc582944365658e445210351947f4849f43b3d5098bfc577a849e5f19d50ea7e49f3f04aaced0b907cc68e5bccbee23c4bd3b677c72bcfe1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  is: 0x
  reverts: true
  override:
    '0xf79991225b57c3113a841647ac8a05c4a3662750':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  says: without the sender registered as a lighthouse, finalize reverts
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f7999122, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-179, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: RobotLiability light contract (proxy_of the library 0x3da39875 unverified, 4,949 bytes; no setter
    or upgrade): its fallback delegatecalls the library in slot 13. The library''s finalize(bytes,bytes,bool) hashes
    address(this) ++ result with the Ethereum signed message prefix, recovers the signer with ecrecover (all gas)
    and requires it to equal the promisor in slot 9; with validator 0 it requires factory.isLighthouse(msg.sender).
    bid stores the promisor and only the factory can call bid, so no function replaces the promisor. The liability
    is not finalized, the promisor 0x199941a1 has no code and nonce 0, and it holds 10 base units of XRT (its cost,
    paid by the promisee). A promisor whose account takes real code stops recovering and the lighthouse submitting
    finalize cannot make it vouch (unfixed: third-party), locking the cost. Moved from rotate-signer-before-migrating
    to fixed-signer, PQ-17 INFORMATIONAL, impact funds-locked, candidate (bytecode evidence). Refuter agreed with
    no objection; no correction.'
- who: "reader-179"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: finalize recovers the result signer with ecrecover and requires the stored promisor (slot 9), gated to a factory-registered lighthouse, and the promisor has no code."
  claims: "886c0bf405bc3e987831b76e1061581c2a50e02d41047756cb349b552a97a778"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL under R3/R4: the promisee loses, not the promisor, and nothing replaces the promisor or the code. The checks were re-read at the card's block."
  claims: "23cf88eb3bb2b6fd6dd1f3f1de13ce9b09df93458fb87797cb88307d509f4499"
- who: "skylenet:T-01a2ace1-0dbb-7185-9723-f2b4acb3c35a, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL under R3/R4: the promisee's cost locks for good; the promisor in slot 9 is fixed and no upgrade exists; checks re-ran at the block."
  claims: "23cf88eb3bb2b6fd6dd1f3f1de13ce9b09df93458fb87797cb88307d509f4499"
related: []
---

## What happens

This unfinalized Robonomics liability holds 10 base units of XRT; a lighthouse registered in the factory finalizes it with the promisor's signature. If the promisor's account takes real code, ecrecover returns nothing and finalize reverts, locking the cost; an EIP-7702 delegation still works.

## Evidence

- [This liability](https://etherscan.io/address/0xf79991225b57c3113a841647ac8a05c4a3662750#code) delegates other calls to unverified code at [0x3da3987500da899a06796950f248c124c0f5cb6b](https://etherscan.io/address/0x3da3987500da899a06796950f248c124c0f5cb6b#code), whose finalize recovers the result signer and requires the stored promisor.
- [This liability](https://etherscan.io/address/0xf79991225b57c3113a841647ac8a05c4a3662750) is not finalized; its promisor 0x199941a15011f7382a3e3d147ca273cb68ac0d95 has no code and has sent no transaction.
- The liability holds 10 base units of [XRT](https://etherscan.io/address/0xbd949595ee52346c225a19724084ce517b2cb735), its cost, which the factory pulled from the promisee when it created the liability.

## Reviewer notes

### Mechanism

RobotLiability is a light contract: its fallback reads the library address in slot 13 (0x3da3987500da899a06796950f248c124c0f5cb6b) and delegatecalls it with all gas (RobotLiability.sol lines 59-61). The library is unverified. Its runtime code has three state-changing functions: ask (0x82fbaa25) and bid (0x66193359), each requiring msg.sender == factory in slot 12, and finalize(bytes,bytes,bool) (0x8580563c). bid stores the address recovered from the bid signature in slot 9 as promisor; no other function writes slot 9. finalize requires !isFinalized, hashes address(this) ++ result with the Ethereum signed message prefix, recovers the signer from a 65-byte signature with ecrecover forwarding all gas (0x11b9-0x1267), and requires it to equal promisor in slot 9 (0xb79-0xb95). It stores result in slot 2, sets isFinalized (slot 11 bit 168), and with validator 0 (slot 11 low 160 bits) requires factory.isLighthouse(msg.sender) (0xbbb6630f); it then transfers cost in token to promisor if isSuccess else promisee, and calls factory.liabilityFinalized(gas at entry). A registered Lighthouse has function 0xaf0bdb38(address,bytes) that calls a liability with given calldata and all gas. At the block: promisor 0x199941a1..., promisee 0xdc36f3db..., validator 0, isFinalized false, cost 10, token XRT 0xbd9495..., balance 10; the promisor has no code and nonce 0.

### Checks

- Ruled out: ERC-1271 for the promisor: finalize compares only the ecrecover result with slot 9; the library has no isValidSignature call.
- Ruled out: a fixed gas amount on the recovery: the precompile call forwards all remaining gas (GAS CALL at 0x1266), so nothing breaks at activation.
- Ruled out: signature-rechecked: the result signature is made for finalize itself, not one another party holds and has acted on; the promisor can already withhold it without migrating.
- Ruled out: a replaceable promisor or an upgrade: only bid writes slot 9, only the factory can call bid, and the factory calls ask and bid only on a liability it has just deployed; the library address is set once in the constructor and no function writes slot 13.
- Ruled out: a wrong-verdict path: ecrecover returning nothing fails the comparison with the nonzero promisor and reverts; the cost is paid to nobody.
- Ruled out: a closed path: the liability is unfinalized, the factory has recorded 853,998 gas for it, createLighthouse registers a Lighthouse, and a Lighthouse function calls a liability with given calldata, so finalize can run once the promisor signs.
- Ruled out: the validator branch: validator is zero at the block, so finalize requires a caller registered as a lighthouse in the factory.
- Ruled out: other liabilities of the same library: each has its own state.

### History

- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: #5326: INFORMATIONAL to CRITICAL under R3/R4 (the owner, 2026-12-25).
