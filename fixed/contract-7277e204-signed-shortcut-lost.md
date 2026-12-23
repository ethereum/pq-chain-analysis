---
id: contract-7277e204-signed-shortcut-lost
format: 2
title: Token holders lose permit if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x7277e20423d62b5bc0511c2546b168a80c0b4633"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0d7a14a54bc0e181e3abbeee238c2921c7d9267d#code
  proxy_of: "0x0d7a14a54bc0e181e3abbeee238c2921c7d9267d"
  copies: 1
  family: "0xed8e879f72a9b7369f0ac7c85d01b748f7c5af287cb511c0cd79a1e6250c68a7"
  upgradeable: "yes"
  admin: "0x4841eb2b445e1ee2da4d88756f3a08f24f33376f"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Use the direct path once the signer's account takes code.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: "0x7277e20423d62b5bc0511c2546b168a80c0b4633"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000d7a14a54bc0e181e3abbeee238c2921c7d9267d"
  says: the proxy runs the implementation whose bytecode is checked here
  for:
  - proxy_of
  - what
- id: permit-sel
  bytecode: "0x0d7a14a54bc0e181e3abbeee238c2921c7d9267d"
  has: "d505accf"
  says: the implementation dispatches the EIP-2612 permit selector beside approve (095ea7b3) and transfer (a9059cbb)
  for:
  - what
  - evidence-1
  - justification
- id: eip712-sel
  bytecode: "0x0d7a14a54bc0e181e3abbeee238c2921c7d9267d"
  has: "3644e515"
  says: the implementation serves DOMAIN_SEPARATOR, the permit digest's domain
  for:
  - what
- id: approve-sel
  bytecode: "0x0d7a14a54bc0e181e3abbeee238c2921c7d9267d"
  has: "095ea7b3"
  says: a direct approve sits beside the signed path
  for:
  - justification
  - action
- id: no-1271
  bytecode: "0x0d7a14a54bc0e181e3abbeee238c2921c7d9267d"
  has: "1626ba7e"
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: "0x0d7a14a54bc0e181e3abbeee238c2921c7d9267d"
  has: "20c13b0b"
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: "0x0d7a14a54bc0e181e3abbeee238c2921c7d9267d"
  has: "82805260015afa"
  says: the implementation calls the ecrecover precompile (the compiler's signature-recovery sequence)
  for:
  - evidence-1
  - what
  - justification
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-19
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: brief settles it: the slot holds impl 0d7a14a5, whose runtime dispatches permit beside approve with the ecrecover call and no isValidSignature selector; decompile and selectors back the EIP-2612 shape"
  claims: "22f466abdf39c4a0133c111b9c0c64910bc2cadd8d0cbcf020df76338665ebe8"
related: []
---

## What happens

This token instance lets a holder set an allowance with an EIP-2612 permit. A holder whose account takes real code stops recovering in permit; approve and transfer stay direct.

## Evidence

- The implementation's [bytecode](https://etherscan.io/address/0x0d7a14a54bc0e181e3abbeee238c2921c7d9267d#code) dispatches the permit selector beside approve and calls the ecrecover precompile.

## Reviewer notes

### Mechanism

An EIP-1967 proxy for an unverified token implementation (0x0d7a14a54bc0e181e3abbeee238c2921c7d9267d); the slot holds the implementation at the block. Its runtime dispatches permit (selector 0xd505accf), DOMAIN_SEPARATOR (0x3644e515) and nonces (0x7ecebe00) beside approve (0x095ea7b3) and transfer (0xa9059cbb), with a minter window (MINT_WINDOW, FLOOR_RATE, INITIAL_RATE constants). The decompilation resolves permit with ecrecover over the EIP-2612 digest; approve does the same act directly. A holder whose account takes real code loses the signed path; nothing is locked.

### Checks

- Header facts: the address is an EIP-1967 proxy for 0x0d7a14a54bc0e181e3abbeee238c2921c7d9267d; the family counts 1 address at block 26,590,000.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code.
- Ruled out: a stored signer issue: permit is the EIP-2612 shape (permit, DOMAIN_SEPARATOR, nonces selectors with the ecrecover call), not a fixed-signer module.
- Read at the block: totalSupply() at this address is 0, so no holder exists yet; the finding is about the code's signed path.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: established from the implementation's bytecode and calls at block 26,590,000 (totalSupply). parithosh:01a25b36-9d47 (Zhipu (GLM)).
