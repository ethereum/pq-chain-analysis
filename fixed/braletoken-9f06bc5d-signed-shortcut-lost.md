---
id: braletoken-9f06bc5d-signed-shortcut-lost
format: 2
title: "BraleToken permits stop for holders whose accounts take real code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if a holder's account takes real code; that holder can still approve directly."
category: "migration-notice"
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x9f06bc5dfbb9a5938f4337458794fa23f6e9b1b1"
  name: "BraleToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9f06bc5dfbb9a5938f4337458794fa23f6e9b1b1#code
  proxy_of: "0x139e9c51e37fbdfd1e61100fbf843bd3f7274f3e"
  copies: 1
  family: "0x0a3271b45b9b1a6bf38df7199ced2819193c45fb9885f86a7c7a3f378c0edf19"
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Holders whose accounts take real code approve with a direct call instead of a permit signature."
evidence_level: "source"
checks:
- id: permit-recover
  source: "0x139e9c51e37fbdfd1e61100fbf843bd3f7274f3e"
  file: "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol"
  line: 71
  has: "address signer = ECDSAUpgradeable.recover(hash, v, r, s);"
  says: the permit requires ecrecover to return the holder
  for: [what, evidence-1]
- id: permit-owner
  source: "0x139e9c51e37fbdfd1e61100fbf843bd3f7274f3e"
  file: "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol"
  line: 72
  has: "require(signer == owner, \"ERC20Permit: invalid signature\");"
  says: a signature recovering anyone but the holder is refused
  for: [what, justification]
- id: nuance-1271
  source: "0x139e9c51e37fbdfd1e61100fbf843bd3f7274f3e"
  file: "@openzeppelin/contracts-upgradeable/utils/cryptography/SignatureCheckerUpgradeable.sol"
  lines: [25, 28]
  has: "(error == ECDSAUpgradeable.RecoverError.NoError && recovered == signer) || isValidERC1271SignatureNow(signer, hash, signature);"
  says: the ECDSA recovery is tried first (line 25) and the ERC-1271 answer is the fallback (line 28)
  for: [what]
- id: permit-foreign
  call: "0x9f06bc5dfbb9a5938f4337458794fa23f6e9b1b1"
  data: "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000773593ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000110000000000000000000000000000000000000000000000000000000000000022"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "ECDSA: invalid signature"
  says: a permit with a foreign signature is refused
  for: [what, justification]
- id: approve
  call: "0x9f06bc5dfbb9a5938f4337458794fa23f6e9b1b1"
  data: "0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: approve sets the caller's own allowance without a signature
  for: [evidence-2, action]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25b90-7e03-75cb-81d4-1962b0139171"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA only and holds no ERC-1271 branch; a foreign signature reverts while a direct approve returns true at the block, so only the signed approval is lost."
  claims: "3ea767105ad19d1efa0a78f168dc01b1d2698f9d78ee91f77613825477f6c329"
---

## What happens

This BraleToken token's permit lets a holder approve a spender with an ECDSA signature instead of a transaction. A holder whose account takes real code can no longer sign one; it can still approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x139e9c51e37fbdfd1e61100fbf843bd3f7274f3e#code) recovers the holder's signature with ecrecover; a code-bearing signer is asked by ERC-1271 where the flow supports it.
- [The proxy](https://etherscan.io/address/0x9f06bc5dfbb9a5938f4337458794fa23f6e9b1b1#code) at the block: a permit with a foreign signature reverts; approve from any address returns true.

## Reviewer notes

### Mechanism

The address is a proxy of BraleToken, an ERC-20 with an EIP-2612 permit. permit builds the EIP-712 digest and recovers it with ecrecover; the recovered address must be the holder named in the call, and the code has no ERC-1271 check beside it. approve sets the caller's allowance directly. Under EIP-8151 a holder whose account takes real code is not recovered, so only its permits stop; transfers, deposits and withdrawals take no signature. The eip-3009 transfer authorizations fall back to the signer's erc-1271 answer when the ECDSA recovery does not match.

### Checks

- Header facts at block 26,590,000; row 233 of the post-snapshot proxy rows (#524, task #559), family `0x0a3271b4`, 1 address of the sweep run this code.


### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #559).