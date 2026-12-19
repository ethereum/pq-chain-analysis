---
id: fantastic12-0158f704-rotate-signer-before-migrating
format: 2
title: A listed member must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a member moves to real code; a signed addMembers call and rageQuit let a member be replaced
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0158f70495d3c980d4b25036bbe5bb2973c49376'
  name: Fantastic12
  code: verified
  code_url: https://etherscan.io/address/0x22195047291e398f11864baaea0f29e2212ed9e6#code
  proxy_of: '0x22195047291e398f11864baaea0f29e2212ed9e6'
  copies: 3
  family: b4e9903f56080dbd6cd9578a85e59557
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a replacement member with addMembers, then leave with rageQuit, before moving a member's account to
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0158f70495d3c980d4b25036bbe5bb2973c49376'
  file: contracts/5/Fantastic12.sol
  line: 633
  has: address recoveredAddress = ECDSA.recover(msgHash, _signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x0158f70495d3c980d4b25036bbe5bb2973c49376'
  file: contracts/5/Fantastic12.sol
  line: 634
  has: if (recoveredAddress != member) {
  says: the recovered address is compared with the listed member
  for:
  - evidence-1
- id: add
  source: '0x0158f70495d3c980d4b25036bbe5bb2973c49376'
  file: contracts/5/Fantastic12.sol
  lines:
  - 145
  - 160
  has: function addMembers(
  says: addMembers adds members after a consensus of signatures
  for:
  - action
  - justification
- id: quit
  source: '0x0158f70495d3c980d4b25036bbe5bb2973c49376'
  file: contracts/5/Fantastic12.sol
  lines:
  - 187
  - 187
  has: function rageQuit() public onlyMember {
  says: a member can leave by calling rageQuit itself
  for:
  - action
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0158f70495d3c980d4b25036bbe5bb2973c49376'
  is: '0'
  says: the ETH balance is 0
  for:
  - what
- id: tokaddr
  call: '0x0158f70495d3c980d4b25036bbe5bb2973c49376'
  fn: DAI()(address)
  args: []
  is: '0x6b175474e89094c44da98b954eedeac495271d0f'
  says: the stored token address
  for:
  - what
- id: tok
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0158f70495d3c980d4b25036bbe5bb2973c49376'
  is: '0'
  says: its balance of that token is 0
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
- who: r-0158f704, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification/what happens: state that the contract is dormant (zero balance, zero activity)
    as the rules require; key-state: the member''s identity and whether it already has code was not read'
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: signed actions recover with ECDSA and compare to a listed member; first
    refuter''s plural wording and missing-balance objections were fixed by the author; the second refuter disagreed
    that the card does not call the contract dormant and that the member''s key state is unread: the card states
    no live or dormant state, only that the contract holds nothing, and claims nothing about the member''s code,
    which is its stated limit; kept as a notice for the verifier to judge.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: _consensusReached recovers with ECDSA.recover and compares to isMember (Fantastic12.sol:633-634); addMembers, rageQuit and zero ETH/DAI balances read by checks."
  claims: "e14e33090168d68a64f106d8d5a831a497164aaa412cd5f1ee4b38a582f5eab0"
related: []
---

## What happens

Signed actions pass when each signature recovers with ECDSA to a listed member. A member whose account takes real code stops counting. It holds no ETH and none of the token it stores, at the block.

## Evidence

- [_consensusReached](https://etherscan.io/address/0x0158f70495d3c980d4b25036bbe5bb2973c49376#code) recovers each signature with ECDSA and compares it to the listed member.

## Reviewer notes

### Mechanism

ecdsa and cmp show the recovery compared with the listed member; add shows signed member addition; quit shows a member leaving by its own call.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for members with code: the recovery and comparison (ecdsa, cmp) have none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
