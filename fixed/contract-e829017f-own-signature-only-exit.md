---
id: contract-e829017f-own-signature-only-exit
format: 2
title: Holders who move to real code can no longer grant allowances on this token
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; permit is the token's only way to grant an
  allowance.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe829017ff5ab1b75873df576a48611c6bbf451e4'
  code: bytecode
  code_url: https://etherscan.io/address/0xe829017ff5ab1b75873df576a48611c6bbf451e4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Grant any allowance you need by permit before moving your account to real code; transfer keeps working after.
evidence_level: bytecode
checks:
- id: code-self
  code: '0xe829017ff5ab1b75873df576a48611c6bbf451e4'
  is: contract
  bytes: 3335
  says: the address holds the 3,335-byte runtime read here
  for:
  - notes
- id: dispatch
  bytecode: '0xe829017ff5ab1b75873df576a48611c6bbf451e4'
  has: 8063579158971161009357806395d89b411161006357806395d89b4114610274578063a9059cbb1461027c578063d505accf1461028f578063dd62ed3e146102a2575f5ffd5b806357915897146101e257806361d027b3146101f757806370a08231146102365780637ecebe0014610255575f5ffd5b8063295a5212116100ce578063295a52121461017157806330adf81f146101aa578063313ce567146101d15780633644e515146101d9575f5ffd5b806306fdde03146100f457806318160ddd1461013757806323b872dd1461014e575b5f5ffd
  says: 'the whole dispatcher: 15 selectors, none approve, owner, pause or upgrade; anything else reverts'
  for:
  - evidence-2
  - evidence-3
  - justification
  - what
- id: no-approve
  selector: '0xe829017ff5ab1b75873df576a48611c6bbf451e4'
  fn: approve(address,uint256)
  absent: true
  says: the code has no approve function
  for:
  - evidence-2
  - justification
  - what
- id: ecrec
  bytecode: '0xe829017ff5ab1b75873df576a48611c6bbf451e4'
  has: 60019060a0016020604051602081039080840390855afa158015
  says: permit STATICCALLs the ecrecover precompile (0x01) with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-eq
  bytecode: '0xe829017ff5ab1b75873df576a48611c6bbf451e4'
  has: 6001600160a01b03811615806108005750896001600160a01b0316816001600160a01b031614155b1561
  says: the recovered address must be non-zero and equal the owner argument, else permit reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: err-str
  bytecode: '0xe829017ff5ab1b75873df576a48611c6bbf451e4'
  has: 22a921991b189924b73b30b634b229b4b3b732b9
  says: the revert text ERC2612InvalidSigner (stored shifted) is in the code
  for:
  - evidence-1
- id: type3
  bytecode: '0xe829017ff5ab1b75873df576a48611c6bbf451e4'
  has: 7f000000000000000000000000000000000000000000000000000000000000000360ff166003036108cf57
  says: a constant 3 in the code selects the ECDSA branch of permit
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xe829017ff5ab1b75873df576a48611c6bbf451e4'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - evidence-2
  - what
- id: no-1271-shifted
  bytecode: '0xe829017ff5ab1b75873df576a48611c6bbf451e4'
  has: 0b135d3f
  absent: true
  says: nor its one-bit-shifted form
  for:
  - evidence-2
  - what
- id: transfer-direct
  bytecode: '0xe829017ff5ab1b75873df576a48611c6bbf451e4'
  has: 5b335f908152600360205260408120805483919083906104d1908490610c05565b909155
  says: transfer debits the caller's own balance (CALLER, balance mapping in slot 3) with no signature
  for:
  - action
  - what
- id: nonce-owner
  call: '0xe829017ff5ab1b75873df576a48611c6bbf451e4'
  fn: nonces(address)(uint256)
  args:
  - '0xdcd7752df5c71385661ea1d38003632ab7b5a999'
  is: '1'
  says: that holder's permit nonce is 1; only permit raises a nonce, so one permit it signed went through
  for:
  - evidence-3
- id: holder-code
  code: '0xdcd7752df5c71385661ea1d38003632ab7b5a999'
  is: empty
  says: that holder's account has no code at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e829017f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Re-rated from LOW to INFORMATIONAL PQ-16 (candidate): Holders who move to real code can no longer
    grant allowances on this token. The refuter agreed and the card check accepted. Moved to own-signature-only-exit:
    the code has no approve, so permit is the only way to grant an allowance (the triage entry''s claim that the
    holder can call approve is wrong); tokens stay movable by transfer, so impact is liveness.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The dispatch check shows all 15 selectors with no approve or 1271; ecrec, owner-eq and type3 show permit recovers the named owner; nonce 1 and empty code back the holder bullet"
  claims: "c1451592849afa2c40d0af4f719008d5769ecf8216875c549b1f0bfe4e1d26f8"
related: []
---

## What happens

This token grants allowances only by permit, an ECDSA signature that must recover to the named holder. It has no approve, no ERC-1271 path and no owner or pause, so permit is live. A holder whose account takes real code cannot grant allowances; transfer still works, as does an EIP-7702 delegation.

## Evidence

- [Bytecode](https://etherscan.io/address/0xe829017ff5ab1b75873df576a48611c6bbf451e4#code): permit recovers the signer with ecrecover and reverts with ERC2612InvalidSigner unless it is the named owner.
- [Bytecode](https://etherscan.io/address/0xe829017ff5ab1b75873df576a48611c6bbf451e4#code): the dispatcher routes 15 functions; none is approve, isValidSignature, an owner, pause or upgrade function.
- [Holder 0xdcd7…a999](https://etherscan.io/address/0xdcd7752df5c71385661ea1d38003632ab7b5a999) has permit nonce 1, so one permit it signed went through; its account has no code.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly of the runtime (3,335 bytes). permit (0xd505accf) first requires deadline >= block.timestamp. A 32-byte constant fixed at deployment (3) picks its branch; the branch for 3 requires v of 27 or 28, builds the EIP-712 digest from PERMIT_TYPEHASH, the owner's nonce (slot 5 mapping) and the stored domain separator (slot 2, written by no runtime function), and STATICCALLs the precompile at 0x01 with all remaining gas. It reverts ERC2612InvalidSigner unless the result is non-zero and equals the owner argument, then increments the nonce, writes allowance[owner][spender] (slot 4 mapping) and emits Approval. The dispatcher has no approve or increaseAllowance, so a permit is the only write of an allowance other than transferFrom spending one. transfer moves the caller's own balance with no signature. No owner, pause, upgrade or delegatecall: the path is live and nothing can close or change it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the triage entry's claim that the holder can call approve itself: no approve selector (0x095ea7b3) is in the code, so this is not a signed shortcut beside a direct call.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor its one-bit shift 0x0b135d3f is in the code.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards GAS.
- Ruled out: an implementation used only behind proxies: no delegatecall or initializer; a holder signed a permit at this address (its nonce is 1).
- Ruled out: a guard that closes the path: the only state the path reads is the holder's nonce and the domain separator; the branch constant is in the code.
- Ruled out: PQ-21 (entry by own signature): granting an allowance is not joining or registering; it is a right over the holder's own balance (letting another spend it), which no direct call grants. That is PQ-16's 'a right of that user' acted on only by the user's own signature; the tokens themselves stay movable by transfer, so impact is liveness, not funds-locked.
- Ruled out: the triage entry's other facts (permit recovers the owner named in the call) hold.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
