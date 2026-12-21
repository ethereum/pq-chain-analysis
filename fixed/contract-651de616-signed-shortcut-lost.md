---
id: contract-651de616-signed-shortcut-lost
format: 2
title: Wire Receipt holders whose accounts take real code lose signed delegation
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct delegate
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x651de616a20b17de1095f9a0694a0e0e68025b78'
  code: bytecode
  code_url: https://etherscan.io/address/0x651de616a20b17de1095f9a0694a0e0e68025b78#code
  proxy_of: '0x06e4c7458400777f24d618ca07ee837f3939e374'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: bytecode
checks:
- id: deleg-sel
  selector: '0x06e4c7458400777f24d618ca07ee837f3939e374'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code behind the proxy has delegateBySig
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-sel
  selector: '0x06e4c7458400777f24d618ca07ee837f3939e374'
  fn: delegate(address)
  says: the code behind the proxy has a direct delegate
  for:
  - action
  - what
- id: recover
  bytecode: '0x06e4c7458400777f24d618ca07ee837f3939e374'
  has: 92839182805260015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x06e4c7458400777f24d618ca07ee837f3939e374'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x06e4c7458400777f24d618ca07ee837f3939e374'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x06e4c7458400777f24d618ca07ee837f3939e374'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: sig-call
  call: '0x651de616a20b17de1095f9a0694a0e0e68025b78'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001c08594136a7d34b3099f40c384711ab15f0f1d13544a8ead278ecd599ee23a92e6c1cf74e839b10732524ffecb1f68ea7312ab9186610d414af48b39cbc5064f6'
  is: 0x
  says: delegateBySig accepts an ECDSA signature of the key 0x...01 (account 0x7e5f4552) for delegatee 0xdead, nonce
    0, submitted by anyone
  for:
  - evidence-2
  - what
- id: nonce-checked
  call: '0x651de616a20b17de1095f9a0694a0e0e68025b78'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001c08594136a7d34b3099f40c384711ab15f0f1d13544a8ead278ecd599ee23a92e6c1cf74e839b10732524ffecb1f68ea7312ab9186610d414af48b39cbc5064f6'
  reverts_with: '0x752d88c0'
  says: the same signature with another nonce recovers another account and reverts with InvalidAccountNonce
  for:
  - evidence-2
- id: delegate-call
  call: '0x651de616a20b17de1095f9a0694a0e0e68025b78'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  says: a direct delegate call from the holder's own account succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: not-paused
  call: '0x651de616a20b17de1095f9a0694a0e0e68025b78'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: holder-1
  call: '0x651de616a20b17de1095f9a0694a0e0e68025b78'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x8C090889757820C2b109DD1d68EE25BEfa3666Cb'
  says: receipt 1 is held by an account
  for:
  - whose
- id: holder-3
  call: '0x651de616a20b17de1095f9a0694a0e0e68025b78'
  fn: ownerOf(uint256)(address)
  args:
  - 3
  is: '0x1e0BB67b167ba7006AC3F62A75Ce4552F4bcE23A'
  says: receipt 3 is held by another account
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-651de616, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Wire Receipt proxy running 0x06e4c745 (unverified): delegateBySig recovers with ecrecover only (all
    gas forwarded, no ERC-1271); a holder whose account takes real code loses signed delegation but can still call
    delegate directly. PQ-19, INFORMATIONAL, a candidate on bytecode evidence. Kept; the refuter agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Simulated delegateBySig with a fresh key's signature succeeds and a direct delegate call succeeds at the block; ecrecover with all gas, no 1271; not paused."
  claims: "ac28778244ee763120d5d2deaa0b276384bfe5198a2d0fe4793e48585db89f95"
related: []
---

## What happens

Wire Receipt is an upgradeable NFT whose holders delegate their votes by a direct call or by an ECDSA signature that anyone can submit. A holder whose account takes real code loses the signed way; a direct delegate call still works, and an EIP-7702 delegation keeps signing.

## Evidence

- The [code](https://etherscan.io/address/0x06e4c7458400777f24d618ca07ee837f3939e374#code) has delegateBySig, recovers the signer with ecrecover and has no ERC-1271 check.
- At the block, a fresh signature passes [delegateBySig](https://etherscan.io/address/0x651de616a20b17de1095f9a0694a0e0e68025b78) and a direct delegate call passes too.

## Reviewer notes

### Mechanism

The proxy (EIP-1967, UUPS) runs unverified code at 0x06e4c745, judged from bytecode and calls. Its selectors are an upgradeable ERC-721 with Votes, Pausable and AccessManaged (authority 0xeae32b94). delegateBySig(delegatee, nonce, expiry, v, r, s) recovers the signer of an EIP-712 Delegation message (domain name and version empty, chain 1, the proxy) through the ecrecover precompile with all remaining gas, checks the expiry (VotesExpiredSignature) and the recovered account's nonce (InvalidAccountNonce), then delegates that account's votes. A simulated call at the block with a signature of a fresh key succeeds; the same signature with another nonce recovers another address and reverts on its nonce. delegate(address) does the same for the caller with no signature, and a simulated direct call succeeds. Under EIP-8151 a holder whose account has real code no longer recovers, so only the signed path is lost.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the precompile call takes all remaining gas (GAS before STATICCALL to address 1), so nothing fails with nobody migrating.
- Ruled out: an ERC-1271 path for holders with code: neither 1626ba7e, its shifted form 0b135d3f nor the legacy 20c13b0b is in the code.
- Ruled out: a pause: paused() is false at the block.
- Ruled out: a token permit: the code has no permit(address,uint256,uint256,uint8,bytes32,bytes32) selector; transfers and approvals are direct calls only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
