---
id: contract-a5e08dd2-signed-shortcut-lost
format: 2
title: Vault shareholders whose accounts take real code lose permit; approve stays
status: candidate
severity: INFORMATIONAL
justification: Only the signed shortcut is lost, and only once a holder moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa5e08dd2560c838a3d54b08a4cee958e3e9e28e3'
  code: bytecode
  code_url: https://etherscan.io/address/0xa5e08dd2560c838a3d54b08a4cee958e3e9e28e3#code
  copies: 3
  family: 7a15f946c63bed39ec1b492e2c657f1a
  upgradeable: 'no'
value:
  usd: 200
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell shareholders whose accounts take real code to set allowances with approve instead of permit.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0xa5e08dd2560c838a3d54b08a4cee958e3e9e28e3'
  has: 5afa158015611540573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906115765750876001600160a01b0316816001600160a01b0316145b6115b35760405162461bcd60e51b815260206004820152600e60248201526d24a72b20a624a22fa9a4a3a722a9
  says: permit staticcalls the recovery with all gas, requires a non-zero result equal to the owner argument, else
    reverts with INVALID_SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: allowance-write
  bytecode: '0xa5e08dd2560c838a3d54b08a4cee958e3e9e28e3'
  has: 5b6001600160a01b0390811660009081526004602090815260408083208a8516808552908352928190208990555188815291928a1691
  says: after the match, permit writes allowance[owner][spender] (mapping at slot 4)
  for:
  - what
- id: permit-sel
  selector: '0xa5e08dd2560c838a3d54b08a4cee958e3e9e28e3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has EIP-2612 permit
  for:
  - what
- id: invalid-signer
  call: '0xa5e08dd2560c838a3d54b08a4cee958e3e9e28e3'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: INVALID_SIGNER
  says: a permit whose signature does not recover to the owner reverts at the signature check; nothing before it
    stops the path at the block
  for:
  - action
  - evidence-1
  - what
- id: no-1271
  selector: '0xa5e08dd2560c838a3d54b08a4cee958e3e9e28e3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0xa5e08dd2560c838a3d54b08a4cee958e3e9e28e3'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: approve-code
  bytecode: '0xa5e08dd2560c838a3d54b08a4cee958e3e9e28e3'
  has: 5b3360008181526004602090815260408083206001600160a01b038716808552925280832085905551919290917f8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925
  says: approve writes allowance[msg.sender][spender] and emits Approval, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0xa5e08dd2560c838a3d54b08a4cee958e3e9e28e3'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: approve from an arbitrary address succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: asset
  call: '0xa5e08dd2560c838a3d54b08a4cee958e3e9e28e3'
  fn: asset()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the vault's asset is USDC
  for:
  - evidence-3
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa5e08dd2560c838a3d54b08a4cee958e3e9e28e3'
  is: 200000000
  says: the vault holds 200 USDC
  for:
  - evidence-3
- id: supply
  call: '0xa5e08dd2560c838a3d54b08a4cee958e3e9e28e3'
  fn: totalSupply()(uint256)
  is: 250000000
  says: 250 shares (6 decimals) are outstanding
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a5e08dd2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Vault share token (200 USDC against 250 shares): permit reverts unless ecrecover returns the
    owner, with no ERC-1271 path, and approve works from a contract. INFORMATIONAL PQ-19 notice; candidate because
    judged from bytecode; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at block 26438999: permit compares the recovered ECDSA signer with owner (INVALID_SIGNER), there is no ERC-1271 selector, and a direct approve from any address succeeds, so PQ-19 fits."
  claims: "948eb2d07ba7ba98191c1883065eab15604b432b75f5717707593c94ccec4899"
related: []
---

## What happens

This USDC vault's shares take a permit: an ECDSA signature of the holder sets an allowance for a spender. A holder whose account takes real code can no longer use it; an EIP-7702 delegation keeps working. That holder can still call approve directly.

## Evidence

- [permit](https://etherscan.io/address/0xa5e08dd2560c838a3d54b08a4cee958e3e9e28e3#code) recovers the signer with ECDSA, reverts with INVALID_SIGNER unless it is the owner, and never asks the account.
- [approve](https://etherscan.io/address/0xa5e08dd2560c838a3d54b08a4cee958e3e9e28e3#code) sets the caller's own allowance without a signature; a call from any address succeeds.
- The [vault](https://etherscan.io/address/0xa5e08dd2560c838a3d54b08a4cee958e3e9e28e3) holds 200 USDC against 250 shares.

## Reviewer notes

### Mechanism

Unverified code (10,216 bytes), read from bytecode. Its revert strings and storage layout match Solmate's ERC20 with EIP-2612 permit (allowance mapping at slot 4, nonces at slot 5), over USDC as its asset; name() and symbol() return pr_d_USDC_1. permit (0xd505accf) checks the deadline (PERMIT_DEADLINE_EXPIRED), increments the owner's nonce, builds the EIP-712 digest, staticcalls the recovery precompile with all remaining gas, requires the result to be non-zero and equal to the owner argument (else INVALID_SIGNER), then writes allowance[owner][spender] and emits Approval. A permit with a random signature from an outsider reverts with INVALID_SIGNER at the block, so nothing before the comparison (no pause) blocks the path. Neither ERC-1271 selector is in the code. approve (0x095ea7b3) writes allowance[msg.sender][spender] with no signature and returns true for any caller. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; approve is unaffected.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the code.
- Ruled out: a failure with nobody migrating: the recovery is given all remaining gas (GAS before STATICCALL), so the higher price alone does not break it; the dossier lists no replays for this code.
- Ruled out: a second signed path: the scan counts one recovery site in this code, and the only revert that follows a recovery is INVALID_SIGNER in permit.
- Ruled out: a closed path: totalSupply is 250 shares at the block and a permit from an outsider reaches the signature comparison; the address got no call in the 90 days before the block (dossier's 90-day read), which the header's activity shows.
- Ruled out: copies: two other addresses run this code; the dossier names none, so their state was not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
