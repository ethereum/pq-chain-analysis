---
id: contract-7d8e61e5-fixed-signer
format: 2
title: Signature check breaks if its fixed signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Only signatures stop once the key's account takes real code; it still acts by its direct 0x3d006abd
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7d8e61e59b68c787e358404998941cbbef272331'
  label: 'deployed by 1inch: Deployer 5'
  code: bytecode
  code_url: https://etherscan.io/address/0x7d8e61e59b68c787e358404998941cbbef272331#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Deploy a new signer before the key takes real code, if still relied on; the key still acts via 0x3d006abd.
evidence_level: bytecode
checks:
- id: sel-1271
  selector: '0x7d8e61e59b68c787e358404998941cbbef272331'
  fn: isValidSignature(bytes32,bytes)
  says: the code has the ERC-1271 isValidSignature function
  for:
  - what
- id: recover
  bytecode: '0x7d8e61e59b68c787e358404998941cbbef272331'
  has: 60015afa
  says: the code staticcalls the ecrecover precompile (0x01) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: fixed
  bytecode: '0x7d8e61e59b68c787e358404998941cbbef272331'
  has: 7f000000000000000000000000315b47a8c3780434b153667588db4ca628526e2016911614
  says: the code compares the recovered address with the constant 0x315b47a8c3780434b153667588db4ca628526e20
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-eoa
  code: '0x315b47a8c3780434b153667588db4ca628526e20'
  is: empty
  says: the fixed key's account has no code at the block
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7d8e61e59b68c787e358404998941cbbef272331'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: sel-direct
  bytecode: '0x7d8e61e59b68c787e358404998941cbbef272331'
  has: 633d006abd
  says: selector 0x3d006abd is dispatched
  for:
  - action
  - justification
  - notes
  - what
- id: owner-gate-direct
  bytecode: '0x7d8e61e59b68c787e358404998941cbbef272331'
  has: 319273ffffffffffffffffffffffffffffffffffffffff7f000000000000000000000000315b47a8c3780434b153667588db4ca628526e201633036105735781
  says: in 0x3d006abd the caller must be the fixed address (CALLER, not a signature)
  for:
  - action
  - justification
  - notes
  - what
- id: direct-call
  bytecode: '0x7d8e61e59b68c787e358404998941cbbef272331'
  has: 8337810182815203925af1612003613606565b50156103
  says: that function copies call data from calldata and makes a CALL with all gas, reverting on failure
  for:
  - action
  - justification
  - notes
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
- who: r-7d8e61e5, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: the fixed owner keeps a direct path (selector 0x3d006abd, a CALLER-gated batch of arbitrary
    calls), so the ERC-1271 path is a signed shortcut: PQ-19, not PQ-17; action: should say the owner keeps acting
    through its direct owner-only calls; signed ERC-1271 orders need a new deployment; the PQ-17 line ''refuses
    it until the key is replaced'' is wrong here: the key is a constant that nothing can replace (the card was edited
    after this answer)'
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified 1inch-style bot: isValidSignature answers yes only when ecrecover (all gas, 64/65-byte,
    low-s) returns the PUSH32 constant 0x315b…6e20; no proxy, no setter. Moved signer-upgrade-only MEDIUM -> fixed-signer
    INFORMATIONAL PQ-17 (migration notice; key has no code, nonce 21,740; holds no ETH). The refuter argued PQ-19
    since the key keeps 0x3d006abd, a CALLER-gated arbitrary-call batch; resolved by the lead''s ruling for this
    lane''s six bot rows: a resting maker order a counterparty fills is a different act from the operator''s direct
    taker calls (#591), so PQ-17, with the direct path recorded in the mechanism and ruled_out (refuter''s three
    checks added). Reader corrections: justification reworded (no ''replaced'' claim), action added, the direct-path
    question removed as answered.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (0x26c0) compares ecrecover only with PUSH32 0x315b\u20266e20 (0x2747); no other key on that path, signer EOA, no proxy, per bytecode and node checks"
  claims: "c1d7b8a42c334087c9ec7af291fbf9b4a06f600dbce0e9841dc023962583d3a0"
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature recovers to constant 0x315b\u20266e20 (fixed); 0x3d006abd is CALLER-gated on that same constant and CALLs listed targets with calldata (owner-gate-direct, direct-call)"
  claims: "703cde0dfcfdfd19d436367e76b2c29d922c4e1d9c56fa0fdc2b1dff775ecfb4"
related: []
---

## What happens

isValidSignature answers yes only when ECDSA recovers the one key written into its code. If that account takes real code, signatures stop; an EIP-7702 delegation keeps working. The key still moves funds by calling 0x3d006abd directly. It holds no ETH at the block.

## Evidence

- The [bytecode](https://etherscan.io/address/0x7d8e61e59b68c787e358404998941cbbef272331#code) calls the ecrecover precompile and compares the result with 0x315b47a8…6e20.

## Reviewer notes

### Mechanism

Selector 0x1626ba7e (isValidSignature(bytes32,bytes)) jumps to 0x26c0. It accepts 65-byte and 64-byte (EIP-2098) signatures, rejects high s, then STATICCALLs precompile 0x01 with all gas (PUSH1 0x01 GAS STATICCALL at 0x2825). The recovered address is ANDed with a PUSH32 constant 0x315b47a8c3780434b153667588db4ca628526e20 and compared (EQ at 0x276c); on a match it returns 0x1626ba7e, else 0xffffffff. The constant is in the runtime code (ten occurrences), not in storage, and the tool found no proxy slots, no DELEGATECALL and no upgrade selector, so nothing can replace it. At the block 0x315b…6e20 has no code and nonce 21,740. The same key drives 0x3d006abd, a CALLER-gated arbitrary-call batch, by direct call: that remains to the operator after its account takes code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only (the row's old issue): the contract is not a proxy and has no upgrade path, so the key is fixed in the code, not replaceable by an upgrade.
- Ruled out: fixed gas to the precompile: the recovery forwards all remaining gas (GAS before STATICCALL).
- Ruled out: an ERC-1271 fallback for a signer with code: the compare is a plain equality with the recovered address; no call to the signer follows.
- Ruled out: fixed-signer (PQ-17): the key keeps a direct path for the same act (0x3d006abd, an owner-gated arbitrary-call batch that moves or approves the contract's tokens), so only the signed shortcut is lost (PQ-19).

### Questions

- Is this address still in use? It holds no ETH, the study saw no call to it in the last 90 days, and which 1inch flow asks it for isValidSignature (and so whose orders rely on it) needs logs or the team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: moved PQ-17 to PQ-19 by reader-23: the key holder keeps a direct path for the same act (patterns.md, step 3; the lead's correction on #776).
