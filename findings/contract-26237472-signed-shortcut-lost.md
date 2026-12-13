---
id: contract-26237472-signed-shortcut-lost
format: 2
title: Account's signed batches stop for a signer that moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves to real code; the direct call stays open and the owner can change signers.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x262374724e6b2ca3b74befeb1e3ffc6828b2cf67'
  code: bytecode
  code_url: https://etherscan.io/address/0x262374724e6b2ca3b74befeb1e3ffc6828b2cf67#code
  proxy_of: '0x22833842e0454100e35bd8e9b2648ff6d9476d52'
  copies: 1
  upgradeable: 'yes'
  admin: '0x34b897f63db00a00e9aba551b0c7ec97e811f93e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before a signer moves to real code, send its batches by direct call or have the owner allow a new signer
  key.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x262374724e6b2ca3b74befeb1e3ffc6828b2cf67'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x22833842e0454100e35bd8e9b2648ff6d9476d52'
  says: the proxy runs the implementation whose code the bytecode checks read
  for:
  - evidence-1
  - evidence-2
  - what
- id: signedsel
  selector: '0x22833842e0454100e35bd8e9b2648ff6d9476d52'
  fn: executeSignedOperation(((uint256,address,uint256,(address,uint256,bytes)[]),bytes))
  says: the code has the signed entry point
  for:
  - what
- id: tryrecover
  bytecode: '0x22833842e0454100e35bd8e9b2648ff6d9476d52'
  has: 6122c9565b611d3b611d3082516115c0565b60208301519061273456
  says: the signed routine validates the operation, hashes it and calls the 65-byte ECDSA recovery
  for:
  - what
- id: recover
  bytecode: '0x22833842e0454100e35bd8e9b2648ff6d9476d52'
  has: 60015afa
  says: the recovery is a call to precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: signer
  bytecode: '0x22833842e0454100e35bd8e9b2648ff6d9476d52'
  has: 7f9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300546001600160a01b031690565b6001600160a01b03821614908115611da957501590565b6113f7576118559051612465565b6110329150611dea906001600160a01b03166000527f19919263b6ce2b6db0bedaf662bc7dd3a82815473e208cb409fe9db6c2e59f0060205260406000209056
  says: the recovered address must equal the owner slot or be set in the allowed-signer mapping before the batch
    runs
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x22833842e0454100e35bd8e9b2648ff6d9476d52'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no1271s
  bytecode: '0x22833842e0454100e35bd8e9b2648ff6d9476d52'
  has: 0b135d3f
  absent: true
  says: the code has no shifted ERC-1271 selector either
  for:
  - evidence-1
  - what
- id: directsel
  selector: '0x22833842e0454100e35bd8e9b2648ff6d9476d52'
  fn: executeOperation((uint256,address,uint256,(address,uint256,bytes)[]))
  says: the code has the direct entry point
  for:
  - evidence-2
  - what
- id: direct
  bytecode: '0x22833842e0454100e35bd8e9b2648ff6d9476d52'
  has: 7f9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300541633148015610e04575b15610dd65761001990612465565b7f4c14f64c000000000000000000000000000000000000000000000000000000006000523360045260246000fd5b50336000527f19919263b6ce2b6db0bedaf662bc7dd3a82815473e208cb409fe9db6c2e59f0060205260ff60406000205416
  says: the direct call runs the same batch routine when the caller is the owner or an allowed signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsigner
  bytecode: '0x22833842e0454100e35bd8e9b2648ff6d9476d52'
  has: 6112c7611a27565b6001600160a01b0381169283156113f75760008481527f19919263b6ce2b6db0bedaf662bc7dd3a82815473e208cb409fe9db6c2e59f0060205260409020
  says: setSignerAllowed first runs the owner check, then reads the allowed-signer mapping
  for:
  - action
  - evidence-3
  - justification
- id: setstore
  bytecode: '0x22833842e0454100e35bd8e9b2648ff6d9476d52'
  has: 5b9060ff7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff008354169115151617905556
  says: setSignerAllowed writes the given true or false into the mapping
  for:
  - evidence-3
- id: onlyowner
  bytecode: '0x22833842e0454100e35bd8e9b2648ff6d9476d52'
  has: 5b6001600160a01b037f9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c19930054163303611a5a5756
  says: the owner check compares the caller with the owner slot
  for:
  - action
  - evidence-3
- id: owner
  call: '0x262374724e6b2ca3b74befeb1e3ffc6828b2cf67'
  fn: owner()(address)
  is: '0x34b897f63db00a00e9aba551b0c7ec97e811f93e'
  says: the owner that can allow or remove signers
  for:
  - action
  - evidence-3
  - justification
- id: ownercode
  code: '0x34b897f63db00a00e9aba551b0c7ec97e811f93e'
  is: contract
  says: the owner is a contract
  for:
  - evidence-3
- id: allowed
  call: '0x262374724e6b2ca3b74befeb1e3ffc6828b2cf67'
  fn: getSignerAllowed(address)(bool)
  args:
  - '0xb7d2720c7e867496c9b095cbd596f03117e1512f'
  is: true
  says: this key is an allowed signer
  for:
  - evidence-3
  - what
- id: signercode
  code: '0xb7d2720c7e867496c9b095cbd596f03117e1512f'
  is: empty
  says: the allowed signer's account has no code, so its ECDSA signatures are accepted today
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r7-26237472, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost: bytecode PQ-19 candidate (signed batches ECDSA-only, direct call
    stays open). The removal recipe declined to set it aside; the refuter agreed and the card check accepted.'
- who: "reader-75"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show signed and direct entry points both jump to batch routine 0x2465 after an owner/allowed-signer test, no ERC-1271; allowed signer has no code; owner gates setSignerAllowed"
  claims: "d893ee25861d3e5391814cf3f65b7ef5ca96166940faa3553e24460b55494231"
related: []
---

## What happens

This account runs call batches signed with ECDSA by its owner or a signer the owner allows. A signer whose account takes real code can no longer sign; an EIP-7702 delegation keeps working. It can still send the batch by a direct call. An allowed signer has no code, so the signed path is live.

## Evidence

- [The account's code](https://etherscan.io/address/0x22833842e0454100e35bd8e9b2648ff6d9476d52#code) recovers the signer with ECDSA, accepts the owner or an allowed signer, and never asks ERC-1271.
- [Its direct call](https://etherscan.io/address/0x22833842e0454100e35bd8e9b2648ff6d9476d52#code) runs the same batch when the owner or an allowed signer sends it.
- [An allowed signer](https://etherscan.io/address/0xb7d2720c7e867496c9b095cbd596f03117e1512f) has no code; the owner, a contract, can allow or remove signers.

## Reviewer notes

### Mechanism

The proxy runs implementation 0x2283…6d52 (unverified; read from its runtime code). executeSignedOperation (0xbfd5b310, open to any caller) and onReport (0x805f2132, only from the stored entry point) both reach one routine: it checks the operation (account is this address, 1 to 50 calls, id not used, deadline 0 or not passed), hashes it with EIP-712, recovers a 65-byte signature with OpenZeppelin-style tryRecover (precompile 0x01 with all gas), and runs the batch only if the recovered address is owner() or signerAllowed[recovered]. executeOperation (0xa1964390) applies the same operation checks and runs the same batch when msg.sender is owner() or signerAllowed[msg.sender]. setSignerAllowed(address,bool) and configure(bytes) are onlyOwner and write signerAllowed; transferOwnership and upgradeToAndCall are onlyOwner too. No pause, phase or cap guards the path; the per-operation guards are arguments the signer chooses.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor its shifted form 0x0b135d3f is in the runtime code, and the signed routine has no extcodesize branch.
- Ruled out: a fixed gas amount on the recovery: the precompile call forwards all gas (PUSH1 0x01 GAS STATICCALL), so nothing breaks at activation.
- Ruled out: PQ-17: the same signer can run the same batch by calling executeOperation directly, so a migrated signer keeps the act and loses only the signed relay.

### Questions

- Whose money it is: no check shows it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
