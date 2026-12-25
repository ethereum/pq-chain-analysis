---
id: robotliability-367b3f1a-fixed-signer
format: 2
title: 'Robonomics liability: the promisee loses if the promisor takes real code'
status: candidate
severity: CRITICAL
justification: "If the promisor's account takes real code, the promisee's money locks for good: nothing replaces the promisor."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x367b3f1a56970628fe9318c721506bb6ca3475ea'
  name: RobotLiability
  project: robonomics
  code: bytecode
  code_url: https://etherscan.io/address/0x02b133a8daa10f1ce6e3a75dc93959c0cfbc7bc2#code
  proxy_of: '0x02b133a8daa10f1ce6e3a75dc93959c0cfbc7bc2'
  copies: 135
  family: 9e04da3166ca3afd031b75e71bee60e8
  upgradeable: "no"
value:
  usd: 541
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Have the promisor sign the result and the lighthouse finalize before the promisor's account takes real code.
evidence_level: bytecode
checks:
- id: slot
  storage: '0x367b3f1a56970628fe9318c721506bb6ca3475ea'
  slot: '0xe'
  is: '0x00000000000000000000000002b133a8daa10f1ce6e3a75dc93959c0cfbc7bc2'
  says: the library this liability delegates to
  for:
  - evidence-1
  - notes
  - proxy_of
  - upgradeable
- id: fwd
  source: '0x367b3f1a56970628fe9318c721506bb6ca3475ea'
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
- id: promisor
  call: '0x367b3f1a56970628fe9318c721506bb6ca3475ea'
  fn: promisor()(address)
  is: '0xf73724fe11598f413dbe1f33e5816bbd26ced028'
  says: the stored promisor
  for:
  - action
  - evidence-2
  - justification
  - notes
  - what
- id: pcode
  code: '0xf73724fe11598f413dbe1f33e5816bbd26ced028'
  is: empty
  says: the promisor has no code today
  for:
  - evidence-2
  - notes
  - what
- id: promisee
  call: '0x367b3f1a56970628fe9318c721506bb6ca3475ea'
  fn: promisee()(address)
  is: '0x6efba8fb2ac5b6730729a972ec224426a287c3ad'
  says: the promisee who paid the cost
  for:
  - evidence-3
  - notes
  - whose
- id: lighthouse
  call: '0x367b3f1a56970628fe9318c721506bb6ca3475ea'
  fn: lighthouse()(address)
  is: '0xd06eda15582ce766000f0e88ef94e34217bf8fb7'
  says: the lighthouse that submits the result
  for:
  - action
  - evidence-2
  - notes
- id: unfinal
  call: '0x367b3f1a56970628fe9318c721506bb6ca3475ea'
  fn: isFinalized()(bool)
  is: 'false'
  says: not finalized at the block
  for:
  - justification
  - notes
  - what
- id: cost
  call: '0x367b3f1a56970628fe9318c721506bb6ca3475ea'
  fn: cost()(uint256)
  is: '300000000000000000'
  says: the cost is 0.3 WETH
  for:
  - evidence-3
  - notes
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x367b3f1a56970628fe9318c721506bb6ca3475ea'
  is: '300000000000000000'
  says: the liability holds 0.3 WETH
  for:
  - evidence-3
  - notes
  - what
  - whose
- id: validator
  call: '0x367b3f1a56970628fe9318c721506bb6ca3475ea'
  fn: validator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no validator is set, so the stored lighthouse must send finalize
  for:
  - action
  - evidence-2
  - justification
  - notes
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
- id: factory
  call: '0x367b3f1a56970628fe9318c721506bb6ca3475ea'
  fn: factory()(address)
  is: '0xbd127854f5f9022b72459ca97ece166df9b3012d'
  says: the factory that created this liability
  for:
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
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800
    gas, plus 3,100 cold or 200 warm"
  for:
  - justification
  - what
- id: no-upgradeto
  selector: '0x367b3f1a56970628fe9318c721506bb6ca3475ea'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - upgradeable
  - justification
- id: no-upgradetoandcall
  selector: '0x367b3f1a56970628fe9318c721506bb6ca3475ea'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - upgradeable
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Robonomics liability (proxy to the unverified library 0x02b133a8): the promisee''s 0.3 WETH is held
    until finalize, which needs the stored promisor''s new ECDSA signature on the result; the promisor can already
    refuse to sign without migrating, so not PQ-15. Moved to fixed-signer, INFORMATIONAL (the promisor is fixed
    per liability; no validator, no ERC-1271). Judged from decompiled code: a candidate, with one question (where
    finalize sends the WETH). Refuter: every part holds; could not check breaks-by-itself (a fixed gas forward in
    the library). Reader disassembled the library (5,158 bytes): all five CALLs forward GAS, no constant gas operand,
    so nothing breaks by itself. The other 134 copies are not covered by this card.'
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every fact and check re-read at the block holds; code now names the backed proxy_of '0x02b133a, not verified on Sourcify or Blockscout (#1114)"
  claims: "3ce12148f25974e02cc5eae0dd90f8ebeb5bf1446383faa5a9aba7061219be42"
- who: "skylenet:T-01a29b4d-363d-73b0-9a1b-e18d88ecca10, Amazon Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The lighthouse sends finalize and the promisee's WETH locks when the promisor's code does not vouch; the promisor neither sends nor loses, and no function replaces it after creation."
  claims: "a3a07e83522c01622c2bcffeb5aaa858c91a65f47d1f33886cd7b6843712a1fa"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL under R3/R4: the promisee loses, not the promisor, and nothing replaces the promisor or the code. The checks were re-read at the card's block."
  claims: "35164568760d760d7659e59f73874eda660fe42be5c8621677c4abd83442bd17"
- who: "skylenet:T-01a2ace1-0dbb-7185-9723-f2b4acb3c35a, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL under R3/R4: the promisee's WETH locks for good; the promisor is fixed and no upgrade exists."
  claims: "35164568760d760d7659e59f73874eda660fe42be5c8621677c4abd83442bd17"
related: []
---

## What happens

This liability holds 0.3 WETH and is not finalized. Finalize needs the stored promisor's ECDSA signature and can only be sent by the stored lighthouse. If the promisor's account takes real code, the lighthouse cannot make it vouch, and the promisee's WETH stays locked.

## Evidence

- [The liability](https://etherscan.io/address/0x367b3f1a56970628fe9318c721506bb6ca3475ea#code) delegates to unverified code at 0x02b133a8, whose finalize recovers the result signer and requires the stored promisor.
- With no validator set, only the stored [lighthouse](https://etherscan.io/address/0xd06eda15582ce766000f0e88ef94e34217bf8fb7) can send finalize; the promisor has no code and is not the lighthouse.
- The liability holds 0.3 [WETH](https://etherscan.io/token/0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2), the promisee's cost: success pays the promisor, failure pays the promisee, and both need the promisor's signature.

## Reviewer notes

### Mechanism

RobotLiability is a light contract: its fallback delegatecalls the library in slot 0xe (RobotLiability.sol 545-547), 0x02b133a8 at the block. The library is unverified. finalize(bytes,bool,bytes,bool) (0xc5213e31) requires isFinalized false, recovers the result signer with ecrecover forwarding all gas, and requires it to equal promisor in slot 9 (0x74c-0x768). With validator in slot 0x0c zero, the caller must equal lighthouse in slot 0x0b (0x8bf-0x8e6); a nonzero validator would have to call instead. The success branch loads promisor (0x9e1) and the failure branch promisee (0x9d0) for the cost transfer, so both outcomes need the promisor's signature. The only writer of slot 9 is the offer path (0xd5056962), which requires caller == factory (slot 0x0d); the verified factory calls demand and offer only on the liability it has just created (LiabilityFactory.sol 1301-1308), so no function replaces the promisor afterwards. At the block: promisor 0xf737...d028 has no code, promisee 0x6efb...c3ad, lighthouse 0xd06e...8fb7 is a contract, validator zero, isFinalized false, cost 0.3 WETH, balance 0.3 WETH. The lighthouse sends finalize, and only the promisor's own code could vouch; the promisee's WETH is what locks.

### Checks

- Header facts: this address alone, at block 26,438,999; 135 addresses run this code.
- Ruled out: signature-rechecked: the result signature is new for finalize, not one the promisee or lighthouse already holds and acted on; the promisor can already withhold it without migrating.
- Ruled out: an ERC-1271 path for a promisor with code: finalize compares only the ecrecover result with slot 9.
- Ruled out: a replaceable promisor: the offer path is the only writer of slot 9 and requires the factory, which calls demand and offer only on a liability it has just created.
- Ruled out: a fixed gas amount on the recovery: the precompile call forwards all remaining gas.
- Ruled out: the promisor sending finalize: validator is zero, so the caller must be the stored lighthouse, a different address.
- Ruled out: a wrong-verdict path: an empty recovery fails the comparison with the nonzero promisor and reverts, so the cost is paid to nobody.
- Ruled out: a closed path: the liability is unfinalized and the lighthouse is a contract that can call finalize once the promisor signs.
- Ruled out: 134 other addresses run this library through slot 0xe; each has its own state and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: code names the implementation the backed proxy_of runs, #1114.
- 2026-12-22: sorted for the amended EIP-8151 (#4385): unfixed third-party.
- 2026-12-25: #5326: INFORMATIONAL to CRITICAL under R3/R4 (the owner, 2026-12-25): the promisee loses, not the promisor, and nothing replaces the promisor or the code.
