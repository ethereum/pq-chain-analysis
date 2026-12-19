---
id: contract-c650af9d-fixed-signer
format: 2
title: Contract signing keys fixed in code stop working if they move to real code
status: candidate
severity: INFORMATIONAL
justification: A key whose account takes real code no longer signs for the contract, and nothing can replace the
  three keys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc650af9dc25d1fae33842c7c575ce1a0bb310941'
  code: bytecode
  code_url: https://etherscan.io/address/0xc650af9dc25d1fae33842c7c575ce1a0bb310941#code
  copies: 4
  family: 6b6472daead3e859159d99072c4e7a51
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the three keys off real code (a plain account or an EIP-7702 delegation), or deploy a contract with
  new keys before one migrates.
evidence_level: bytecode
checks:
- id: sel1271
  selector: '0xc650af9dc25d1fae33842c7c575ce1a0bb310941'
  fn: isValidSignature(bytes32,bytes)
  says: the code dispatches ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: k8e
  bytecode: '0xc650af9dc25d1fae33842c7c575ce1a0bb310941'
  has: 5b16817f0000000000000000000000008e097e5e0493de033270a01b324caf31f464dc6716811491821561222a575b82156121fe57
  says: the recovered address is compared with the constant 0x8e097e5e...
  for:
  - action
  - evidence-1
  - justification
  - what
- id: kd8
  bytecode: '0xc650af9dc25d1fae33842c7c575ce1a0bb310941'
  has: 7f000000000000000000000000d83a76978d4efb10526d9d30aff30eb2474e84a281168214925061
  says: the recovered address is compared with the constant 0xd83a7697...
  for:
  - action
  - evidence-1
  - justification
  - what
- id: k18
  bytecode: '0xc650af9dc25d1fae33842c7c575ce1a0bb310941'
  has: 5b7f00000000000000000000000018f8940a3272351ae4ef39e4d3bc69c11f97ba4b161490508480
  says: the recovered address is compared with the constant 0x18f8940a...
  for:
  - action
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0xc650af9dc25d1fae33842c7c575ce1a0bb310941'
  has: 5b7f1626ba7e0000000000000000000000000000000000000000000000000000000091506121ad56
  says: a match returns the ERC-1271 magic value
  for:
  - what
- id: ecrec
  bytecode: '0xc650af9dc25d1fae33842c7c575ce1a0bb310941'
  has: 5b6020929350816080915f935282805260015afa
  says: the signer is recovered by a STATICCALL to precompile 0x01 with all remaining gas
  for:
  - justification
  - what
- id: slot1967
  storage: '0xc650af9dc25d1fae33842c7c575ce1a0bb310941'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no EIP-1967 implementation is set
  for:
  - action
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc650af9dc25d1fae33842c7c575ce1a0bb310941'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: c8e
  code: '0x8e097e5e0493de033270a01b324caf31f464dc67'
  is: empty
  says: the first key has no code
  for:
  - action
- id: cd8
  code: '0xd83a76978d4efb10526d9d30aff30eb2474e84a2'
  is: empty
  says: the second key has no code
  for:
  - action
- id: c18
  code: '0x18f8940a3272351ae4ef39e4d3bc69c11f97ba4b'
  is: empty
  says: the third key has no code
  for:
  - action
- id: n8e
  nonce: '0x8e097e5e0493de033270a01b324caf31f464dc67'
  min: 1
  says: the first key has sent transactions
  for:
  - notes
- id: nd8
  nonce: '0xd83a76978d4efb10526d9d30aff30eb2474e84a2'
  min: 1
  says: the second key has sent transactions
  for:
  - notes
- id: n18
  nonce: '0x18f8940a3272351ae4ef39e4d3bc69c11f97ba4b'
  min: 1
  says: the third key has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-c650af9d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty, but a notice must say what to do first; it should read e.g. ''Keep the three signing
    keys off real code (EOA or EIP-7702), or deploy a new contract with new keys before any key migrates.'' (the
    card was edited after this answer)'
- who: reader-21, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to fixed-signer (PQ-17, INFORMATIONAL): three keys are constants in non-upgradeable code;
    the refuter''s objection (empty action) is corrected with the action it proposed'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: PQ-17 fits: isValidSignature recovers via precompile 0x01 and compares with three PUSH32 constants (k8e/kd8/k18, magic, ecrec); no upgrade path (slot1967), keys code-less and live"
  claims: "0a6d1fd83b6f5e0c389dd5fa776705d71ebd6a3757bbe167365f497f8f6e1989"
related: []
---

## What happens

The contract answers ERC-1271 checks: it accepts a signature when ECDSA recovers one of three addresses held as constants in its code. A key whose account takes real code stops counting; an EIP-7702 delegation keeps working. It holds no ETH at the block.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xc650af9dc25d1fae33842c7c575ce1a0bb310941#code) (unverified bytecode) recovers the signer and compares it with three addresses written into the code.

## Reviewer notes

### Mechanism

Selector 0x1626ba7e jumps to 0x20cd. If the caller is the 1inch router 0x111111125421ca6dc452d289314280a0f8842a65, the hash is first re-hashed with this contract's address (0x2256-0x2290); otherwise it is used as given. The routine at 0x34f5 takes a 65- or 64-byte signature, rejects high s, and calls precompile 0x01 with all remaining gas (0x354c-0x355f). The recovered address is compared for equality with 0x8e097e5e..., then 0xd83a7697..., then 0x18f8940a... (0x2171-0x2252); any match returns 0x1626ba7e, otherwise 0. The three addresses are PUSH32 constants (immutables) in the runtime code. All three are accounts without code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a fixed gas amount: the recovery forwards GAS to the precompile (0x355e-0x355f).
- Ruled out: an ERC-1271 or code-size branch for a key with code: the check is a plain equality with the three constants.
- Ruled out: a proxy or upgrade path: the EIP-1967 implementation slot is empty and the scaffold found no DELEGATECALL opcode or upgrade selector.
- Ruled out: a key already with code or unset: all three keys have no code and have sent transactions.

### Questions

- Who holds the three keys (0x8e097e5e0493de033270a01b324caf31f464dc67, 0xd83a76978d4efb10526d9d30aff30eb2474e84a2, 0x18f8940a3272351ae4ef39e4d3bc69c11f97ba4b), and does anything still rely on this contract's ERC-1271 answer (open 1inch orders with this contract as maker)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
