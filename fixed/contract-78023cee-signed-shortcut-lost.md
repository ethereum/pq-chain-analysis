---
id: contract-78023cee-signed-shortcut-lost
format: 2
title: Contract stops approving signatures if its fixed key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the key's account takes real code; the key is written into the code, so only a new deployment
  replaces it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x78023ceec3e8a24fe9da106f71b04e46973e4456'
  code: bytecode
  code_url: https://etherscan.io/address/0x78023ceec3e8a24fe9da106f71b04e46973e4456#code
  copies: 1
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Act through the key's direct call, or deploy a contract that asks it through ERC-1271, before the key's
  account takes real code.
evidence_level: bytecode
checks:
- id: sel1271
  bytecode: '0x78023ceec3e8a24fe9da106f71b04e46973e4456'
  has: 631626ba7e811461038757
  says: the dispatcher routes isValidSignature(bytes32,bytes) (0x1626ba7e) to offset 0x387
  for:
  - evidence-1
  - what
- id: rec65
  bytecode: '0x78023ceec3e8a24fe9da106f71b04e46973e4456'
  has: 808460015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b21865114
  says: the 65-byte branch calls the ecrecover precompile with all gas and compares the result with the constant
    key 0xad71...9b21
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec64
  bytecode: '0x78023ceec3e8a24fe9da106f71b04e46973e4456'
  has: 808560015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b21875114
  says: the 64-byte branch does the same recovery and comparison with the same constant key
  for:
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0x78023ceec3e8a24fe9da106f71b04e46973e4456'
  has: 630b135d3f60e11b8252602082f3
  says: on a match it returns 0x0b135d3f shifted left by one bit, the ERC-1271 magic value 0x1626ba7e
  for:
  - evidence-1
  - what
- id: noproxy
  storage: '0x78023ceec3e8a24fe9da106f71b04e46973e4456'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the EIP-1967 implementation slot is empty: the address runs its own code, in which the key is a constant'
  for:
  - justification
  - what
- id: kill
  bytecode: '0x78023ceec3e8a24fe9da106f71b04e46973e4456'
  has: 5b6101013373ad7149152a65e6ec97add7b1b1f917dcafcf9b21146104c6565b33ff
  says: only the key's address can call the SELFDESTRUCT function, which sends the balance to that caller
  for:
  - whose
- id: dcall
  bytecode: '0x78023ceec3e8a24fe9da106f71b04e46973e4456'
  has: 5b6101ec3373ad7149152a65e6ec97add7b1b1f917dcafcf9b21146104c6565b60171936018060188537838482868660401c6001600160a01b03165af4
  says: only the key's address can call the function that delegate-calls an address given in calldata
  for:
  - action
  - what
  - whose
- id: keydeleg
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
  says: 'the key''s account has sent 16,957 transactions: it is a live key'
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x78023ceec3e8a24fe9da106f71b04e46973e4456'
  is: '0'
  says: the contract holds no ETH at the block
  for:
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
- who: r-78023cee, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost (PQ-19): the fixed key still calls the caller-gated delegatecall directly;
    refuter agreed'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: All checks ok: isValidSignature recovers only the fixed key (rec65/rec64/magic), the key is a live 7702 delegation (keydeleg), and its direct calls remain (kill/dcall) \u2014 PQ-19 fits."
  claims: "c91f2c0ad6bdd7fd3431df785bbc1ec081764d3da00510f684a7f68d9e2cf85b"
related: []
---

## What happens

This contract approves a hash (ERC-1271) only when an ECDSA signature recovers one key written into its code. If that key's account takes real code, approvals fail; the key can still act here by direct call, and its EIP-7702 delegation keeps working. It holds no ETH at the block.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x78023ceec3e8a24fe9da106f71b04e46973e4456#code) recovers the signature with ecrecover and approves only for one key fixed in the code.
- [The key's account](https://etherscan.io/address/0xad7149152a65e6ec97add7b1b1f917dcafcf9b21) holds an EIP-7702 delegation, not real code, at the block.

## Reviewer notes

### Mechanism

Unverified bytecode. The dispatcher sends selector 0x1626ba7e (isValidSignature(bytes32,bytes)) to offset 0x387. A 65-byte signature (offset 0x3a5) or a 64-byte compact one (offset 0x424) is checked for low s, passed with the hash to the ecrecover precompile with all remaining gas (STATICCALL to 0x01 at 0x3f1 and 0x483), and the result is compared with the constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21; on a match it returns 0x1626ba7e, otherwise it returns a non-magic word. The same constant is the only caller allowed to call 0x83197ef0 (SELFDESTRUCT to the caller, offset 0xe2) and 0xc89e4361 (DELEGATECALL to an address taken from calldata, offset 0x1cd), so the key holder is the operator and its own funds are at stake. The key is a PUSH20 in the runtime code and the address is not a proxy, so no function can change it; a delegatecall can change storage but not code, and SELFDESTRUCT no longer removes code of a contract created in an earlier transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a key with code: isValidSignature has only the two ecrecover branches (offsets 0x3a5 and 0x424).
- Ruled out: an upgrade or setter for the key: the key is a constant in the runtime code, the EIP-1967 implementation slot is empty and the dispatcher has no setter; the row's old issue (replaceable only by an upgrade) does not fit, so the issue is the fixed signer.
- Ruled out: a break with nobody migrating: both recoveries forward all remaining gas (GAS before STATICCALL), so no fixed gas amount is involved.
- Ruled out: a direct path for the key holder: its direct calls (the caller-gated delegatecall and selfdestruct) take no signature and keep working; whether a protocol that asks this contract for ERC-1271 approval offers the same act by direct call depends on that protocol, which only logs would show.

### Questions

- Is this contract still in use? Nothing in the dossier shows a call to it in the 90 days to the block, and which protocol asks it for ERC-1271 approval needs its logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
