---
id: fish-eb4bcdc9-signed-shortcut-lost
format: 2
title: Fishing Story holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: 'A signed shortcut beside a direct call: permit accepts only an ECDSA recovery, so it dies for accounts
  with real code.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb4bcdc983ddf056619ff648dbcc8b17a3f70794'
  name: FISH
  code: bytecode
  code_url: https://etherscan.io/address/0xeb4bcdc983ddf056619ff648dbcc8b17a3f70794#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders directly before moving a holder account to real code; an EIP-7702 delegation keeps permit
  working.
evidence_level: bytecode
checks:
- id: name
  call: '0xeb4bcdc983ddf056619ff648dbcc8b17a3f70794'
  fn: name()(string)
  is: Fishing Story
  says: the token's own name, read from the contract
  for:
  - notes
- id: symbol
  call: '0xeb4bcdc983ddf056619ff648dbcc8b17a3f70794'
  fn: symbol()(string)
  is: FISH
  says: 'the token''s symbol, read from the contract: the chain''s own identifier for it'
  for:
  - name
- id: nonce-zero
  call: '0xeb4bcdc983ddf056619ff648dbcc8b17a3f70794'
  fn: nonces(address)(uint256)
  args:
  - '0xbb842d090b3fb080e701c3ad4e333fe8f826ae65'
  is: 0
  says: the permit nonce is a per-holder storage counter (zero for a fresh holder)
  for:
  - notes
- id: domain
  call: '0xeb4bcdc983ddf056619ff648dbcc8b17a3f70794'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x545182b6914dfe5670afbc273b194295d373904fbc7348008884a9883b5fde72'
  says: the domain separator the permit digest is wrapped with
  for:
  - notes
- id: permit-works
  call: '0xeb4bcdc983ddf056619ff648dbcc8b17a3f70794'
  data: '0xd505accf000000000000000000000000bb842d090b3fb080e701c3ad4e333fe8f826ae65000000000000000000000000000000000000000000000000000000000000c0fe00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bec0c8c30641903e5222a5609058eb5ffb1b6831b4ea6690fc319b8018da04f8c21e7d327be628d888c909062c9196039a45319ae94f5cce105608cae486eccf5'
  from: '0xbb842d090b3fb080e701c3ad4e333fe8f826ae65'
  is: 0x
  says: a genuine holder-signed permit succeeds at the block (simulated)
  for:
  - evidence-1
  - what
- id: permit-wrong-owner
  call: '0xeb4bcdc983ddf056619ff648dbcc8b17a3f70794'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000c0fe00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c11abafb74f977cf208f0a34c7edd9295358b800ace4d3710bd8b3379ddaae47775d9345f573fd1b3e6ec09ad62adbc51743d546824a129fa649e8c334d5f320a'
  from: '0xbb842d090b3fb080e701c3ad4e333fe8f826ae65'
  reverts_with: '0x4b800e46'
  says: permit compares the recovered address with the owner named in the call and reverts on a mismatch
  for:
  - evidence-1
- id: permit-lost
  call: '0xeb4bcdc983ddf056619ff648dbcc8b17a3f70794'
  data: '0xd505accf000000000000000000000000bb842d090b3fb080e701c3ad4e333fe8f826ae65000000000000000000000000000000000000000000000000000000000000c0fe00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bed0c8c30641903e5222a5609058eb5ffb1b6831b4ea6690fc319b8018da04f8c21e7d327be628d888c909062c9196039a45319ae94f5cce105608cae486eccf5'
  from: '0xbb842d090b3fb080e701c3ad4e333fe8f826ae65'
  reverts_with: '0xf645eedf'
  says: a permit whose recovery returns nothing reverts with ECDSAInvalidSignature
  for:
  - evidence-2
  - justification
  - what
- id: recovery-zero
  call: '0x0000000000000000000000000000000000000001'
  data: '0x674da50eed4345117ccfb13fe09e271dab0a7e3b2067ee234589e53b4ed54f46000000000000000000000000000000000000000000000000000000000000001bed0c8c30641903e5222a5609058eb5ffb1b6831b4ea6690fc319b8018da04f8c21e7d327be628d888c909062c9196039a45319ae94f5cce105608cae486eccf5'
  is: 0x
  says: 'the permit''s digest, v, r and s with one bit of r flipped so the recovery point does not exist: the precompile
    returns no address'
  for:
  - evidence-2
  - what
- id: recovery-wrong
  call: '0x0000000000000000000000000000000000000001'
  data: '0x674da50eed4345117ccfb13fe09e271dab0a7e3b2067ee234589e53b4ed54f46000000000000000000000000000000000000000000000000000000000000001bee0c8c30641903e5222a5609058eb5ffb1b6831b4ea6690fc319b8018da04f8c21e7d327be628d888c909062c9196039a45319ae94f5cce105608cae486eccf5'
  is: '0x0000000000000000000000007400895817e8f04b85bfca9a4642fc73590047fa'
  says: 'a neighbouring bit of the same r still recovers an address: the empty above is the no-point case, not a
    broken precompile'
  for:
  - notes
- id: approve-works
  call: '0xeb4bcdc983ddf056619ff648dbcc8b17a3f70794'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1
  from: '0xbb842d090b3fb080e701c3ad4e333fe8f826ae65'
  is: true
  says: a holder's direct approve sets an allowance with no signature (simulated)
  for:
  - action
  - evidence-3
  - what
- id: full-gas
  bytecode: '0xeb4bcdc983ddf056619ff648dbcc8b17a3f70794'
  has: 60015afa
  says: the call to the ecrecover precompile forwards all remaining gas
  for:
  - notes
- id: erc1271-final
  bytecode: '0xeb4bcdc983ddf056619ff648dbcc8b17a3f70794'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no final ERC-1271 selector (isValidSignature(bytes32,bytes))
  for:
  - justification
- id: erc1271-legacy
  bytecode: '0xeb4bcdc983ddf056619ff648dbcc8b17a3f70794'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature(bytes,bytes) selector either
  for:
  - justification
- id: delegation-kept
  ref: https://github.com/ethereum/pq-chain-analysis/blob/0bb15176d696395f736635d88bb41f2594a9eafa/studies/eip-8151-impact/README.md
  says: 'the change''s own text: ecrecover returns the address only when the recovered account''s code is empty
    or a 7702 delegation indicator'
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eb4bcdc9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept, stays candidate: token whose on-chain name() is ''FISH'', with no verified source anywhere,
    so every judgment rests on the disassembly of the runtime (its keccak matches the dossier''s code_hash): a standard
    EIP-2612 permit with PERMIT_TYPEHASH in code, one staticcall to the ecrecover precompile, mismatch reverting
    ERC2612InvalidSigner, and allowance written by the same _update as approve; both ERC-1271 selectors absent and
    no CALL/EXTCODESIZE/fallback reaches an alternate check; executed at block 26438999 a genuine permit succeeds
    while a no-recovery permit reverts 0xf645eedf (ECDSAInvalidSignature) and approve returns true; the change''s
    behavior rests on the study README ref; the refuter''s accepted review is the second check, but with unverified
    bytecode the card stays a candidate like this lane''s earlier source-less tokens; confirmed-shape INFORMATIONAL
    PQ-19 migration notice, value 0. No corrections.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Candidate PQ-19 migration notice kept at candidate: the runtime is unverified everywhere, so every judgment rests on the disassembly (keccak matches the dossier's code_hash), and the refuter's accepted review stands as the second check; the executed reads at the block (genuine permit succeeds, no-recovery permit reverts ECDSAInvalidSignature, approve works, both ERC-1271 selectors absent) all hold. INFORMATIONAL."
  claims: "37eb6d8b8685c295a19facaa36b6d542880bb96bc92083879c67762d6d2aaa0b"
related: []
---

## What happens

A holder can approve a spender by an EIP-712 permit signature instead of a direct approve call. A holder whose account takes real code loses permit: the recovery returns nothing and the permit reverts. A direct approve call can still set an allowance. An EIP-7702 delegation keeps permit working.

## Evidence

- The [permit code](https://etherscan.io/address/0xeb4bcdc983ddf056619ff648dbcc8b17a3f70794#code) recovers the owner with the ecrecover precompile and reverts unless it names the owner.
- When the recovery returns nothing, what accounts with real code get under the change, this permit reverts. [Code](https://etherscan.io/address/0xeb4bcdc983ddf056619ff648dbcc8b17a3f70794#code).
- A direct [approve](https://etherscan.io/address/0xeb4bcdc983ddf056619ff648dbcc8b17a3f70794#code) sets a spender's allowance without any signature.

## Reviewer notes

### Mechanism

The unverified runtime code is an ERC-20 with EIP-2612 permit, judged from the bytecode. The dispatcher routes the standard permit selector to a body that reads owner, spender, value, deadline, then v, r and s from the calldata; the nonce is not an argument, it comes from the holder's storage counter (mapping at slot 7, keyed by the owner), read and incremented by the call. It builds the EIP-712 Permit struct hash (standard typehash: owner, spender, value, nonce, deadline), wraps it with 0x1901 and the separator DOMAIN_SEPARATOR() returns (stored at construction), and hands digest, v, r and s to the ecrecover precompile with all remaining gas (the all-gas staticcall sequence). The recovered address must equal the owner argument, else the call reverts ERC2612InvalidSigner; only then is the allowance written. A valid permit from a plain account succeeds at the block. When the precompile returns no address the code reverts ECDSAInvalidSignature instead, what a holder whose account takes real code sees: under the change the precompile returns the address only for empty code or a 7702 delegation indicator. approve writes the allowance from the caller directly; the code rejects some spender addresses, so the approve check uses one it accepts. The zero-recovery check flips one bit of the signature's r so the recovery point does not exist and today's precompile returns nothing; a neighbouring bit still recovers a wrong-signer address, so the empty is the no-point case.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the runtime code holds neither the final nor the legacy isValidSignature selector (erc1271-final, erc1271-legacy).
- Ruled out: a fixed gas amount for the recovery: the call to the precompile forwards all remaining gas (full-gas).
- Ruled out: a closed or paused permit: a valid permit from a plain account succeeds at the block (permit-works).
- Ruled out: money at stake at this address: the tool reads no ETH and no priced tokens held (value 0); the notice is about holders' approval flows.
- Ruled out: an upgrade that could add ERC-1271 later: the tool reads upgradeable no and no admin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
