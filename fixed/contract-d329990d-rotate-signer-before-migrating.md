---
id: contract-d329990d-rotate-signer-before-migrating
format: 2
title: Exposures mint signer must rotate its key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Signed mints fail once the signer's account takes real code, until the owner swaps the key; the mint
  window has ended.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd329990d99517adae394c35d59d58d17fde270ba'
  code: bytecode
  code_url: https://etherscan.io/address/0xd329990d99517adae394c35d59d58d17fde270ba#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc03fa0fae82b7076b45c7179b3f08a9b5d2ba806'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have the owner replace the signer with changeSigners before that signer's account takes real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xd329990d99517adae394c35d59d58d17fde270ba'
  has: 019060a0016020604051602081039080840390855afa15
  says: one staticcall to the precompile at address 1 that forwards all gas (the GAS opcode) with a 0x80-byte input
  for:
  - evidence-1
  - justification
  - what
- id: mints
  selector: '0xd329990d99517adae394c35d59d58d17fde270ba'
  fn: mintEarlyAccess(address,uint16,uint16,uint128,bytes)
  says: the early-access mint function is in the code
  for:
  - what
- id: change
  selector: '0xd329990d99517adae394c35d59d58d17fde270ba'
  fn: changeSigners(uint8,address[],address[])
  says: changeSigners is in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownchk
  bytecode: '0xd329990d99517adae394c35d59d58d17fde270ba'
  has: 5b6009546001600160a01b031633146114ca5760405162461bcd60e51b8152600401610a079061350156
  says: the function entered at the changeSigners body reverts unless the caller equals the address in slot 9
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xd329990d99517adae394c35d59d58d17fde270ba'
  fn: owner()(address)
  is: '0xc03fa0fae82b7076b45c7179b3f08a9b5d2ba806'
  says: the owner is this account
  for:
  - action
  - evidence-2
  - what
- id: ownereoa
  code: '0xc03fa0fae82b7076b45c7179b3f08a9b5d2ba806'
  is: empty
  says: the owner has no code
  for:
  - evidence-2
- id: sig0
  call: '0xd329990d99517adae394c35d59d58d17fde270ba'
  fn: getSigners(uint8)(address[])
  args:
  - 0
  is:
  - '0x775060cb6eb1789919554c129b08bba097c8786b'
  says: the first signer set holds one key
  for:
  - what
- id: sig1
  call: '0xd329990d99517adae394c35d59d58d17fde270ba'
  fn: getSigners(uint8)(address[])
  args:
  - 1
  is:
  - '0x775060cb6eb1789919554c129b08bba097c8786b'
  says: the second signer set holds the same key
  for:
  - what
- id: signereoa
  code: '0x775060cb6eb1789919554c129b08bba097c8786b'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: no1271a
  selector: '0xd329990d99517adae394c35d59d58d17fde270ba'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 isValidSignature in the code
  for:
  - evidence-1
  - what
- id: no1271b
  selector: '0xd329990d99517adae394c35d59d58d17fde270ba'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy isValidSignature in the code
  for:
  - evidence-1
  - what
- id: cfg
  storage: '0xd329990d99517adae394c35d59d58d17fde270ba'
  slot: 14
  is: '0x000000000000000000000000692545e000000000674f472000000000674f2b00'
  says: 'the mint config: early start 3 Dec 2024 16:00 UTC, public start 18:00, end 25 Nov 2025 06:00 UTC'
  for:
  - justification
  - what
- id: pubwin
  bytecode: '0xd329990d99517adae394c35d59d58d17fde270ba'
  has: 5b600e54600160401b90046001600160401b03164210806112d65750600e54600160801b90046001600160401b03164211
  says: mintPublic reverts when the time is before the second or after the third value of slot 14
  for:
  - what
- id: ts
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the pinned block's time is 17 Nov 2026, after the end of the window
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d329990d, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Exposures mint signer must rotate its key before moving to real code. Exposures sells early-access
    and public mints against an ECDSA signature from one stored key. A signer account on real code stops counting;
    an EIP-7702 delegation keeps working. The owner can swap that key with changeSigners. The mint window ended
    on 25 November 2025; the owner can set another. Have the owner replace the signer with changeSigners before
    that signer''s account takes real code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Exposures sells early-access and public mints against an ECDSA signature from one stored key. A signer account on real code stops counting; an EIP-7702 delegation keeps working. The owner can swap that key with changeSigners. The mint window ended on 25 November 2025; the owner can set another.

## Evidence

- [Contract code](https://etherscan.io/address/0xd329990d99517adae394c35d59d58d17fde270ba#code) recovers signatures with the ecrecover precompile and has no ERC-1271 path.
- changeSigners is restricted to the [owner](https://etherscan.io/address/0xc03fa0fae82b7076b45c7179b3f08a9b5d2ba806), an account without code.

## Reviewer notes

### Mechanism

mintEarlyAccess and mintPublic (selectors bd2e4abd, c615a7b2) each check the time window held in storage slot 14, then hash the request and recover the signer with one ecrecover staticcall that forwards all gas (the only call to precompile 1 in the code). The recovered address must be in an enumerable signer set: getSigners(0) and getSigners(1) both return one EOA, 0x7750..86b (nonce 6,913, no code). changeSigners(uint8,address[],address[]) first compares the caller with the address in slot 9 (owner(), an EOA with nonce 1), then edits the set for the stage. Under EIP-8151 a signer whose account takes real code recovers nothing, so its signatures are refused. Read from bytecode only: the contract is unverified, so these are my own reads of the opcodes (the decompiler output was used only as a lead).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed-gas-recovery: the ecrecover call is made with the GAS opcode, so all remaining gas is forwarded; no fixed amount.
- Ruled out: erc1271: neither isValidSignature selector is in the code; the only other staticcalls go to the operator filter, the GM token, delegate.cash and a proxy registry, never to the signer.
- Ruled out: direct-path: mintReserve (owner, no signature) and mintEarlyAccessWithGMToken (no signature) exist but are separate paths with their own limits; they do not replace the signed mints.
- Ruled out: path-closed: the owner can call setMintConfig (slot 9 check) and reopen the window, so the contract is dormant, not closed for good. paused() reads true; I did not establish whether it gates the mints.
- Ruled out: breaks-by-itself: no recovery here fails under EIP-8151 unless the signer moves its own account to real code (it is an EOA at the block).
- Ruled out: wrong-code and copies: scan shows no copies and no proxies; the code is the contract's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
