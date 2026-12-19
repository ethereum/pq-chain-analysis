---
id: contract-0eb1cfa2-signed-shortcut-lost
format: 2
title: Account signers lose signed operations if they move to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a signer's account takes real code, and that signer can still run operations
  by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0eb1cfa22b5a0e4093b0325de0de23481de1c0a3'
  code: bytecode
  code_url: https://etherscan.io/address/0x0eb1cfa22b5a0e4093b0325de0de23481de1c0a3#code
  proxy_of: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc3ca92ca4b24164e0a2b6a7c9b362ec25379679e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before an allowed signer's account takes real code, add a signer without real code for relayed operations,
  or call executeOperation.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x0eb1cfa22b5a0e4093b0325de0de23481de1c0a3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ba53172b83e62c9fc0157ec96223d397776a1a31'
  says: the proxy runs the code at 0xba53172b
  for:
  - evidence-1
  - evidence-2
  - what
- id: owner
  call: '0x0eb1cfa22b5a0e4093b0325de0de23481de1c0a3'
  fn: owner()(address)
  args: []
  is: '0xc3ca92ca4b24164e0a2b6a7c9b362ec25379679e'
  says: the account's owner at the block, who can set signers and the entry point
  for:
  - action
  - what
- id: owner-code
  code: '0xc3ca92ca4b24164e0a2b6a7c9b362ec25379679e'
  is: empty
  says: the owner is an account with no code at the block, so it signs with a key
  for:
  - what
- id: signer
  call: '0x0eb1cfa22b5a0e4093b0325de0de23481de1c0a3'
  fn: getSignerAllowed(address)(bool)
  args:
  - '0xecf4df624ad0afb444ce95270fd2c39c453f8cc0'
  is: true
  says: 0xecf4df62 is an allowed signer at the block
  for:
  - what
- id: signer-code
  code: '0xecf4df624ad0afb444ce95270fd2c39c453f8cc0'
  is: empty
  says: the allowed signer has no code at the block, so its ECDSA signatures count today
  for:
  - what
- id: entry
  call: '0x0eb1cfa22b5a0e4093b0325de0de23481de1c0a3'
  fn: getEntryPoint()(address)
  args: []
  is: '0x4d5bb7f9e3f9d10f52ce8fb552cbff567f2c1463'
  says: an entry point is set that can deliver signed operations through onReport
  for:
  - what
- id: used
  logs: '0x0eb1cfa22b5a0e4093b0325de0de23481de1c0a3'
  topic: '0x0e71fde518036742a4c067068719d7f9e26519ea3aef1213ae9098439bbb38de'
  from: 25697438
  to: 25698437
  min: 3
  says: the account emitted OperationExecuted at least three times in the 1,000 blocks after its setup
  for:
  - what
- id: sel-signed
  selector: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  fn: executeSignedOperation(((uint256,address,uint256,(address,uint256,bytes)[]),bytes))
  says: the code has executeSignedOperation
  for:
  - evidence-1
  - what
- id: sel-execop
  selector: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  fn: executeOperation((uint256,address,uint256,(address,uint256,bytes)[]))
  says: the code has executeOperation
  for:
  - action
  - evidence-2
  - what
- id: sel-no1271
  selector: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: signed-body
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 5b611d2381516122c9565b611d3b611d3082516115c0565b60208301519061273456
  says: the signed path validates the operation, hashes it and recovers the signer from the signature
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 60015afa
  says: the recovery calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: signed-owner
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 7f9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300546001600160a01b031690565b6001600160a01b03821614908115611da957501590565b6113f757611855905161246556
  says: the recovered address must equal the owner, or else be an allowed signer, before the operation runs
  for:
  - evidence-1
  - justification
  - what
- id: signed-map
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 5b6110329150611dea906001600160a01b03166000527f19919263b6ce2b6db0bedaf662bc7dd3a82815473e208cb409fe9db6c2e59f00602052604060002090565b5460ff169056
  says: the recovered address is looked up in the allowed-signer mapping
  for:
  - evidence-1
  - justification
  - what
- id: exec-body
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 610d8b36610616565b610d94816122c9565b
  says: executeOperation runs the same operation validation as the signed path
  for:
  - evidence-2
  - what
- id: direct-owner
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 7f9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300541633148015
  says: executeOperation accepts the owner as caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-map
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 336000527f19919263b6ce2b6db0bedaf662bc7dd3a82815473e208cb409fe9db6c2e59f0060205260ff60406000205416
  says: executeOperation also accepts an allowed signer as caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onreport
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 7f78159b6b7bbe5b8629f9ee63817cdf2a21df99db55ddaec4c93f2086f44b61005416330361097f5781610b2191610019930190610e9a565b611d1956
  says: onReport accepts only the stored entry point and runs the same signed path
  for:
  - what
- id: set-signer
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 6112c7611a2756
  says: setSignerAllowed first runs the owner check
  for:
  - action
- id: only-owner
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 5b6001600160a01b037f9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c19930054163303611a5a5756
  says: the owner check reverts unless the caller is the owner
  for:
  - action
- id: no1271
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent
  for:
  - evidence-1
  - what
- id: no1271-shifted
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 0b135d3f
  absent: true
  says: the ERC-1271 selector shifted right one bit is absent too
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0eb1cfa2, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-75, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Smart account proxy over unverified implementation 0xba53172b (bytecode evidence, candidate): signed
    requests recover the signer with ecrecover and accept only the owner or an allowed signer, no ERC-1271 path,
    while the same request runs for them by a direct call, so the issue is signed-shortcut-lost (PQ-19), INFORMATIONAL,
    not rotate-signer-before-migrating. Live at block 26438999: an allowed signer without code is set. whose left
    as a question. Corrections: claims of use and signer counts not backed by a check were dropped. Refuter agreed;
    card check accepted.'
- who: "reader-75"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ECDSA recovery against owner or signer map with no ERC-1271, and executeOperation's caller check on both; signer and entry point set at the block, so the path is live"
  claims: "6f8bff74196f6359d5b0ff97803a898e4210f37e786adb4ae8e2ee6a4243070d"
related: []
---

## What happens

This smart account runs operations that its owner or an allowed signer signs with ECDSA or calls directly. At the block an allowed signer and an entry point are set, so the signed path is live. A signer whose account takes real code loses the signed path; an EIP-7702 delegation keeps working.

## Evidence

- [executeSignedOperation](https://etherscan.io/address/0xba53172b83e62c9fc0157ec96223d397776a1a31#code) recovers the signer with ECDSA and accepts the owner or an allowed signer; no ERC-1271 call.
- [executeOperation](https://etherscan.io/address/0xba53172b83e62c9fc0157ec96223d397776a1a31#code) runs the same operation when the owner or an allowed signer calls it directly.

## Reviewer notes

### Mechanism

The proxy runs unverified code at 0xba53172b (EIP-1967 slot). executeSignedOperation (0xbfd5b310, body at 0x1d19) validates the operation (0x22c9: op.account must be this address, 1 to 50 calls, operation id not used before, deadline 0 or not passed), hashes it with EIP-712, recovers the signer with OpenZeppelin-style tryRecover (65-byte signature, low-s check, ecrecover with all gas at 0x2ceb), and accepts it when it equals owner() (ERC-7201 slot 0x9016...9300) or signerAllowed[recovered] is true (mapping at 0x1991...9f00); else it reverts 0x815e1d64. It then marks the id used and runs the calls under a reentrancy guard. onReport (0x805f2132) accepts calls only from the stored entry point (slot 0x7815...6100) and runs the same signed path on the decoded report. executeOperation (0xa1964390) runs the same validation and execution when msg.sender is the owner or an allowed signer, with no signature. setSignerAllowed and setEntryPoint are onlyOwner (0x1a27); upgradeToAndCall is present (UUPS).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for signers with code: neither 0x1626ba7e, its one-bit-shifted form 0x0b135d3f nor legacy 0x20c13b0b appears in the code.
- Ruled out: fixed gas: the recovery staticcall forwards all gas (PUSH1 1, GAS, STATICCALL), so no fixed-gas issue.
- Ruled out: a stored-key notice: the recovered signer can do the same act by calling executeOperation from its own account, so the signed path is a shortcut beside a direct one.
- Ruled out: a fault-proof or voucher recheck: the signature is checked in the same call that uses it.
- Ruled out: the implementation 0xba53172b is its own row; this card is the proxy users call, read through the proxy.

### Questions

- Whose money it is: no check shows it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
