---
id: contract-575693d6-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit is the signed shortcut; the holder keeps the direct approve, so only the signature path is
  lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x575693d60ceb7e2e910f5acc7c9a8512bc0671ac'
  code: bytecode
  code_url: https://etherscan.io/address/0x575693d60ceb7e2e910f5acc7c9a8512bc0671ac#code
  copies: 3
  family: 6aa350353da5c92b14542cca465e7bbc
  upgradeable: 'no'
  admin: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: supply
  call: '0x575693d60ceb7e2e910f5acc7c9a8512bc0671ac'
  fn: totalSupply()(uint256)
  is: '800000000000000000000000'
  says: total supply is above zero
  for:
  - what
- id: permit-ok
  call: '0x575693d60ceb7e2e910f5acc7c9a8512bc0671ac'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000a1'
  - '1000'
  - '99999999999'
  - '28'
  - '0xbc8e23a3416aa638303712a3a9b74b04031358a5ee39586932ee7607ce748ed5'
  - '0x0e2c0b4bf1b32b666f96f0aa652a43cf57acc27c35b7d50f4cf77076446fb9fe'
  is: []
  says: a permit signed by the owner's key is accepted
  for:
  - evidence-1
  - justification
  - what
- id: bad-real
  call: '0x575693d60ceb7e2e910f5acc7c9a8512bc0671ac'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000a1'
  - '1000'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: INVALID_SIGNER
  says: an invalid signature is refused
  for:
  - what
- id: bad-stub
  call: '0x575693d60ceb7e2e910f5acc7c9a8512bc0671ac'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000a1'
  - '1000'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: INVALID_SIGNER
  says: the same invalid signature is still refused when the owner has code answering the ERC-1271 magic value
  for:
  - what
- id: approve-direct
  call: '0x575693d60ceb7e2e910f5acc7c9a8512bc0671ac'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '1000'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: 'true'
  says: the holder can approve directly
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x575693d6, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: the contract is named VaultCraft (VCX) on chain, not unnamed; action: left empty; should
    say holders keep approve and should approve before moving the account'
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence: unverified code): permit accepts the owner''s
    ECDSA signature only, approve works; live (supply nonzero, a valid signature accepted); the refuter agreed the
    core holds and objected only that the card names nothing (name() reads on chain, but the card makes no claim
    about it) and has no action.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok accepts a valid signature, bad-real and bad-stub revert INVALID_SIGNER with and without an ERC-1271 stub, approve-direct passes, supply is 8e23: live path."
  claims: "4f5fa225b67c08e0c9dbe9dcc4f93b3f10c47c7c07ea68cdb4e69a33e78575a5"
related: []
---

## What happens

This token accepts a permit signature only if it recovers to the owner. A holder whose account takes real code can no longer sign a permit, though approve from the holder still works. Total supply is above zero and a valid signature is accepted at the block, so the path is live.

## Evidence

- [Bytecode](https://etherscan.io/address/0x575693d60ceb7e2e910f5acc7c9a8512bc0671ac#code): a signature of a throwaway key is accepted for its own account.

## Reviewer notes

### Mechanism

permit-ok: a valid signature by an account passes. bad-real and bad-stub: an invalid signature reverts the same with and without ERC-1271-answering code at the owner, so no ERC-1271 branch is asked. approve-direct: the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: bad-stub reverts with the stub that returns the magic value, as bad-real does without it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
