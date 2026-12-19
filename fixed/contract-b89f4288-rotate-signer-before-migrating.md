---
id: contract-b89f4288-rotate-signer-before-migrating
format: 2
title: Subscription vault's signed user actions stop if its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can set another signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xb89f42886c76609ac17f103f81ce9eb49985c62f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb89f42886c76609ac17f103f81ce9eb49985c62f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa1f92fd81077332721074ad71381ff1d0c3304f8"
value:
  usd: 5937
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a fresh signer with setSigner before the current signer key's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: "0xb89f42886c76609ac17f103f81ce9eb49985c62f"
  has: 205283604052826060526020600160805f60015afa
  says: the code lays out a digest, v, r and s and STATICCALLs precompile 1, ecrecover
  for: [what, evidence-1]
- id: signed-call
  call: "0xb89f42886c76609ac17f103f81ce9eb49985c62f"
  data: "0x69ea07de0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x8baa579f"
  says: a user's own call to 0x69ea07de with a signature that recovers anyone but the signer is refused (InvalidSignature)
  for: [what, evidence-1]
- id: no-1271
  bytecode: "0xb89f42886c76609ac17f103f81ce9eb49985c62f"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what]
- id: signer
  call: "0xb89f42886c76609ac17f103f81ce9eb49985c62f"
  fn: signer()(address)
  is: "0x039a8df29012d218396695830fe2875ee8a09647"
  says: the signer is 0x039a...9647
  for: [evidence-2]
- id: signer-code
  code: "0x039a8df29012d218396695830fe2875ee8a09647"
  is: empty
  says: the signer is a plain key
  for: [justification]
- id: set-signer-other
  call: "0xb89f42886c76609ac17f103f81ce9eb49985c62f"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x82b42900"
  says: setSigner is refused to anyone but the owner (Unauthorized)
  for: [evidence-2]
- id: set-signer-owner
  call: "0xb89f42886c76609ac17f103f81ce9eb49985c62f"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xa1f92fd81077332721074ad71381ff1d0c3304f8"
  is: "0x"
  says: and accepted from the owner
  for: [justification, action, evidence-2]
- id: owner
  call: "0xb89f42886c76609ac17f103f81ce9eb49985c62f"
  fn: owner()(address)
  is: "0xa1f92fd81077332721074ad71381ff1d0c3304f8"
  says: the owner is 0xa1f9...04f8
  for: [evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: withdraw-other
  call: "0xb89f42886c76609ac17f103f81ce9eb49985c62f"
  data: "0xf3fef3a3000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x82b42900"
  says: "withdraw is refused to anyone but the owner (Unauthorized)"
  for: [notes]
- id: withdraw-owner
  call: "0xb89f42886c76609ac17f103f81ce9eb49985c62f"
  data: "0xf3fef3a3000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000001"
  from: "0xa1f92fd81077332721074ad71381ff1d0c3304f8"
  is: "0x"
  says: "and accepted from the owner"
  for: [notes]
- id: usdc-held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb89f42886c76609ac17f103f81ce9eb49985c62f"]
  is: 5937238871
  says: "the vault holds 5,937 USDC"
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
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed calls recover the stored signer (debug trace, InvalidSignature); setSigner is the owner's; USDC leaves only by the owner's withdraw (0x82b42900 for others)."
  claims: "aac8eaf9ad1a7622999baa24e5ed7f791573337247519a26c8ea56576ce7589f"
related: []
---

## What happens

This unverified subscription vault lets a user act on its own position only with a signature from the contract's
signer key, recovered with ECDSA. If the signer key's account takes real code, those actions stop until the owner sets
another signer with setSigner.

## Evidence

- [The code](https://etherscan.io/address/0xb89f42886c76609ac17f103f81ce9eb49985c62f#code) calls the ecrecover precompile and refuses a user's call whose
  signature recovers anyone but the signer; it has no ERC-1271 check.
- [The vault](https://etherscan.io/address/0xb89f42886c76609ac17f103f81ce9eb49985c62f#readContract) names its signer, a plain key, and an owner who alone can
  replace it.

## Reviewer notes

### Mechanism

The code is unverified. Seven functions reach its one call to the ecrecover precompile (0x6017f0c2, 0x69ea07de,
0x827d1725, 0xb0c0cc40, 0xc37a159d, 0xc639e015, 0xc98ecaba); the three read in the decompiled code take the user's
address, which must be the caller, and a signature, and revert InvalidSignature when it does not recover the stored
signer. A debug_traceCall of 0x69ea07de at the block shows the STATICCALL to precompile 1. setSigner (owner only,
Solady Ownable) replaces the signer. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 641 of the post-snapshot rows (#465, task #604), family `0xc40eed45`.
- The signer key has nonce 18 and also signed this vault's deployment through its factory. The owner is an EIP-7702
  delegated account (nonce 7).
- From block 24,000,000 to the block, nine users called the signed 0x69ea07de once each, and in each call the vault pulled USDC from the user (transferFrom); the vault's only USDC transfer out was the owner's withdraw (0xf3fef3a3, the only function the decompiled code shows paying a token out). So the 5,937 USDC are users' payments, no user leaves with or without the signer, and what stops with the signer is users' signed actions.
- Not checked: what the six signed functions never called on chain do; the finding rests on the one in use.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #604).
- 2026-12-09: second reading for #709 (parithosh:01a257b2-5f1e): the vault's USDC came from users through the signed call, and only the owner's withdraw pays out; questions answered.
