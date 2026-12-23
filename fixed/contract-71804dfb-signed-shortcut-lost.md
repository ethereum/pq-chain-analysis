---
id: contract-71804dfb-signed-shortcut-lost
format: 2
title: Bot contract's signatures stop if its key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; that key can still act by calling the contract
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x71804dfbd346e9c743350bb3585cd90293be2acb'
  code: bytecode
  code_url: https://etherscan.io/address/0x71804dfbd346e9c743350bb3585cd90293be2acb#code
  copies: 2
  family: 1594211390cdcd09683526c9029e940f
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Act through direct calls from the key instead of signatures before moving the key's account to real code.
evidence_level: bytecode
checks:
- id: signer-const
  bytecode: '0x71804dfbd346e9c743350bb3585cd90293be2acb'
  has: 5afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b21
  says: the precompile is called with all gas and its result is compared with a constant signer address
  for:
  - evidence-1
  - justification
  - what
- id: erc1271-sel
  selector: '0x71804dfbd346e9c743350bb3585cd90293be2acb'
  fn: isValidSignature(bytes32,bytes)
  says: the code answers ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: operator-caller
  bytecode: '0x71804dfbd346e9c743350bb3585cd90293be2acb'
  has: 3373ad7149152a65e6ec97add7b1b1f917dcafcf9b2114
  says: other functions run only when the caller is the signer address itself
  for:
  - whose
- id: no-storage
  code: '0x71804dfbd346e9c743350bb3585cd90293be2acb'
  is: contract
  bytes: 6564
  says: 6,564 bytes of runtime code with no SLOAD or SSTORE opcode
  for:
  - what
- id: signer-7702
  code: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the signer's account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x71804dfbd346e9c743350bb3585cd90293be2acb'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: direct-delegatecall
  bytecode: '0x71804dfbd346e9c743350bb3585cd90293be2acb'
  has: 3373ad7149152a65e6ec97add7b1b1f917dcafcf9b2114610338565b81601719360191826018833760401c6001600160a01b03165af4
  says: CALLER == signer gate followed by a DELEGATECALL to an address taken from calldata (selector 0xc89e4361)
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
  pattern: PQ-17
reviews:
- who: r-71804dfb, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: the signer can do the same act directly through 0xc89e4361 (CALLER == signer, then an
    arbitrary DELEGATECALL), so the pattern is PQ-19 signed-shortcut-lost, not PQ-17; action: no new deployment
    is needed to keep control; the operator acts by the direct call, and redeploys only if it still wants ERC-1271-signed
    orders (the card was edited after this answer)'
- who: reader-24, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified bot contract: isValidSignature recovers with all gas and accepts only a key constant
    in the code (0xad7149152a65e6ec97add7b1b1f917dcafcf9b21, an EIP-7702 delegation today); it stores nothing. The
    same key runs it directly (CALLER == key, then DELEGATECALL), so a migrated key loses only the signed path:
    moved from signer-upgrade-only MEDIUM to signed-shortcut-lost, INFORMATIONAL PQ-19. The refuter''s objection
    (the author had PQ-17 and a redeploy action) is corrected. Stays a candidate (bytecode only).'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares ecrecover with constant 0xad71..9b21, has 1626ba7e, no SLOAD/SSTORE, and a CALLER==signer DELEGATECALL path; signer is a 7702 delegation"
  claims: "e842ea36a51b832ddf89aae2b7d893c663185cb0245888fe61c7c4b6f7fae1f1"
related: []
---

## What happens

This contract approves ERC-1271 signatures only when ECDSA recovers one address written into its code. It stores nothing, so the key cannot change. If its account takes real code, its signatures stop counting and its direct calls still work. It holds no ETH or priced tokens at this block.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x71804dfbd346e9c743350bb3585cd90293be2acb#code) holds the signer address as a constant and the ERC-1271 selector.

## Reviewer notes

### Mechanism

From bytecode (offsets 281-320): isValidSignature (0x1626ba7e) calls the ecrecover precompile with all remaining gas (GAS before STATICCALL to 0x01) and compares the result with the constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21. The runtime has no SLOAD or SSTORE, so no setter or upgrade can replace that constant. Other paths require CALLER == the same constant (offset 686) and then DELEGATECALL; those are direct calls by the key and do not depend on ecrecover. The signer's account holds an EIP-7702 delegation at the block and has nonce 16,957.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: fixed gas: the recovery gets GAS (all remaining), not a constant.
- Ruled out: a setter or upgrade: the runtime has no SLOAD/SSTORE opcode and no proxy slot is set, so the key is fixed in code; the row's old issue signer-upgrade-only is replaced by fixed-signer.
- Ruled out: ERC-1271 fallback for a signer with code: none seen near the recovery; the result is compared only with the constant.

### Questions

- Who calls isValidSignature on this contract (which exchange or settlement), and is it still in use: it had no transaction in the 90 days to the block and holds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
