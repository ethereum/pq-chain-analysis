---
id: contract-11832c44-fixed-gas-recovery
format: 2
title: An Oraclize dice game settled 2018; its open round can never close
status: confirmed
severity: CRITICAL
justification: The 3,000 gas is a literal call operand; not a proxy, and the owner's seven setters touch fees and
  limits only.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11832c44e8bebb07319243c905653959138c9f9a'
  code: bytecode
  code_url: https://etherscan.io/address/0x11832c44e8bebb07319243c905653959138c9f9a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Redeploy with a gas-forwarding ecrecover or another randomness source before anyone bets in the open round
  again.
evidence_level: bytecode
checks:
- id: gascall
  bytecode: '0x11832c44e8bebb07319243c905653959138c9f9a'
  has: 60006001610bb8f1
  says: the runtime code calls the ecrecover precompile with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cbgate
  selector: '0x11832c44e8bebb07319243c905653959138c9f9a'
  fn: __callback(bytes32,string,bytes)
  says: the 3-argument Oraclize proof callback (0x38bbfa50) is in the dispatcher
  for:
  - what
- id: notproxy
  code: '0x11832c44e8bebb07319243c905653959138c9f9a'
  is: contract
  says: the address runs its own code, not a proxy
  for:
  - justification
- id: setters
  selector: '0x11832c44e8bebb07319243c905653959138c9f9a'
  fn: setCommission(uint256)
  says: the owner's setCommission is in the dispatcher, alongside the other fee/limit setters; none reaches the
    recovery
  for:
  - justification
- id: gi0
  storage: '0x11832c44e8bebb07319243c905653959138c9f9a'
  slot: '0xc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  at: 5579520
  says: gameIndex was 0 before the 2018 callback
  for:
  - what
- id: gi1
  storage: '0x11832c44e8bebb07319243c905653959138c9f9a'
  slot: '0xc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  at: 5579521
  says: the callback settled game 0 and moved to game 1
  for:
  - what
- id: gib
  call: '0x11832c44e8bebb07319243c905653959138c9f9a'
  fn: gameIndex()(uint256)
  is: '1'
  says: the game is still game 1 at the block
  for:
  - what
- id: won
  call: '0x11832c44e8bebb07319243c905653959138c9f9a'
  fn: getWinningsBalance(address)(uint256)
  args:
  - '0xf4250025f6de3948a989f81ac3cdf7e3bcdb4b88'
  is: '16969696969696970'
  at: 5579521
  says: game 0 credited 0xf425 with 0.01697 ETH
  for:
  - whose
- id: wonb
  call: '0x11832c44e8bebb07319243c905653959138c9f9a'
  fn: getWinningsBalance(address)(uint256)
  args:
  - '0xf4250025f6de3948a989f81ac3cdf7e3bcdb4b88'
  is: '0'
  says: 'that credit was claimed since: zero at the block'
  for:
  - whose
- id: winlog
  logs: '0x11832c44e8bebb07319243c905653959138c9f9a'
  topic: '0xbb60707fdc8534f54545ae4fc12fde1cc2549a9a39f8f382e1411f7492aa792f'
  from: 5579521
  to: 5579521
  count: 1
  has: f4250025f6de3948a989f81ac3cdf7e3bcdb4b88
  says: the 2018 callback's settlement event names 0xf425
  for:
  - evidence-2
- id: owner
  storage: '0x11832c44e8bebb07319243c905653959138c9f9a'
  slot: '0x5'
  is: '0x000000000000000000000000114138dd2f566c10144b8da555e7af19c56b2763'
  says: the owner is 0x1141...2763
  for:
  - whose
- id: fee
  call: '0x11832c44e8bebb07319243c905653959138c9f9a'
  fn: zoomraffleFee()(uint256)
  is: '530303030303030'
  says: the owner's recorded fee exceeds the balance
  for:
  - whose
- id: placebetsel
  selector: '0x11832c44e8bebb07319243c905653959138c9f9a'
  fn: placeBet(uint256)
  says: placeBet is still in the dispatcher
  for:
  - action
  - what
- id: minbet
  call: '0x11832c44e8bebb07319243c905653959138c9f9a'
  fn: minimumBet()(uint256)
  is: '10000000000000000'
  says: the game still takes 0.01 ETH bets
  for:
  - action
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x11832c44e8bebb07319243c905653959138c9f9a'
  is: '396944295762230'
  says: the contract holds 0.000397 ETH
  for:
  - whose
- id: cbtx
  tx: '0x96a2588105cb07a7f5aa7b93d4683be31344a7aaebbbb41e249dcdea9b37dede'
  to: '0x11832c44e8bebb07319243c905653959138c9f9a'
  ok: true
  says: the proof callback (0x38bbfa50) at block 5,579,521 was sent by 0x26588a9301b0428d95e6fc3a5024fce8bec12d51
  for:
  - evidence-2
  - what
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - notes
- id: n1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the first known sender's count at block 12,000,000
  for:
  - what
- id: n1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: n2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: the second known sender's count at block 14,000,000 (January 2022)
  for:
  - notes
- id: n2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
  for:
  - notes
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-11832c44-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified odd/even dice: the proof recovers with a literal 3,000 gas, no update path; no bet
    is pending (game 0 settled and claimed in 2018; game 1 has none), but placeBet and minimumBet are live, so any
    future bet''s settlement dies under EIP-8151; the 0.000397 ETH is the operator''s (collectFees reverts today
    from a 2018 fee shortfall, unrelated). Re-rated MEDIUM to CRITICAL by the PQ-14 rule (candidate). The first
    refuter''s objections were applied; a second round agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: runtime 0x33e5: CALL(3000, 0x01) in the randomDS proof check; no DELEGATECALL; every node check holds (gameIndex 1, minimumBet 0.01 ETH, owner setters leave the gas)"
  claims: "b9a8912626106a668416e536ebe3ced950819fabe1f2d13989485d17284582e0"
related: []
---

## What happens

A dice game settled its first round in 2018; placeBet still accepts stakes (minimumBet 0.01 ETH), but settling the next needs the same dead 3,000-gas ecrecover. Its callbacks were last answered by Provable's sender 0x26588a93...2D51, silent since early 2022; its admin can register a sender.

## Evidence

- The [runtime code](https://etherscan.io/address/0x11832c44e8bebb07319243c905653959138c9f9a#code) calls address 1 with a constant 3,000 gas.
- Its last [proof callback](https://etherscan.io/tx/0x96a2588105cb07a7f5aa7b93d4683be31344a7aaebbbb41e249dcdea9b37dede) (2018) was sent by Provable's own address, and settled game 0.

## Reviewer notes

### Mechanism

The runtime bytecode holds one occurrence of 60006001610bb8f1: a constant 3,000 gas forwarded to the ecrecover precompile, inside the randomDS proof check every settlement reaches. Three selectors route to it: 0x27dc297e, 0x38bbfa50 and 0x54718917, each gated on msg.sender == the stored connector's cbAddress(). Game 0 (even) settled in 2018 at block 5,579,521 (gameIndex 0 to 1), crediting 0xf425...4b88 0.01697 ETH, since claimed through claimWinnings. gameIndex() is now 1: placeBet (0x10fe7c48) is still in the dispatcher and minimumBet() is still 0.01 ETH, so nothing visibly stops a fresh bet; once enough players join, settling that round needs the same ecrecover, which EIP-8151 always fails, so it can never close. The 0.000397 ETH balance left is what remained after the 2018 payout, the operator's own accrued fee, not a pending bet; it sits below the recorded zoomraffleFee (0.000530 ETH), so collectFees reverts for the owner too, a shortfall unrelated to EIP-8151. The owner (slot 5, transferable through transferOwnership) has six parameter setters; none touches the literal 3,000-gas call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An update path: not a proxy, not upgradeable, and the 3,000 gas is a literal operand; none of the owner's six parameter setters or transferOwnership touches it.
- Ruled out: A pending bet at this balance: the two stale 0.01 ETH betsEven records are game 0's, already settled and claimed in 2018; game 1 (odd) currently has no bets, but placeBet still accepts new ones.
- Ruled out: An owner exit fixing anything: collectFees reverts for the owner too, but only because the recorded zoomraffleFee exceeds the balance, a 2018 shortfall unrelated to EIP-8151; it is not evidence of a lock this change caused.
- Ruled out: Not-affected (path closed for good): placeBet still accepts new bets and the connector's admin can still register a callback sender, so the oracle path is dormant, not closed.
- Ruled out: PQ-17 as a separate finding: the cbAddress check this game relies on is checked only inside this same fixed-gas recovery path; the PQ-14 card covers it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: confirmed by a second check of the runtime and every check.
