---
id: contract-75869ec9-signed-shortcut-lost
format: 2
title: Decore holders whose accounts take real code lose delegation by signature
status: candidate
severity: INFORMATIONAL
justification: Only the signed way to delegate votes is lost, and only for a holder that moves to real code; a direct
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x75869ec90bee4e4e6f842777b28113c0c872257a'
  code: bytecode
  code_url: https://etherscan.io/address/0x75869ec90bee4e4e6f842777b28113c0c872257a#code
  copies: 2
  family: 65a77e5a6524d9bc0b3ed49303f500e9
  upgradeable: 'no'
  admin: '0xf845a8b5d8372efc028ef78023d31d12c167e6ad'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Delegate with a direct delegate call from any account that takes real code; signed delegation stops working
  for it.
evidence_level: bytecode
checks:
- id: selsig
  selector: '0x75869ec90bee4e4e6f842777b28113c0c872257a'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the signed delegation function
  for:
  - evidence-1
  - justification
  - what
- id: seldel
  selector: '0x75869ec90bee4e4e6f842777b28113c0c872257a'
  fn: delegate(address)
  says: the code has the direct delegation function
  for:
  - action
  - justification
  - what
- id: ecrec
  bytecode: '0x75869ec90bee4e4e6f842777b28113c0c872257a'
  has: '600060018288888860405160008152'
  says: the code calls the ecrecover precompile (address 1) with v, r and s of the signed delegation digest
  for:
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0x75869ec90bee4e4e6f842777b28113c0c872257a'
  has: 6465636f72653a3a64656c656761746542795369673a20696e76616c6964207369676e6174757265
  says: 'the code reverts with decore::delegateBySig: invalid signature when recovery fails'
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x75869ec90bee4e4e6f842777b28113c0c872257a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer with code through ERC-1271
  for:
  - evidence-1
  - what
- id: delcall
  call: '0x75869ec90bee4e4e6f842777b28113c0c872257a'
  data: '0x5c19a95c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: a direct delegate call from an arbitrary account succeeds at the block
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x75869ec90bee4e4e6f842777b28113c0c872257a'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000'
  says: the supply is 10,000 tokens
  for:
  - evidence-2
  - what
- id: selfbal
  call: '0x75869ec90bee4e4e6f842777b28113c0c872257a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x75869ec90bee4e4e6f842777b28113c0c872257a'
  is: '10000000000000000000000'
  says: the contract holds its whole supply
  for:
  - evidence-2
  - what
- id: closed
  call: '0x75869ec90bee4e4e6f842777b28113c0c872257a'
  data: '0xda620cd70000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Liquidity Generation Event over
  says: contributions to the liquidity event revert at the block
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-75869ec9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified decore token: delegateBySig checks with ecrecover only (all remaining gas), no ERC-1271
    selector; a direct delegate still works, so a holder whose account takes real code loses only the signed way.
    Re-rated LOW to INFORMATIONAL PQ-19; a candidate on bytecode evidence. All 10,000 tokens and no ETH sit in the
    contract. Refuter agreed with no objections, and reported that the owner (a live account without code, nonce
    80) can call an emergency drain at the block; the card''s open question on function 0x4f1a0f7d stays for a later
    check, since no card check backs that yet.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: delegateBySig and delegate selectors present, ecrecover call, a bad signature reverts, no ERC-1271 selector, direct delegate succeeds; the contract holds the whole supply. Candidate on bytecode with open questions; INFORMATIONAL PQ-19 fits."
  claims: "8c9b7d6232da19175f63da1bb581c4de5330a11217a6b16441de35e8cb322c8c"
related: []
---

## What happens

The decore token lets a holder delegate its votes by ECDSA signature or by a direct call. A holder whose account takes real code loses the signed way; an EIP-7702 delegation keeps working. Its liquidity event is over and the contract still holds its whole supply, so no other account holds tokens.

## Evidence

- The [contract code](https://etherscan.io/address/0x75869ec90bee4e4e6f842777b28113c0c872257a#code) is unverified; its delegateBySig recovers the signer with the ecrecover precompile and has no ERC-1271 path.
- The [contract](https://etherscan.io/address/0x75869ec90bee4e4e6f842777b28113c0c872257a#code) holds all 10,000 of its tokens, and new contributions revert with "Liquidity Generation Event over".

## Reviewer notes

### Mechanism

Unverified bytecode of a Compound-style governance token with a liquidity generation event. delegateBySig (selector 0xc3cda520) builds an EIP-712 digest (0x1901 prefix, DELEGATION_TYPEHASH), calls the ecrecover precompile (address 1) on v, r, s, requires a non-zero signer, a matching nonce and an unexpired deadline (revert strings decore::delegateBySig: invalid signature / invalid nonce / signature expired), then delegates the recovered account's votes. delegate(address) (0x5c19a95c) does the same for msg.sender with no signature; an eth_call from an arbitrary account succeeds at the block. Under EIP-8151 a holder whose account has real code recovers nothing, so only delegateBySig fails for it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the code has no isValidSignature(bytes32,bytes) selector.
- Ruled out: a permit: the code has no permit selector; the only recovery is the one in delegateBySig.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (opcode 5a before staticcall), not a constant.
- Ruled out: an active sale: contributions revert with Liquidity Generation Event over at the block, and the contract holds no ETH.

### Questions

- The code is unverified: which owner-only function (selector 0x4f1a0f7d succeeds for the owner) could move tokens out of the contract, so that any holder ever has votes to delegate?
- Does any contract read this token's votes (getPriorVotes)? None is known.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
