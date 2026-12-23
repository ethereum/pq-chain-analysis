---
id: contract-4e5d0b4d-signed-shortcut-lost
format: 2
title: Payers whose accounts take real code lose the signed spend consent
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a payer that moves its account to real code; payments stay open by direct call, swaps
  do not.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a'
  code: bytecode
  code_url: https://etherscan.io/address/0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell payers to swap before their accounts take real code, or add another authorization to swaps; payments
  stay open by direct call.
evidence_level: bytecode
checks:
- id: typehash
  call: '0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a'
  fn: SPEND_CONSENT_TYPEHASH()(bytes32)
  is: '0x13d1593aeb8a441889b4b4635fc244ef82b76b46db2de296bc18bb12c51664f9'
  says: the contract publishes the spend-consent typehash that the recovery hashes
  for:
  - evidence-1
  - what
- id: consent
  bytecode: '0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a'
  has: 7f13d1593aeb8a441889b4b4635fc244ef82b76b46db2de296bc18bb12c51664f9845260018060a01b038c1660408401528c60608401528d60018060a01b03169a8b608085015260a084015260c083015260e082015260e0815261418461010082613d0f565b5190206125326150d7565b923691613d4b565b906154cd565b90929192615507565b6001600160a01b0316036141c1576141bf92309161542b565b565b63031867c760e21b5f5260045ffd
  says: the spend consent is recovered with ECDSA, must equal the payer, then transferFrom pulls the payer's tokens
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: recover
  bytecode: '0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a'
  has: 82805260015afa15615027
  says: the recovery calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: direct
  bytecode: '0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a'
  has: 5b336001600160a01b0390911603612f715785612db8913090339061542b56
  says: without a signature, the token payment requires the caller to be the payer and pulls the tokens from the
    caller
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: eth
  bytecode: '0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a'
  has: 5b336001600160a01b0390911603612f3257843403612f23
  says: without a signature, an ETH payment requires the caller to be the payer and msg.value to equal the amount
  for:
  - evidence-2
  - what
- id: payer
  bytecode: '0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a'
  has: 5b6084356001600160a01b038116810361084657
  says: the payer compared with the caller is the address read from the request at calldata offset 0x84
  for:
  - action
  - evidence-2
  - what
- id: no1271
  selector: '0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature call
  for:
  - evidence-1
  - what
- id: no1271legacy
  selector: '0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 isValidSignature call
  for:
  - evidence-1
  - what
- id: paused
  call: '0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - notes
- id: swapa
  bytecode: '0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a'
  has: 5b51902060e4359260c435926064359061410156
  says: entry point 0x6c5bb029 jumps to the spend-consent check (0x4101) after hashing the request
  for:
  - action
  - justification
  - what
- id: swapb
  bytecode: '0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a'
  has: 5b5190209160a4359361410156
  says: entry point 0x138f9a6d jumps to the spend-consent check (0x4101) after hashing the request
  for:
  - action
  - justification
  - what
- id: swapapprove
  bytecode: '0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a'
  has: 5490929015611fb05760405163095ea7b360e01b
  says: after the consent, entry point 0x6c5bb029 approves a spender before calling it, as a swap does
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4e5d0b4d, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: only the payment function 0x30ba25f7 has a direct call; the swap functions 0x138f9a6d
    and 0x6c5bb029 use the same consent with no direct-call path, so a payer with code keeps no direct call for
    swaps; action: telling payers to call the contract themselves does not cover swaps; the card should say direct
    payment works but swaps need another authorization or must be done before migrating (the card was edited after
    this answer)'
- who: reader-85, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BGW dispatcher (unverified): pulls a payer''s tokens on its ECDSA-signed spend consent, no ERC-1271.
    Migration notice (PQ-19, INFORMATIONAL). Refuter''s objection resolved: the card now says payments keep a direct
    call but the swap entry points 0x6c5bb029 and 0x138f9a6d always need the consent, backed by bytecode checks.
    Candidate: which mode picks the direct branch, other swap paths open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "eed70e56c71fe82062e86d603bd48ddd8907b476f21bfe72de468e88f42c8032"
- who: "skylenet:T-01a26f54-4708-73fe-9ac0-66ead4223d92, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The spend consent must recover to the payer before transferFrom, the direct branch requires CALLER == payer for ETH and tokens, and both swap selectors jump unconditionally to the consent at 0x4101."
  claims: "eed70e56c71fe82062e86d603bd48ddd8907b476f21bfe72de468e88f42c8032"
related: []
---

## What happens

The dispatcher pulls a payer's tokens on the payer's ECDSA-signed spend consent; a payment also works when the payer calls it directly. A payer whose account takes real code keeps payments but loses both swap entry points, which always need the consent; EIP-7702 delegations still work.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a#code) recovers the spend consent with ECDSA, reverts unless it is the payer, then pulls the payer's tokens.
- The same [bytecode](https://etherscan.io/address/0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a#code) takes the payment without a signature when the caller is the payer named in the request.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. At 0x4101 the code hashes a spend-consent struct (SPEND_CONSENT_TYPEHASH()) in the EIP-712 domain BGWDispatcher, recovers it with ECDSA (STATICCALL to precompile 1 with all gas), reverts unless it is the payer (0x0c619f1c), then calls token.transferFrom(payer, this, amount). Selector 0x30ba25f7 also has a branch without the payer's signature: CALLER == payer (ETH with msg.value == amount, or a token transferFrom(CALLER, ...)). Swap selectors 0x6c5bb029 and 0x138f9a6d jump to the consent check unconditionally; their other branches revert or loop, and neither reads CALLER. 0x6c5bb029 then approves a spender and calls it. Every request also needs the operator's signer-set signature first: a separate card. Not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a payer with code: neither isValidSignature selector is in the code, and no code-size branch precedes the comparison.
- Ruled out: a fixed gas amount: the precompile call forwards all gas.
- Ruled out: the operator signer set's own recovery: a separate key-rotation notice on this address.
- Ruled out: a direct-call branch in the swap entry points: none. It stays a migration notice: the payer's tokens stay in its own account, nothing is locked, and payments keep a direct path.

### Questions

- Which request mode of 0x30ba25f7 selects the direct-call branch rather than the spend consent (the code suggests mode 4), and does any real transaction use the spend-consent path? A replay or a simulation with the operator's signer set overridden would settle it.
- Do selectors 0x8de81726 or 0x0cba06ff (which pull tokens by transferFrom without the payer's signature or a caller check) offer payers the same swap without a spend consent, and is 0x138f9a6d a swap like 0x6c5bb029? The swap label rests on the approve-and-call shape of the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
