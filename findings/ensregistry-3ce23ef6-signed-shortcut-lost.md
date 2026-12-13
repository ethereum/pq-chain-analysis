---
id: ensregistry-3ce23ef6-signed-shortcut-lost
format: 2
title: Name owners lose signed operator approvals if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an owner moves to code without ERC-1271; setApprovalForAll still sets the approval directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x3ce23ef6a00d89105299b52aadd72b92681414be"
  name: "ENSRegistry"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3ce23ef6a00d89105299b52aadd72b92681414be#code
  proxy_of: "0x25483aa3a2f0c11741b3a7482b8873dcc3eceb8c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb89aeaaa02d761eae1c9697021e9e73867d14ae3"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have owners whose accounts will take real code call setApprovalForAll directly, or answer ERC-1271 in their new code.
evidence_level: source
checks:
- id: withsig
  source: "0x25483aa3a2f0c11741b3a7482b8873dcc3eceb8c"
  file: project/contracts/registry/ENSRegistry.sol
  lines: [211, 212]
  has: "if (!SignatureChecker.isValidSignatureNow(approvalOwner, digest, sig))"
  says: setApprovalForAllWithSig requires the named owner's signature
  for: [what, evidence-1]
- id: ecdsa-first
  source: "0x25483aa3a2f0c11741b3a7482b8873dcc3eceb8c"
  file: npm/@openzeppelin/contracts@4.9.3/utils/cryptography/SignatureChecker.sol
  lines: [25, 28]
  has: "(address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature);"
  says: that SignatureChecker (4.9) tries ecrecover first and falls back to the owner's ERC-1271
  for: [what, evidence-1]
- id: direct
  source: "0x25483aa3a2f0c11741b3a7482b8873dcc3eceb8c"
  file: project/contracts/registry/ENSRegistry.sol
  lines: [155, 159]
  has: "operators[msg.sender][operator] = approved;"
  says: setApprovalForAll sets the same approval for the caller, with no signature
  for: [justification, action, evidence-2]
- id: withsig-foreign
  call: "0x3ce23ef6a00d89105299b52aadd72b92681414be"
  data: "0x15865833000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x8baa579f"
  says: a signature that is not the owner's reverts InvalidSignature
  for: [what]
- id: direct-call
  call: "0x3ce23ef6a00d89105299b52aadd72b92681414be"
  fn: setApprovalForAll(address,bool)()
  args: ["0x000000000000000000000000000000000000dead", "true"]
  from: "0x000000000000000000000000000000000000dead"
  is: ""
  says: a direct setApprovalForAll goes through at the block
  for: [justification, action, evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a26094-2b55-72d6-9ba9-a70cb9b2cd6b"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Reread: setApprovalForAllWithSig checks ECDSA first, ERC-1271 second; setApprovalForAll sets the same approval unsigned; matches signed-shortcut-lost."
  claims: "0781db9dc58cc65946aa10c2ff5f4ddb11ff4e6fbf07e398bcda39c1dc4e1092"
related: []
---

## What happens

This ENS-style registry lets a name owner approve an operator by a signature, checked with ecrecover first and the owner's ERC-1271 second. If the owner's account takes code that does not answer ERC-1271, the signed approval stops working; setApprovalForAll still sets it directly.

## Evidence

- [setApprovalForAllWithSig](https://etherscan.io/address/0x25483aa3a2f0c11741b3a7482b8873dcc3eceb8c#code) checks the owner's signature with OpenZeppelin 4.9's SignatureChecker, ECDSA first.
- [setApprovalForAll](https://etherscan.io/address/0x25483aa3a2f0c11741b3a7482b8873dcc3eceb8c#code) sets the same approval for the caller, with no signature.

## Reviewer notes

### Mechanism

The address is a TransparentUpgradeableProxy of ENSRegistry 0x25483aa3. setApprovalForAllWithSig (lines 185-218) checks the deadline and nonce, then requires SignatureChecker.isValidSignatureNow(approvalOwner, ...) (lines 211-212); OpenZeppelin 4.9 tries ECDSA recovery first and falls back to ERC-1271 (lines 25-28). setApprovalForAll (lines 155-160) sets the caller's operator approval directly. Under EIP-8151 an owner with real code is not recovered, so only an ERC-1271 answer keeps the signed path.

### Checks

- Header facts at block 26,590,000; row 430 of the post-snapshot proxy rows (#524), family `0x6e4171b0`, alone in its family.
- eth_getCode at block 26,590,000: 1,581 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x25483aa3a2f0c11741b3a7482b8873dcc3eceb8c
- EIP-1967 admin slot at block 26,590,000: 0xb89aeaaa02d761eae1c9697021e9e73867d14ae3
- Sourcify/Blockscout for 0x3ce23ef6a00d89105299b52aadd72b92681414be: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x25483aa3a2f0c11741b3a7482b8873dcc3eceb8c: verified, name ENSRegistry
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified implementation (task #561).
