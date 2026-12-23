---
id: contract-2abf5eee-rotate-signer-before-migrating
format: 2
title: Dice game's bet signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Bets stop if the signer's account takes real code; either owner can install a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2abf5eeeebd3d0a19c7acefdd2ef6be00ae6c427'
  code: bytecode
  code_url: https://etherscan.io/address/0x2abf5eeeebd3d0a19c7acefdd2ef6be00ae6c427#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1985
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the bet signer with setSecretSigner before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: placebet
  selector: '0x2abf5eeeebd3d0a19c7acefdd2ef6be00ae6c427'
  fn: placeBet(uint256,uint256,uint256,uint256,bytes32,bytes32,uint256)
  says: the game has a placeBet function
  for:
  - what
- id: recover
  bytecode: '0x2abf5eeeebd3d0a19c7acefdd2ef6be00ae6c427'
  has: 90855afa15
  says: the code calls the ecrecover precompile (0x01) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x2abf5eeeebd3d0a19c7acefdd2ef6be00ae6c427'
  has: 6004546001600160a01b039081169116149050610ce7576040805162461bcd60e51b815260206004820152601d60248201527f4543445341207369676e6174757265206973206e6f742076616c69642e
  says: the recovered address is compared with storage slot 4, else it reverts 'ECDSA signature is not valid.'
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x2abf5eeeebd3d0a19c7acefdd2ef6be00ae6c427'
  fn: secretSigner()(address)
  is: '0x24cf113f8a3c768085f269bb32c1cb5485a18fda'
  says: the stored signer at the block
  for:
  - justification
  - what
- id: setter-store
  bytecode: '0x2abf5eeeebd3d0a19c7acefdd2ef6be00ae6c427'
  has: 6000546001600160a01b03163314806117ab57506001546001600160a01b031633145b6117e6
  says: the setter requires the caller to be owner1 (slot 0) or owner2 (slot 1)
  for:
  - action
  - evidence-2
  - justification
- id: set-owner1
  call: '0x2abf5eeeebd3d0a19c7acefdd2ef6be00ae6c427'
  fn: setSecretSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0xa0e8e9caa18b2e33158b8acd352b01b900ddea38'
  is: ''
  says: owner1 can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: set-owner2
  call: '0x2abf5eeeebd3d0a19c7acefdd2ef6be00ae6c427'
  fn: setSecretSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x04f87645ca7ea324800bff5996361ac9060ecde8'
  is: ''
  says: owner2 can replace the signer
  for:
  - evidence-2
  - justification
- id: set-nonowner
  call: '0x2abf5eeeebd3d0a19c7acefdd2ef6be00ae6c427'
  fn: setSecretSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x24cf113f8a3c768085f269bb32c1cb5485a18fda'
  reverts_with: OnlyOwner methods called by non-owner.
  says: anyone else, the signer included, cannot
  for:
  - action
  - evidence-2
- id: no-1271
  bytecode: '0x2abf5eeeebd3d0a19c7acefdd2ef6be00ae6c427'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: stopped
  call: '0x2abf5eeeebd3d0a19c7acefdd2ef6be00ae6c427'
  fn: stopped()(bool)
  is: 'false'
  says: the game is not stopped
  for:
  - what
- id: locked
  call: '0x2abf5eeeebd3d0a19c7acefdd2ef6be00ae6c427'
  fn: lockedInBets()(uint256)
  is: '0'
  says: no player funds are locked in open bets
  for:
  - whose
- id: withdraw-gate
  call: '0x2abf5eeeebd3d0a19c7acefdd2ef6be00ae6c427'
  fn: withdrawFunds(address,uint256)()
  args:
  - '0xa0e8e9caa18b2e33158b8acd352b01b900ddea38'
  - '1'
  from: '0xa0e8e9caa18b2e33158b8acd352b01b900ddea38'
  is: ''
  says: an owner can withdraw the balance without a signature
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2abf5eee, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified dice game: a bet commit is accepted only with an ECDSA signature (all gas) recovering
    to secretSigner in slot 4; either owner (slots 0 and 1, plain accounts) can replace it with setSecretSigner;
    the signer has no call of its own. Re-rated LOW -> INFORMATIONAL PQ-17 (migration notice). In use: holds 1.1
    ETH house bankroll, not stopped, no player money in open bets. Candidate on bytecode evidence. Refuter agreed;
    no correction by the reader.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: placeBet compares ecrecover result with slot 4 (bytecode checks ok), signer 0x24cf...5fda; setSecretSigner runs for either owner, refuses others"
  claims: "2144b8f47cf8a143513a32aa76521db199a5bc73534f505e78006ddf7e9380ed"
related: []
---

## What happens

This dice game takes a bet only with a commit signed by one stored signer key, recovered with ECDSA. If that signer's account takes real code, every bet is refused; an EIP-7702 delegation keeps working. The game is not stopped at the block.

## Evidence

- The [bytecode](https://etherscan.io/address/0x2abf5eeeebd3d0a19c7acefdd2ef6be00ae6c427#code) recovers the bet signature and reverts unless it matches the stored signer.
- Its [setSecretSigner](https://etherscan.io/address/0x2abf5eeeebd3d0a19c7acefdd2ef6be00ae6c427#code) replaces that signer and runs for either owner.

## Reviewer notes

### Mechanism

placeBet (selector 0x403a0a78) hashes the commit and calls the ecrecover precompile with all remaining gas (bytecode 0x0c69: GAS STATICCALL), then compares the result with storage slot 4 (secretSigner(), 0x24cf113f...5fda at the block, an account without code) and reverts with 'ECDSA signature is not valid.' on mismatch. setSecretSigner (0xd702087f, body near 0x1788) requires msg.sender to be slot 0 (owner1, 0xa0e8...ea38) or slot 1 (owner2, 0x04f8...cde8), both accounts without code, then writes slot 4. Settling, refunds, withdrawals and kill are owner, croupier or withdrawer functions that check no signature. The game is not stopped and lockedInBets is 0, so the 1.1 ETH it holds is the house's bankroll.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a second path to place a bet: no other selector in the dispatcher takes a bet, and placeBet has no branch that skips the signer comparison.
- Ruled out: an ERC-1271 path for a signer with code: the bytes 1626ba7e do not appear in the code.
- Ruled out: a gas amount fixed in the code: the recovery forwards all gas (GAS STATICCALL), so no fixed-gas issue.
- Ruled out: address constants: the four PUSH20 values are fragments of revert strings, and the PUSH32 values are strings or event topics; the only key the signature is compared with is slot 4.
- Ruled out: a closed path: stopped() is false and both owners are live accounts without code, so the path is open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
