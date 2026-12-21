---
id: contract-ea25ff25-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea25ff25cecaa92694b21e73092780d6c51a1d59'
  code: bytecode
  code_url: https://etherscan.io/address/0xea25ff25cecaa92694b21e73092780d6c51a1d59#code
  copies: 5
  family: 9b43d96e188b83659ca708579ab2f270
  admin: '0xd57e29c1f6e935e04565e2b632be97648b62d88f'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Tell holders whose accounts take real code to approve spenders with a direct approve call instead of a permit
  signature.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0xea25ff25cecaa92694b21e73092780d6c51a1d59'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - justification
  - what
- id: approve-fn
  selector: '0xea25ff25cecaa92694b21e73092780d6c51a1d59'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: typehash
  bytecode: '0xea25ff25cecaa92694b21e73092780d6c51a1d59'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code hashes the EIP-2612 Permit typehash
  for:
  - what
- id: match
  bytecode: '0xea25ff25cecaa92694b21e73092780d6c51a1d59'
  has: 8973ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610fb857808a6040517f4b800e46
  says: permit compares the recovered address with the holder and reverts with ERC2612InvalidSigner when they differ
  for:
  - evidence-1
  - justification
  - what
- id: same-approve
  bytecode: '0xea25ff25cecaa92694b21e73092780d6c51a1d59'
  has: 610fc38a8a8a6110ef56
  says: after the signature check, permit calls the internal approve routine at 0x10ef
  for:
  - justification
  - what
- id: approve-direct
  bytecode: '0xea25ff25cecaa92694b21e73092780d6c51a1d59'
  has: 6106388185856110ef56
  says: approve calls the same internal approve routine at 0x10ef with the caller as holder
  for:
  - action
  - what
- id: no-1271
  bytecode: '0xea25ff25cecaa92694b21e73092780d6c51a1d59'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xea25ff25cecaa92694b21e73092780d6c51a1d59'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: paused
  call: '0xea25ff25cecaa92694b21e73092780d6c51a1d59'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: owner
  call: '0xea25ff25cecaa92694b21e73092780d6c51a1d59'
  fn: owner()(address)
  is: '0xd57e29c1f6e935e04565e2b632be97648b62d88f'
  says: the owner is this account
  for:
  - notes
- id: owner-nonce
  nonce: '0xd57e29c1f6e935e04565e2b632be97648b62d88f'
  is: 190
  says: the owner key has sent 190 transactions
  for:
  - notes
- id: supply
  call: '0xea25ff25cecaa92694b21e73092780d6c51a1d59'
  fn: totalSupply()(uint256)
  is: '54109648212797300000000000000'
  says: the token's supply at the block
  for:
  - whose
- id: owner-balance
  call: '0xea25ff25cecaa92694b21e73092780d6c51a1d59'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd57e29c1f6e935e04565e2b632be97648b62d88f'
  is: '53981730120000000000000000000'
  says: the owner holds most of the supply; other addresses hold the rest
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ea25ff25, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice from bytecode: a token calling itself Tether USD (not Tether''s USDT); permit
    recovers the holder by ECDSA with no ERC-1271 path, and approve uses the same internal routine directly. LOW
    to INFORMATIONAL, candidate; refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the holder by ECDSA via the precompile, no 1271; approve open; live: only deadline and nonce guard it and paused() is false"
  claims: "2df7669121d5fbbf44938d3025e291622e66c447a65ef26663f6c25561e4a5a4"
related: []
---

## What happens

This token lets a holder approve a spender with a permit signature, which it checks with ECDSA against the holder. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and a direct approve stays open.

## Evidence

- The [contract's code](https://etherscan.io/address/0xea25ff25cecaa92694b21e73092780d6c51a1d59#code) rejects a permit unless the recovered signer is the holder, and has a direct approve.

## Reviewer notes

### Mechanism

Unverified bytecode, read by disassembly. permit (0xd505accf) reverts with ERC2612ExpiredSignature after the deadline, hashes the EIP-2612 Permit typehash with the holder's nonce, recovers the signer through the ecrecover precompile (one STATICCALL that forwards all gas) and reverts with ERC2612InvalidSigner unless the recovered address equals the holder; it then calls the internal _approve at 0x10ef. approve (0x095ea7b3) calls the same _approve with the caller as holder. The code is the OpenZeppelin v5 ERC20 with Permit, Pausable, Burnable, FlashMint and Ownable, plus owner functions. The pause check (EnforcedPause) is reached from two places outside _approve, so pausing does not stop permit or approve. Guards on the signed path at the block: the deadline and the per-holder nonce only; paused() is false.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither the final nor the legacy isValidSignature selector is in the code.
- Ruled out: a pause closing the path: paused() is false at the block, and the pause check is not on the approve path; the owner 0xd57e29c1f6e935e04565e2b632be97648b62d88f (nonce 190) can pause and unpause.
- Ruled out: a fixed gas amount: the recovery's STATICCALL forwards GAS, so no gas-limit finding here.
- Ruled out: that this is Tether's USDT: it calls itself Tether USD but has 18 decimals, while Tether's USDT at 0xdac17f958d2ee523a2206206994597c13d831ec7 has 6; project and name are left empty.
- Ruled out: the code family: the study's family lists four other code hashes (0x23ae20f1…, 0x4a2f4ce5…, 0x5d2ae043…, 0x846cf41b…) whose addresses the dossier does not list and I could not find without logs; the family's recorded value is $0 for all five. This address is in use (12 calls in the 90 days to the block, per the dossier), so the card is its own.
- Ruled out: holdings: the owner holds about 99.8% of the supply; the rest is spread across other addresses, and no priced value is held.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
