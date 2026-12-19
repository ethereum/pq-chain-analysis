---
id: contract-9942e9b2-signed-shortcut-lost
format: 2
title: Signed approvals stop if its fixed owner key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the owner's account takes real code; the key is fixed in the code, and the owner can
  still call directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9942e9b206184786cbe84812702d6350edac061d'
  label: 'deployed by 1inch: Deployer 5'
  code: bytecode
  code_url: https://etherscan.io/address/0x9942e9b206184786cbe84812702d6350edac061d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Act through the owner's direct calls, or deploy a contract that asks the owner through ERC-1271, before
  its account takes real code.
evidence_level: bytecode
checks:
- id: owner-eq
  bytecode: '0x9942e9b206184786cbe84812702d6350edac061d'
  has: 73ffffffffffffffffffffffffffffffffffffffff807f000000000000000000000000a3bf91a131fccfecc43999c9ff4612a25a57285916911614610af5575b7fffffffff00000000000000000000000000000000000000000000000000000000905191168152f35b7f1626ba7e
  says: the recovered address is compared with the constant 0xa3bf91a1...; on a match the function returns 0x1626ba7e,
    otherwise zero
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x9942e9b206184786cbe84812702d6350edac061d'
  has: 5f9160809135815282805260015afa50
  says: the signature is recovered by a static call to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: sel
  selector: '0x9942e9b206184786cbe84812702d6350edac061d'
  fn: isValidSignature(bytes32,bytes)
  says: the code dispatches ERC-1271 isValidSignature
  for:
  - notes
- id: direct-owner
  call: '0x9942e9b206184786cbe84812702d6350edac061d'
  data: '0x7856202800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa3bf91a131fccfecc43999c9ff4612a25a572859'
  is: 0x
  says: makeCalls with an empty list succeeds when the owner calls it directly
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: direct-other
  call: '0x9942e9b206184786cbe84812702d6350edac061d'
  data: '0x7856202800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x0a86c02a000000000000000000000000a3bf91a131fccfecc43999c9ff4612a25a572859'
  says: makeCalls reverts for any other caller, naming the owner
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: owner-eoa
  code: '0xa3bf91a131fccfecc43999c9ff4612a25a572859'
  is: empty
  says: the owner is an account without code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0xa3bf91a131fccfecc43999c9ff4612a25a572859'
  min: 14887
  says: the owner key has sent transactions
  for:
  - notes
- id: no-proxy
  storage: '0x9942e9b206184786cbe84812702d6350edac061d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no EIP-1967 implementation is set
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9942e9b206184786cbe84812702d6350edac061d'
  is: '0'
  says: the address holds no ETH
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
- who: r-9942e9b2, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: overbroad; not every external function is owner-gated (isValidSignature answers anyone,
    and other entries too). It should say: makeCalls refuses any caller but that owner, and accepts the owner''s
    (the card was edited after this answer)'
- who: reader-21, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost (PQ-19): the owner still calls makeCalls directly; the refuter''s
    objection to the second Evidence bullet is corrected (it now names makeCalls only)'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Checks settle it: isValidSignature recovers and compares a fixed owner constant; makeCalls takes only that owner; owner is a code-less EOA; lost signed path beside a live direct call fits PQ-19."
  claims: "e4745b0c5ac5889a1217bf152b311d5d7f3615d382f5f1c0cfe63a3f29fe3028"
related: []
---

## What happens

It runs calls and transfers for one owner, and approves an ERC-1271 signature only when ECDSA recovers that owner, a key fixed in its code. If the owner's account takes real code, signatures stop counting (an EIP-7702 delegation still works); the owner can still call it directly. It holds no ETH.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x9942e9b206184786cbe84812702d6350edac061d#code) returns the approval value only when the recovered address equals a constant owner address in the code.
- [makeCalls](https://etherscan.io/address/0x9942e9b206184786cbe84812702d6350edac061d#code) refuses a direct call from any address but that owner, and accepts the owner's.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. isValidSignature(bytes32,bytes) (0x1626ba7e) takes a 65-byte or 64-byte signature, rejects a high s, calls the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL at 0xb58) and compares the result with the owner address pushed as a 32-byte constant (0xaa3), returning 0x1626ba7e on a match and zero otherwise. makeCalls compares CALLER with the same constant and reverts with 0x0a86c02a(owner) otherwise. The runtime code has no SLOAD, SSTORE or DELEGATECALL: the owner cannot be changed and the code cannot be upgraded. The owner 0xa3bf91a1... is an account without code at the block, nonce 14,887.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an upgrade or a setter for the owner: the owner is a constant in the code, the code has no SSTORE, SLOAD or DELEGATECALL, and the EIP-1967 slot is empty, so the old root issue (replaceable by an upgrade) does not fit; it is a fixed signer.
- Ruled out: a fixed gas amount: the precompile gets all remaining gas (5a fa), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: an ERC-1271 path for an owner with code: isValidSignature never calls the owner; it only recovers.
- Ruled out: funds locked: the owner can still call every function directly after moving to real code, since the check is on CALLER; and the address holds no ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
