---
id: contract-7af05ffe-fixed-gas-recovery
format: 2
title: An unfunded Oraclize token game whose rolls can never settle under EIP-8151
status: candidate
severity: CRITICAL
justification: The 3,000 gas is a literal operand; not a proxy, no upgrade function, and no owner setter reaches
  it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7af05ffe5f5d144fe89a425af81bae6f9c7f6853'
  code: bytecode
  code_url: https://etherscan.io/address/0x7af05ffe5f5d144fe89a425af81bae6f9c7f6853#code
  copies: 1
  upgradeable: 'no'
  admin: '0x67decb8b210254841fa74b51a0367cbcaf168589'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Redeploy with a gas-forwarding ecrecover or another randomness source before funding this game again.
evidence_level: bytecode
checks:
- id: gascall
  bytecode: '0x7af05ffe5f5d144fe89a425af81bae6f9c7f6853'
  has: 60006001610bb8f1
  says: the runtime code calls the ecrecover precompile (address 1) with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cbsel
  selector: '0x7af05ffe5f5d144fe89a425af81bae6f9c7f6853'
  fn: __callback(bytes32,string,bytes)
  says: the Oraclize proof callback is in the dispatcher
  for:
  - what
- id: rollsel
  selector: '0x7af05ffe5f5d144fe89a425af81bae6f9c7f6853'
  fn: roll(uint256)
  says: players roll through roll(uint256)
  for:
  - what
- id: noproxy
  storage: '0x7af05ffe5f5d144fe89a425af81bae6f9c7f6853'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - justification
- id: noupgrade
  selector: '0x7af05ffe5f5d144fe89a425af81bae6f9c7f6853'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: s11
  storage: '0x7af05ffe5f5d144fe89a425af81bae6f9c7f6853'
  slot: '0xb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: three rolls have been requested
  for:
  - what
- id: s12
  storage: '0x7af05ffe5f5d144fe89a425af81bae6f9c7f6853'
  slot: '0xc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: three rolls have been settled
  for:
  - what
- id: s12a
  storage: '0x7af05ffe5f5d144fe89a425af81bae6f9c7f6853'
  slot: '0xc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  at: 6302590
  says: two rolls were settled before block 6,302,591
  for:
  - evidence-2
  - what
- id: s12b
  storage: '0x7af05ffe5f5d144fe89a425af81bae6f9c7f6853'
  slot: '0xc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  at: 6302591
  says: the third roll was settled at block 6,302,591
  for:
  - evidence-2
  - what
- id: cbtx
  tx: '0x5ec653e831f7ab898be8cfb8261cbfbb440abf78558f0583e5da6047d6a79ddd'
  to: '0x7af05ffe5f5d144fe89a425af81bae6f9c7f6853'
  ok: true
  says: the proof callback at block 6,302,591, sent by 0x00004242f4449d49ec9c64ad6f9385a56b2a6297, succeeded
  for:
  - evidence-2
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7af05ffe5f5d144fe89a425af81bae6f9c7f6853'
  is: '0'
  says: the contract holds no ETH
  for:
  - action
  - what
- id: price
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: getPrice(string,uint256)(uint256)
  args:
  - random
  - '250000'
  from: '0x7af05ffe5f5d144fe89a425af81bae6f9c7f6853'
  is: '5042379346001950'
  says: the oracle charges this contract about 0.005 ETH for a random number
  for:
  - what
- id: rollrev
  call: '0x7af05ffe5f5d144fe89a425af81bae6f9c7f6853'
  fn: roll(uint256)()
  args:
  - '100'
  from: '0x67decb8b210254841fa74b51a0367cbcaf168589'
  reverts: true
  says: a roll of 100 tokens by the owner, who holds them, reverts at the block
  for:
  - action
  - what
- id: n3a
  nonce: '0x00004242f4449d49ec9c64ad6f9385a56b2a6297'
  is: 62191
  at: 13000000
  says: the contract's oracle sender's count at block 13,000,000 (2021)
  for:
  - what
- id: n3b
  nonce: '0x00004242f4449d49ec9c64ad6f9385a56b2a6297'
  is: 62191
  says: unchanged at the block
  for:
  - what
- id: s3unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x00004242f4449d49ec9c64ad6f9385a56b2a6297'
  is: '0x0000000000000000000000000000000000000000'
  says: that sender is not a registered callback address of the connector at the block
  for:
  - what
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the Provable resolver the contract stores names connector 0x3dbd...fcf6
  for:
  - notes
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - notes
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the connector's admin is an account with no code
  for:
  - notes
- id: owner
  storage: '0x7af05ffe5f5d144fe89a425af81bae6f9c7f6853'
  slot: '0x8'
  is: '0x00000000000000000000000067decb8b210254841fa74b51a0367cbcaf168589'
  says: the owner is 0x67de...8589
  for:
  - notes
- id: takeall
  selector: '0x7af05ffe5f5d144fe89a425af81bae6f9c7f6853'
  fn: takeAll()
  says: the owner's takeAll is in the dispatcher
  for:
  - notes
- id: n1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: Provable's first known sender's count at block 12,000,000
  for:
  - notes
- id: n1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - notes
- id: n2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: Provable's second known sender's count at block 14,000,000
  for:
  - what
- id: n2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
  for:
  - what
- id: n2-unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's later sender is not registered either
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-7af05ffe, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the card must say the Oraclize oracle has looked silent since early 2022 (Provable''s
    later sender unchanged since block 14,000,000), not only that this contract''s sender is silent since 2021;
    it may add that neither sender is a registered callback address today. (the card was edited after this answer)'
- who: reader-21, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified BULLSHITTOKEN dice game: its Oraclize proof check gives ecrecover a constant 3,000
    gas, no proxy or upgrade, so no roll settles under EIP-8151. PQ-14 CRITICAL, re-rated from MEDIUM. Three rolls
    settled in 2018; holds no ETH for the oracle fee so a roll reverts today (dormant). Correction from the refuter:
    what-3 now says Oraclize''s known senders are silent since early 2022 and none is registered, backed by the
    second sender''s nonce and cbAddress checks; I shortened what-1 to fit. Candidate on bytecode evidence.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: gascall confirms a literal 3,000-gas CALL to precompile 1 (60006001610bb8f1); noproxy/noupgrade leave no update path; all other checks ok, none filed for this address"
  claims: "e8082202d22bfa80112168c51e81951cb8f3440f8f0d54c3c5143c578fc85e91"
related: []
---

## What happens

Rolls take a random number from Oraclize, whose proof it checks with ecrecover on a fixed 3,000 gas; under EIP-8151 no roll can settle. Three rolls settled in 2018; it holds no ETH for the oracle fee, so a roll reverts. Oraclize's known senders are silent since early 2022; none is registered.

## Evidence

- The [runtime code](https://etherscan.io/address/0x7af05ffe5f5d144fe89a425af81bae6f9c7f6853#code) calls the signature precompile with a constant 3,000 gas.
- Its last [proof callback](https://etherscan.io/tx/0x5ec653e831f7ab898be8cfb8261cbfbb440abf78558f0583e5da6047d6a79ddd) (2018) settled the third roll.

## Reviewer notes

### Mechanism

Unverified token (name() BULLSHITTOKEN) with an Oraclize randomDS game. roll(n) accepts n of 100 or 1,000 (10 only above 128 ETH held), moves n tokens to the owner, queues the roller in mappings 9/10 at index slot 0xb and asks the oracle for a random number. The proof callback (0x38bbfa50, gated on the connector's cbAddress) runs the randomDS proof check, whose verifySig calls safer_ecrecover twice (v 27 and 28, bytecode 0x3be8 and 0x3ca0) into the routine at 0x47e2: PUSH1 0 PUSH1 1 PUSH2 0x0bb8 CALL, a literal 3,000 gas to address 1, the only such call in the code. Under EIP-8151 a successful recovery costs at least 3,200, so the call fails, no key matches and the proof is rejected: the callback emits LedgerFailed and re-requests, never paying. Slots 0xb and 0xc are both 3: three rolls requested and settled at blocks 6,302,497 to 6,302,591, the last by tx 0x5ec6...9ddd from Provable's sender 0x00004242...6297. At the block the contract holds 0 ETH and the oracle price is about 0.005 ETH, so roll(100) from the owner reverts; with 1 ETH held (state override) it succeeds, so the game is dormant, not closed: receiveFromGame is payable. Owner 0x67de...8589 (slot 8, an account with no code) has addGame, awardToken, forceRoll and takeAll; none touches the gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An update path: EIP-1967 slot empty, no upgradeTo selector, no DELEGATECALL (scaffold); the owner's functions are addGame, forceRoll, takeAll and awardToken, none of which changes the 3,000 gas.
- Ruled out: Path closed for good: a roll works again once the contract holds ETH for the oracle fee (eth_call with a 1 ETH balance override succeeded), and the connector's admin 0xa35f...61cb, an account with no code, can register a callback sender with addCbAddress.
- Ruled out: Funds locked: the contract holds 0 ETH; the owner's takeAll sends the balance to the owner, so the impact is liveness.
- Ruled out: A pending roll: slots 0xb and 0xc are both 3, so no roll waits for a callback.
- Ruled out: Brief's known Provable senders: 0x26588a93...2d51 at nonce 584,553 at blocks 12,000,000 and 26,438,999; 0x000042425e...324b at 63,426 at 14,000,000 and at the block. This contract's own sender was a third one, 0x00004242f4...6297.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
