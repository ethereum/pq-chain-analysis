---
id: liability-0c3d7bea-fixed-signer
format: 2
title: 'Robonomics liability: promisor must sign its result before taking real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the promisor moves its own account to real code; it can already withhold its result
  signature.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c3d7bea3beccc09d0d16743bd67674ad3bb38e8'
  name: Liability
  project: robonomics
  code: bytecode
  code_url: https://etherscan.io/address/0x0c3d7bea3beccc09d0d16743bd67674ad3bb38e8#code
  copies: 51
  family: 1a185927b65da3bd5209413d075a75f3
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the promisor sign the result and the lighthouse finalize this liability before the promisor account
  takes real code.
evidence_level: source
checks:
- id: fwd
  bytecode: '0x0c3d7bea3beccc09d0d16743bd67674ad3bb38e8'
  has: 73ebe4a2835b2615c696491fa5dcf09c67bf870bb75af4
  says: every call is delegated to the constant Liability code at 0xebe4a283
  for:
  - evidence-1
  - name
  - what
- id: name
  source: '0xebe4a2835b2615c696491fa5dcf09c67bf870bb7'
  file: Factory.sol
  line: 1663
  has: contract Liability is ILiability {
  says: the code that runs is the Robonomics Liability contract
  for:
  - name
- id: setup
  source: '0xebe4a2835b2615c696491fa5dcf09c67bf870bb7'
  file: Factory.sol
  line: 1672
  has: require(factory == 0);
  says: the factory is set once
  for:
  - evidence-1
  - what
- id: onlyfac
  source: '0xebe4a2835b2615c696491fa5dcf09c67bf870bb7'
  file: Factory.sol
  line: 1747
  has: require(msg.sender == factory);
  says: only the factory can call offer
  for:
  - evidence-1
  - what
- id: offer
  source: '0xebe4a2835b2615c696491fa5dcf09c67bf870bb7'
  file: Factory.sol
  lines:
  - 1770
  - 1772
  has: promisor = offerHash
  says: offer stores the signer of the offer as promisor
  for:
  - evidence-1
  - what
- id: lh
  source: '0xebe4a2835b2615c696491fa5dcf09c67bf870bb7'
  file: Factory.sol
  line: 1784
  has: require(msg.sender == lighthouse);
  says: only the lighthouse can finalize
  for:
  - action
- id: fin
  source: '0xebe4a2835b2615c696491fa5dcf09c67bf870bb7'
  file: Factory.sol
  lines:
  - 1787
  - 1790
  has: require(resultSender == promisor);
  says: finalize requires the recovered result signer to be the stored promisor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xebe4a2835b2615c696491fa5dcf09c67bf870bb7'
  file: Factory.sol
  lines:
  - 1805
  - 1806
  has: 'ERC20(token).safeTransfer(isSuccess ? promisor : promisee, cost);'
  says: finalize pays cost to promisor or promisee
  for:
  - what
- id: promisor
  call: '0x0c3d7bea3beccc09d0d16743bd67674ad3bb38e8'
  fn: promisor()(address)
  is: '0x6e46c0e40ee85555dc81ae36811736ecf78abf7d'
  says: the stored promisor
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pcode
  code: '0x6e46c0e40ee85555dc81ae36811736ecf78abf7d'
  is: empty
  says: the promisor account has no code today
  for:
  - evidence-2
  - justification
  - what
- id: fin0
  call: '0x0c3d7bea3beccc09d0d16743bd67674ad3bb38e8'
  fn: isFinalized()(bool)
  is: 'false'
  says: the liability is not finalized
  for:
  - evidence-2
  - what
- id: cost
  call: '0x0c3d7bea3beccc09d0d16743bd67674ad3bb38e8'
  fn: cost()(uint256)
  is: '0'
  says: the liability's cost is zero
  for:
  - evidence-2
  - what
- id: tok0
  call: '0xc34b089d3dfe7bdf39a7cd3d64116b2395dba845'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0c3d7bea3beccc09d0d16743bd67674ad3bb38e8'
  is: '0'
  says: the liability holds none of its payment token
  for:
  - what
- id: xrt0
  call: '0x1664b2fa32448253b6d029aee6bd04d7978a7952'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0c3d7bea3beccc09d0d16743bd67674ad3bb38e8'
  is: '0'
  says: the liability holds no XRT
  for:
  - what
- id: team
  source: '0xebe4a2835b2615c696491fa5dcf09c67bf870bb7'
  file: Factory.sol
  line: 1282
  has: '@title Robonomics liability factory interface'
  says: the Liability code is verified with the Robonomics contracts
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
  pattern: PQ-15
reviews:
- who: r-0c3d7bea, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-10, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Robonomics Liability (a forwarder to the fixed Liability code; 51 other copies): finalize requires
    the result signature to recover the promisor, set once by offer when the factory created the liability; nothing
    replaces it. Not PQ-15: the promisor signs the result in the same act that finalizes it and can already withhold
    it, the cost is zero and nothing is escrowed. Moved from PQ-15 CRITICAL to PQ-17 fixed-signer, INFORMATIONAL:
    if the promisor''s account takes real code before signing, this liability can never be finalized. It is not
    finalized at the block and holds nothing. The refuter agreed with every part; no correction.'
- who: "reader-10"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node at 26438999: forwarder delegates to 0xebe4a283, promisor 0x6e46\u2026 has no code, not finalized, cost 0, no DEUT/XRT; implementation has no ERC-1271 selector."
  claims: "8a27efca9ade6f4bd03cb2baf0e7e7519f1a34822af483cb2340d84fc4e4270f"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: the Liability code at 0xebe4a283 is verified together with the Robonomics contracts; line 1282 of its Factory."
  claims: "76066677ee08362201eac895987af06e4b747304552878390df0168e8afce382"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: robonomics: Factory.sol:1282 reads \"@title Robonomics liability factory interface\"; all 15 checks and the header facts hold on the node"
  claims: "1caf2939ba126e616b2a20a2713d498dcd6ac9e2e08fb420b78352df12aa67dd"
related: []
---

## What happens

This Robonomics liability is finalized only with a result signed by the promisor fixed at its creation. Its cost is zero and it holds no tokens, so nothing is locked. If the promisor's account takes real code, finalizing fails for good; an EIP-7702 delegation keeps working.

## Evidence

- [finalize](https://etherscan.io/address/0xebe4a2835b2615c696491fa5dcf09c67bf870bb7#code) requires the result signature to recover the stored promisor; nothing replaces it.
- [This liability](https://etherscan.io/address/0x0c3d7bea3beccc09d0d16743bd67674ad3bb38e8) is not finalized, its cost is zero and its promisor account has no code.

## Reviewer notes

### Mechanism

The 49-byte code at this address delegates every call to the constant Liability code at 0xebe4a283. At creation the factory calls demand and offer (only the factory may, and setup fixes the factory once); offer stores as promisor the address recovered from the promisor's signed offer. finalize may be called only by the lighthouse; it recovers the signer of (this, result, success) with ecrecover and requires it to equal the stored promisor, then records the result, pays cost in the payment token to promisor or promisee, and the factory mints XRT to the lighthouse worker for the gas used. No function changes promisor afterwards. Here cost is zero, the liability holds no DEUT and no XRT, it is not finalized, and the promisor account has no code and has sent no transaction. The lighthouse has one provider and the factory records gas for this liability, so finalize can still be called.

### Checks

- Header facts: this address alone, at block 26,438,999; 51 addresses run this code.
- Ruled out: a rated issue for a signature others relied on: the promisor's result signature is first used in finalize itself, nothing is escrowed (cost zero), and the promisor can already withhold it, so migrating adds nothing.
- Ruled out: an ERC-1271 or code-size path for a promisor with code: finalize compares only the ecrecover result (lines 1787-1790).
- Ruled out: a fixed gas amount: the recovery call forwards all remaining gas (GAS before CALL in the Liability code).
- Ruled out: a closed path: the lighthouse has one provider and the factory has recorded gas for this liability, so the lighthouse can still finalize it.
- Ruled out: the other 51 addresses running this forwarder code have their own state and are not judged here.
- Team: the Liability code at 0xebe4a283 is verified together with the Robonomics contracts; line 1282 of its Factory.sol reads "@title Robonomics liability factory interface".

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
