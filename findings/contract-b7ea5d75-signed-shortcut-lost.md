---
id: contract-b7ea5d75-signed-shortcut-lost
format: 2
title: Token permit and signed vote delegation stop for holders with real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve and delegate by direct call still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7ea5d7528a9f86368ff49524ed293f4266d11f2'
  code: bytecode
  code_url: https://etherscan.io/address/0xb7ea5d7528a9f86368ff49524ed293f4266d11f2#code
  copies: 100
  family: 977a68fef5c8d5bb0af6d94258632860
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve and delegate directly, not signed permits, once their accounts take real code.
evidence_level: bytecode
checks:
- id: code
  code: '0xb7ea5d7528a9f86368ff49524ed293f4266d11f2'
  is: contract
  bytes: 12163
  says: the address holds the 12,163-byte token code
  for:
  - what
- id: sel-permit
  selector: '0xb7ea5d7528a9f86368ff49524ed293f4266d11f2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has permit
  for:
  - what
- id: sel-dbs
  selector: '0xb7ea5d7528a9f86368ff49524ed293f4266d11f2'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has delegateBySig
  for:
  - what
- id: sel-approve
  selector: '0xb7ea5d7528a9f86368ff49524ed293f4266d11f2'
  fn: approve(address,uint256)
  says: a holder can approve by a direct call
  for:
  - action
  - justification
  - what
- id: sel-delegate
  selector: '0xb7ea5d7528a9f86368ff49524ed293f4266d11f2'
  fn: delegate(address)
  says: a holder can delegate by a direct call
  for:
  - action
  - justification
  - what
- id: ecrec
  bytecode: '0xb7ea5d7528a9f86368ff49524ed293f4266d11f2'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is one STATICCALL to precompile 1 forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xb7ea5d7528a9f86368ff49524ed293f4266d11f2'
  has: 1626ba7e
  absent: true
  says: the code never asks ERC-1271 isValidSignature(bytes32,bytes) (this is also 0x0b135d3f shifted left one bit)
  for:
  - evidence-1
  - justification
  - what
- id: no1271-legacy
  bytecode: '0xb7ea5d7528a9f86368ff49524ed293f4266d11f2'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes)
  for:
  - evidence-1
- id: permit-owner
  bytecode: '0xb7ea5d7528a9f86368ff49524ed293f4266d11f2'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: 'permit reverts ''ERC20Permit: invalid signature'' when the recovered address is not the owner'
  for:
  - evidence-1
  - what
- id: ecdsa-zero
  bytecode: '0xb7ea5d7528a9f86368ff49524ed293f4266d11f2'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'a zero recovery reverts ''ECDSA: invalid signature'''
  for:
  - what
- id: permit-deadline
  bytecode: '0xb7ea5d7528a9f86368ff49524ed293f4266d11f2'
  has: 45524332305065726d69743a206578706972656420646561646c696e65
  says: permit checks a deadline given in the call
  for:
  - what
- id: votes-nonce
  bytecode: '0xb7ea5d7528a9f86368ff49524ed293f4266d11f2'
  has: 4552433230566f7465733a20696e76616c6964206e6f6e6365
  says: delegateBySig checks the signer's nonce
  for:
  - what
- id: supply
  call: '0xb7ea5d7528a9f86368ff49524ed293f4266d11f2'
  fn: totalSupply()(uint256)
  is: '888000887999888000000000000000000'
  says: '888,000,887,999,888 tokens (18 decimals) exist: the address is set up and in use'
  for:
  - what
- id: paused
  call: '0xb7ea5d7528a9f86368ff49524ed293f4266d11f2'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b7ea5d75, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate): Token permit and signed vote delegation
    stop for holders with real code. The refuter agreed and the card check accepted. The live claim was backed with
    a paused() check after the first card check.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks show permit, delegateBySig, approve and delegate selectors, an all-gas ecrecover STATICCALL, no 1626ba7e/20c13b0b, the owner-match revert, and paused() false; no other card."
  claims: "56d465b3ae56d72e2b0625137acb697d3a39a371d2711d862469d5391ed8457e"
related: []
---

## What happens

This token lets a holder approve a spender (permit) or delegate its votes by an ECDSA signature, and also by a direct call to approve or delegate. Both signed paths are live; a holder whose account takes real code loses them, while an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0xb7ea5d7528a9f86368ff49524ed293f4266d11f2#code) recovers permit and delegation signers with ecrecover and has no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified code (12,163 bytes) whose revert strings name ERC20Permit, ERC20Votes, ERC20Snapshot, ERC20FlashMint, AccessControl and Pausable. permit (0xd505accf) checks the deadline, recovers the signer through a STATICCALL to precompile 1 that forwards all gas, and reverts 'ERC20Permit: invalid signature' unless the signer is the owner named in the call; then it approves. delegateBySig (0xc3cda520) checks the expiry, recovers the signer, reverts 'ERC20Votes: invalid nonce' unless the nonce is the signer's, and delegates the signer's votes. A zero recovery reverts 'ECDSA: invalid signature'. The token is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 100 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e (nor its shifted form 0x0b135d3f) nor the legacy 0x20c13b0b appears in the code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL forwards GAS.
- Ruled out: an implementation used only behind proxies: the code was deployed by a constructor with the token's name in it, and no dossier lead names a proxy or a clone.
- Ruled out: the name Sambaa from the earlier row: it is the code family's source name, not this address's; this address has no verified source and the card names no team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
