---
id: contract-faa90ad0-rotate-signer-before-migrating
format: 2
title: Gas manager signer must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfaa90ad0d25932ac82cce3408b8fdab406b076ae'
  code: bytecode
  code_url: https://etherscan.io/address/0xfaa90ad0d25932ac82cce3408b8fdab406b076ae#code
  proxy_of: '0x0d257995f29c95ce12c697487f5d456e7c0165a5'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe9e55774070082d2453787eaef29263b57f89fe6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the owner set a new signer with function 0x8459a93d before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: msg
  bytecode: '0x0d257995f29c95ce12c697487f5d456e7c0165a5'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: validation hashes an Ethereum signed message
  for:
  - evidence-1
  - what
- id: ozerr
  bytecode: '0x0d257995f29c95ce12c697487f5d456e7c0165a5'
  has: f645eedf
  says: the code carries OpenZeppelin's ECDSAInvalidSignature error
  for:
  - what
- id: cmp
  bytecode: '0x0d257995f29c95ce12c697487f5d456e7c0165a5'
  has: 5b6002546001600160a01b03918216911614
  says: the recovered address is compared with the address in storage slot 2
  for:
  - evidence-1
  - justification
  - what
- id: slot2
  storage: '0xfaa90ad0d25932ac82cce3408b8fdab406b076ae'
  slot: '0x2'
  is: '0x000000000000000000000000241a4e0b1b1c9248bfdae99d08a21b803b026b11'
  says: slot 2 holds the signer 0x241a4e0b…
  for:
  - evidence-1
  - justification
  - what
- id: scode
  code: '0x241a4e0b1b1c9248bfdae99d08a21b803b026b11'
  is: empty
  says: the signer has no code
  for:
  - what
- id: snonce
  nonce: '0x241a4e0b1b1c9248bfdae99d08a21b803b026b11'
  is: 0
  says: the signer key has never sent a transaction (presumed live)
  for:
  - notes
- id: set
  bytecode: '0x0d257995f29c95ce12c697487f5d456e7c0165a5'
  has: 638459a93d
  says: the code dispatches function 0x8459a93d
  for:
  - action
  - justification
- id: setok
  call: '0xfaa90ad0d25932ac82cce3408b8fdab406b076ae'
  data: '0x8459a93d000000000000000000000000241a4e0b1b1c9248bfdae99d08a21b803b026b11'
  from: '0xe9e55774070082d2453787eaef29263b57f89fe6'
  is: 0x
  says: the owner can call the setter
  for:
  - action
  - justification
  - what
- id: setno
  call: '0xfaa90ad0d25932ac82cce3408b8fdab406b076ae'
  data: '0x8459a93d000000000000000000000000241a4e0b1b1c9248bfdae99d08a21b803b026b11'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another address cannot
  for:
  - action
  - justification
- id: owner
  call: '0xfaa90ad0d25932ac82cce3408b8fdab406b076ae'
  fn: owner()(address)
  args: []
  is: '0xe9e55774070082d2453787eaef29263b57f89fe6'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownercode
  code: '0xe9e55774070082d2453787eaef29263b57f89fe6'
  is: empty
  says: the owner is an account key
  for:
  - action
  - justification
- id: router
  call: '0x505bbf2e6f7fc45c2d42c54a2578e541bab676a7'
  data: '0x6098fe1d0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x000000000000000000000000faa90ad0d25932ac82cce3408b8fdab406b076ae'
  says: the router 0x505bbf2e routes mode 1 to this gas manager
  for:
  - what
- id: impl
  storage: '0xfaa90ad0d25932ac82cce3408b8fdab406b076ae'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000d257995f29c95ce12c697487f5d456e7c0165a5'
  says: the proxy runs this implementation
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfaa90ad0d25932ac82cce3408b8fdab406b076ae'
  is: '0'
  says: the gas manager holds no ETH
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: signer-setter-owner
  call: '0xfaa90ad0d25932ac82cce3408b8fdab406b076ae'
  data: '0x8459a93d000000000000000000000000000000000000000000000000000000000000dEaD'
  from: '0xe9e55774070082d2453787eaef29263b57f89fe6'
  is: 0x
  says: the owner can replace the signer (slot 2) with a direct call
  for:
  - notes
- id: signer-setter-stranger
  call: '0xfaa90ad0d25932ac82cce3408b8fdab406b076ae'
  data: '0x8459a93d000000000000000000000000000000000000000000000000000000000000dEaD'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: anyone else is refused with OwnableUnauthorizedAccount
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Gas manager (unverified, a proxy) that the paymaster router 0x505bbf2e routes validation to: it accepts
    a sponsorship only with a signature from the signer stored in slot 2 (0x241a4e0b...), which only the owner 0xe9e55774...
    can replace (function 0x8459a93d): rotate-signer-before-migrating, INFORMATIONAL PQ-17, candidate (bytecode).
    The refuter was unsure: no decompile traced every branch before the signature check (the card stays a candidate),
    and no replay shows the costlier recovery fitting the gas budget (an ERC-4337 operation''s verification gas
    is set by its sender, not fixed in this code).'
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "2c136f8353b6dc2d46a3324227d1468eff141dd6b7ffdfb7cea9c4f1e6bdb4a0"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Covered: owner 0xe9e5 (account key, nonce 98) replaces the slot-2 signer by a direct owner-only call; a stranger gets OwnableUnauthorizedAccount; both new checks ok; no unfixed claim left."
  claims: "12372d11c3e8b8cb7e35ecfcd4275aade59b37fd6ddd26b27ec59895c62cc332"
related: []
---

## What happens

Paymaster router 0x505bbf2e sends sponsored operations to this gas manager, which accepts them only with an ECDSA signature from a stored signer. If that signer's account takes real code, they fail until the owner sets another: the recovery runs before any code of the signer.

## Evidence

- [Bytecode](https://etherscan.io/address/0x0d257995f29c95ce12c697487f5d456e7c0165a5#code) hashes an Ethereum signed message and compares the recovered address with the signer in storage slot 2.

## Reviewer notes

### Mechanism

Unverified UUPS proxy. In validatePaymasterUserOp the implementation hashes an Ethereum signed message, recovers it (OpenZeppelin ECDSA) and compares the result with storage slot 2 (bytecode 0x1183-0x1194), which holds 0x241a4e0b… (no code, nonce 0). Function 0x8459a93d, behind the owner check, writes slot 2 (0x0ce6-0x0d0c); a read-only call succeeds from the owner 0xe9e55774… and reverts from another address. The router 0x505bbf2e routes mode 1 here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a break with nobody migrating: not tested; no replay is listed.

### Questions

- Where the sponsorship deposit sits: the gas manager has no EntryPoint balance at the v0.6, v0.7 or v0.8 EntryPoint, and the router has no getDeposit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: covered, not no-vouch, under the census ruling of 2026-12-27 (#5704) and AGENTS.md ruling 1 of 2026-12-23: a live owner replaces the signer by a direct call behind an owner check (setter 0x8459a93d writes slot 2).
