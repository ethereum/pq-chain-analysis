---
id: contract-53fe041a-rotate-signer-before-migrating
format: 2
title: Withdrawal co-signers stop counting once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if withdrawers move to real code; the admins can add new withdrawers first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x53fe041aa9dbcba0a72ec778af83b10433559546'
  code: decompiled
  code_url: code/0x5d5064d3d4e531e24331b72862a68f3183ccff556ba2e7608660dd7b9e67aaa7.sol
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Add a withdrawer whose account has no real code with setWithdrawer before the last such withdrawer moves
  its account to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x53fe041aa9dbcba0a72ec778af83b10433559546'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: same
  bytecode: '0x53fe041aa9dbcba0a72ec778af83b10433559546'
  has: 336001600160a01b03821603611a485760405162461bcd60e51b815260206004820152600b60248201526a29a0a6a2afa9a4a3a722a9
  says: a recovered co-signer equal to the caller is refused (SAME_SIGNER)
  for:
  - evidence-1
  - what
- id: cosigner
  bytecode: '0x53fe041aa9dbcba0a72ec778af83b10433559546'
  has: 565b6001600160a01b03811660009081526020879052604090205460ff16611aa35760405162461bcd60e51b815260206004820152601060248201526f24a72b20a624a22fa1a7a9a4a3a722a9
  says: a recovered co-signer missing from a stored list is refused (INVALID_COSIGNER)
  for:
  - evidence-1
  - justification
  - what
- id: wd
  bytecode: '0x53fe041aa9dbcba0a72ec778af83b10433559546'
  has: 5b3360009081526007602052604090205460ff16
  says: the withdrawal function first requires the caller to be in the withdrawer map (storage slot 7)
  for:
  - evidence-1
  - what
- id: sel-wd
  selector: '0x53fe041aa9dbcba0a72ec778af83b10433559546'
  fn: setWithdrawer(address,bool)
  says: the contract has setWithdrawer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nadmins
  storage: '0x53fe041aa9dbcba0a72ec778af83b10433559546'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: three admins are stored
  for:
  - justification
- id: admin0
  storage: '0x53fe041aa9dbcba0a72ec778af83b10433559546'
  slot: '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b'
  is: '0x00000000000000000000000057343e1798f152be51559d988a62bf065df5e5b2'
  says: admin 0 is 0x57343e1798f152be51559d988a62bf065df5e5b2
  for:
  - action
  - justification
  - what
- id: admin1
  storage: '0x53fe041aa9dbcba0a72ec778af83b10433559546'
  slot: '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85c'
  is: '0x000000000000000000000000d2f116a4f4831469adc1c4ffec0975c9804ab0b9'
  says: admin 1 is 0xd2f116a4f4831469adc1c4ffec0975c9804ab0b9
  for:
  - action
  - justification
  - what
- id: admin2
  storage: '0x53fe041aa9dbcba0a72ec778af83b10433559546'
  slot: '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85d'
  is: '0x0000000000000000000000003d6f93bba80fc0c205b46f815b5bfea13d602140'
  says: admin 2 is 0x3d6f93bba80fc0c205b46f815b5bfea13d602140
  for:
  - action
  - justification
  - what
- id: admin3
  storage: '0x53fe041aa9dbcba0a72ec778af83b10433559546'
  slot: '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: there is no fourth admin entry
  for:
  - notes
- id: acode0
  code: '0x57343e1798f152be51559d988a62bf065df5e5b2'
  is: empty
  says: admin 0 has no code
  for:
  - action
  - justification
  - what
- id: acode1
  code: '0xd2f116a4f4831469adc1c4ffec0975c9804ab0b9'
  is: empty
  says: admin 1 has no code
  for:
  - action
  - justification
  - what
- id: acode2
  code: '0x3d6f93bba80fc0c205b46f815b5bfea13d602140'
  is: empty
  says: admin 2 has no code
  for:
  - action
  - justification
  - what
- id: w0
  storage: '0x53fe041aa9dbcba0a72ec778af83b10433559546'
  slot: '0x17d9cae175c2611930937237137fdd81cc61af5ec7069a37333445a6b072834e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x3d6f93bba80fc0c205b46f815b5bfea13d602140 is a withdrawer
  for:
  - what
- id: w1
  storage: '0x53fe041aa9dbcba0a72ec778af83b10433559546'
  slot: '0xbbb91a74137970970537eab3f2a2c834a2e9ab23f88987db9aeb69d591614822'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x0162244265f3a110d5cf0dbb0cdd7c1a4b918614 is a withdrawer
  for:
  - what
- id: tx0
  tx: '0x8708532a5a4b808d80a369a6669405d3133f1156aa653ad054001de6a7592165'
  to: '0x53fe041aa9dbcba0a72ec778af83b10433559546'
  ok: true
  says: setWithdrawer sent by admin 0x57343e1798f152be51559d988a62bf065df5e5b2 succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx1
  tx: '0x46271c50295ec27ce57e4f5b1427febcaafb9ebcd83f690d0fce1b27956c4922'
  to: '0x53fe041aa9dbcba0a72ec778af83b10433559546'
  ok: true
  says: setWithdrawer sent by admin 0xd2f116a4f4831469adc1c4ffec0975c9804ab0b9 succeeded
  for:
  - action
  - justification
  - what
- id: impl
  storage: '0x53fe041aa9dbcba0a72ec778af83b10433559546'
  slot: '0x1'
  is: '0x00000000000000000000000003c0992e3678c158a1fe9b5f6cd508b86894b853'
  says: slot 1 holds 0x03c0992e3678c158a1fe9b5f6cd508b86894b853
  for:
  - what
- id: fallback
  bytecode: '0x53fe041aa9dbcba0a72ec778af83b10433559546'
  has: 5b3660008037600080366000845af4
  says: unknown selectors are delegated to the address in slot 1
  for:
  - what
- id: impl-cos
  bytecode: '0x03c0992e3678c158a1fe9b5f6cd508b86894b853'
  has: 85858560076105b156
  says: the delegated code's signed swap checks its co-signer against map slot 7 (the withdrawers)
  for:
  - what
- id: impl-same
  bytecode: '0x03c0992e3678c158a1fe9b5f6cd508b86894b853'
  has: 7424a72b20a624a22fa9aba0a82fa1a7a9a4a3a722a9
  says: the delegated code refuses a swap co-signer not on that list (INVALID_SWAP_COSIGNER)
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x53fe041aa9dbcba0a72ec778af83b10433559546'
  is: 0
  says: the contract holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-53fe041a, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified withdrawal contract: one withdrawer sends each withdrawal and a different withdrawer''s
    ECDSA co-signature is recovered (no ERC-1271, no branch skipping it); three admin EOAs add withdrawers with
    setWithdrawer by direct call. Moved to rotate-signer-before-migrating, PQ-17, INFORMATIONAL: withdrawals stop
    only once every withdrawer has real code. Candidate: the withdrawer list needs logs. Refuter agreed with no
    objection.'
related: []
---

## What happens

One withdrawer sends a withdrawal or swap; a different withdrawer must sign it with ECDSA. It holds no ETH. A co-signer whose account takes real code stops counting (an EIP-7702 delegation keeps working); withdrawals stop once every withdrawer has real code, unless admins add one.

## Evidence

- [The contract's code](https://etherscan.io/address/0x53fe041aa9dbcba0a72ec778af83b10433559546#code) recovers a co-signer with ecrecover and refuses the caller itself (SAME_SIGNER) or anyone off its list (INVALID_COSIGNER).
- [An admin's setWithdrawer call](https://etherscan.io/tx/0x8708532a5a4b808d80a369a6669405d3133f1156aa653ad054001de6a7592165) succeeded shortly before the block.

## Reviewer notes

### Mechanism

Unverified code. Selector 0x6c854ed7 (withdrawal) first requires the caller to be in map slot 7 (withdrawers). It checks an expiry and a per-executor nonce (slot 0x0a), hashes the request, and recovers a signature through OpenZeppelin-style ECDSA (GAS STATICCALL to address 1). The recovered address must differ from the caller (SAME_SIGNER) and must be in a stored map (INVALID_COSIGNER). From the stack layout that map is slot 7, the withdrawers. Unknown selectors fall back to DELEGATECALL into the address in slot 1 (0x03c0992e…, unverified). Its signed swap passes slot 7 explicitly to the same co-signer check (SAME_SWAP_SIGNER, INVALID_SWAP_COSIGNER). setWithdrawer (0x82c3b965) and setAdmin take approvals by msg.sender from the admins in map slot 6 (array at slot 3, three EOAs). The quorum detail comes from the decompiler. The listed transactions show two different admins sending the same setWithdrawer call, both of which succeeded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old claim that only a code upgrade can replace the signers: setWithdrawer replaces withdrawers, and admins act by direct call (sel-wd, tx checks).
- Ruled out: a direct path with no signature: both the withdrawal and the delegated swap refuse a co-signer equal to the caller, so every act needs one recovered ECDSA signature.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all remaining gas.
- Ruled out: the decompiled.sol in the dossier as an exact reading: its revert strings (NOT_ADMIN, ALREADY_APPROVED) are not in this runtime code, so judgments rest on the disassembly.

### Questions

- Which addresses are in the withdrawer map (storage slot 7) at block 26,438,999? Read every setWithdrawer(address,bool) call (selector 0x82c3b965) or its event since deployment. The lock point counts all of them.
- Does selector 0xad31fe80 (admin-approved) move tokens out without a signature? If it does, admins could empty the contract even after every withdrawer has real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
