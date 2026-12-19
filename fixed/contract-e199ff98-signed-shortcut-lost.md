---
id: contract-e199ff98-signed-shortcut-lost
format: 2
title: IMD Layer 2 holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe199ff98d6bd5e5c7c8b082290f38b0f9866c748'
  code: bytecode
  code_url: https://etherscan.io/address/0xe199ff98d6bd5e5c7c8b082290f38b0f9866c748#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9c8965e383040078283d4999f7a8a4f1231b5ff4'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Tell holders whose accounts will take real code to call approve directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: name
  call: '0xe199ff98d6bd5e5c7c8b082290f38b0f9866c748'
  fn: name()(string)
  is: IMD Layer 2
  says: the token's name is IMD Layer 2
  for:
  - what
- id: permit-fn
  selector: '0xe199ff98d6bd5e5c7c8b082290f38b0f9866c748'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xe199ff98d6bd5e5c7c8b082290f38b0f9866c748'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
- id: recover-all-gas
  bytecode: '0xe199ff98d6bd5e5c7c8b082290f38b0f9866c748'
  has: 60015afa
  says: the code calls the ecrecover precompile forwarding all remaining gas
  for:
  - justification
  - what
- id: signer-match
  bytecode: '0xe199ff98d6bd5e5c7c8b082290f38b0f9866c748'
  has: 5b6001600160a01b031694808603610ab75750610ab4939450612552565b80f35b6325c0072360e11b8552
  says: permit compares the recovered address with the owner and reverts with ERC2612InvalidSigner on mismatch
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: no-1271
  bytecode: '0xe199ff98d6bd5e5c7c8b082290f38b0f9866c748'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - what
- id: no-1271-legacy
  bytecode: '0xe199ff98d6bd5e5c7c8b082290f38b0f9866c748'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: permit-ok
  call: '0xe199ff98d6bd5e5c7c8b082290f38b0f9866c748'
  data: '0xd505accf000000000000000000000000c340f97533195b7d145df6194e713da1fe48451f000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b66e815f0e5c34594d35eb7de443326336e7f37ba9b4c2024dd0a3224f22c56fa215e9bb585c5d926d76228f7bd0bbd1c048b67e7c7fac21ecb2b1eb6799d3abb'
  is: 0x
  says: a permit signed by a fresh key 0xc340f97533195b7d145df6194e713da1fe48451f for spender 0xdead succeeds at
    the block
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: permit-bad
  call: '0xe199ff98d6bd5e5c7c8b082290f38b0f9866c748'
  data: '0xd505accf000000000000000000000000c340f97533195b7d145df6194e713da1fe48451f000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b66e815f0e5c34594d35eb7de443326336e7f37ba9b4c2024dd0a3224f22c56fa215e9bb585c5d926d76228f7bd0bbd1c048b67e7c7fac21ecb2b1eb6799d3abb'
  reverts_with: '0x4b800e46'
  says: the same signature with value 2 reverts with ERC2612InvalidSigner
  for:
  - evidence-1
- id: approve-ok
  call: '0xe199ff98d6bd5e5c7c8b082290f38b0f9866c748'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xc340f97533195b7d145df6194e713da1fe48451f'
  is: true
  says: approve called directly by the holder succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e199ff98, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified IMD Layer 2 (IMDL2) token: permit recovers with all gas and reverts ERC2612InvalidSigner
    unless the signer is the owner; no ERC-1271 path; direct approve works and trading is enabled. PQ-19 migration
    notice, INFORMATIONAL (was LOW), bytecode evidence, so a candidate. Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; ECDSA-only signed path beside a direct call, a PQ-19 INFORMATIONAL notice"
  claims: "0e5c0a1322f0ca4ac643f6e21a4e6fcc19416120e295f0daac4f6df61d50ad7b"
related: []
---

## What happens

The IMD Layer 2 token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call; both work at the block. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0xe199ff98d6bd5e5c7c8b082290f38b0f9866c748#code) accepts a fresh key's signed permit; the same permit with another value reverts with ERC2612InvalidSigner.
- [approve](https://etherscan.io/address/0xe199ff98d6bd5e5c7c8b082290f38b0f9866c748#code) succeeds as a direct call from the holder, without a signature.

## Reviewer notes

### Mechanism

Judged from the bytecode (unverified); the permit typehash and the revert data match OpenZeppelin 5's ERC20Permit. permit (0xd505accf) checks the deadline, bumps the holder's nonce, hashes the EIP-712 message and recovers the signer through the ecrecover precompile with one STATICCALL that forwards all remaining gas (PUSH1 0x01 GAS STATICCALL). It compares the recovered address with the owner argument and reverts with ERC2612InvalidSigner on mismatch, else sets the allowance. Nothing asks the holder's account: neither ERC-1271 selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code, so its permits are refused; a delegated account still recovers. At the block an eth_call of a permit signed by a fresh key succeeds, the same permit with value 2 reverts with ERC2612InvalidSigner(recovered, owner), and approve called directly by that key returns true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the recovery STATICCALL forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a closed path: a permit signed by a fresh key succeeds by eth_call at the block.
- Ruled out: other copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
