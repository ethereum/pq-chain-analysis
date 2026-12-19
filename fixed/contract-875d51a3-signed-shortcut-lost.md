---
id: contract-875d51a3-signed-shortcut-lost
format: 2
title: Trading contract's signatures stop counting if its fixed key takes real code
status: candidate
severity: INFORMATIONAL
justification: Its signature check fails once the one key fixed in its code moves to real code; nothing can replace
  that key.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x875d51a3aac910c5f4728e67e060929e4fb0c67a'
  code: bytecode
  code_url: https://etherscan.io/address/0x875d51a3aac910c5f4728e67e060929e4fb0c67a#code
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
- id: recover
  bytecode: '0x875d51a3aac910c5f4728e67e060929e4fb0c67a'
  has: 8252828160808460015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b2181511461011b578152f35b
  says: isValidSignature calls ecrecover with all gas and compares the result with the constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21
  for:
  - action
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0x875d51a3aac910c5f4728e67e060929e4fb0c67a'
  has: 630b135d3f60e11b8152f3
  says: on a match it returns the ERC-1271 approval value 0x1626ba7e
  for:
  - evidence-1
  - what
- id: no-proxy
  storage: '0x875d51a3aac910c5f4728e67e060929e4fb0c67a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - justification
  - what
- id: no-upgrade
  selector: '0x875d51a3aac910c5f4728e67e060929e4fb0c67a'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
  - what
- id: key-delegation
  code: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the signer key's account holds an EIP-7702 delegation, which EIP-8151 still recovers
  for:
  - evidence-2
  - what
- id: operator-gate
  bytecode: '0x875d51a3aac910c5f4728e67e060929e4fb0c67a'
  has: 3373ad7149152a65e6ec97add7b1b1f917dcafcf9b21146102fb56
  says: function 0xc89e4361 checks that the caller is the same constant key
  for:
  - action
  - what
  - whose
- id: delegatecall
  bytecode: '0x875d51a3aac910c5f4728e67e060929e4fb0c67a'
  has: 60401c6001600160a01b03165af4
  says: that function then delegate-calls an address taken from the calldata, so the key runs any code as this contract
  for:
  - action
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-875d51a3, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost (PQ-19): the fixed key 0xad71 still runs the contract by a caller-gated
    direct call; refuter agreed'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: every claim settled by the node's checks: recover+magic pin one constant key, no-proxy/no-upgrade keep it fixed, key-delegation a live 7702 delegation, operator-gate+delegatecall the direct path"
  claims: "ba3cc1d51ac1d40c17c3f1ef3c6f863194219c7c76f7fb1b00352c264ced1423"
related: []
---

## What happens

This contract approves signatures for other contracts by recovering the signer with ECDSA and matching one key in its code. If that key's account takes real code, its signatures stop counting; the key cannot change. An EIP-7702 delegation still works. The key still runs the contract directly.

## Evidence

- The [runtime code](https://etherscan.io/address/0x875d51a3aac910c5f4728e67e060929e4fb0c67a#code) of isValidSignature recovers the signer and returns the approval value only for one address written in the code.
- The [signer's account](https://etherscan.io/address/0xad7149152a65e6ec97add7b1b1f917dcafcf9b21) holds an EIP-7702 delegation, not real code.

## Reviewer notes

### Mechanism

Unverified runtime code (4,778 bytes). The dispatcher sends 0x1626ba7e (isValidSignature(bytes32,bytes)) to 0x87: for a 65-byte or 64-byte signature it builds (hash, v, r, s), rejects a high s, STATICCALLs the ecrecover precompile (address 1) with all gas, and compares the result with the constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21 (PUSH20 at 0xfc); on a match it returns 0x1626ba7e (built as 0x0b135d3f << 1), else a zero word. Selector 0xc89e4361 checks CALLER == the same constant (0x271-0x28b, revert otherwise) and DELEGATECALLs an address taken from the calldata with the rest of the calldata (0x299-0x2a6), so that key controls the contract by direct call without any signature. The other entry points (0x3b50d421, 0xfa461e33, 0x1944799f, and a fallback on a leading 0x02 byte) are swap and callback paths gated on a list of constant caller or tx.origin addresses; they recover nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an upgrade path: the EIP-1967 implementation slot is empty and the code has no upgradeTo; the signer is a PUSH20 constant, so no storage write (even through the operator's delegatecall) can change it.
- Ruled out: a second way to count a signer with code: isValidSignature has only the ecrecover branch, no ERC-1271 call to the signer.
- Ruled out: the row's old root issue (signer replaceable only by an upgrade): there is no upgrade path, so the key is fixed in the code.
- Ruled out: a signed shortcut beside a direct path for the same act: the direct call keeps the operator in control of the contract, but a third party that asks this contract for an ERC-1271 approval cannot be served by a direct call, so the lost act is the signature itself.
- Ruled out: a break with nobody migrating: the recovery STATICCALL forwards all gas (GAS opcode), no fixed amount.

### Questions

- Which protocol asks this contract for ERC-1271 approvals, and is the contract still in use at the block? The row lists no calls in the 90 days to the block, but no check here shows it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
