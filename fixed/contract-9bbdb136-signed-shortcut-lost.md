---
id: contract-9bbdb136-signed-shortcut-lost
format: 2
title: UNREKT holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9bbdb1360e2b0cdc40fd2685e2bae3596b1416d9'
  code: bytecode
  code_url: https://etherscan.io/address/0x9bbdb1360e2b0cdc40fd2685e2bae3596b1416d9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 125
impact: liveness
action: Tell UNREKT holders whose accounts will take real code to approve spenders by a direct call instead of a
  signed permit.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x9bbdb1360e2b0cdc40fd2685e2bae3596b1416d9'
  has: 60015afa15610302
  says: permit's recovery is a STATICCALL to the precompile given all remaining gas; a failed call reverts
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x9bbdb1360e2b0cdc40fd2685e2bae3596b1416d9'
  has: 6001600160a01b035f5116801515806102f9575b1561029b57
  says: permit goes on only if the recovered address is not zero and passes the owner comparison, else it reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-revert
  call: '0x9bbdb1360e2b0cdc40fd2685e2bae3596b1416d9'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: INVALID_SIGNER
  says: a permit whose signature does not recover to the owner reverts with INVALID_SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x9bbdb1360e2b0cdc40fd2685e2bae3596b1416d9'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0xe000d38851c2c50d1dcb0a3617905bd7a96ffefc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9bbdb1360e2b0cdc40fd2685e2bae3596b1416d9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x9bbdb1360e2b0cdc40fd2685e2bae3596b1416d9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: name
  call: '0x9bbdb1360e2b0cdc40fd2685e2bae3596b1416d9'
  fn: name()(string)
  args: []
  is: unrekt.meme
  says: the token's name is unrekt.meme
  for:
  - what
- id: symbol
  call: '0x9bbdb1360e2b0cdc40fd2685e2bae3596b1416d9'
  fn: symbol()(string)
  args: []
  is: UNREKT
  says: the token's symbol is UNREKT
  for:
  - what
- id: holder-tx
  tx: '0x1359770de321dfef2d3c061946f61ed3cc42a939218409b2b4ac1a4db7305ac4'
  to: '0x9bbdb1360e2b0cdc40fd2685e2bae3596b1416d9'
  ok: true
  says: a holder transferred UNREKT at block 26,172,861
  for:
  - what
  - whose
- id: holder-bal
  call: '0x9bbdb1360e2b0cdc40fd2685e2bae3596b1416d9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe000d38851c2c50d1dcb0a3617905bd7a96ffefc'
  is: '1783862592903291305218301'
  says: the recipient of that transfer, an account without code, holds 1,783,862.59 UNREKT
  for:
  - whose
- id: holder-code
  code: '0xe000d38851c2c50d1dcb0a3617905bd7a96ffefc'
  is: empty
  says: that holder's account has no code
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9bbdb136, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it, a candidate from bytecode. The UNREKT token 0x9bbdb136 (solmate-style
    ERC20) accepts permit only when the ECDSA recovery equals the named owner (reverts INVALID_SIGNER), with no
    ERC-1271 path, while approve works directly: PQ-19, INFORMATIONAL (the old row said LOW). Permit is live: no
    pause, owner or upgrade path. The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ecrecover == owner (bytecode 0x0237-0x0258, INVALID_SIGNER call); approve works by direct call; permit guarded only by caller's deadline, so live as the card says"
  claims: "b17a105776388cdb899e37a33719b363657d5a7d1b045cbbacfe60f504a4a5a9"
related: []
---

## What happens

This unrekt.meme (UNREKT) token sets an allowance by permit only when an ECDSA signature recovers to the owner named in the call. An owner whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve. Permit has no pause; holders still transfer the token.

## Evidence

- [Runtime code](https://etherscan.io/address/0x9bbdb1360e2b0cdc40fd2685e2bae3596b1416d9#code): permit requires a nonzero recovered address equal to the owner; approve needs no signature.

## Reviewer notes

### Mechanism

Unverified solmate-style ERC20 (name unrekt.meme, symbol UNREKT, 18 decimals, supply 1e27), read from my own disassembly with a decompiler as a lead. permit (0xd505accf) reverts PERMIT_DEADLINE_EXPIRED past the caller's deadline, builds the EIP-712 digest with nonces[owner]++, recovers with the precompile given all remaining gas (a failed call reverts), and requires recovered != 0 and recovered == owner, else INVALID_SIGNER; then it sets the allowance. approve (0x095ea7b3) sets the caller's own allowance. No ERC-1271 path. The only constant address is launchpad() 0x5aad5a31ec8aa0b5502a28b074ec51f789d828cc, returned by a getter; there is no owner, pause or upgrade path, so permit stays live and nothing can change the check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: A failure with nobody migrating: the recovery gets all remaining gas, not a fixed amount; the dossier lists no replay.
- Ruled out: A closed path: permit has no pause or owner guard, only the caller's deadline; a holder sent a transfer at block 26,172,861 and holds 1,783,862.59 UNREKT at the block.
- Ruled out: A stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can approve directly, so this is the signed-shortcut notice.
- Ruled out: The old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: Copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
