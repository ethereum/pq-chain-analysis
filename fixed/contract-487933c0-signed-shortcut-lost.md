---
id: contract-487933c0-signed-shortcut-lost
format: 2
title: Vault share permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x487933c0a80da996d7bcb304666fe8b09a666719"
  name:
  project:
  label:
  code: decompiled
  code_url: code/d5f7cfabcf1237597a2f6c3dc9acdbf66d5a3091aaf559ce4f0713cd256792b7.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Holders whose accounts take real code approve with a direct call instead of a permit signature.
evidence_level: onchain
checks:
- id: permit
  selector: "0x487933c0a80da996d7bcb304666fe8b09a666719"
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the vault's shares have an ERC-2612 permit
  for: [what, evidence-1]
- id: permit-foreign
  call: "0x487933c0a80da996d7bcb304666fe8b09a666719"
  data: "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "0x4b800e46000000000000000000000000b5176e53067a482aaef1e54bcc292a26a2fd0edf000000000000000000000000000000000000000000000000000000000000dead"
  says: a permit whose signature recovers anyone but the holder is refused, naming the recovered signer (ERC2612InvalidSigner)
  for: [what, evidence-1, justification]
- id: no-1271
  bytecode: "0x487933c0a80da996d7bcb304666fe8b09a666719"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the holder's account is never asked
  for: [evidence-1]
- id: approve
  call: "0x487933c0a80da996d7bcb304666fe8b09a666719"
  data: "0x095ea7b3000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: approve sets the caller's own allowance without a signature
  for: [evidence-2, justification, action]
- id: supply
  call: "0x487933c0a80da996d7bcb304666fe8b09a666719"
  fn: totalSupply()(uint256)
  is: "1000000000000000000"
  says: one share is outstanding
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: invalidate-nonce
  call: "0x487933c0a80da996d7bcb304666fe8b09a666719"
  data: "0xb70e36f00000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000004879"
  is: "0x"
  says: a holder can burn its own permit nonce with a direct call, no signature
  for: [notes]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The permit alone verifies signatures (foreign signer reverts ERC2612InvalidSigner, no ERC-1271 selector) and approve gives the direct path; nonceUsed is the permit bitmap's getter."
  claims: "55fa336a30d3562e1a72c840990f4d31783c4a822dd87955f225cf8044b5689e"
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: a foreign permit signature reverts naming the recovered signer, approve needs no signature, and a direct call burns the holder's permit nonce."
  claims: "d26781d45acf0f805f152ca035c1f3035a09ee3fb2fdebb26427bfa00956ee15"
related: []
---

## What happens

This suprUSD vault's shares have a permit that lets a holder approve a spender with an ECDSA signature instead of a
transaction. A holder whose account takes real code can no longer sign one; it can still approve directly.

## Evidence

- [The vault](https://etherscan.io/address/0x487933c0a80da996d7bcb304666fe8b09a666719#code) refuses a permit whose signature recovers anyone but the holder,
  and has no ERC-1271 check.
- [approve](https://etherscan.io/address/0x487933c0a80da996d7bcb304666fe8b09a666719#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The code is unverified. A permit with a foreign signature STATICCALLs the ecrecover precompile (seen in a
debug_traceCall) and reverts with OpenZeppelin's ERC2612InvalidSigner, naming the recovered address; the code has no
ERC-1271 selector. approve acts for the caller. Under EIP-8151 a holder whose account has real code is not recovered,
so only its permits stop. `nonceUsed(address,uint256)` is the permit nonce bitmap's view getter; its writers are the
holder's own `invalidateNonce` call, a burn gated to a fixed protocol contract (selector 0x61db02f3), and the permit
itself. The deposit, mint, withdraw, redeem and redeemInKind functions take no signature: the permit is the vault's
only signed request.

### Checks

- Header facts at block 26,590,000; row 1197 of the post-snapshot rows (#465, task #604), family `0xd5f7cfab`.
- One share (1e18) is outstanding; the vault holds about $1.
- The other 119 selectors resolve to names (OpenChain, 4byte) with no other signature input; a heimdall 0.9.2 decompile
  (`code/d5f7cfabcf1237597a2f6c3dc9acdbf66d5a3091aaf559ce4f0713cd256792b7.sol`) shows `invalidateNonce` burning the
  caller's own nonce and 0x61db02f3 gated to a fixed contract. The code is identical at head and at block 26,590,000.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #604).
- 2026-12-09: confirmed (task #673); the question settled: no other signed request exists — `nonceUsed` is the permit
  bitmap's getter, its other writers are the holder's direct `invalidateNonce` call and a protocol-gated burn, and no
  other selector takes a signature.
