---
id: halfroulette-4c4d56ea-stipend-locked-payout
format: 2
title: 'HalfRoulette pays bettors by transfers its croupier or a refund sends'
status: confirmed
severity: INFORMATIONAL
justification: 'A coded bettor''s payout or refund reverts and its stake stays locked in the house; the owner needn''t pay it.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x4c4d56ea13c11050bfd660fbe85a8b0fda962823"
  name: "HalfRoulette"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4c4d56ea13c11050bfd660fbe85a8b0fda962823#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 847
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay with call, or keep a failed payout owed; until then the owner can withdraw the ETH and repay a player by hand.'
evidence_level: source
checks:
- id: record
  source: '0x4c4d56ea13c11050bfd660fbe85a8b0fda962823'
  file: HalfRoulette.sol
  line: 348
  has: 'bet.gambler = msg.sender;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x4c4d56ea13c11050bfd660fbe85a8b0fda962823'
  file: HalfRoulette.sol
  line: 708
  has: 'bet.gambler.transfer(amount);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0xe3568100f5cc915aa7664c5e920a4a6158521130d09b3e3295e43c9a83ea35b4'
  to: '0x4c4d56ea13c11050bfd660fbe85a8b0fda962823'
  ok: true
  says: 'the real payout, in block 7,106,847'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x8fa16e71350f567fd2bce9d33cff729e7fa45532'
  data: '0x00000000'
  from: '0x8fa16e71350f567fd2bce9d33cff729e7fa45532'
  at: 7106846
  override:
    '0x8fa16e71350f567fd2bce9d33cff729e7fa45532':
      code: '0x3415600657005b735e2e95ba53d6fce42b991ebf397e055fa89bf80031611fe0527fe1fdb4b4d40f2106af3c1f90a3c712b4539686567d72c60a97b44c53cf8ffff4610000527fb83b60b700000000000000000000000000000000000000000000000000000000610020526000600061002460007f0000000000000000000000000000000000000000000000000000000000000000734c4d56ea13c11050bfd660fbe85a8b0fda9628235af161200052611fe051735e2e95ba53d6fce42b991ebf397e055fa89bf8003103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000002386f26fc10000'
  says: 'a third party''s refundBet pays the stored bettor 0.01 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x8fa16e71350f567fd2bce9d33cff729e7fa45532'
  data: '0x00000000'
  from: '0x8fa16e71350f567fd2bce9d33cff729e7fa45532'
  at: 7106846
  override:
    '0x8fa16e71350f567fd2bce9d33cff729e7fa45532':
      code: '0x3415600657005b735e2e95ba53d6fce42b991ebf397e055fa89bf80031611fe0527fe1fdb4b4d40f2106af3c1f90a3c712b4539686567d72c60a97b44c53cf8ffff4610000527fb83b60b700000000000000000000000000000000000000000000000000000000610020526000600061002460007f0000000000000000000000000000000000000000000000000000000000000000734c4d56ea13c11050bfd660fbe85a8b0fda9628235af161200052611fe051735e2e95ba53d6fce42b991ebf397e055fa89bf8003103612020526040612000f3'
    '0x5e2e95ba53d6fce42b991ebf397e055fa89bf800':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: owner
  storage: '0x4c4d56ea13c11050bfd660fbe85a8b0fda962823'
  slot: '0x0'
  is: '0x000000000000000000000000b99621c6cf480c05f6daf4f48019a052c9dd4ca0'
  says: 'the owner is 0xb99621c6'
  for: [evidence-2, notes]
- id: locked
  call: '0x4c4d56ea13c11050bfd660fbe85a8b0fda962823'
  fn: lockedInBets()(uint256)
  is: 0
  says: 'no bet is open'
  for: [evidence-2, whose, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x4c4d56ea13c11050bfd660fbe85a8b0fda962823']
  is: 564607721325461178
  says: 'the contract holds 0.5646 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a299f8-900e-7222-82be-9159206f648c, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settleBet is croupier-only and refundBet open, both pay by transfer; push pays and coded bettor reverts; lockedInBets 0, 0.5646 ETH held is the house's."
  claims: "3d45621c87f1a00333476eefcb41c604440b0f9e81e3e4b2f9440d7f2b47bc83"
related: []
---

## What happens

HalfRoulette stores each bettor, and the house's settle call pays its win with transfer. If the bettor's account has code that can't take the 2,300-gas stipend, neither the settlement nor the refund goes through, and the stake and the win stay in the contract.

## Evidence

- [settleBet and refundBet](https://etherscan.io/address/0x4c4d56ea13c11050bfd660fbe85a8b0fda962823#code) pay the stored bettor with transfer, and only the house can settle; a refusal reverts the call.
- [The contract](https://etherscan.io/address/0x4c4d56ea13c11050bfd660fbe85a8b0fda962823#code) holds 0.5646 ETH and no open bet. Its owner, 0xb99621c6, can send free ETH to any address, but nothing obliges it.

## Reviewer notes

### Mechanism

placeBet stores msg.sender as bet.gambler (line 348); it needs a commit signed by the house. settleBet and settleBetUncleMerkleProof (croupiers only) and refundBet (anyone, once the bet has expired) clear the bet and pay it with transfer (line 708), so a refusal undoes everything and lockedInBets stays up.

The owner's path: withdrawFunds(beneficiary, amount), only the owner 0xb99621c6, for ETH not set aside. Nothing obliges the owner, so this does not take the contract out (the lead on #4338, 2026-12-22).

At the block: balance 0.5646 ETH, lockedInBets 0: nothing is owed. Dormant until the house signs a new bet; the last payout was in block 7,106,847.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 7,106,847), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the bettor can make: none; refundBet pays by the same transfer.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
