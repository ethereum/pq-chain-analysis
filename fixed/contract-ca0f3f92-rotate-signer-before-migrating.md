---
id: contract-ca0f3f92-rotate-signer-before-migrating
format: 2
title: Vault chairmen must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until a chairman moves to real code; the other two chairmen can then remove it and add another.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca0f3f9200e14c07ff848ef42e2a678c2189eb24'
  code: bytecode
  code_url: https://etherscan.io/address/0xca0f3f9200e14c07ff848ef42e2a678c2189eb24#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 5724
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a chairman, with two other chairmen's signatures, before that chairman's account takes real code.
evidence_level: bytecode
checks:
- id: twosig
  bytecode: '0xca0f3f9200e14c07ff848ef42e2a678c2189eb24'
  has: 6000600188888888604051600081526020016040526040516125b394939291906132b1565b6020604051602081039080840390855afa1580156125d5573d6000803e3d6000fd5b50505060206040510351905060006001898686866040516000815260200160405260405161260694939291906132b1565b6020604051602081039080840390855afa158015612628573d6000803e3d6000fd
  says: two consecutive recoveries through the ecrecover precompile (address 1) with all gas forwarded
  for:
  - evidence-1
  - justification
  - what
- id: members
  bytecode: '0xca0f3f9200e14c07ff848ef42e2a678c2189eb24'
  has: 5b806001600160a01b0316826001600160a01b0316036127885760405162461bcd60e51b81526020600482015260016024820152601160fa1b604482015260640161096c565b6001600160a01b03821660009081526006602052604090205460ff166127d4
  says: the two recovered addresses must differ and must be set in the chairman mapping at slot 6
  for:
  - evidence-1
  - justification
  - what
- id: count
  storage: '0xca0f3f9200e14c07ff848ef42e2a678c2189eb24'
  slot: '0x7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the chairman count is three
  for:
  - action
  - evidence-1
  - what
- id: c1
  call: '0xca0f3f9200e14c07ff848ef42e2a678c2189eb24'
  data: '0x89731518000000000000000000000000511c8033d3d97b82d0fd70f28f8f996cb8330bb8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x511c...0bb8 is a chairman
  for:
  - evidence-1
- id: c2
  call: '0xca0f3f9200e14c07ff848ef42e2a678c2189eb24'
  data: '0x897315180000000000000000000000000c79c0ee45851f922adf9abb3082ee1bda3cd557'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x0c79...d557 is a chairman
  for:
  - evidence-1
- id: c3
  call: '0xca0f3f9200e14c07ff848ef42e2a678c2189eb24'
  data: '0x897315180000000000000000000000002af882e890ecc3f2c40feef190baf3b36ec21b12'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x2af8...1b12 is a chairman
  for:
  - evidence-1
- id: k1
  code: '0x511c8033d3d97b82d0fd70f28f8f996cb8330bb8'
  is: empty
  says: this chairman's account holds no code
  for:
  - evidence-1
- id: k2
  code: '0x0c79c0ee45851f922adf9abb3082ee1bda3cd557'
  is: empty
  says: this chairman's account holds no code
  for:
  - evidence-1
- id: k3
  code: '0x2af882e890ecc3f2c40feef190baf3b36ec21b12'
  is: empty
  says: this chairman's account holds no code
  for:
  - evidence-1
- id: remove
  bytecode: '0xca0f3f9200e14c07ff848ef42e2a678c2189eb24'
  has: 5b6000600282516007546120619190613163565b101561207f57
  says: removing chairmen requires the count at slot 7 minus those removed to stay at least two
  for:
  - action
  - evidence-2
  - justification
- id: add
  bytecode: '0xca0f3f9200e14c07ff848ef42e2a678c2189eb24'
  has: 43686169726d616e2063616e6e6f742062652061646465642074776963650000
  says: the add-chairmen function (selector 0x519211c3) rejects a chairman added twice
  for:
  - action
  - evidence-2
  - justification
- id: eoa
  bytecode: '0xca0f3f9200e14c07ff848ef42e2a678c2189eb24'
  has: 43686169726d616e206d75737420626520616e20454f41
  says: a new chairman must be an EOA
  for:
  - evidence-2
- id: tx
  tx: '0xf2e7e2bbd9366fb3cad3504a3a0d5bd43c27e6d797cc23d5974334f124c787ec'
  to: '0xca0f3f9200e14c07ff848ef42e2a678c2189eb24'
  ok: true
  says: a teller was added through the two-signature path (selector 0x737b8f1d), sent by a non-chairman account
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ca0f3f92, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved by its author to rotate-signer-before-migrating (PQ-17, INFORMATIONAL), candidate on bytecode.
    The vault changes settings only through one routine needing ECDSA signatures from two of its three chairmen
    (slot 7), none with code, and chairmen have no direct-call path; the chairmen can replace one another by that
    routine. Its own isValidSignature uses a second ECDSA signer list whose members could not be listed (none of
    the 5 addresses ever recovered is on it now); recorded in ruled-out. Whose the ~$5.7k is stays open. The refuter
    agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode recovers two signatures and requires two distinct slot-6 chairmen; count is 3, all three set and code-less; removal keeps at least two; new chairmen must be EOAs."
  claims: "61041031c3aad9ba162a4251cb5b42da71c4313b0f1baa935f4f8f9a93d82897"
related: []
---

## What happens

This vault changes its settings, such as its tellers and chairmen, only with ECDSA signatures from two different chairmen out of three. A chairman whose account takes real code stops counting; an EIP-7702 delegation keeps working. If two do, settings can no longer change.

## Evidence

- The [contract code](https://etherscan.io/address/0xca0f3f9200e14c07ff848ef42e2a678c2189eb24#code) recovers two signatures with ECDSA and needs two different addresses from its list of three chairmen.
- The [same code](https://etherscan.io/address/0xca0f3f9200e14c07ff848ef42e2a678c2189eb24#code) adds and removes chairmen on two chairmen's signatures, keeps at least two, and accepts only plain accounts as new ones.

## Reviewer notes

### Mechanism

Unverified bytecode, read from its disassembly. Every settings function (15 of them, e.g. 0x737b8f1d adds tellers, 0x519211c3 adds chairmen, 0x3162fa96 removes chairmen) takes (list, sig1, sig2) and jumps to one routine (0x24d3) that hashes an EIP-191 message with chain id, this address and an action byte, recovers both signatures through the ecrecover precompile (two STATICCALLs to address 1, all gas forwarded) and calls 0x2743, which requires the two addresses to differ (error D) and both to be set in the chairman mapping at slot 6 (error E). No caller check stands beside it. Slot 7 counts chairmen (3 at the block); removal requires slot 7 minus the removed count to stay at least 2. addChairmen reverts on a zero address, a duplicate, or an address with code (Chairman must be an EOA). The three chairmen at the block (0x511c...0bb8, 0x0c79...d557, 0x2af8...1b12) return true from the slot-6 getter 0x89731518 and hold no code. Tellers (slot 4) act by direct call (wrapEth, unwrapEth, 0x99a2e190) without signatures.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's old root issue, a signed shortcut beside a direct call: the chairman routine checks no caller, so a chairman has no direct path; the tellers' direct functions need no signature at all.
- Ruled out: an ERC-1271 path for chairmen: 0x2743 only reads the slot-6 mapping for both recovered addresses.
- Ruled out: a fixed gas amount: both recoveries forward GAS to the precompile.
- Ruled out: isValidSignature (0x1626ba7e) is a second signed path: it recovers one signature, requires the signer in a separate list (slot 8, set and cleared by chairmen) and the caller in an allowed list (slot 9). Who is in slot 8 needs logs and was not read; the dossier's recovered addresses are not in it.
- Ruled out: a fault usable today: none seen in the paths read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
