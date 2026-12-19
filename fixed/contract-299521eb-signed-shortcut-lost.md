---
id: contract-299521eb-signed-shortcut-lost
format: 2
title: Bot contract's fixed ERC-1271 signer stops counting if it takes real code
status: candidate
severity: INFORMATIONAL
justification: Only signatures stop if the key's account takes real code; the key still acts by a direct delegate()
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x299521eb9403f1a7d23eaf01fef67d8f73e96c57'
  code: bytecode
  code_url: https://etherscan.io/address/0x299521eb9403f1a7d23eaf01fef67d8f73e96c57#code
  copies: 1
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Deploy a contract with a new signer before moving account 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21 to
  real code.
evidence_level: bytecode
checks:
- id: erc1271
  selector: '0x299521eb9403f1a7d23eaf01fef67d8f73e96c57'
  fn: isValidSignature(bytes32,bytes)
  says: the contract implements ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x299521eb9403f1a7d23eaf01fef67d8f73e96c57'
  has: 60015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b21865114
  says: the ecrecover precompile (address 1) is called with all gas and its result is compared with the constant
    signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-gate
  bytecode: '0x299521eb9403f1a7d23eaf01fef67d8f73e96c57'
  has: 3373ad7149152a65e6ec97add7b1b1f917dcafcf9b2114
  says: owner paths require the caller to be the same constant address
  for:
  - whose
- id: selfdestruct
  bytecode: '0x299521eb9403f1a7d23eaf01fef67d8f73e96c57'
  has: 5b33ff
  says: an owner path self-destructs to the caller
  for:
  - whose
- id: signer-code
  code: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the signer is an account with an EIP-7702 delegation, not real code
  for:
  - action
  - what
- id: signer-nonce
  nonce: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  min: 16957
  says: the signer's account is in use
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x299521eb9403f1a7d23eaf01fef67d8f73e96c57'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: sel-dcall
  bytecode: '0x299521eb9403f1a7d23eaf01fef67d8f73e96c57'
  has: 63c89e4361811461033457
  says: the dispatcher sends selector 0xc89e4361 to 0x0334
  for:
  - justification
  - what
- id: dcall-gate
  bytecode: '0x299521eb9403f1a7d23eaf01fef67d8f73e96c57'
  has: 3373ad7149152a65e6ec97add7b1b1f917dcafcf9b211461076f565b60171936018060188537838482868660401c6001600160a01b03165af490
  says: that function requires CALLER to equal the constant key 0xad71…9b21, then DELEGATECALLs an address read
    from calldata with all gas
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
- who: r-299521eb, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified bot, not a proxy: isValidSignature answers yes only when ECDSA recovery gives the constant
    key 0xad71…9b21, and delegate() (0xc89e4361) admits only that key as caller, then delegate-calls caller-chosen
    code. Moved signer-upgrade-only MEDIUM -> signed-shortcut-lost INFORMATIONAL PQ-19. Key holds an EIP-7702 delegation;
    holds no ETH; no calls in 90 days. Candidate on bytecode evidence. Refuter agreed with the PQ-17 card; reader
    added the direct-path checks. Re-filed 2026-12-09 by the lead''s correction on #776 (patterns.md step 3, raised
    on #818): the key holder keeps a key-gated direct path for the same act, so PQ-19 with checks of that path,
    not PQ-17 under the earlier bot-row ruling.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both ecrecover paths (0x69a, 0x72c) compare only with constant 0xad71\u20269b21; delegate() 0xc89e4361 gates CALLER on it and DELEGATECALLs; no SSTORE to swap the key"
  claims: "c19664c4c2167e93b3a2b986608cc91382e81fb35c388a53d4bdc4633f8205c7"
related: []
---

## What happens

This unverified trading contract answers ERC-1271 signature checks by recovering the signer with ECDSA and comparing it with one address written into its code. If that account takes real code, its signatures stop counting; it still moves the funds by calling delegate() (0xc89e4361). It holds no ETH.

## Evidence

- [Bytecode](https://etherscan.io/address/0x299521eb9403f1a7d23eaf01fef67d8f73e96c57#code): isValidSignature recovers the signer and compares it with constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21.

## Reviewer notes

### Mechanism

Selector 0x1626ba7e jumps to 0x0630. For a 65-byte signature (0x064f) or a 64-byte compact one (0x06ce) it rejects high s, calls the ecrecover precompile with all gas (STATICCALL at 0x069b / 0x072d) and returns the magic 0x1626ba7e only if the result equals the PUSH20 constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21. The code has no SSTORE or SLOAD, so the key is not in storage, and it is no proxy (EIP-1967 and related slots empty). The same constant gates the owner paths by CALLER: a SELFDESTRUCT to the caller (0x01b1-0x01ce) and a DELEGATECALL to a caller-chosen address (0x0339-0x0371). A delegatecall can change storage but not the code, so no function replaces the signer. The key's account holds an EIP-7702 delegation at the block, which still recovers under EIP-8151. Reader, 2026-12-09: the key holder keeps a direct path for the same act (selector 0xc89e4361 (dispatch to 0x0334): at 0x0338 it requires CALLER == 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21 (the same constant) and at 0x0370 DELEGATECALLs an address taken from calldata with all gas, so the key holder runs any code of its choice as this contract, including approve and tran), so the notice is PQ-19 (patterns.md step 3; the lead's correction on #776).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a replaceable key: the bytecode has no SSTORE or SLOAD and no proxy slot is set; the signer is a PUSH20 constant.
- Ruled out: a fixed gas amount to the precompile: both recoveries pass GAS (all remaining gas).
- Ruled out: the key already unable to sign: its account holds an EIP-7702 delegation, not real code, and has sent 16,957 transactions.
- Ruled out: a direct path for the same act: the owner's direct calls (self-destruct, delegatecall) do not give third parties an ERC-1271 approval; only isValidSignature does.

### Questions

- Which protocol (for example 1inch limit orders, whose router 0x111111125421ca6dc452d289314280a0f8842a65 appears in the code) asks this contract's isValidSignature, and is it still used? The dossier lists no calls in the last 90 days.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
