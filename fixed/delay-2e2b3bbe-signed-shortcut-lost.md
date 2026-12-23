---
id: delay-2e2b3bbe-signed-shortcut-lost
format: 2
title: Delay modifier's module loses signed queuing if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a module's account takes real code; that account can still call the modifier directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x2e2b3bbe416bdec2ad70e146958013981f73e53a"
  name: "Delay"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2e2b3bbe416bdec2ad70e146958013981f73e53a#code
  proxy_of: "0x824175b945838d127c1ca83cbce11d8e44f6df01"
  copies: 14
  family: "0xdd928eddfff7b68bd8fff28178c29e3388c1d098051d9262f151c4b534c577b8"
  upgradeable: "no"
  admin: "0xd115f16ac9ae13276fbd15d83a252c467ba4c8f0"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Call the modifier directly from the module, or sign with an ERC-1271 contract signature, once the module takes real code.
evidence_level: source
checks:
- id: module-gate
  source: "0x824175b945838d127c1ca83cbce11d8e44f6df01"
  file: "@gnosis.pm/zodiac/contracts/core/Modifier.sol"
  lines: [79, 80]
  has: "(bytes32 hash, address signer) = moduleTxSignedBy();"
  says: a caller that is not a module may instead append a module's signature
  for: [what, evidence-1]
- id: ecdsa
  source: "0x824175b945838d127c1ca83cbce11d8e44f6df01"
  file: "@gnosis.pm/zodiac/contracts/signature/SignatureChecker.sol"
  line: 64
  has: "return (hash, ecrecover(hash, v, r, s));"
  says: an appended signature is recovered with ecrecover
  for: [what, evidence-1]
- id: erc1271
  source: "0x824175b945838d127c1ca83cbce11d8e44f6df01"
  file: "@gnosis.pm/zodiac/contracts/signature/SignatureChecker.sol"
  line: 59
  has: "_isValidContractSignature(signer, hash, data[start:end])"
  says: or, with v = 0, checked through the signer's ERC-1271
  for: [action]
- id: delay-queue
  source: "0x824175b945838d127c1ca83cbce11d8e44f6df01"
  file: contracts/Delay.sol
  line: 133
  has: ") public override moduleOnly returns (bool success) {"
  says: execTransactionFromModule queues a transaction for a module
  for: [what]
- id: modules
  call: "0x2e2b3bbe416bdec2ad70e146958013981f73e53a"
  fn: getModulesPaginated(address,uint256)(address[],address)
  args: ["0x0000000000000000000000000000000000000001", "10"]
  is: [["0x2e5ae0b6c092cff9aa796ca68e026f4867b09c05"], "0x0000000000000000000000000000000000000001"]
  says: the modifier has one enabled module, 0x2e5a...9c05
  for: [what, evidence-2]
- id: module-code
  code: "0x2e5ae0b6c092cff9aa796ca68e026f4867b09c05"
  is: empty
  says: the module is a plain address
  for: [what, justification]
- id: module-direct
  call: "0x2e2b3bbe416bdec2ad70e146958013981f73e53a"
  data: "0x468721a7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2e5ae0b6c092cff9aa796ca68e026f4867b09c05"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the module can queue a transaction by calling directly
  for: [evidence-2, justification, action]
- id: other-direct
  call: "0x2e2b3bbe416bdec2ad70e146958013981f73e53a"
  data: "0x468721a7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x4a0bfec1000000000000000000000000000000000000000000000000000000000000dead"
  says: a caller that is not a module is refused (NotAuthorized)
  for: [evidence-1]
- id: signed-other
  call: "0x2e2b3bbe416bdec2ad70e146958013981f73e53a"
  data: "0x468721a7000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000079be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x4a0bfec1000000000000000000000000000000000000000000000000000000000000dead"
  says: so is one carrying a signature that recovers no module
  for: [evidence-1]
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
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: moduleOnly accepts a direct module call or its ECDSA signature; the one module has no code and still queues directly."
  claims: "391ddbe22e866b36b0b115a0b4ba00a2bbbd530de5afe106420315a09085d026"
related: []
---

## What happens

This Zodiac Delay modifier queues transactions for its Safe from an enabled module, sent directly or signed by the
module with ECDSA. If the module's account takes real code, its ECDSA signatures stop counting; it can still call the
modifier directly.

## Evidence

- [The module check](https://etherscan.io/address/0x824175b945838d127c1ca83cbce11d8e44f6df01#code) accepts a module calling directly or a module's signature
  appended to the call, recovered with ecrecover (or ERC-1271 when v is 0).
- [The modifier](https://etherscan.io/address/0x2e2b3bbe416bdec2ad70e146958013981f73e53a#readContract) has one module, a plain address, which can queue a
  transaction by calling directly; anyone else is refused.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of Zodiac's Delay `0x824175b9`. execTransactionFromModule (Delay.sol, lines 128-140)
carries moduleOnly (Modifier.sol, lines 78-97): a caller that is not an enabled module may append a module's
signature, which moduleTxSignedBy (SignatureChecker.sol, lines 30-66) recovers with ecrecover, or checks through
ERC-1271 when v is 0. Under EIP-8151 a module with real code is not recovered, so only its ECDSA signatures stop; its
direct calls, and contract signatures, keep working.

### Checks

- Header facts at block 26,590,000; 14 Delay modifiers created in blocks 26,438,000 to 26,588,999 run this code (the post-snapshot rows of
  #465), none holding anything. This is the first whose module is a plain address (the first row's module is a
  contract, which never signs with ECDSA).
- The module has no code and nonce 15. The modifier's owner and avatar is a Safe.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #531, family 20 of the post-snapshot rows).
