---
id: contract-7b3b0810-signed-shortcut-lost
format: 2
title: Trading contract drops an owner's signatures once that key takes real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval stops for an owner with real code; both owners still act by direct calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b3b0810f7b565194b86a79ef27d0975473a5f54'
  code: decompiled
  code_url: code/0x17712bf90fc18463f336f17be7be3d7a2f19b1796c7b0738021981576e95cfdc.sol
  copies: 2
  family: ec6e05c1f14fdf2a5a65bd844a5ffd13
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Before moving owner 0x55dc…ce90 or 0x315b…6e20 to real code, sign approvals from the other owner or act
  through the direct calls.
evidence_level: bytecode
checks:
- id: isown
  bytecode: '0x7b3b0810f7b565194b86a79ef27d0975473a5f54'
  has: 5b60007f00000000000000000000000055dcad916750c19c4ec69d65ff0317767b36ce9073ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16148061094757507f000000000000000000000000315b47a8c3780434b153667588db4ca628526e20
  says: the owner test compares an address with two constant owners
  for:
  - action
  - evidence-1
  - justification
  - what
- id: vsig
  bytecode: '0x7b3b0810f7b565194b86a79ef27d0975473a5f54'
  has: 60006102b26102ad858585610dfa565b6108a0565b6102c35763ffffffff60e01b6102cc565b631626ba7e60e01b
  says: isValidSignature returns 0x1626ba7e only when the recovered address passes the owner test
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x7b3b0810f7b565194b86a79ef27d0975473a5f54'
  has: 848152600080526020600060808360015afa
  says: the signature is recovered by the precompile with all remaining gas
  for:
  - justification
  - what
- id: calls
  bytecode: '0x7b3b0810f7b565194b86a79ef27d0975473a5f54'
  has: 0737336108a0565b61076d57
  says: the arbitrary-call function applies the owner test to the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: badsig
  call: '0x7b3b0810f7b565194b86a79ef27d0975473a5f54'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  is: '0xffffffff'
  says: a junk signature gets no approval
  for:
  - what
- id: o1
  code: '0x55dcad916750c19c4ec69d65ff0317767b36ce90'
  is: empty
  says: owner 0x55dc…ce90 has no code
  for:
  - action
  - justification
  - what
- id: o2
  code: '0x315b47a8c3780434b153667588db4ca628526e20'
  is: empty
  says: owner 0x315b…6e20 has no code
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: RefuterB57c, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified trading contract: isValidSignature accepts only the two constant owners, and the same
    owners can approve, make arbitrary calls and sweep directly (CALLER == owner gates every value-moving function),
    so an owner with code loses only the signed approval; it holds dust (stETH, COMP, APE, about $0.005). Moved
    to signed-shortcut-lost (PQ-19), INFORMATIONAL (candidate). Refuter agreed.'
related: []
---

## What happens

isValidSignature says yes only when ECDSA recovers one of two owners fixed in the code, 0x55dc…ce90 or 0x315b…6e20. An owner whose account takes real code stops counting there; an EIP-7702 delegation keeps working. The owners still make any call through the contract directly.

## Evidence

- [Bytecode](https://etherscan.io/address/0x7b3b0810f7b565194b86a79ef27d0975473a5f54#code) compares the recovered address and the caller with the same two constant owners.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. isValidSignature (0x1626ba7e) recovers the 65-byte signature with the precompile forwarding all gas (0xeb5) and passes the result to an owner test at 0x8a0, which compares it with two immutables, 0x55dcad916750c19c4ec69d65ff0317767b36ce90 and 0x315b47a8c3780434b153667588db4ca628526e20; it returns 0x1626ba7e on a match and 0xffffffff otherwise. The same owner test gates the caller in the direct functions: an arbitrary-call function (0x1f3177ba, CALLER test at 0x733 then CALL), token and WETH sweeps (0xe53b2017, 0xc12ea3ca) and approvals (0x7e5465ba). The owners are immutables: no storage key, no proxy, no setter. So an owner whose account takes real code loses only the signed approval; it keeps every act by calling the contract.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path that asks an owner with code: the recovered address is only compared with the constants.
- Ruled out: a lock of what the contract holds: the sweeps and the arbitrary-call function check the caller, not a signature.
- Ruled out: an upgrade or setter for the owners: they are PUSH32 immutables and the contract is no proxy.
- Ruled out: owners already with code: both owners are empty accounts at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
