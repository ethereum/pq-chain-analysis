---
id: contract-2606ae57-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose this token's signed approvals
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed ways, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2606ae575f58256539d5dfa6437cbc2757453723'
  label: 'deployed by zkPass: Deployer'
  code: decompiled
  code_url: code/0x5780e8319c9aa9eba9a6321dc2906d4f9885f18038b2ddf6cfc5810c1d969bb1.sol
  copies: 4
  family: 5515e692a48cfc1da09da96c7dfc5ea5
  upgradeable: 'no'
  admin: '0xf25d1232d076b39e11a9f63c7371ea1136576aa3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; approve and delegate
  keep working.
evidence_level: bytecode
checks:
- id: name
  call: '0x2606ae575f58256539d5dfa6437cbc2757453723'
  fn: name()(string)
  is: MOCK TOKEN
  says: the token's on-chain name is MOCK TOKEN
  for:
  - what
- id: permit-fn
  selector: '0x2606ae575f58256539d5dfa6437cbc2757453723'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dbs-fn
  selector: '0x2606ae575f58256539d5dfa6437cbc2757453723'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0x2606ae575f58256539d5dfa6437cbc2757453723'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-fn
  selector: '0x2606ae575f58256539d5dfa6437cbc2757453723'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecdsa-err
  bytecode: '0x2606ae575f58256539d5dfa6437cbc2757453723'
  has: f645eedf
  says: 'the code holds OpenZeppelin''s ECDSAInvalidSignature error: it recovers signatures with ECDSA'
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x2606ae575f58256539d5dfa6437cbc2757453723'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x2606ae575f58256539d5dfa6437cbc2757453723'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x2606ae575f58256539d5dfa6437cbc2757453723'
  fn: totalSupply()(uint256)
  is: '999999600000000000000000000'
  says: the token has a supply here
  for:
  - what
- id: owner
  call: '0x2606ae575f58256539d5dfa6437cbc2757453723'
  fn: owner()(address)
  is: '0xf25d1232d076b39e11a9f63c7371ea1136576aa3'
  says: the owner of the token
  for:
  - what
- id: owner-bal
  call: '0x2606ae575f58256539d5dfa6437cbc2757453723'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf25d1232d076b39e11a9f63c7371ea1136576aa3'
  is: '999998795000000000000000000'
  says: the owner holds almost all of the supply
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2606ae57, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token named MOCK TOKEN on chain (the row said ZKPToken): permit and delegateBySig
    check the holder only by ECDSA (decompiled; no ERC-1271 selector, no code-size branch), and approve and delegate
    act for the caller directly. Re-rated from LOW to INFORMATIONAL PQ-19. The owner, an account without code, holds
    almost all of the supply; no calls in 90 days. Candidate on bytecode evidence. Refuter agreed; no correction
    by the reader.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig with ECDSA errors and no 1271 selector, beside direct approve and delegate, all present in the bytecode; supply, owner and balance match the node"
  claims: "c5be8ca71b8776b9e2c8c2afb63554575bc2978613867ae70ef4d3abff4390a3"
related: []
---

## What happens

This token, named MOCK TOKEN on chain, lets a holder approve a spender or delegate votes with an ECDSA signature or with a direct call. A holder whose account takes real code can no longer sign either; an EIP-7702 delegation keeps working. Its owner holds almost all of its supply.

## Evidence

- The [code](https://etherscan.io/address/0x2606ae575f58256539d5dfa6437cbc2757453723#code) has permit and delegateBySig and OpenZeppelin's ECDSA errors, and no ERC-1271 selector.
- The [code](https://etherscan.io/address/0x2606ae575f58256539d5dfa6437cbc2757453723#code) also has approve and delegate, which take no signature.

## Reviewer notes

### Mechanism

The code is unverified; this reading comes from the bytecode and a decompilation. It matches OpenZeppelin 5 ERC20Permit and Votes inside a LayerZero OFT (the verified copy of the same family is named ZKPToken). permit (0xd505accf) builds the EIP-712 digest, recovers it with ECDSA (errors ECDSAInvalidSignature, ECDSAInvalidSignatureLength, ECDSAInvalidSignatureS) and, per the decompilation, reverts unless the recovered address is the owner named in the call (the error's selector is not a literal in the bytecode). delegateBySig (0xc3cda520) recovers the signer, checks its nonce and makes that signer delegate. Neither isValidSignature selector is in the code, so an account with real code is never asked. approve and delegate act for msg.sender without a signature. At the block, totalSupply is 999,999,600e18 and the owner, an account with no code and nonce 37, holds 999,998,795e18 of it.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a rated issue: the one replay listed for the family succeeds under EIP-8151 alone, and the code is not shown to give the precompile a fixed gas amount.
- Ruled out: an unused address: the token has a supply of 999,999,600e18 here; it holds no ETH or priced tokens, and the dossier records no calls to it in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
