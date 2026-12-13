---
id: contract-6b54c54a-rotate-signer-before-migrating
format: 2
title: Small execute wallet trusts only its owner key, which a signed call rotates
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner's account takes code, and the owner can name a new key in a signed execution first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6b54c54a27bd7238c27cfb56beafbd7a90dafdf4"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x6b54c54a27bd7238c27cfb56beafbd7a90dafdf4#code
  proxy_of: "0xb1f708706013c7358d0ff0f288954df7af288ec5"
  copies: 3
  family: "0x775f3f46"
  upgradeable: "no"
  admin: "0x7e5de7d2166fb072a6afd89eaf99c70c2993a88c"
value:
  usd: 4
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Rotate the owner to a key that stays a plain key, by a signed execution, before the owner's account takes code.
evidence_level: bytecode
checks:
- id: clone
  bytecode: "0x6b54c54a27bd7238c27cfb56beafbd7a90dafdf4"
  has: 363d3d373d3d3d363d73b1f708706013c7358d0ff0f288954df7af288ec55af43d82803e903d91602b57fd5bf3
  says: the address is an EIP-1167 clone delegating to the family implementation 0xb1f70870…ec5
  for: [what, evidence-1]
- id: ecrecover
  bytecode: "0xb1f708706013c7358d0ff0f288954df7af288ec5"
  has: 60a0016020604051602081039080840390855afa15
  says: the implementation's code calls the ecrecover precompile in the OZ try-recover layout, where the address is pushed 20 bytes before GAS
  for: [what, evidence-1]
- id: erc1271
  selector: "0xb1f708706013c7358d0ff0f288954df7af288ec5"
  fn: isValidSignature(bytes32,bytes)
  says: the implementation answers ERC-1271 checks and carries CALL_TYPEHASH, EXECUTE_TYPEHASH, hashCalls and a nonce for signed executions
  for: [what]
- id: owner
  call: "0x6b54c54a27bd7238c27cfb56beafbd7a90dafdf4"
  fn: owner()(address)
  is: "0x7e5de7d2166fb072a6afd89eaf99c70c2993a88c"
  says: this clone's stored owner at the block
  for: [what, evidence-2]
- id: signed-execute
  bytecode: "0xb1f708706013c7358d0ff0f288954df7af288ec5"
  has: 637e4bb3f6
  says: the implementation dispatches 0x7e4bb3f6, the signed execution, which with isValidSignature is all that reaches the recovery
  for: [what, notes]
- id: rotated-event
  bytecode: "0xb1f708706013c7358d0ff0f288954df7af288ec5"
  has: ffda87e046fc0d73878a084f123aea306d7a0f7062a345e054fdf95773df71f4
  says: the implementation emits OwnerRotated(address,address), which the signed execution emits after writing the owner it names
  for: [justification, action, notes]
- id: bad-signature
  bytecode: "0xb1f708706013c7358d0ff0f288954df7af288ec5"
  has: 5cd5d233
  says: the implementation reverts BadSignature() when the recovered address is not the owner
  for: [notes]
- id: owner-code
  code: "0x7e5de7d2166fb072a6afd89eaf99c70c2993a88c"
  is: empty
  says: the owner's account is a plain key today, so it still signs
  for: [justification]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L470
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a262bb-a804-7019-8993-34a5de3c62ed, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the clone's owner signs both isValidSignature and the signed execution 0x7e4bb3f6, which can rotate the owner (OwnerRotated topic and BadSignature in the code); owner a plain key"
  claims: "409895a7afb26844670622dea73cabe9873bbe27126daa2ba75f879e3c49fbe7"
- who: "casparschwa:T-01a262bb-a804-7019-8993-34a5de3c62ed, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the clone's owner signs both isValidSignature and the signed execution 0x7e4bb3f6, which can rotate the owner (OwnerRotated topic and BadSignature in the code); owner a plain key"
  claims: "eb8072e67d66ab4091c0bbcb06744b0fa94d300ab1c101e8ac04e2921a71bdd8"
related: []
---

## What happens

A small execute wallet (an EIP-1167 clone) answers ERC-1271 checks and runs signed call batches only for the owner key it stores, a plain key at the block. Each signed execution names the next owner, so the owner can rotate first; once its account has code, the wallet is stuck.

## Evidence

- The [clone](https://etherscan.io/address/0x6b54c54a27bd7238c27cfb56beafbd7a90dafdf4#code) delegates to 0xb1f70870…ec5, whose code answers `isValidSignature(bytes32,bytes)` and runs signed call batches that can rotate the owner, with one ecrecover callsite.
- `owner()` reads 0x7e5de7d2…a88c, a plain key, at block 26,590,000 ([the account](https://etherscan.io/address/0x6b54c54a27bd7238c27cfb56beafbd7a90dafdf4)).

## Reviewer notes

### Mechanism

Decoded from the implementation's bytecode (6,510 bytes): isValidSignature and the payable signed execution 0x7e4bb3f6 are the only functions that reach the ecrecover call. Both read the owner (slot 2). The execution checks the owner's signature over the calls and a new-owner address under the wallet's nonce (BadSignature() otherwise). It then writes that address as owner, emits OwnerRotated(old, new), bumps the nonce and runs the calls. The code has no CALLER check and no ERC-1271 call: the owner acts only by signature. Under EIP-8151 an owner account with real code stops the wallet's 1271 answers and executions for good, so the owner rotates, or moves the funds out, first.

### Checks

- eth_getCode at block 26,590,000: 45 bytes on the clone (EIP-1167 to 0xb1f70870…ec5); Sourcify and Blockscout hold no verified source
- The family counts three addresses: this clone, 0x4b9aae50 (owner 0x4bab1e5a…2e30) and the implementation itself, whose owner reads 0x…dEaD, so its signed path is closed there.
- Ruled out: a direct twin. No function accepts a direct call from the owner.
- value at block 26,590,000: about $4 on this clone

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).
- 2026-12-11: confirmed on #1553; corrected: the signed execution rotates the owner (OwnerRotated), so the card no longer says the owner is fixed or asks for a redeployment; rating stands.
