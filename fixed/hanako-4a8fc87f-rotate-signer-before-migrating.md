---
id: hanako-4a8fc87f-rotate-signer-before-migrating
format: 2
title: Mintlist signer is the contract owner and must change before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: The mint signature is checked against the owner, which transferOwnership can replace.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a8fc87fc75e1cd42862a50167c0ac0586cf369a'
  name: HANAKO
  code: verified
  code_url: https://etherscan.io/address/0x4a8fc87fc75e1cd42862a50167c0ac0586cf369a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x358a0827cc114d4fbbb7222feb8f0b97d8c3a757'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new key before the owner account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4a8fc87fc75e1cd42862a50167c0ac0586cf369a'
  file: HANAKO.sol
  has: '        ) == owner();'
  says: the whole of _checkSig recovers with ECDSA and compares the result with owner()
  lines:
  - 953
  - 958
  for:
  - evidence-1
  - justification
  - what
- id: mlh
  source: '0x4a8fc87fc75e1cd42862a50167c0ac0586cf369a'
  file: HANAKO.sol
  has: function mintlistMint(bytes calldata sig, uint256 amount) external payable mintlistFunc(amount)
  says: mintlistMint header
  line: 930
  for:
  - what
- id: vh
  source: '0x4a8fc87fc75e1cd42862a50167c0ac0586cf369a'
  file: HANAKO.sol
  has: function vipMintlistMint(uint256 amount, bytes calldata sig) external payable mintlistFunc(amount)
  says: vipMintlistMint header
  line: 942
  for:
  - what
- id: gate
  source: '0x4a8fc87fc75e1cd42862a50167c0ac0586cf369a'
  file: HANAKO.sol
  has: require(_onlyMintList, "Minting is not enabled!");
  says: the modifier on both functions requires the presale flag
  line: 918
  for:
  - what
- id: xfer
  source: '0x4a8fc87fc75e1cd42862a50167c0ac0586cf369a'
  file: HANAKO.sol
  has: function transferOwnership(address newOwner) external virtual onlyOwner {
  says: transferOwnership is guarded by onlyOwner
  line: 63
  for:
  - action
  - justification
- id: owner
  call: '0x4a8fc87fc75e1cd42862a50167c0ac0586cf369a'
  fn: owner()(address)
  is: '0x358a0827cc114d4fbbb7222feb8f0b97d8c3a757'
  says: owner() reads this account
  for:
  - action
  - justification
  - what
- id: ocode
  code: '0x358a0827cc114d4fbbb7222feb8f0b97d8c3a757'
  is: empty
  says: the owner account holds no code
  for:
  - justification
  - what
- id: ononce
  nonce: '0x358a0827cc114d4fbbb7222feb8f0b97d8c3a757'
  is: 5
  says: the owner account has sent 5 transactions
  for:
  - what
- id: status
  call: '0x4a8fc87fc75e1cd42862a50167c0ac0586cf369a'
  data: '0x8b2c92ab'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: getSalesStatus returns false, false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x4a8fc87f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The mint signature is checked against the owner, which transferOwnership
    can replace.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _checkSig (HANAKO.sol:953-958) compares ECDSA recover with owner(); both mints call it; owner no code, nonce 5; getSalesStatus first value is _onlyMintList, reads false (dormant)."
  claims: "477ff02d7cd45034054f7a99e05f3cb3ba7ad84f06ba924209483f89c0f111fe"
related: []
---

## What happens

The mint functions mintlistMint and vipMintlistMint check a signature against owner(). The owner reads an account with no code that has sent 5 transactions. The presale flag they require reads false.

## Evidence

- [_checkSig](https://etherscan.io/address/0x4a8fc87fc75e1cd42862a50167c0ac0586cf369a#code) compares the recovered address with owner().

## Reviewer notes

### Mechanism

recover: the whole of _checkSig recovers the signature and compares it with owner(). mlh, vh: the two mint functions check against it. xfer: transferOwnership is owner-guarded. owner, ocode, ononce: the owner read. gate, status: the flag they require and its read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: recover shows the whole of _checkSig, which has no such branch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
