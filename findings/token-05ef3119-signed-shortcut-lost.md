---
id: token-05ef3119-signed-shortcut-lost
format: 2
title: MockToken holders whose accounts take real code can no longer use permit
status: candidate
severity: INFORMATIONAL
justification: Only holders who move to real code lose permit; they can still approve by a direct call, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05ef3119fa605f95e10edbf99dc1682ecfb5de1e'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x05ef3119fa605f95e10edbf99dc1682ecfb5de1e#code
  copies: 2
  family: 6603cff8596aa3032821633671b48a46
  upgradeable: 'no'
  admin: '0xf7c776e6185d418cbe8ac0c4f94c41521bbcdcaf'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve by a direct call, not permit, once their accounts take real code; an EIP-7702 delegation
  keeps permit.
evidence_level: bytecode
checks:
- id: permit-ok
  call: '0x05ef3119fa605f95e10edbf99dc1682ecfb5de1e'
  data: '0xd505accf00000000000000000000000064b4abd28ff44b6a1f71dc8df779c85cc53a1f48000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c1318baf516703de88a2696c659f9466cc3bea2dd9ec271888b87ff59897ad0054730074c398733b237e5b63324a8bd94b554403304c548f783a2bb4b84b5d86d'
  is: 0x
  says: a permit that a fresh key signed for itself is accepted, submitted by anyone
  for:
  - action
  - evidence-1
  - what
- id: permit-bad
  call: '0x05ef3119fa605f95e10edbf99dc1682ecfb5de1e'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c1318baf516703de88a2696c659f9466cc3bea2dd9ec271888b87ff59897ad0054730074c398733b237e5b63324a8bd94b554403304c548f783a2bb4b84b5d86d'
  reverts_with: '0x4b800e460000000000000000000000000d4698bf449779b5a0b58d2b39a76bb0ca9c6cc5000000000000000000000000000000000000000000000000000000000000dead'
  says: 'the same signature for another owner reverts with ERC2612InvalidSigner: the recovered address must equal
    the holder'
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x05ef3119fa605f95e10edbf99dc1682ecfb5de1e'
  has: 60015afa
  says: the code calls the ECDSA precompile at 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x05ef3119fa605f95e10edbf99dc1682ecfb5de1e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call or function
  for:
  - what
- id: approve
  call: '0x05ef3119fa605f95e10edbf99dc1682ecfb5de1e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x64b4abd28ff44b6a1f71dc8df779c85cc53a1f48'
  is: true
  says: a holder approves a spender by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-bal
  call: '0x05ef3119fa605f95e10edbf99dc1682ecfb5de1e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf7c776e6185d418cbe8ac0c4f94c41521bbcdcaf'
  is: '892502112000000000000000000'
  says: the owner holds 892.5 million of the tokens
  for:
  - whose
- id: supply
  call: '0x05ef3119fa605f95e10edbf99dc1682ecfb5de1e'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the supply is 1 billion tokens, so other addresses hold 107.5 million
  for:
  - whose
- id: name
  call: '0x05ef3119fa605f95e10edbf99dc1682ecfb5de1e'
  fn: name()(string)
  is: MockToken
  says: the token calls itself MockToken
  for:
  - what
- id: name-src
  source: '0x05ef3119fa605f95e10edbf99dc1682ecfb5de1e'
  file: src/Token.sol
  line: 7
  has: contract Token is ERC20Permit, Ownable {
  says: the verified source names the contract Token
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-05ef3119, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-58, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MockToken (contract Token): permit ECDSA only, direct approve remains; PQ-19 INFORMATIONAL candidate.
    Refuter agreed. Correction by the reader after the local gate: contract.name set to Token, backed by a source
    check of the verified src/Token.sol line 7.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unchanged card plus contract.name Token, backed by a source check of the verified contract line. Permit recovers with ECDSA and requires the holder, no 1271; approve is direct. PQ-19 INFORMATIONAL candidate fits."
  claims: "ae6505d5e2ace21c7c6a976937c199ee4ed72409299bb9e6b5e2c187eaba8897"
related: []
---

## What happens

This MockToken token offers permit: an approval the holder signs with ECDSA and anyone submits. The recovered signer must be the holder, and the code never asks an account by ERC-1271. A holder whose account takes real code loses permit; approve by a direct call still works.

## Evidence

- permit in the [contract's bytecode](https://etherscan.io/address/0x05ef3119fa605f95e10edbf99dc1682ecfb5de1e#code) calls the ECDSA precompile and reverts when the signer is not the holder.
- A holder can approve a spender by a [direct call](https://etherscan.io/address/0x05ef3119fa605f95e10edbf99dc1682ecfb5de1e#code), with no signature.

## Reviewer notes

### Mechanism

Unverified code; judged from the bytecode and from calls at the block, not from the decompiled reading. permit (0xd505accf) builds the EIP-712 digest for domain MockToken, version 1, chain 1, this address, calls the precompile at 0x01 with all remaining gas (PUSH1 1, GAS, STATICCALL), and compares the result with the owner argument. A permit signed by a fresh key (0x64b4...1f48, no code, nonce 0) for itself succeeds at the block; the same signature with owner 0x...dead reverts with ERC2612InvalidSigner(recovered, owner), the OpenZeppelin ERC20Permit error. The ERC-1271 selector 0x1626ba7e is not in the code, so an owner with real code has no other signed path. approve(address,uint256) called directly by the holder returns true. Under EIP-8151 ecrecover returns nothing for a signer with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the precompile call takes all remaining gas (60015afa: PUSH1 1, GAS, STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 path for owners with code: selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a mint function that an owner signature could gate: selector 0x40c10f19 is absent; the owner (an EOA, nonce 9) can only transfer or renounce ownership, which does not touch permit.
- Ruled out: a signature someone else holds and later re-checks: permit only sets an allowance the holder can also set directly, so it is a notice, not a rated finding.
- Ruled out: the family's second address (one verified copy, per the study): not read here; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
