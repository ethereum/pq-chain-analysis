---
id: contract-11c04506-rotate-signer-before-migrating
format: 2
title: Swap pool's signed calls stop if its signer keys take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if signer keys' accounts take real code; the owner can replace signers with updateSigner.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a#code
  proxy_of:
  copies: 2
  family: "0xdf8ead3f5377ed4cd5438ad21246a2db04693b9264956a24157ff47fe2ee8606"
  upgradeable: "no"
  admin: "0xd79ee932cae422adb5df10ac5590d8205de63395"
value:
  usd: 189
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Replace any signer key that will take real code with updateSigner before it does, keeping two signers able to sign.
evidence_level: bytecode
checks:
- id: recover
  bytecode: "0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a"
  has: 60015afa
  says: the code calls the ecrecover precompile
  for: [what, evidence-1]
- id: verify-count
  call: "0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a"
  data: "0xd9df4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xd8d979ccfebe7af14e0f5f0ff9e2e2183b3bef95"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: 0xd9df4000 counts the signatures that recover a stored signer and returns the count; two that recover nobody return 0
  for: [what]
- id: no-1271
  bytecode: "0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what]
- id: signers
  call: "0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a"
  fn: getSigners()(address[])
  is: ["0x0ef9ca24badc9f1d47a97485c2e77637fd2dd6a2", "0xf9dd704b12701f93f6411c52faaef1367ce7c395", "0xd69249093b55c45c2dfb5ad52640d757e2b1d291"]
  says: the pool has three signers
  for: [what, evidence-2]
- id: threshold
  call: "0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a"
  fn: signatureThreshold()(uint256)
  is: "2"
  says: two of them must sign
  for: [what, evidence-2]
- id: signer-1-code
  code: "0x0ef9ca24badc9f1d47a97485c2e77637fd2dd6a2"
  is: empty
  says: signer 1 is a plain key
  for: [justification]
- id: signer-2-code
  code: "0xf9dd704b12701f93f6411c52faaef1367ce7c395"
  is: empty
  says: signer 2 is a plain key
  for: [justification]
- id: signer-3-code
  code: "0xd69249093b55c45c2dfb5ad52640d757e2b1d291"
  is: empty
  says: signer 3 is a plain key
  for: [justification]
- id: relayer
  call: "0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a"
  fn: isRelayer(address)(bool)
  args: ["0xd8d979ccfebe7af14e0f5f0ff9e2e2183b3bef95"]
  is: true
  says: the caller used above is a relayer
  for: [notes]
- id: update-other
  call: "0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a"
  data: "0xf460590b000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead"
  says: updateSigner is refused to anyone but the owner (OwnableUnauthorizedAccount)
  for: [evidence-2]
- id: update-owner
  call: "0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a"
  data: "0xf460590b000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xd79ee932cae422adb5df10ac5590d8205de63395"
  is: "0x"
  says: and accepted from the owner
  for: [justification, action, evidence-2]
- id: owner
  call: "0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a"
  fn: owner()(address)
  is: "0xd79ee932cae422adb5df10ac5590d8205de63395"
  says: the owner is 0xd79e...3395
  for: [evidence-2]
- id: payout-signatures
  call: "0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a"
  data: "0x8e208caf00000000000000000000000011c045067fcbab0fc99cdf4f35a36c2481c99d3a000000000000000000000000d8d979ccfebe7af14e0f5f0ff9e2e2183b3bef95000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000006c3ea9036406852006290770bedfcaba0e23a0e800000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000006b18cd6c0000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xd8d979ccfebe7af14e0f5f0ff9e2e2183b3bef95"
  reverts_with: "0x1d9ff6ed"
  says: 0x8e208caf, called by a relayer with the pool's token and no signatures, is refused for too few signer signatures
  for: [what, evidence-1]
- id: payout-relayer
  call: "0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a"
  data: "0x8e208caf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x17fb2066"
  says: 0x8e208caf, the function on the signature path that also holds the token calls, refuses a caller the pool does not store as a relayer
  for: [what, notes]
- id: paused
  call: "0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a"
  fn: "paused()(bool)"
  is: false
  says: the pool is not paused, and 0x8e208caf reverts while it is
  for: [notes]
- id: threshold-setter-other
  call: "0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a"
  data: "0xbbde53740000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead"
  says: setSignatureThreshold is refused to anyone but the owner
  for: [notes, action]
- id: threshold-setter-owner
  call: "0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a"
  data: "0xbbde53740000000000000000000000000000000000000000000000000000000000000001"
  from: "0xd79ee932cae422adb5df10ac5590d8205de63395"
  is: "0x"
  says: and accepted from the owner, who sets the threshold that the signed path compares the count against
  for: [notes, action]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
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
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 0x8e208caf refuses a relayer's call for too few signatures (0x1d9ff6ed); the pool needs 2 of 3 stored plain-key signers, its only recovery is ecrecover, and updateSigner is the owner's."
  claims: "164427a60d28a77c7429594b7fa26053ed8f885a80d6b03483437c3beae0db3a"
related: []
---

## What happens

Its code recovers a relayer's signatures itself and compares them with a stored set of three signers, two of which
must sign; it asks no ERC-1271. If signer keys' accounts take real code, those signatures are refused and the signed
path stops until the owner replaces the keys with updateSigner.

## Evidence

- [The code](https://etherscan.io/address/0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a#code) calls the ecrecover precompile and compares the result with a stored signer set; it has no ERC-1271 check.
- [The pool](https://etherscan.io/address/0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a#readContract) names three signers, plain keys, needs two, and only its owner can change them.

## Reviewer notes

### Mechanism

The code is unverified; its selectors show a swap pool with relayers, a signer set of three and a threshold of two.
One helper reaches the ecrecover precompile (the STATICCALL to address 1 at 0x3715): it recovers each signature, keeps
those landing on a stored signer (mapping in slot 7) and returns the count. Two functions reach it.

0xd9df4000 (token, amounts, recipient, nonce, deadline, signatures) only returns that count: its path writes no
storage, calls nothing but the precompile and logs nothing.

0x8e208caf both compares that count with the threshold in slot 5 and moves value: it is open only to an address stored
as a relayer (slot 9), reverts while slot 0x15 is set (Pausable, ContractPaused 0xab35696f), requires one address
argument to be the pool's own token, reads its own token balance with balanceOf and reverts InsufficientLiquidity
(0xbb55fd27) on a shortfall, then CALLs a token and the address in slot 0x1b. It has never been called.

updateSigner writes the isSigner mapping (slot 7) and the signers array (slot 8) together, and it and
setSignatureThreshold are the owner's, so the set and threshold this finding names are those the signed path uses.
Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 1910 of the post-snapshot rows (#465), family `0xdf8ead3f`.
- The signers have nonce 0; the owner is a plain key with nonce 426. The pool holds 188.83 PYUSD.
- Read at the block: slot 5 = 2, slot 8 = 3, isSigner of each signer = 1, isRelayer of the caller above = 1, slot 0x15 = 0.
- Both guards are real, and the owner has two ways to reopen the path besides updateSigner: pause() and unpause(), and setSignatureThreshold, which writes slot 5, the value the signed path compares the count against.
- 0xd9df4000 only counts: its path holds one STATICCALL, to the ecrecover precompile, and no storage write, external call or log, and verify-count returns 0 for two signatures that recover nobody. Neither it nor 0x8e208caf has ever been called; the pool's 19 calls are to 0x095ff22d, whose path does not reach the helper. That is why the notice covers the key check on 0x8e208caf and not a payment.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #604).
- 2026-12-09: second reading for #709: 0xd9df4000 simulated with two accepted signatures pays nothing, so the payout path stayed open; kept as a candidate.
- 2026-12-09: third reading for #709: 0x8e208caf is the value path, 0xd9df4000 a verifier only, paused() and setSignatureThreshold are now backed by checks, and the title and What happens are narrowed to the signed path.
