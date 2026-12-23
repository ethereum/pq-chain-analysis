---
id: contract-10c86dfa-signed-shortcut-lost
format: 2
title: Swapos V2 pool token holders lose permit if their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and that holder can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10c86dfacbef1e83dcf7db0c5ec7e04bfd6ea30f'
  code: bytecode
  code_url: https://etherscan.io/address/0x10c86dfacbef1e83dcf7db0c5ec7e04bfd6ea30f#code
  copies: 4
  family: 2d9343fbb7ef736f437ad8735d7c89de
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Holders: approve spenders with a direct approve call instead of a signed permit before moving an account
  to real code.'
evidence_level: bytecode
checks:
- id: code
  code: '0x10c86dfacbef1e83dcf7db0c5ec7e04bfd6ea30f'
  is: contract
  bytes: 14946
  says: the address runs 14,946 bytes of contract code
  for:
  - what
- id: permit-sel
  selector: '0x10c86dfacbef1e83dcf7db0c5ec7e04bfd6ea30f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x10c86dfacbef1e83dcf7db0c5ec7e04bfd6ea30f'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
  - evidence-1
  - what
- id: approve-call
  call: '0x10c86dfacbef1e83dcf7db0c5ec7e04bfd6ea30f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x3a3196b34d78f3af0586d1139215dcaadcc15a8b'
  - '1'
  from: '0x85c772e224dba02cd6febcafe38c27fc64c5962e'
  is: 'true'
  says: a holder can approve a spender by its own direct call
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0x10c86dfacbef1e83dcf7db0c5ec7e04bfd6ea30f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no1271-legacy
  selector: '0x10c86dfacbef1e83dcf7db0c5ec7e04bfd6ea30f'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - justification
  - what
- id: bad-sig
  call: '0x10c86dfacbef1e83dcf7db0c5ec7e04bfd6ea30f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x85c772e224dba02cd6febcafe38c27fc64c5962e'
  - '0x3a3196b34d78f3af0586d1139215dcaadcc15a8b'
  - '1'
  - '99999999999'
  - '27'
  - '0x13b5ecd97898557632391247165dd0af01d134bccbee87f44f7bb2e03c3eea34'
  - '0x2d88be65d3e0b0826e662bcfebb64b29ad7e70ec22f27984e37a6462c62ac05a'
  reverts_with: 'SwaposV2: INVALID_SIGNATURE'
  says: permit is open at the block and rejects a signature that does not recover to the owner
  for:
  - evidence-1
  - what
- id: tx
  tx: '0x98ffdb8f2d7080cea5dafb344249c89da24dec48a9cc0791065167492b239a99'
  to: '0x3a3196b34d78f3af0586d1139215dcaadcc15a8b'
  ok: true
  says: a removeLiquidityWithPermit through the router succeeded in April 2023
  for:
  - evidence-2
  - what
- id: appr-log
  logs: '0x10c86dfacbef1e83dcf7db0c5ec7e04bfd6ea30f'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 17045623
  to: 17045623
  has: 85c772e224dba02cd6febcafe38c27fc64c5962e
  says: in that block the pool token emitted Approval from the signer to the router, set by permit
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
- who: r-10c86dfa, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit or relayed call, direct path open; the refuter
    agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "382693e25ef1e9e1fa61295be77f0e63f3ee91c689937119587ddc57e28ee236"
related: []
---

## What happens

This Swapos V2 pool token lets a holder approve a spender by ECDSA signature (permit) or by calling approve. Permit is live: it still checks signatures, and was used in April 2023 to remove liquidity. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x10c86dfacbef1e83dcf7db0c5ec7e04bfd6ea30f#code) has permit and approve, and no ERC-1271 call; a bad signature reverts with INVALID_SIGNATURE.
- A [liquidity removal with permit](https://etherscan.io/tx/0x98ffdb8f2d7080cea5dafb344249c89da24dec48a9cc0791065167492b239a99) succeeded in April 2023, approving the router by signature.

## Reviewer notes

### Mechanism

Unverified code (no source). The runtime has the Uniswap V2 pair interface (factory, token0, token1, getReserves, swap, mint, burn) and an LP token with permit (0xd505accf), nonces, DOMAIN_SEPARATOR and PERMIT_TYPEHASH. permit reverts 'SwaposV2: EXPIRED' past the deadline and 'SwaposV2: INVALID_SIGNATURE' when the recovered address is not the owner named in the call, as the standard V2 pair does. On success it sets the allowance and emits Approval, as tx 0x98ffdb8f shows (owner 0x85c772e2 to router 0x3a3196b3, then burn). approve (0x095ea7b3) sets the same allowance from the holder's own call. The code has no ERC-1271 selector (final or legacy), so an owner with real code cannot use permit under EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a closed or paused path: permit at the block still runs to the signature check (bad-signature call reverts INVALID_SIGNATURE, not a pause).
- Ruled out: a rated issue: no replay is listed for this code family, the recovery forwards no fixed gas the scan found (ec_gas_const empty), and a holder can do the same act with approve.
- Ruled out: wrong code: the code hash read at the block (0xa3c1070f...) matches the dossier, and is the same at block 17,045,623 when the permit was used.
- Ruled out: copies: 3 more addresses run this code per the study; this card is this address only.

### Questions

- Whose money is it: holder 0x85c772e2 owns 9,699,999,999,030 of 9,700,000,000,030 pool tokens at the block, so nearly all the reserves are one account's; is that account the pool's operator or a user?
- Which team runs Swapos V2 (factory 0xa12bca9c26ef76ab86600a4f4d37e681bfb08eff)? The code is unverified and names no project.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
