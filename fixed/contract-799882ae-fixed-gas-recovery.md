---
id: contract-799882ae-fixed-gas-recovery
format: 2
title: Signature helper will reject every valid signature once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: Every valid signature fails from activation, and the code has no upgrade path, so nobody can fix
  it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x799882ae0c540c40a26ef0ead38bc8cb9a5e8dd6'
  code: bytecode
  code_url: https://etherscan.io/address/0x799882ae0c540c40a26ef0ead38bc8cb9a5e8dd6#code
  copies: 3
  family: 04cf3c8fd6db8947cf769ef8d03763ac
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Stop relying on this helper before EIP-8151 activates; use one that forwards all gas to the signature check.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x799882ae0c540c40a26ef0ead38bc8cb9a5e8dd6'
  has: 60006001610bb8f1
  says: the call to the signature-check precompile at address 0x01 gets a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: branch
  bytecode: '0x799882ae0c540c40a26ef0ead38bc8cb9a5e8dd6'
  has: 6001151586151514156102ae578585955095506102b6565b856000955095
  says: the helper returns the call's success flag with the address, and false with a zero address when the call
    fails
  for:
  - evidence-1
  - justification
  - what
- id: works-today
  call: '0x799882ae0c540c40a26ef0ead38bc8cb9a5e8dd6'
  data: '0x77d32e941111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000410f7ab7fdc86593590dfcf2e79ffe37056ed62d7191979e42979d39942847fbb904f14566b0640bb3c10128294cda733f61fa74f3dc846979c55115e92b0a1b751b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: today a valid signature returns true and the signer's address
  for:
  - what
- id: no-proxy
  storage: '0x799882ae0c540c40a26ef0ead38bc8cb9a5e8dd6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - justification
  - what
- id: no-upgrade
  selector: '0x799882ae0c540c40a26ef0ead38bc8cb9a5e8dd6'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-799882ae, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified 820-byte signature helper: its only CALL gives ecrecover a constant 3,000 gas and
    returns (false, 0) on failure, so under EIP-8151 every valid signature reads as invalid; no DELEGATECALL, SELFDESTRUCT,
    upgrade selector or owner. PQ-14 CRITICAL, re-rated from MEDIUM. Who relies on it is not established (whose
    empty). Refuter agreed; no corrections. Candidate on bytecode evidence.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: fixed-gas found the constant 3,000-gas CALL to 0x01 (60006001610bb8f1) in the 820-byte code, works-today passes now, and no-proxy/no-upgrade show no update path: PQ-14 fits."
  claims: "88beaf8c11d646e6e34e416ce625b81190818199ae35aafcd0f329bfa28a50ac"
related: []
---

## What happens

This helper takes a hash and a signature and returns whether the check succeeded and the address that signed. It gives the signature check a fixed 3,000 gas, so once EIP-8151 raises the price every valid signature comes back as failed. Its code cannot be changed.

## Evidence

- The [deployed code](https://etherscan.io/address/0x799882ae0c540c40a26ef0ead38bc8cb9a5e8dd6#code) calls the signature check with a constant 3,000 gas and returns false with no address when that call fails.

## Reviewer notes

### Mechanism

The only function, selector 0x77d32e94 (bytes32 hash, bytes signature), splits the signature into r, s and v (adding 27 to v below 27; v other than 27 or 28 gives zeros), then calls address 0x01 with a constant 3,000 gas (PUSH1 0x00 PUSH1 0x01 PUSH2 0x0bb8 CALL at 0x290). It returns (true, recovered address) when the call succeeds and (false, 0) when it fails. Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so the 3,000-gas call runs out of gas and fails for every valid signature: the helper answers (false, 0). The code has no SSTORE, no DELEGATECALL and no upgrade function; nothing can change the gas amount.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an update path: the EIP-1967 implementation slot is empty and the code has no upgrade function; it has no DELEGATECALL and no storage writes, so it is not a proxy.
- Ruled out: a handled failure that falls back to more gas: the failure branch returns (false, 0) with no retry.
- Ruled out: callers: the dossier lists no dependents and no transactions in the 90 days to the block; who relies on this helper is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
