---
id: bridgeablereceipttoken-5493fd77-signed-shortcut-lost
format: 2
title: BridgeableReceiptToken holders whose accounts take real code lose permit
status: confirmed
severity: "INFORMATIONAL"
justification: "A holder loses only the signed way, and only by moving its account to real code; approve stays direct."
category: "migration-notice"
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5493fd779695875d2c5e23e6339f2b9368e3b5e6"
  name: "BridgeableReceiptToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x31c200555aa3a261fd0f47c9cfcef18b1a0e6491#code
  proxy_of: "0x31c200555aa3a261fd0f47c9cfcef18b1a0e6491"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x9bc710f41554c1862f4a2ab26d9f44746fb5f0a6"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Tell holders that permit stops once their account takes real code; a direct approve call keeps working."
evidence_level: "source"
checks:
- id: permit-src
  source: "0x31c200555aa3a261fd0f47c9cfcef18b1a0e6491"
  file: BridgeableReceiptToken.sol
  lines: [4111, 4147]
  has: "revert InvalidSigner"
  says: permit recovers the holder's signature and approves the spender only when it matches the holder
  for: [what, evidence-1, justification]
- id: recover-ecrecover
  source: "0x31c200555aa3a261fd0f47c9cfcef18b1a0e6491"
  file: BridgeableReceiptToken.sol
  lines: [4231, 4247]
  has: "address signer = ecrecover(hash, v, r, s);"
  says: the recovery is the ecrecover precompile, which returns nothing for an account with real code
  for: [what]
- id: permit-sel
  bytecode: "0x31c200555aa3a261fd0f47c9cfcef18b1a0e6491"
  has: d505accf
  says: the implementation dispatches the EIP-2612 permit selector
  for: [what]
- id: approve-sel
  bytecode: "0x31c200555aa3a261fd0f47c9cfcef18b1a0e6491"
  has: 095ea7b3
  says: a direct approve sits beside the signed path
  for: [evidence-2, action]
- id: no-1271
  bytecode: "0x31c200555aa3a261fd0f47c9cfcef18b1a0e6491"
  has: 1626ba7e
  absent: true
  says: the token holds no ERC-1271 isValidSignature selector
  for: [justification]
- id: no-1271-shift
  bytecode: "0x31c200555aa3a261fd0f47c9cfcef18b1a0e6491"
  has: 630b135d3f60e11b
  absent: true
  says: nor is that selector built by a shift
  for: [justification]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the token's EIP-2612 permit recovers the owner with ecrecover and the approve-sel bytecode check shows a direct approve beside it with no ERC-1271 selector"
  claims: "609b827576bc7f8c92be31403a1544f8712dd0dc09b6359273dde1d9fff36980"
- who: "skylenet:T-01a2633e-06a3-75ad-983c-ed17f7faef1c, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers through the ecrecover precompile and reverts InvalidSigner (source lines), and the implementation bytecode holds the ERC-1271 selector neither literally nor shifted"
  claims: "90805f06ed301e0a42c53f502e39dffb40513d073ee880d4dc3bee7d834fc966"
related: []
---

## What happens

The BridgeableReceiptToken token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x31c200555aa3a261fd0f47c9cfcef18b1a0e6491#code) recovers the holder's signature with the ecrecover precompile and approves the spender only when it matches the holder.
- The same implementation dispatches a direct [approve](https://etherscan.io/address/0x31c200555aa3a261fd0f47c9cfcef18b1a0e6491#code) beside the signed path.

## Reviewer notes

### Mechanism

The address is a TransparentUpgradeableProxy of BridgeableReceiptToken 0x31c200555 (verified source), a LayerZero OFT token. Its permit (lines 4111-4147) hashes the EIP-2612 permit type over holder, spender, value, the holder's nonce and a deadline, recovers through the precompile (_recover, line 4246) with the EIP-2 s-value guard, and requires the signer to equal the holder before writing the allowance. A holder whose account takes real code stops recovering: the recovery returns nothing under EIP-8151 and permit reverts InvalidSigner. The direct approve (selector 095ea7b3) does the same act without a signature, so the holder loses only the signed shortcut; nothing is locked. The token carries no ERC-1271 isValidSignature, so there is no signed fallback to rule the finding not affected.

### Checks

- Header facts at block 26,590,000: the proxy's implementation slot holds 0x31c200555 and its admin slot 0x9bc710f4 (scaffold reads, re-read by the gate).
- Ruled out: ERC-1271 fallback (no isValidSignature selector in the implementation bytecode, literal or built by a
  shift).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified implementation source (task #1066).
- 2026-12-11: the no-ERC-1271 claim now rests on two boolean absence checks (the old `absent` held a hex string that
  the tool ignored) and re-ran clean at the block (task #1649).
