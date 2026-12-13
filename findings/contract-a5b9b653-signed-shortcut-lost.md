---
id: contract-a5b9b653-signed-shortcut-lost
format: 2
title: Smart account's signed batches stop for a signer key that takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signing key's account takes real code; that key keeps the direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa5b9b653317e4d0dfa7a9a28ecfbcc52a33b119f'
  code: bytecode
  code_url: https://etherscan.io/address/0xa5b9b653317e4d0dfa7a9a28ecfbcc52a33b119f#code
  proxy_of: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  copies: 1
  upgradeable: 'yes'
  admin: '0x477ecb7b245d45f904a15e6d4263b177bf2806d0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before the owner key takes real code, send batches with executeOperation from that account, or allow another
  signer.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xa5b9b653317e4d0dfa7a9a28ecfbcc52a33b119f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ba53172b83e62c9fc0157ec96223d397776a1a31'
  says: the proxy's EIP-1967 implementation slot points at 0xba53172b, the code the account runs
  for:
  - evidence-1
  - what
- id: proxysrc
  source: '0xa5b9b653317e4d0dfa7a9a28ecfbcc52a33b119f'
  file: lib/openzeppelin-contracts/contracts/proxy/ERC1967/ERC1967Proxy.sol
  line: 38
  has: return ERC1967Utils.getImplementation();
  says: the verified proxy runs the implementation stored in its EIP-1967 slot
  for:
  - what
- id: sel-signed
  selector: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  fn: executeSignedOperation(((uint256,address,uint256,(address,uint256,bytes)[]),bytes))
  says: the implementation has the signed entry point executeSignedOperation
  for:
  - what
- id: signed-entry
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 610019926004610fa392369201016104ad565b6020820152611d1956
  says: executeSignedOperation decodes the signature and jumps straight to the shared signed routine, with no caller
    check
  for:
  - what
- id: ecrec
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 60015afa
  says: the signed routine calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: signed-owner
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 7f9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300546001600160a01b031690565b6001600160a01b03821614
  says: the recovered address is compared with the owner stored in the Ownable slot
  for:
  - evidence-1
  - justification
  - what
- id: signed-signer
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 6000527f19919263b6ce2b6db0bedaf662bc7dd3a82815473e208cb409fe9db6c2e59f00602052604060002090565b5460ff16
  says: otherwise the recovered address's flag in the allowed-signer mapping is read
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector isValidSignature(bytes32,bytes) is not in the code
  for:
  - evidence-1
  - what
- id: no1271b
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 0b135d3f
  absent: true
  says: the ERC-1271 selector in its shifted compiled form is not in the code either
  for:
  - evidence-1
  - what
- id: no1271legacy
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature(bytes,bytes) selector is not in the code
  for:
  - evidence-1
  - what
- id: sel-direct
  selector: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  fn: executeOperation((uint256,address,uint256,(address,uint256,bytes)[]))
  says: the implementation has the direct entry point executeOperation
  for:
  - evidence-2
  - what
- id: direct-owner
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 7f9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c19930054163314
  says: executeOperation lets the caller through when it is the stored owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-signer
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 336000527f19919263b6ce2b6db0bedaf662bc7dd3a82815473e208cb409fe9db6c2e59f0060205260ff60406000205416
  says: or when the caller's flag in the allowed-signer mapping is set
  for:
  - evidence-2
  - justification
  - what
- id: only-owner
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 7f9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c19930054163303611a5a57
  says: the owner check routine reverts unless the caller is the stored owner
  for:
  - action
  - evidence-2
- id: set-signer
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 6112c7611a2756
  says: setSignerAllowed runs the owner check routine before it writes the allowed-signer mapping
  for:
  - action
  - evidence-2
- id: owner
  call: '0xa5b9b653317e4d0dfa7a9a28ecfbcc52a33b119f'
  fn: owner()(address)
  is: '0x477ecb7b245d45f904a15e6d4263b177bf2806d0'
  says: the account's owner at the block
  for:
  - action
  - evidence-2
  - what
- id: signer-allowed
  call: '0xa5b9b653317e4d0dfa7a9a28ecfbcc52a33b119f'
  fn: getSignerAllowed(address)(bool)
  args:
  - '0x477ecb7b245d45f904a15e6d4263b177bf2806d0'
  is: true
  says: the owner is also an allowed signer
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0x477ecb7b245d45f904a15e6d4263b177bf2806d0'
  is: empty
  says: the owner key's account has no code, so it can sign today
  for:
  - what
- id: cap
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: '60328111'
  says: the operation check rejects a batch of more than 50 (0x32) calls
  for:
  - notes
- id: entry-gate
  bytecode: '0xba53172b83e62c9fc0157ec96223d397776a1a31'
  has: 7f78159b6b7bbe5b8629f9ee63817cdf2a21df99db55ddaec4c93f2086f44b610054163303
  says: onReport reverts unless the caller is the address stored in the entry-point slot
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a5b9b653, the row's refuter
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
    requests recover the signer with ecrecover and accept only the owner or an allowed signer, no ERC-1271 path,
    while the same request runs for them by a direct call, so the issue is signed-shortcut-lost (PQ-19), INFORMATIONAL,
    not rotate-signer-before-migrating. Live at block 26438999: an allowed signer without code is set. whose left
    as a question. Corrections: claims of use and signer counts not backed by a check were dropped. Refuter agreed;
    card check accepted.'
- who: "reader-75"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Brief checks back each claim: ecrecover vs owner/allowed-signer with no 1271 selector, executeOperation's caller==owner/signer gate, owner-only setSignerAllowed, owner a codeless allowed signer"
  claims: "c4d099cb3440db67590c8e5d5a6a71def4c2b83471778dae97d8ea5c5b93e01f"
related: []
---

## What happens

This smart account runs call batches that its owner, a key with no code that is also an allowed signer, signs with ECDSA; anyone may submit them. If that key's account takes real code, signed batches fail; it can still call executeOperation itself, and an EIP-7702 delegation keeps working.

## Evidence

- The [running code](https://etherscan.io/address/0xba53172b83e62c9fc0157ec96223d397776a1a31#code) accepts an ECDSA signer only if it is the owner or an allowed signer, with no ERC-1271 call.
- executeOperation runs the same batch sent by the [owner](https://etherscan.io/address/0x477ecb7b245d45f904a15e6d4263b177bf2806d0) or a signer; the owner sets signers.

## Reviewer notes

### Mechanism

The proxy delegates to the implementation in its EIP-1967 slot (unverified code, read from bytecode). executeSignedOperation (0xbfd5b310) has no caller check: it decodes the operation and signature and jumps to the shared signed routine. onReport (0x805f2132) does the same after requiring the caller to be the stored entry point. The signed routine validates the operation (its account must be this address, 1 to 50 calls, an operation id not yet executed, and a deadline not passed when one is set), hashes it with EIP-712, recovers the signer with ECDSA (precompile 0x01, all gas) and requires it to equal the Ownable owner or to have its flag set in the allowed-signer mapping; then it records the block for the id and runs the calls. executeOperation (0xa1964390) runs the same validation and execution when the caller is the owner or an allowed signer. setSignerAllowed, setEntryPoint and upgradeToAndCall are owner-only. At the block the owner is a key with no code and an allowed signer, so the signed path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e, its shifted form 0x0b135d3f, nor the legacy 0x20c13b0b is in the implementation's code, and its other static calls are the UUPS proxiableUUID check and an Arbitrum block-number read.
- Ruled out: a pause, phase or cap held in storage on the signed path: the only guards are per operation (account, call count up to 50, unused id, deadline) and, for onReport, the stored entry point.
- Ruled out: a stored-key notice (rotate-signer-before-migrating): the key holder can do the same act by calling executeOperation from its own account, so the loss is the signed shortcut only.

### Questions

- Whose money it is: no check shows it.
- Were signers other than the owner allowed after setup? Only the owner's flag is read; a full scan of SignerSet logs from block 25,496,994 to 26,438,999 would list them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
