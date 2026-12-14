---
id: contract-455d7c9a-signed-shortcut-lost
format: 2
title: Smart account signers lose signed batches once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A signer that moves to real code loses only its signed path; its direct call and the owner's rotation
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x455d7c9a76e3fe5d211f6de497628b98b4e8a9e2'
  code: bytecode
  code_url: https://etherscan.io/address/0x455d7c9a76e3fe5d211f6de497628b98b4e8a9e2#code
  proxy_of: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  copies: 1
  upgradeable: 'yes'
  admin: '0x34b897f63db00a00e9aba551b0c7ec97e811f93e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Enable a new signer, or send batches by direct call, before an enabled signer moves its account to real
  code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x455d7c9a76e3fe5d211f6de497628b98b4e8a9e2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ba53172b83e62c9fc0157ec96223d397776a1a31'
  says: the proxy's EIP-1967 implementation slot points at the unverified smart-account code
  for:
  - evidence-3
- id: recover
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas; it is the code's only call to
    address 1
  for:
  - evidence-1
  - what
- id: opsig
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 5b611d2381516122c9565b611d3b611d3082516115c0565b60208301519061273456
  says: the signed path validates the operation, hashes it as EIP-712 typed data and recovers the signer from the
    signature with ECDSA
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 7f4f7065726174696f6e2875696e743235362069642c616464726573732061636382527f6f756e742c75696e7432353620646561646c696e652c5472616e73616374696f60408201527f6e5b5d207472616e73616374696f6e7329000000000000000000000000000000
  says: 'the signed message is Operation(uint256 id,address account,uint256 deadline,Transaction[] transactions):
    a batch of calls'
  for:
  - what
- id: owner-or-signer
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 7f9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300546001600160a01b031690565b6001600160a01b03821614
  says: the recovered address is compared with the owner stored in OpenZeppelin's Ownable slot
  for:
  - evidence-1
  - what
- id: signer-lookup
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 5b6110329150611dea906001600160a01b03166000527f19919263b6ce2b6db0bedaf662bc7dd3a82815473e208cb409fe9db6c2e59f00602052604060002090565b5460ff169056
  says: otherwise the recovered address must be marked true in the signer mapping; neither match reverts
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, in either compiled form
  for:
  - evidence-1
  - justification
  - what
- id: no1271-shifted
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector shifted right one bit
  for:
  - evidence-1
  - what
- id: direct
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 5b610d94816122c9565b6001600160a01b037f9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300541633148015610e04575b15610dd6576100199061246556
  says: a second entry validates the same operation and runs it when the caller is the owner (or, at 0x0e04, an
    enabled signer), with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-sel
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 63a1964390
  says: that direct entry is selector 0xa1964390 in the dispatcher
  for:
  - evidence-2
  - what
- id: relay-entry
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 5b346102325760006020600319360112610fad576004359067ffffffffffffffff8211610fad5760406003198336030112610fad5760405190610f548261043a565b826004013567ffffffffffffffff8111610fb057610f7890600436918601016104f4565b825260248301359067ffffffffffffffff8211610fad5750610019926004610fa392369201016104ad565b6020820152611d1956
  says: entry 0xbfd5b310 decodes an operation and signature and jumps to the signed path, with no CALLER opcode
    in it
  for:
  - notes
- id: on-report
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 7f78159b6b7bbe5b8629f9ee63817cdf2a21df99db55ddaec4c93f2086f44b61005416330361097f5781610b2191610019930190610e9a565b611d1956
  says: onReport(bytes,bytes) accepts only the stored forwarder as caller and sends the decoded report to the signed
    path
  for:
  - notes
- id: set-signer
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 6112c7611a27565b6001600160a01b0381169283156113f75760008481527f19919263b6ce2b6db0bedaf662bc7dd3a82815473e208cb409fe9db6c2e59f00602052604090205460ff161515146113bc57816113a57f
  says: the (address,bool) setter (selector 0xe62b7743) first runs the owner check, then writes the signer mapping
    and logs SignerSet
  for:
  - action
  - evidence-2
  - justification
- id: check-owner
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 7f9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c19930054163303611a5a57
  says: the owner check reverts unless the caller is the stored owner
  for:
  - action
  - evidence-2
  - justification
- id: validate
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 5b60208101516001600160a01b0316308103612419575060608101805151156123ea575151603281116123b3575061232a81516000527f78159b6b7bbe5b8629f9ee63817cdf2a21df99db55ddaec4c93f2086f44b6101602052604060002090565b54612385576040810151908115158061237c575b61234657505056
  says: 'both paths require: account is this address, 1 to 50 calls, an unused id, and a deadline of zero or not
    passed'
  for:
  - notes
- id: domain-name
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 7f434c4c536d6172744163636f756e740000000000000000000000000000000000
  says: the EIP-712 domain name string is CLLSmartAccount
  for:
  - notes
- id: owner
  call: '0x455d7c9a76e3fe5d211f6de497628b98b4e8a9e2'
  fn: owner()(address)
  is: '0x34b897f63db00a00e9aba551b0c7ec97e811f93e'
  says: the account's owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x34b897f63db00a00e9aba551b0c7ec97e811f93e'
  is: contract
  says: the owner is a contract (8,422 bytes), so it signs nothing with ECDSA and acts by direct calls
  bytes: 8422
  for:
  - evidence-2
  - justification
- id: signer-on
  call: '0x455d7c9a76e3fe5d211f6de497628b98b4e8a9e2'
  data: '0x114a8819000000000000000000000000b7d2720c7e867496c9b095cbd596f03117e1512f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: signer 0xb7d2720c7e867496c9b095cbd596f03117e1512f is enabled at the block
  for:
  - evidence-3
- id: signer-code
  code: '0xb7d2720c7e867496c9b095cbd596f03117e1512f'
  is: empty
  says: the enabled signer's account has no code at the block
  for:
  - evidence-3
- id: used
  logs: '0x455d7c9a76e3fe5d211f6de497628b98b4e8a9e2'
  topic: '0x0e71fde518036742a4c067068719d7f9e26519ea3aef1213ae9098439bbb38de'
  from: 26400000
  to: 26400999
  min: 1
  says: the account logged executed operations (OperationExecuted) in blocks 26,400,000 to 26,400,999, the first
    in block 26,400,308
  for:
  - evidence-3
- id: owner-timelock
  bytecode: '0x34b897f63db00a00e9aba551b0c7ec97e811f93e'
  has: 5242414354696d656c6f636b3a
  says: 'the owner''s code carries ''RBACTimelock:'' revert strings: a role-based timelock'
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-455d7c9a, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Smart account proxy over unverified implementation 0xba53172b (bytecode evidence, candidate): signed
    batches recover the signer with ecrecover and accept only the owner or an enabled signer, no ERC-1271 path,
    while 0xa1964390 runs the same batch for them directly, so the issue is signed-shortcut-lost (PQ-19), INFORMATIONAL,
    not rotate-signer-before-migrating. Live: an enabled signer without code exists at block 26438999. The owner
    is a timelock contract, which only sets signers. whose left as a question. Refuter agreed; card check accepted.'
- who: "reader-75"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode settles it: 0xbfd5b310 reaches ecrecover (owner or signers mapping, no 1271); 0xa1964390 runs the same validated batch for caller owner or signers[caller]."
  claims: "0bf14c6f947775e6304de140da104eb272aea0eb9d442f1dfd17e42827b5a7f4"
related: []
---

## What happens

This smart account runs batches of calls signed with ECDSA by an enabled signer or its owner, and asks no ERC-1271. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. That signer can still run the same batch by calling the account directly.

## Evidence

- [Its code](https://etherscan.io/address/0xba53172b83e62c9fc0157ec96223d397776a1a31#code) accepts a signed batch only when ecrecover returns the owner or an enabled signer; it has no ERC-1271 call.
- [Its code](https://etherscan.io/address/0xba53172b83e62c9fc0157ec96223d397776a1a31#code) also runs a batch sent directly by the owner or a signer; the owner, a timelock contract, sets signers.
- [The account](https://etherscan.io/address/0x455d7c9a76e3fe5d211f6de497628b98b4e8a9e2) is live: a signer with no real code is enabled at the block, and it ran operations days before.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code (EIP-1967 slot). Two entries reach one signed path: onReport(bytes,bytes), callable only by the stored forwarder, and a public entry 0xbfd5b310. The path checks the operation (account is this address, 1 to 50 calls, id not yet executed, deadline zero or not passed), hashes it as EIP-712 typed data (domain name CLLSmartAccount), recovers the signer from a 65-byte signature with ecrecover (all gas forwarded) and requires the owner (Ownable slot) or a true entry in the signer mapping; it then records the id and runs the calls. Entry 0xa1964390 runs the same operation with no signature when msg.sender is the owner or an enabled signer. The owner alone changes signers (0xe62b7743, behind the owner check). The owner is a contract whose revert strings name RBACTimelock, so it signs nothing; it rotates signers and runs batches by direct calls.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 1626ba7e nor 0b135d3f is in the code.
- Ruled out: a fixed gas amount: the precompile call forwards all gas (60015afa: PUSH1 1, GAS, STATICCALL).
- Ruled out: a stored-key notice without a direct path: the direct entry 0xa1964390 performs the same operation for the same owner or signer, so the signed path is a shortcut.
- Ruled out: not in use: this address is the proxy that runs the code, and it logged executed operations before the block.

### Questions

- The implementation has no verified source on Etherscan, Blockscout or Sourcify; the functions are named by selector and read from bytecode.
- Whose money it is: no check shows it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
