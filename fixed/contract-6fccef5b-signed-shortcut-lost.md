---
id: contract-6fccef5b-signed-shortcut-lost
format: 2
title: Pool share permits stop working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder who moves to real code loses the signed permit but keeps approve by a direct call; nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6fccef5b799f7e1f21c424a66017c041c4e176a6'
  code: bytecode
  code_url: https://etherscan.io/address/0x6fccef5b799f7e1f21c424a66017c041c4e176a6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 66
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell pool share holders whose accounts take real code to call approve directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x6fccef5b799f7e1f21c424a66017c041c4e176a6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x6fccef5b799f7e1f21c424a66017c041c4e176a6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry
  for:
  - what
- id: permit-ecdsa
  bytecode: '0x6fccef5b799f7e1f21c424a66017c041c4e176a6'
  has: 2090506000600182868686604051600081526020016040526040516112a5949392919061203756
  says: permit prepares a call to the precompile at address 1 with the Permit digest and the signature
  for:
  - evidence-1
  - what
- id: permit-call
  bytecode: '0x6fccef5b799f7e1f21c424a66017c041c4e176a6'
  has: 855afa1580156112c7573d6000803e3d6000fd
  says: the recovery is a STATICCALL that forwards all remaining gas
  for:
  - notes
- id: permit-match
  bytecode: '0x6fccef5b799f7e1f21c424a66017c041c4e176a6'
  has: 6001600160a01b038116158015906112fd5750886001600160a01b0316816001600160a01b0316145b61131957
  says: the recovered address must be non-zero and equal to the owner argument, else permit reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x6fccef5b799f7e1f21c424a66017c041c4e176a6'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the revert text is UniswapV2: INVALID_SIGNATURE'
  for:
  - notes
- id: permit-approve
  bytecode: '0x6fccef5b799f7e1f21c424a66017c041c4e176a6'
  has: 5b61132489898961184f56
  says: after the match permit calls the internal approve (0x184f) for the owner
  for:
  - justification
  - what
- id: approve
  bytecode: '0x6fccef5b799f7e1f21c424a66017c041c4e176a6'
  has: 5b600061083533848461184f56
  says: approve calls the same internal approve with the caller as owner, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: router-only
  bytecode: '0x6fccef5b799f7e1f21c424a66017c041c4e176a6'
  has: 5b6000600d556008546001600160a01b0316331461097657
  says: mint and burn require the caller to be the router stored in slot 8
  for:
  - notes
- id: router
  call: '0x6fccef5b799f7e1f21c424a66017c041c4e176a6'
  fn: router()(address)
  is: '0x9aE8082DC884BE36d2e92976aCD348Ce647DE99A'
  says: the pair's router
  for:
  - notes
- id: router-code
  code: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  is: contract
  says: the router is a contract at the block
  for:
  - notes
- id: token0
  call: '0x6fccef5b799f7e1f21c424a66017c041c4e176a6'
  fn: token0()(address)
  is: '0xB3777E500679eBf658992191397D5025D22a5346'
  says: the pair's first token
  for:
  - what
- id: token1
  call: '0x6fccef5b799f7e1f21c424a66017c041c4e176a6'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the pair's second token is WETH
  for:
  - what
- id: supply
  call: '0x6fccef5b799f7e1f21c424a66017c041c4e176a6'
  fn: totalSupply()(uint256)
  is: '27000000000000000000'
  says: 27 pool shares exist at the block
  for:
  - what
- id: weth-bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6fccef5b799f7e1f21c424a66017c041c4e176a6'
  is: '36447156777000992'
  says: the pair holds about 0.036 WETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6fccef5b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Uniswap V2 style WETH pair, judged from bytecode (candidate): permit accepts an ECDSA
    signature only when the recovered address is the owner, with no ERC-1271 entry; approve sets the same allowance
    directly. A holder whose account takes real code loses only permit. A migration notice: INFORMATIONAL PQ-19
    (was LOW). whose left empty (who holds the 27 pool shares needs Transfer logs). No corrections by the reader;
    refuter agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-match and approve bytecode checks pass: permit requires ecrecover to equal owner, approve calls the same internal approve (0x184f) with CALLER; no 1271; state reads match"
  claims: "e7484bb4b31cadde7553598aebbaf733066914869d7e516e34aa8a84dea48899"
related: []
---

## What happens

This WETH trading pair lets a pool share holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses the permit; approve still works, and an EIP-7702 delegation keeps permits working. 27 pool shares exist; the pair holds about 0.036 WETH.

## Evidence

- [permit](https://etherscan.io/address/0x6fccef5b799f7e1f21c424a66017c041c4e176a6#code) recovers the signer with ECDSA and requires it to be the owner; approve takes no signature.

## Reviewer notes

### Mechanism

Unverified code of a Uniswap V2 style pair (token0, token1, getReserves, mint, burn, swap, skim, sync, plus initialize and router). permit (selector 0xd505accf, entry 0x11b4) checks the deadline, reads the domain separator (slot 3) and the owner's nonce (slot 4), hashes the EIP-712 Permit message, and calls the ecrecover precompile (address 1) by STATICCALL with all remaining gas. It then requires the recovered address to be non-zero and equal to the owner argument, else reverts with 'UniswapV2: INVALID_SIGNATURE', and calls the internal approve (0x184f) for that owner. approve (0x095ea7b3, body 0x0828) calls the same internal approve with CALLER, so the same act stays open by a direct call. mint and burn are restricted to the stored router (slot 8, 'Only Router!'), which reads as 0x9ae8082dc884be36d2e92976acd348ce647de99a, a contract at the block; a holder who leaves the pool goes through that router, which pulls shares by an allowance that approve sets as well as permit. At block 26,438,999 token0 is 0xb3777e500679ebf658992191397d5025d22a5346, token1 is WETH, totalSupply is 27e18 and the pair holds 36,447,156,777,000,992 wei of WETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the runtime code has no isValidSignature(bytes32,bytes) selector, and the comparison after the recovery has no code-size branch.
- Ruled out: a failure with nobody migrating: the STATICCALL to the precompile passes GAS (all remaining gas), so no fixed gas amount is given.
- Ruled out: an unused implementation: token0, token1 and router are set and 27 pool shares exist at the block, so this address is an initialized pair of its own.
- Ruled out: who holds the pool shares (users or the deployer) is not read: it needs Transfer logs, so whose money it is stays not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
