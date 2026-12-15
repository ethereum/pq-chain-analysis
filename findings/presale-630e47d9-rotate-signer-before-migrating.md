---
id: presale-630e47d9-rotate-signer-before-migrating
format: 2
title: Presale mints need a minter account signature; rotate before real code
status: confirmed
severity: INFORMATIONAL
justification: Mints need a minter-role holder's ECDSA signature; a holder can replace holders before real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x630e47d9bae3f58294a7cd7de583c2ff0de4c10e'
  name: Presale
  code: verified
  code_url: https://etherscan.io/address/0x630e47d9bae3f58294a7cd7de583c2ff0de4c10e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace each minter-role holder with grantMinter and revokeMinter before that holder's account moves to
  real code.
evidence_level: source
checks:
- id: name
  source: '0x630e47d9bae3f58294a7cd7de583c2ff0de4c10e'
  file: Presale.sol
  says: the contract is named Presale
  has: contract Presale is SecurityBase
  line: 1159
  for:
  - name
  - what
- id: recover
  source: '0x630e47d9bae3f58294a7cd7de583c2ff0de4c10e'
  file: Presale.sol
  says: the signature is recovered with ecrecover
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  line: 1364
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x630e47d9bae3f58294a7cd7de583c2ff0de4c10e'
  file: Presale.sol
  says: the recovered signer must hold the minter role
  has: require(super.hasRole(MINTER_ROLE, signer), "Signature is not from minter");
  line: 1248
  for:
  - evidence-1
  - justification
  - what
- id: buy
  source: '0x630e47d9bae3f58294a7cd7de583c2ff0de4c10e'
  file: Presale.sol
  says: buy takes a signature
  has: function buy(string memory nonce, bytes calldata signature) external payable {
  line: 1236
  for:
  - evidence-1
- id: buy-open
  source: '0x630e47d9bae3f58294a7cd7de583c2ff0de4c10e'
  file: Presale.sol
  says: buy requires the open flag
  has: require (_open, "Coming soon");
  line: 1238
  for:
  - what
- id: free-open
  source: '0x630e47d9bae3f58294a7cd7de583c2ff0de4c10e'
  file: Presale.sol
  says: the free mint path requires the open flag too
  has: require (_open, "Coming soon");
  line: 1265
  for:
  - what
- id: grant
  source: '0x630e47d9bae3f58294a7cd7de583c2ff0de4c10e'
  file: Presale.sol
  says: grantMinter adds a role holder
  has: function grantMinter(address account)
  lines:
  - 1125
  - 1129
  for:
  - action
  - justification
- id: grant-guard
  source: '0x630e47d9bae3f58294a7cd7de583c2ff0de4c10e'
  file: Presale.sol
  says: grantMinter is guarded by onlyMinter
  has: onlyMinter
  line: 1128
  for:
  - action
  - justification
- id: revoke
  source: '0x630e47d9bae3f58294a7cd7de583c2ff0de4c10e'
  file: Presale.sol
  says: revokeMinter removes a role holder
  has: function revokeMinter(address account)
  lines:
  - 1133
  - 1137
  for:
  - action
- id: minter-mod
  source: '0x630e47d9bae3f58294a7cd7de583c2ff0de4c10e'
  file: Presale.sol
  says: onlyMinter requires the caller to hold the minter role
  has: _checkRole(MINTER_ROLE, _msgSender());
  lines:
  - 1102
  - 1105
  for:
  - action
  - justification
- id: open
  call: '0x630e47d9bae3f58294a7cd7de583c2ff0de4c10e'
  fn: _open()(bool)
  is: false
  says: the open flag reads false
  for:
  - what
- id: cursor
  call: '0x630e47d9bae3f58294a7cd7de583c2ff0de4c10e'
  fn: _cursor()(uint256)
  is: 0
  says: the sold counter reads 0
  for:
  - what
- id: count
  call: '0x630e47d9bae3f58294a7cd7de583c2ff0de4c10e'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: 2
  says: two accounts hold the minter role
  for:
  - action
  - justification
  - what
- id: m0
  call: '0x630e47d9bae3f58294a7cd7de583c2ff0de4c10e'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 0
  is: '0xd903a09e4527e2522f6e5cf3506b9f5c08bab5d8'
  says: the first role member
  for:
  - action
  - what
- id: m1
  call: '0x630e47d9bae3f58294a7cd7de583c2ff0de4c10e'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 1
  is: '0x9416d64b759f4618908e0bf8642744ab04fac00b'
  says: the second role member
  for:
  - action
  - what
- id: h0
  call: '0x630e47d9bae3f58294a7cd7de583c2ff0de4c10e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xd903a09e4527e2522f6e5cf3506b9f5c08bab5d8'
  is: true
  says: the first member holds the role
  for:
  - justification
  - what
- id: h1
  call: '0x630e47d9bae3f58294a7cd7de583c2ff0de4c10e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x9416d64b759f4618908e0bf8642744ab04fac00b'
  is: true
  says: the second member holds the role
  for:
  - justification
  - what
- id: c0
  code: '0xd903a09e4527e2522f6e5cf3506b9f5c08bab5d8'
  is: empty
  says: the first role holder is a plain account
  for:
  - action
  - what
- id: c1
  code: '0x9416d64b759f4618908e0bf8642744ab04fac00b'
  is: empty
  says: the second role holder is a plain account
  for:
  - action
  - what
- id: n0
  nonce: '0xd903a09e4527e2522f6e5cf3506b9f5c08bab5d8'
  is: 33
  says: the first holder has sent 33 transactions
  for:
  - action
- id: n1
  nonce: '0x9416d64b759f4618908e0bf8642744ab04fac00b'
  is: 1
  says: the second holder has sent 1 transaction
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x630e47d9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Mints need a minter-role holder''s ECDSA signature; a holder can replace
    holders before real code.; the refuter was agree, with no objections.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy/freeBuy recover with ecrecover (Presale.sol:1364) and require MINTER_ROLE (1248); grant/revoke guarded by onlyMinter; role count 2, both holders plain accounts; _open reads false."
  claims: "6993896468d890f51b2a6547a703b95c7158ea33e2448a97073244f3e7fd792b"
related: []
---

## What happens

Presale releases a mint when a signature recovers to an account holding its minter role. A holder whose account takes real code stops counting. Two plain accounts hold the role. The open flag reads false and the sold counter 0.

## Evidence

- [buy](https://etherscan.io/address/0x630e47d9bae3f58294a7cd7de583c2ff0de4c10e#code) recovers the signer with ecrecover and requires the minter role.

## Reviewer notes

### Mechanism

buy (checks buy, buy-open) recovers the signer (recover) and requires it to hold the minter role (role). The role members read at the block are m0 and m1, both plain accounts (c0, c1) with nonces n0, n1. grantMinter and revokeMinter (grant, revoke) are guarded by onlyMinter (grant-guard, minter-mod).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the open flag reads false (open) and the free mint path requires it too (free-open); the card states the state and does not call the path live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
