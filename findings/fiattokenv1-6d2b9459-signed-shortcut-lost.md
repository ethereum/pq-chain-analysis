---
id: fiattokenv1-6d2b9459-signed-shortcut-lost
format: 2
title: "USDO holders whose accounts take real code lose permit"
status: confirmed
severity: INFORMATIONAL
justification: "A holder loses only the signed way, and only by moving its account to real code; the direct call still works."
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x6d2b9459a517a67d6d3677263f26085a8e1d08f1"
  name: "FiatTokenV1"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6d2b9459a517a67d6d3677263f26085a8e1d08f1#code
  proxy_of: "0x288783056e8b6ed2a0e2621e46d30cf9ac11ff93"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa1120c2a2b8e5d8fff8940cc0fe813ac69cb799d"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Tell holders that permit stops once their account takes real code; a direct approve call keeps working."
evidence_level: source
checks:
- id: permit-body
  source: "0x288783056e8b6ed2a0e2621e46d30cf9ac11ff93"
  file: "STABLECOINMAIN/FiatTokenV1.sol"
  line: 345
  has: "function permit("
  says: "permit is defined here"
  for: [what, evidence-1, notes]
- id: recover
  source: "0x288783056e8b6ed2a0e2621e46d30cf9ac11ff93"
  file: "STABLECOINMAIN/FiatTokenV1.sol"
  lines: [345, 363]
  has: "ECDSA.recover(hash, v, r, s)"
  says: "it recovers the signer with ECDSA"
  for: [what, evidence-1, justification, action, notes]
- id: match
  source: "0x288783056e8b6ed2a0e2621e46d30cf9ac11ff93"
  file: "STABLECOINMAIN/FiatTokenV1.sol"
  line: 360
  has: "if (signer != owner) revert ERC2612InvalidSigner(signer, owner);"
  says: "the recovered address must be the holder"
  for: [what, evidence-1, justification, notes]
- id: approve-body
  source: "0x288783056e8b6ed2a0e2621e46d30cf9ac11ff93"
  file: "STABLECOINMAIN/FiatTokenV1.sol"
  line: 405
  has: "_approve(owner, spender, value);"
  says: "approve acts for the caller, without a signature"
  for: [what, evidence-2, justification, action, notes]
- id: no-1271
  bytecode: "0x288783056e8b6ed2a0e2621e46d30cf9ac11ff93"
  has: "1626ba7e"
  absent: true
  says: "the code holds no ERC-1271 isValidSignature selector"
  for: [what, evidence-1, justification, notes]
- id: no-1271-legacy
  bytecode: "0x288783056e8b6ed2a0e2621e46d30cf9ac11ff93"
  has: "20c13b0b"
  absent: true
  says: "nor the older isValidSignature selector"
  for: [notes]
- id: signed
  call: "0x6d2b9459a517a67d6d3677263f26085a8e1d08f1"
  data: "0xd505accf0000000000000000000000006cb1ffcd6569144fa28cc0786c4df7dd5935abbe00000000000000000000000000000000000000000000000000000000000000dd000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b23fada3bf8df0d76f95c155ba8ca912ec9b6bcc41b08c6fc344dd5369d16a9b3665fff86e5a7ab77503d85e151b8c2430978856c204543e6f7919d0e2db8ec4c"
  from: "0x00000000000000000000000000000000000000dd"
  is: "0x"
  says: "at this address, a permit signed by a test holder's key is accepted"
  for: [what, evidence-1, notes]
- id: signed-other
  call: "0x6d2b9459a517a67d6d3677263f26085a8e1d08f1"
  data: "0xd505accf0000000000000000000000006cb1ffcd6569144fa28cc0786c4df7dd5935abbe00000000000000000000000000000000000000000000000000000000000000dd000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001c0f01650d6ac29a6804b7cdc15eaf700985a6b333ff56fd5b1a4e730b9a8e7719651282f5445e4ef8e88bfa29ee246d0fa9abbe6a2fb8fe75ba7daba1a80e46d7"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "the same permit is refused when another key signed it"
  for: [what, evidence-1, justification, notes]
- id: direct
  call: "0x6d2b9459a517a67d6d3677263f26085a8e1d08f1"
  data: "0x095ea7b300000000000000000000000000000000000000000000000000000000000000dd0000000000000000000000000000000000000000000000000000000000000005"
  from: "0x00000000000000000000000000000000000000cc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "a holder's direct approve call passes"
  for: [what, evidence-2, justification, action, notes]
- id: supply
  call: "0x6d2b9459a517a67d6d3677263f26085a8e1d08f1"
  fn: "totalSupply()(uint256)"
  is: "0"
  says: "the token's total supply here, in its smallest unit"
  for: [what, notes]
- id: symbol
  call: "0x6d2b9459a517a67d6d3677263f26085a8e1d08f1"
  fn: "symbol()(string)"
  is: "USDO"
  says: "the token's symbol"
  for: [what, notes]
- id: logic
  storage: "0x6d2b9459a517a67d6d3677263f26085a8e1d08f1"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000288783056e8b6ed2a0e2621e46d30cf9ac11ff93"
  says: "the proxy runs the code whose lines are cited"
  for: [proxy_of, upgradeable, what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the holder's ECDSA signature and approve is a direct call (source lines + node calls at the proxy); the proxy's slot names the cited code; no ERC-1271 selector; INFORMATIONAL fits."
  claims: "451622e63c433b5357160ea0bf3ee8dd79681af71087a370b612695ba249558e"
related: []
---

## What happens

The USDO token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No token exists at this block.

## Evidence

- [permit](https://etherscan.io/address/0x288783056e8b6ed2a0e2621e46d30cf9ac11ff93#code) recovers the signer with ECDSA and requires it to equal the holder; a permit signed by another key is refused.
- [approve](https://etherscan.io/address/0x6d2b9459a517a67d6d3677263f26085a8e1d08f1) sets the caller's own allowance without a signature; the call passes at this block.

## Reviewer notes

### Mechanism

The proxy runs 0x288783056e8b6ed2a0e2621e46d30cf9ac11ff93. permit (FiatTokenV1.sol, line 345) recovers the signer (lines 345 to 363), and the recovered address must equal the holder (line 360) before the allowance is set. approve (FiatTokenV1.sol, line 405) sets the caller's own allowance. Nothing calls the holder's account: neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- eth_getCode at block 26,732,540: 1,861 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x288783056e8b6ed2a0e2621e46d30cf9ac11ff93
- EIP-1967 admin slot at block 26,732,540: 0xa1120c2a2b8e5d8fff8940cc0fe813ac69cb799d
- Sourcify for 0x6d2b9459a517a67d6d3677263f26085a8e1d08f1: verified, name FiatTokenProxy
- Sourcify for 0x288783056e8b6ed2a0e2621e46d30cf9ac11ff93: verified, name FiatTokenV1
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $0
- The signed calls were made at this address with keys made for the test, so the token's own signing domain is the one checked.
- This is the token's own address. Its implementation has an entry of its own, `fiattokenv1-28878305-signed-shortcut-lost`, though it is only the proxy's code.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
