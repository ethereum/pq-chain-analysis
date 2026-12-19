---
id: contract-8dfbb7ee-fixed-signer
format: 2
title: Committee signatures stop counting for members whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until committee members move their accounts to real code; an EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8dfbb7ee1979aa58ec0e56c9ea5f08b826f5e6df'
  code: bytecode
  code_url: https://etherscan.io/address/0x8dfbb7ee1979aa58ec0e56c9ea5f08b826f5e6df#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the member's account takes real code, have the exchange's governance register a committee whose members
  still sign.
evidence_level: bytecode
checks:
- id: id
  call: '0x8dfbb7ee1979aa58ec0e56c9ea5f08b826f5e6df'
  fn: identify()(string)
  is: ZkDex_Committee_2023_10
  says: the contract identifies itself as a StarkEx data committee
  for:
  - what
- id: registered
  call: '0x6b19ca7b1ba7c072b5c9eb486cb5aeab62e87999'
  fn: isAvailabilityVerifier(address)(bool)
  args:
  - '0x8dfbb7ee1979aa58ec0e56c9ea5f08b826f5e6df'
  is: 'true'
  says: the exchange lists this committee as an availability verifier
  for:
  - action
  - what
- id: operator
  bytecode: '0x8dfbb7ee1979aa58ec0e56c9ea5f08b826f5e6df'
  has: 434f4d4d49545445455f4f4e4c595f4f50455241544f52
  says: proofs from anyone but the exchange's operator revert COMMITTEE_ONLY_OPERATOR
  for:
  - what
- id: required
  call: '0x8dfbb7ee1979aa58ec0e56c9ea5f08b826f5e6df'
  fn: signaturesRequired()(uint256)
  is: '1'
  says: one member signature is required
  for:
  - what
- id: ecrecover
  bytecode: '0x8dfbb7ee1979aa58ec0e56c9ea5f08b826f5e6df'
  has: 5afa158015610423
  says: the recovery call forwards all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: members
  bytecode: '0x8dfbb7ee1979aa58ec0e56c9ea5f08b826f5e6df'
  has: 601f1901516001600160a01b03811660009081526003602052919091205490925060ff16905061048a
  says: the recovered address is looked up in the member mapping (slot 3) and the call reverts if it is not a member
  for:
  - evidence-1
  - justification
  - what
- id: member
  call: '0x8dfbb7ee1979aa58ec0e56c9ea5f08b826f5e6df'
  fn: isMember(address)(bool)
  args:
  - '0xf6569fedd0010f0e62ab432a8af77e9d108fbbb5'
  is: 'true'
  says: 0xf6569fed is a committee member
  for:
  - what
- id: member-code
  code: '0xf6569fedd0010f0e62ab432a8af77e9d108fbbb5'
  is: empty
  says: the member is a plain account
  for:
  - what
- id: never-used
  call: '0x6b19ca7b1ba7c072b5c9eb486cb5aeab62e87999'
  fn: getSequenceNumber()(uint256)
  is: '0'
  says: the exchange has never had a state update
  for:
  - what
- id: governance
  call: '0x6b19ca7b1ba7c072b5c9eb486cb5aeab62e87999'
  fn: registerAvailabilityVerifier(address,string)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - x
  reverts_with: ONLY_GOVERNANCE
  says: the exchange registers availability verifiers only by its governance
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-8dfbb7ee, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what: the exchange has never had a state update (sequence number 0); the card must state the
    committee has never been used; action: empty; should say the exchange''s governance registers a new committee,
    or members rotate before migrating; key-state could not be checked: the members are not readable at the pinned
    block (the card was edited after this answer)'
- who: reader-20, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Not a wallet: an unverified StarkEx data-availability committee (identify(): ZkDex_Committee_2023_10)
    that needs one ECDSA signature from a stored member; moved from wallets-fixed-signers to fixed-signer and re-rated
    from HIGH to INFORMATIONAL (PQ-17). The refuter objected twice; both resolved by the reader: (1) dormancy: What
    happens now says the exchange 0x6b19ca7b has had no state update (getSequenceNumber() = 0, check never-used);
    (2) action: the exchange''s governance can register another committee (registerAvailabilityVerifier reverts
    ONLY_GOVERNANCE for others, check governance), now the action. Also answered: the one member is 0xf6569fedd0010f0e62ab432a8af77e9d108fbbb5
    (constructor of tx 0xa87e1f23...; isMember true; plain, nonce 0); 0x4300060c is metadata, not a function. Stays
    a candidate: unverified code.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle every claim: registered committee, 1 required sig, ecrecover then member lookup in slot 3, member 0xf6569fed has no code, governance-only re-registration"
  claims: "e98eba77f8bc1199807ae2939e0329c3e65bb8b4d40097f22eb849101edcb4d4"
related: []
---

## What happens

This StarkEx data committee accepts proofs only from its exchange's operator, with one ECDSA signature from its member. The member is a plain account; the exchange has had no state update yet. A member account with real code stops counting.

## Evidence

- The [contract's code](https://etherscan.io/address/0x8dfbb7ee1979aa58ec0e56c9ea5f08b826f5e6df#code) recovers each signer and looks it up in its member list.

## Reviewer notes

### Mechanism

Unverified code; identify() returns ZkDex_Committee_2023_10. verifyAvailabilityProof(bytes32,bytes) first asks the exchange 0x6b19ca7b... isOperator(msg.sender) and reverts COMMITTEE_ONLY_OPERATOR otherwise. It then requires signatures of 65 bytes times signaturesRequired (slot 2 = 1), recovers each with a STATICCALL that forwards all gas, and looks the recovered address up in the mapping at slot 3 (members), reverting if absent. On success it registers the fact. The exchange (a StarkWare proxy) answers isAvailabilityVerifier(this) = true and isFrozen() = false at the block. The creation transaction 0xa87e1f23f64848f40d1f8d9a90dbadb3fa5cda2780cf733782da140acf6f3eb9 (block 18,567,334) passes the constructor members = [0xf6569fedd0010f0e62ab432a8af77e9d108fbbb5], signaturesRequired = 1 and the exchange; isMember confirms that member at the block. 0x4300060c is not a function: it is the compiler-version bytes of the code's metadata (solc 0.6.12). The exchange registers availability verifiers under ONLY_GOVERNANCE.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the recovery call forwards GAS, not a constant.
- Ruled out: an ERC-1271 path: the bytecode's only external calls are isOperator on the exchange and the recovery.
- Ruled out: a setter for members: besides the read functions the dispatcher has two unnamed selectors (0x4300060c, 0xa6024913); none was shown to write slot 3, from bytecode only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
