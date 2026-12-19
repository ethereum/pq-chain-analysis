---
id: farmtreasury-7e8adc93-rotate-signer-before-migrating
format: 2
title: Farm treasury's signed redemptions stop if its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can set another signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x7e8adc93b6b5b16debeb2d786cb2497f329a8349"
  name: "FarmTreasury"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7e8adc93b6b5b16debeb2d786cb2497f329a8349#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xaebc7898c3774f8a968045bed077a1cf1837f78e"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a fresh signer with setSigner before the current signer key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: "0x7e8adc93b6b5b16debeb2d786cb2497f329a8349"
  file: "src/FarmTreasury.sol"
  line: 111
  has: "if (recoverError != ECDSA.RecoverError.NoError || recovered != signer) revert InvalidSignature();"
  says: redeem recovers the platform's signature with ECDSA and requires the stored signer
  for: [what, evidence-1, notes]
- id: signed-other-key
  call: "0x7e8adc93b6b5b16debeb2d786cb2497f329a8349"
  data: "0x3cf3e6640000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041e08fa805c42f90c9267e5e52d0a67ed5f380625425ff9dcca227385844b162997d5c8045d781558127c38a223d5a11fde9c8bf87454bcba4334848edc2c9b4251b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x8baa579f"
  says: a redeem signed by another key is refused (InvalidSignature)
  for: [what, evidence-1]
- id: signer
  call: "0x7e8adc93b6b5b16debeb2d786cb2497f329a8349"
  fn: "signer()(address)"
  is: "0xa79a257d9d046f8da0e708bce8bab970dc420869"
  says: the signer is 0xa79a...0869
  for: [evidence-2]
- id: signer-code
  code: "0xa79a257d9d046f8da0e708bce8bab970dc420869"
  is: "empty"
  says: the signer is a plain key
  for: [justification]
- id: setter
  source: "0x7e8adc93b6b5b16debeb2d786cb2497f329a8349"
  file: "src/FarmTreasury.sol"
  line: 147
  has: "function setSigner(address newSigner) external onlyOwner {"
  says: the owner replaces the signer
  for: [justification, action, notes]
- id: setter-other
  call: "0x7e8adc93b6b5b16debeb2d786cb2497f329a8349"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead"
  says: anyone but the owner is refused
  for: [evidence-2]
- id: setter-owner
  call: "0x7e8adc93b6b5b16debeb2d786cb2497f329a8349"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xaebc7898c3774f8a968045bed077a1cf1837f78e"
  is: "0x"
  says: the owner's call is accepted
  for: [evidence-2, action]
- id: owner
  call: "0x7e8adc93b6b5b16debeb2d786cb2497f329a8349"
  fn: "owner()(address)"
  is: "0xaebc7898c3774f8a968045bed077a1cf1837f78e"
  says: the owner is 0xaebc...f78e
  for: [evidence-2]
- id: no-1271
  bytecode: "0x7e8adc93b6b5b16debeb2d786cb2497f329a8349"
  has: "1626ba7e"
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: no-renounce
  source: "0x7e8adc93b6b5b16debeb2d786cb2497f329a8349"
  file: src/FarmTreasury.sol
  lines: [165, 166]
  has: "revert RenounceDisabled();"
  says: renouncing ownership always reverts, so the owner can always rotate the signer
  for: [notes, justification]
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
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem requires ECDSA.tryRecover == stored signer (line 111); setSigner is the owner's (147), accepted on chain; renounceOwnership always reverts (165-166)."
  claims: "78401900848fe7be7e1b4a0f32d5cbccc7774c3cfadd96b7368a6eac42cbe5af"
related: []
---

## What happens

This treasury pays out farmed $DCTY only on a redemption signed by the platform's signer key, recovered with ECDSA.
If that key's account takes real code, redemptions stop until the owner sets another signer with setSigner.

## Evidence

- [redeem](https://etherscan.io/address/0x7e8adc93b6b5b16debeb2d786cb2497f329a8349#code) recovers the platform's signature with ECDSA and refuses any
  other signer.
- [The treasury](https://etherscan.io/address/0x7e8adc93b6b5b16debeb2d786cb2497f329a8349#readContract) names its signer, a plain key, and an owner who alone
  can replace it.

## Reviewer notes

### Mechanism

redeem (lines 103-139) builds an EIP-712 digest over the account, its cumulative amount and a deadline and requires
ECDSA.tryRecover to return the stored signer (line 111). setSigner (lines 147-156) is the owner's, and ownership cannot
be renounced. Under EIP-8151 a signer whose account has real code is not recovered, so redemptions stop.

### Checks

- Header facts at block 26,590,000; row 294 of the post-snapshot rows (#465, task #534), family `0x16fd5bbb`.
- The signer key has nonce 0; the owner is a plain key with nonce 80. A redeem signed by a known key reverts
  InvalidSignature.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #534).
