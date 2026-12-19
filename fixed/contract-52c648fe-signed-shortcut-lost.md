---
id: contract-52c648fe-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose permit and signed vote delegation
status: candidate
severity: INFORMATIONAL
justification: Only the signed shortcuts are lost if a holder's account takes real code; direct approve and delegate
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x52c648fec29ebcc3fe1f553f1fe165897dda5b7f'
  code: bytecode
  code_url: https://etherscan.io/address/0x52c648fec29ebcc3fe1f553f1fe165897dda5b7f#code
  copies: 7
  family: 71f75162137ea4ddb329ac5b8478e983
  upgradeable: 'no'
  admin: '0xb2a4a0759c647369f1bcb8fa63d3c1840dbe597a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve and delegate by direct call, not by signature, once their accounts take real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x52c648fec29ebcc3fe1f553f1fe165897dda5b7f'
  has: 600092839182805260015afa15611c0157
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: permit-match
  bytecode: '0x52c648fec29ebcc3fe1f553f1fe165897dda5b7f'
  has: 5b6001600160a01b0384811690821603611f65575061001c926125d956
  says: permit calls the internal approve only when the recovered address equals the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: permit-revert
  bytecode: '0x52c648fec29ebcc3fe1f553f1fe165897dda5b7f'
  has: 5b6040516325c0072360e11b815260
  says: otherwise permit reverts with ERC2612InvalidSigner (0x4b800e46)
  for:
  - evidence-1
  - what
- id: dbs-flow
  bytecode: '0x52c648fec29ebcc3fe1f553f1fe165897dda5b7f'
  has: 5b612734565b9182612704565b6122f856
  says: delegateBySig recovers the signer, checks the signer's nonce and calls the internal delegate for the signer
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  bytecode: '0x52c648fec29ebcc3fe1f553f1fe165897dda5b7f'
  has: 5b60243590336125d956
  says: approve calls the same internal approve for the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-direct
  bytecode: '0x52c648fec29ebcc3fe1f553f1fe165897dda5b7f'
  has: 5b336122f856
  says: delegate calls the same internal delegate for the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-permit
  selector: '0x52c648fec29ebcc3fe1f553f1fe165897dda5b7f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: sel-dbs
  selector: '0x52c648fec29ebcc3fe1f553f1fe165897dda5b7f'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: sel-approve
  selector: '0x52c648fec29ebcc3fe1f553f1fe165897dda5b7f'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - what
- id: sel-delegate
  selector: '0x52c648fec29ebcc3fe1f553f1fe165897dda5b7f'
  fn: delegate(address)
  says: the code has delegate
  for:
  - what
- id: no-1271
  selector: '0x52c648fec29ebcc3fe1f553f1fe165897dda5b7f'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x52c648fec29ebcc3fe1f553f1fe165897dda5b7f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-2
  - what
- id: approve-call
  call: '0x52c648fec29ebcc3fe1f553f1fe165897dda5b7f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: any account can approve by direct call at the block
  for:
  - action
  - evidence-2
  - what
- id: delegate-call
  call: '0x52c648fec29ebcc3fe1f553f1fe165897dda5b7f'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000001'
  is: 0x
  says: any account can delegate by direct call at the block
  for:
  - action
  - evidence-2
  - what
- id: name
  call: '0x52c648fec29ebcc3fe1f553f1fe165897dda5b7f'
  fn: name()(string)
  is: YILDX Governance Token
  says: the token's name at the block
  for:
  - what
- id: supply
  call: '0x52c648fec29ebcc3fe1f553f1fe165897dda5b7f'
  fn: totalSupply()(uint256)
  is: '45000000000000000000000000'
  says: the supply is 45,000,000 tokens at the block
  for:
  - what
- id: held-admin
  call: '0x52c648fec29ebcc3fe1f553f1fe165897dda5b7f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb2a4a0759c647369f1bcb8fa63d3c1840dbe597a'
  is: '45000000000000000000000000'
  says: the constructor address 0xb2a4...597a holds the whole supply at the block
  for:
  - what
- id: code-here-notes
  code: '0x52c648fec29ebcc3fe1f553f1fe165897dda5b7f'
  is: contract
  says: the address holds the code the notes describe
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-52c648fe, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: the header says ''unnamed'' but name() returns ''YILDX Governance Token''; the card should
    name the token from the chain; key-state (not checked): whether the single holder 0xb2a4...597a is an EOA today
    could not be read; the card should state it, since if it already has code the signed paths are already unusable
    for the whole supply (the card was edited after this answer)'
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: permit and delegateBySig accept ECDSA only, while direct
    approve and delegate stay open. Unverified votes token (candidate), named from name() on chain; one account
    holds the whole supply, whose empty. Refuter objection resolved: the card now gives the on-chain name. Reader
    added a code check so the reviewer notes are backed; Card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show permit and delegateBySig recover by ECDSA and approve and delegate act for CALLER; no ERC-1271 selector; direct calls succeed at the block"
  claims: "a95aceb3e0348fbb7da9f6f7e49d6d6ef5147c4e7b2c2fd1ecac81d94ab12957"
related: []
---

## What happens

This token, named YILDX Governance Token on chain, lets a holder approve or delegate votes by ECDSA signature or by direct call; one account holds the whole supply. If a holder's account takes real code, its signatures are refused; direct calls still work, and an EIP-7702 delegation keeps working.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0x52c648fec29ebcc3fe1f553f1fe165897dda5b7f#code) recover the signer with ECDSA; permit needs it to be the owner.
- [approve and delegate](https://etherscan.io/address/0x52c648fec29ebcc3fe1f553f1fe165897dda5b7f#code) act for the caller with no signature; the code has no ERC-1271 path.

## Reviewer notes

### Mechanism

Unverified OpenZeppelin 5-style ERC20Permit + ERC20Votes token with an ETH sale, a fund-contract hook and fee claims (strings in the runtime code). One recovery site: the ecrecover precompile at offset 0x27a2, called with GAS (all remaining gas), inside ECDSA.tryRecover (0x2758) and its error switch (0x27f2; ECDSAInvalidSignature, ECDSAInvalidSignatureLength, ECDSAInvalidSignatureS). permit (0xd505accf, body 0x1e75) checks the deadline, uses the owner's nonce (0x26c6), hashes the EIP-712 Permit struct, recovers (0x1d6c -> 0x2734), and at 0x1f48 jumps to the internal approve 0x25d9 only if the recovered address equals the owner argument, else reverts ERC2612InvalidSigner (0x4b800e46, pushed as 0x25c00723 << 1). delegateBySig (0xc3cda520, body 0x1ccd) checks the expiry (VotesExpiredSignature), recovers, checks the signer's nonce (0x2704, InvalidAccountNonce) and calls the internal delegate 0x22f8 for the recovered signer. approve (0x095ea7b3, body 0x05ab) calls the same 0x25d9 with CALLER; delegate (0x5c19a95c, body 0x10b7) calls the same 0x22f8 with CALLER. Neither path asks the account through ERC-1271. A holder whose account takes real code keeps both acts by direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: a fixed gas amount: the only recovery STATICCALL passes GAS (all remaining gas), so nothing fails at activation by itself.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor its shifted form 0x0b135d3f nor the legacy 0x20c13b0b is in the runtime code.
- Ruled out: a stored or fixed signer (rotate-signer-before-migrating, fixed-signer): the recovered address is compared with the owner argument (permit) or used as the delegator itself (delegateBySig), never with a stored key.
- Ruled out: the owner-only and admin functions (sale settings, fund-contract allow list, admin change, ETH withdrawal) involve no signature and do not touch this path.
- Ruled out: other addresses: this card covers this address only; other addresses that run the same code are not covered here.
- Ruled out: other holders: 0xb2a4a0759c647369f1bcb8fa63d3c1840dbe597a, the address the constructor minted to and the tool's admin, holds all 45,000,000 tokens at the block, so today only that account can use either path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
