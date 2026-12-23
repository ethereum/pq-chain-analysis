---
id: contract-bd0a9749-rotate-signer-before-migrating
format: 2
title: NFT signed mints stop if the owner's signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd0a974966f31e38ef8b40d419a7420ef095f503'
  code: bytecode
  code_url: https://etherscan.io/address/0xbd0a974966f31e38ef8b40d419a7420ef095f503#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb4c55794c3ae9d9203265169984ca6ff82c697fb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Set a new signer with setSigner before moving the signer account to real code, if signed mint phases are
  reopened.
evidence_level: bytecode
checks:
- id: name
  call: '0xbd0a974966f31e38ef8b40d419a7420ef095f503'
  fn: name()(string)
  is: DiOramaWorlds
  says: the token's name at the block
  for:
  - what
- id: recover
  bytecode: '0xbd0a974966f31e38ef8b40d419a7420ef095f503'
  has: 5b838052039060015afa15
  says: a staticcall to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xbd0a974966f31e38ef8b40d419a7420ef095f503'
  has: 5b613b9561174e6104be60186115e7565b03613be757
  says: the recovered address is compared with the signer in slot 0x18; a mismatch jumps to a revert
  for:
  - evidence-1
  - justification
  - what
- id: call1
  bytecode: '0xbd0a974966f31e38ef8b40d419a7420ef095f503'
  has: 611abf92611aba6119a4565b613af756
  says: the first signed mint jumps into the signature check routine
  for:
  - evidence-1
  - what
- id: call2
  bytecode: '0xbd0a974966f31e38ef8b40d419a7420ef095f503'
  has: 612a1592611aba61293156
  says: the second signed mint reaches the same signature check
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0xbd0a974966f31e38ef8b40d419a7420ef095f503'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature call in the code
  for:
  - what
- id: signer
  call: '0xbd0a974966f31e38ef8b40d419a7420ef095f503'
  fn: signerAddress()(address)
  is: '0xb4c55794c3ae9d9203265169984ca6ff82c697fb'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0xb4c55794c3ae9d9203265169984ca6ff82c697fb'
  is: empty
  says: the signer is an account without code
  for:
  - what
- id: owner
  call: '0xbd0a974966f31e38ef8b40d419a7420ef095f503'
  fn: owner()(address)
  is: '0xb4c55794c3ae9d9203265169984ca6ff82c697fb'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xb4c55794c3ae9d9203265169984ca6ff82c697fb'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0xb4c55794c3ae9d9203265169984ca6ff82c697fb'
  min: 93
  says: the owner has sent transactions; its key is live
  for:
  - evidence-2
- id: setsigner-sel
  selector: '0xbd0a974966f31e38ef8b40d419a7420ef095f503'
  fn: setSigner(address)
  says: setSigner(address) is in the dispatcher
  for:
  - action
  - evidence-2
- id: setsigner
  bytecode: '0xbd0a974966f31e38ef8b40d419a7420ef095f503'
  has: 508061169b612294926018611642
  says: setSigner writes the new address to slot 0x18, after the owner check
  for:
  - action
  - evidence-2
  - justification
- id: onlyowner
  bytecode: '0xbd0a974966f31e38ef8b40d419a7420ef095f503'
  has: 5b6104ce6139556127dd565b61396161174e336104be565b146138fa56
  says: the owner check compares the caller with owner()
  for:
  - action
  - evidence-2
  - justification
- id: phase
  storage: '0xbd0a974966f31e38ef8b40d419a7420ef095f503'
  slot: 16
  is: '0x0000000000000000000000000000000000000000000000000000000000000103'
  says: the sale phase (low byte of slot 0x10) is 3 at the block
  for:
  - what
- id: phase1
  bytecode: '0xbd0a974966f31e38ef8b40d419a7420ef095f503'
  has: 6119f96010611918565b611a0c611a066001610617565b91610617565b03611b3b57
  says: the first signed mint reverts unless the phase is 1
  for:
  - what
- id: phase2
  bytecode: '0xbd0a974966f31e38ef8b40d419a7420ef095f503'
  has: 5b9392919061296d6010611918565b61297a611a066002610617565b03611b3b57
  says: the second signed mint reverts unless the phase is 2
  for:
  - what
- id: setphase-sel
  selector: '0xbd0a974966f31e38ef8b40d419a7420ef095f503'
  fn: setPhase(uint8)
  says: setPhase(uint8) is in the dispatcher
  for:
  - what
- id: setphase
  bytecode: '0xbd0a974966f31e38ef8b40d419a7420ef095f503'
  has: 5b6104ce90612e5b61394a56
  says: setPhase runs the owner check before writing the phase to slot 0x10
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-bd0a9749, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; DiOramaWorlds phase-1/2 signed mints check one stored signer, which
    the owner can replace (setSigner). Dormant: phase 3, owner can set it back. Bytecode, candidate. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode recovery compared with stored signer in both phase mints, owner setSigner; state stated: later phase, owner can change it (dormant)"
  claims: "dd269e4ab8e794d09783f0adefac2e41f39fc3319ea4122a4da5ef302ac6f21c"
related: []
---

## What happens

This DiOramaWorlds NFT contract has two mint functions that accept a signature from one stored signer key, now the owner itself. Both are closed now: the sale is in a later phase, which the owner can change. If the signer moves to real code, signed mints fail; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0xbd0a974966f31e38ef8b40d419a7420ef095f503#code) recovers the mint signature with ecrecover and reverts unless it matches the stored signer.
- The [owner](https://etherscan.io/address/0xb4c55794c3ae9d9203265169984ca6ff82c697fb), an account without code, can replace the signer with setSigner.

## Reviewer notes

### Mechanism

Unverified bytecode. Selectors 0x207dcf53 and 0xa115de29 (bytes,uint256,uint256, payable) both reach the routine at 0x3af7 (jump sites 0x1aba-0x1abb and 0x2a0e). That routine requires block.timestamp <= a deadline argument, hashes address(this), chainid and msg.sender with the arguments, wraps it as an eth-signed message, recovers it with OpenZeppelin-style ECDSA (staticcall to precompile 1 with all gas at 0x4a1d, 'ECDSA: invalid signature' reverts) and compares the result with slot 0x18 (signerAddress()); a mismatch reverts with 0x626555d2. It then marks the digest used in mapping slot 0x1b. The first function requires the phase (low byte of slot 0x10) to equal 1, the second to equal 2; the phase is 3 at the block. setPhase (0xc03afb59) and setSigner (0x6c19e783, non-zero address) are guarded by the owner check at 0x394a (caller == slot 8). Signer and owner are the same EOA, nonce 93.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent and there is only one staticcall to the precompile.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL).
- Ruled out: a closed path: phase 3 blocks both signed mints, but setPhase is owner-only and the owner is a live EOA (nonce 93), so the phase can be set back.
- Ruled out: a rechecked voucher: each signature binds msg.sender and a deadline and is checked once, when its holder mints; the signer can stop issuing them without migrating.
- Ruled out: an unused implementation: the address is not a proxy, holds its own state (2,572 tokens minted) and was called 22 times in 90 days (setApprovalForAll).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
