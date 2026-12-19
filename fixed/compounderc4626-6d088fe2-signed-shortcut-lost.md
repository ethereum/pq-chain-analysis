---
id: compounderc4626-6d088fe2-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its account to real code loses permit; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6d088fe2500da41d7fa7ab39c76a506d7c91f53b'
  name: CompoundERC4626
  code: verified
  code_url: https://etherscan.io/address/0x6d088fe2500da41d7fa7ab39c76a506d7c91f53b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve instead of signing a permit before moving the account to real code.
evidence_level: source
checks:
- id: src
  source: '0x6d088fe2500da41d7fa7ab39c76a506d7c91f53b'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 130
  - 154
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover and requires it to equal the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: req
  source: '0x6d088fe2500da41d7fa7ab39c76a506d7c91f53b'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: appr
  source: '0x6d088fe2500da41d7fa7ab39c76a506d7c91f53b'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 68
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: the holder can approve a spender directly
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x6d088fe2500da41d7fa7ab39c76a506d7c91f53b'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0, so no one holds a balance
  for:
  - what
- id: live
  call: '0x6d088fe2500da41d7fa7ab39c76a506d7c91f53b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xE3C8ac1EF5630ded240cA5ae4BFd4698F85f7E90'
  - '0x1111111111111111111111111111111111111111'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x4b7486d03554039dcc8019b86836c468c8716fe73994a13c2f29a8bb0129295f'
  - '0x7b195ced2360c3840864934d22b00a85cee84ec3aa974a6fb4f273ec5147d0c8'
  says: a valid permit signature by a key is accepted
  is: 0x
  for:
  - what
- id: bad
  call: '0x6d088fe2500da41d7fa7ab39c76a506d7c91f53b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x1111111111111111111111111111111111111111'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x4b7486d03554039dcc8019b86836c468c8716fe73994a13c2f29a8bb0129295f'
  - '0x7b195ced2360c3840864934d22b00a85cee84ec3aa974a6fb4f273ec5147d0c8'
  says: the same permit arguments for another owner revert with INVALID_SIGNER
  reverts_with: INVALID_SIGNER
  for:
  - notes
- id: stub
  call: '0x6d088fe2500da41d7fa7ab39c76a506d7c91f53b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x1111111111111111111111111111111111111111'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x4b7486d03554039dcc8019b86836c468c8716fe73994a13c2f29a8bb0129295f'
  - '0x7b195ced2360c3840864934d22b00a85cee84ec3aa974a6fb4f273ec5147d0c8'
  says: the same call with code at that owner that answers the ERC-1271 magic value still reverts with INVALID_SIGNER
  reverts_with: INVALID_SIGNER
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - what
- id: direct
  call: '0x6d088fe2500da41d7fa7ab39c76a506d7c91f53b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0xE3C8ac1EF5630ded240cA5ae4BFd4698F85f7E90'
  is: 'true'
  says: the holder's direct approve succeeds
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x6d088fe2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires recoveredAddress == owner (ERC20.sol:130-154); approve works directly; live permit accepted, stub with ERC-1271 owner still reverts INVALID_SIGNER."
  claims: "21dd80107cba96215989850a6f12d31fcf5ac810c30c239db04eb7c5557660ec"
related: []
---

## What happens

Permit approves a spender by ECDSA signature; approve works directly. Permit needs the recovered address to equal the owner, so an account with real code cannot sign one. Total supply is 0 and no one holds a balance at the block; a valid permit signature is accepted.

## Evidence

- [permit](https://etherscan.io/address/0x6d088fe2500da41d7fa7ab39c76a506d7c91f53b#code) recovers the signer with ecrecover and requires it to equal the owner.

## Reviewer notes

### Mechanism

src and req show permit recovering with ecrecover and comparing to the owner. stub shows the same call with owner code answering the magic value still reverts like bad, so no ERC-1271 branch asks the owner. live shows a valid signature accepted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: stub reverts exactly as bad does.
- Ruled out: direct approve still works (direct).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
