---
id: contract-3b5236f4-signed-shortcut-lost
format: 2
title: Trading contract's key loses its signed path if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the key moves to real code, and the key keeps a direct call that does what a signature
  would.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b5236f40dd7526134d10004deb611ce16a161bd'
  code: bytecode
  code_url: https://etherscan.io/address/0x3b5236f40dd7526134d10004deb611ce16a161bd#code
  copies: 1
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the key's account takes real code, act through the key's direct call instead of ERC-1271 signatures.
evidence_level: bytecode
checks:
- id: sel1271
  selector: '0x3b5236f40dd7526134d10004deb611ce16a161bd'
  fn: isValidSignature(bytes32,bytes)
  says: the code dispatches the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x3b5236f40dd7526134d10004deb611ce16a161bd'
  has: 60015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b21
  says: the code calls precompile 1 with all gas and compares the result with the constant key 0xad71...9b21
  for:
  - action
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0x3b5236f40dd7526134d10004deb611ce16a161bd'
  has: 630b135d3f60e11b
  says: on a match it returns 0x0b135d3f << 1 = 0x1626ba7e, the ERC-1271 success value
  for:
  - evidence-1
  - what
- id: reject
  call: '0x3b5236f40dd7526134d10004deb611ce16a161bd'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x22222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222'
  is: '0x00000000'
  says: a signature from another key is refused
  for:
  - what
- id: nosetter
  bytecode: '0x3b5236f40dd7526134d10004deb611ce16a161bd'
  has: 30841473ad7149152a65e6ec97add7b1b1f917dcafcf9b218514
  says: the key is a constant in the code, also used in the caller allowlist; it is not read from storage
  for:
  - justification
  - what
- id: allowlist
  bytecode: '0x3b5236f40dd7526134d10004deb611ce16a161bd'
  has: 30841473ad7149152a65e6ec97add7b1b1f917dcafcf9b218514
  says: the key's account is an allowed direct caller of the trading functions
  for:
  - whose
- id: destroy
  bytecode: '0x3b5236f40dd7526134d10004deb611ce16a161bd'
  has: 3373ad7149152a65e6ec97add7b1b1f917dcafcf9b2114610793565b33ff
  says: 'only the key''s account can call destroy, which sends the balance to it: the contract is the key holder''s
    own'
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3b5236f40dd7526134d10004deb611ce16a161bd'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
- id: keycode
  code: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the key's account holds an EIP-7702 delegation, not real code
  for:
  - evidence-2
  - what
- id: keynonce
  nonce: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  min: 16957
  says: the key's account is in use
  for:
  - evidence-2
- id: direct-ok
  call: '0x3b5236f40dd7526134d10004deb611ce16a161bd'
  data: '0xc89e43610000000000000000000000000000000000000001'
  from: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: 0x
  says: the direct path succeeds when the key holder calls it (here with an empty target), with no signature
  for:
  - action
  - justification
  - what
- id: direct-other
  call: '0x3b5236f40dd7526134d10004deb611ce16a161bd'
  data: '0xc89e43610000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: the same call from any other account reverts, so the path is the key holder's alone
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-3b5236f4-b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified trading contract whose ERC-1271 isValidSignature accepts only an ECDSA signature from
    key 0xad71..9b21, a constant in the code (no setter, no proxy). Moved from signer-upgrade-only to signed-shortcut-lost
    (PQ-19), INFORMATIONAL from MEDIUM: breaks only if the key moves to real code, and the key keeps the direct
    path 0xc89e4361 (a delegatecall only it may make). Reader correction after the lead''s ruling on patterns.md
    step 3: the first author and refuter had PQ-17; the reader added eth_call checks that 0xc89e4361 succeeds from
    the key and reverts from another account and rewrote the text; a second refuter agrees with the PQ-19 card.
    Candidate at bytecode level.'
- who: "reader-25"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature compares the recovery with the constant 0xad71..9b21; 0xc89e4361 succeeds from the key and reverts from others, the direct path PQ-19 names"
  claims: "acfb3feb793da8302f425a2d30d8f4da8f69348183a50ddb5e6f243549f2d6e6"
related: []
---

## What happens

This unverified trading contract answers ERC-1271 checks with yes only when an ECDSA signature recovers one key written in its code. If that key's account takes real code, those signatures stop counting; a delegation keeps working. The key still acts by a direct call only it may make.

## Evidence

- The [code](https://etherscan.io/address/0x3b5236f40dd7526134d10004deb611ce16a161bd#code) recovers the signer and returns the ERC-1271 success value only when it equals one fixed key.
- The fixed key's [account](https://etherscan.io/address/0xad7149152a65e6ec97add7b1b1f917dcafcf9b21) holds an EIP-7702 delegation today, not real code.

## Reviewer notes

### Mechanism

Selector 0x1626ba7e (isValidSignature(bytes32,bytes)) at 0x654: for a 65-byte or a 64-byte (compact) signature it builds the ecrecover input, checks s is in the lower half, STATICCALLs precompile 1 with all remaining gas (PUSH1 1, GAS, STATICCALL), and compares the result with the constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21 (PUSH20). On a match it returns 0x1626ba7e (built as 0x0b135d3f << 1); otherwise it returns 32 zero bytes. The key appears only as PUSH20 constants; the code has no SSTORE and the address is not a proxy, so no function can replace it. The same key is also in the caller allowlist (0x7c3) and is the only caller of destroy (0x83197ef0), so the operator still acts by direct calls; only signatures checked through ERC-1271 by other contracts are lost.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL), so the higher EIP-8151 price breaks nothing by itself.
- Ruled out: an ERC-1271 fallback for a signer with code: the 0x1626ba7e path only compares the recovered address with the constant and never calls the key.
- Ruled out: a way to change the key: it is a PUSH20 constant, the code has no SSTORE, no proxy slot is set, and SELFDESTRUCT no longer removes code of an existing contract.
- Ruled out: the old root issue (key replaceable by an upgrade): there is no upgrade path, so the key is fixed for good.
- Ruled out: an already broken key: the key's account holds an EIP-7702 delegation (0xef0100...), which still recovers, and has sent 16,957 transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
