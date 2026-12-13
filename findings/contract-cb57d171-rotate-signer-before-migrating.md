---
id: contract-cb57d171-rotate-signer-before-migrating
format: 2
title: Staking whitelist key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the whitelist key's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb57d171682817ad3c2dcab473770ac43725f65f'
  label: 'deployed by DuckDaoDime: Deployer'
  code: bytecode
  code_url: https://etherscan.io/address/0xcb57d171682817ad3c2dcab473770ac43725f65f#code
  copies: 17
  family: c24dc0039b23a25d83d875688306753f
  upgradeable: 'no'
  admin: '0xd408edf30ddeddea353accb987198129e95b9207'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the whitelist key with secondarySetup, keeping the harvest start time, before that key's account
  takes real code.
evidence_level: bytecode
checks:
- id: code
  code: '0xcb57d171682817ad3c2dcab473770ac43725f65f'
  is: contract
  says: the address holds contract code
  for:
  - notes
- id: sel-stake
  selector: '0xcb57d171682817ad3c2dcab473770ac43725f65f'
  fn: stake(uint256,bytes)
  says: the code has the stake function that takes a signature
  for:
  - what
- id: sel-secondary
  selector: '0xcb57d171682817ad3c2dcab473770ac43725f65f'
  fn: secondarySetup(uint256,address)
  says: the code has secondarySetup
  for:
  - action
- id: sel-initial
  selector: '0xcb57d171682817ad3c2dcab473770ac43725f65f'
  fn: initialSetup(uint256,uint256,uint256,uint256,uint256,uint256[],uint256,uint256[])
  says: the code has initialSetup
  for:
  - what
- id: window
  bytecode: '0xcb57d171682817ad3c2dcab473770ac43725f65f'
  has: 5b60026001556004544211801561070c575060055442105b
  says: stake requires the time to be after slot 4 and before slot 5
  for:
  - what
- id: verified-gate
  bytecode: '0xcb57d171682817ad3c2dcab473770ac43725f65f'
  has: 5b336000908152600f602052604081205460ff1615611876
  says: an account already marked verified skips the signature; others go to the recovery
  for:
  - what
- id: ecrecover
  bytecode: '0xcb57d171682817ad3c2dcab473770ac43725f65f'
  has: 60019260a080820193601f1981019281900390910190855afa15
  says: the signature is recovered by a call to precompile 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: recover-cmp
  bytecode: '0xcb57d171682817ad3c2dcab473770ac43725f65f'
  has: 5b601a549091506001600160a01b03166118e08285611add565b
  says: the recovered address is compared with the address stored in slot 0x1a
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcb57d171682817ad3c2dcab473770ac43725f65f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: slot-key
  storage: '0xcb57d171682817ad3c2dcab473770ac43725f65f'
  slot: '0x1a'
  is: '0x00000000000000000000000087b262a1f0d7bebabea91183f9901efde158bbd8'
  says: slot 0x1a holds the whitelist key
  for:
  - evidence-2
- id: signer
  call: '0xcb57d171682817ad3c2dcab473770ac43725f65f'
  fn: verifyAddress()(address)
  is: '0x87b262a1f0d7bebabea91183f9901efde158bbd8'
  says: verifyAddress returns the same key
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x87b262a1f0d7bebabea91183f9901efde158bbd8'
  is: empty
  says: the key's account has no code
  for:
  - evidence-2
- id: setter
  bytecode: '0xcb57d171682817ad3c2dcab473770ac43725f65f'
  has: 5b600691909155601a80546001600160a01b0319166001600160a01b03909216919091179055565b
  says: secondarySetup writes its first argument to slot 6 and its address to slot 0x1a
  for:
  - action
  - evidence-2
  - justification
- id: setter-owner
  bytecode: '0xcb57d171682817ad3c2dcab473770ac43725f65f'
  has: 5b6000546001600160a01b03908116911614610e1257
  says: secondarySetup proceeds only when the caller equals the owner in slot 0
  for:
  - action
  - evidence-2
  - justification
- id: reopen
  bytecode: '0xcb57d171682817ad3c2dcab473770ac43725f65f'
  has: 5b6000546001600160a01b039081169116146116f857
  says: initialSetup proceeds only when the caller is the owner, then rewrites the staking times
  for:
  - what
- id: owner
  call: '0xcb57d171682817ad3c2dcab473770ac43725f65f'
  fn: owner()(address)
  is: '0xd408edf30ddeddea353accb987198129e95b9207'
  says: the owner at the block
  for:
  - evidence-2
  - justification
  - what
- id: owner-slot
  storage: '0xcb57d171682817ad3c2dcab473770ac43725f65f'
  slot: '0x0'
  is: '0x000000000000000000000000d408edf30ddeddea353accb987198129e95b9207'
  says: slot 0, which the setters compare with the caller, holds the owner
  for:
  - notes
- id: owner-code
  code: '0xd408edf30ddeddea353accb987198129e95b9207'
  is: empty
  says: the owner has no code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0xd408edf30ddeddea353accb987198129e95b9207'
  min: 1065
  says: the owner has sent at least 1,065 transactions
  for:
  - evidence-2
  - justification
  - what
- id: start
  call: '0xcb57d171682817ad3c2dcab473770ac43725f65f'
  fn: stakingStartTime()(uint256)
  is: '1615903200'
  says: staking opened on 2021-03-16
  for:
  - what
- id: finish
  call: '0xcb57d171682817ad3c2dcab473770ac43725f65f'
  fn: stakingFinishTime()(uint256)
  is: '1615907700'
  says: staking closed on 2021-03-16
  for:
  - what
- id: harvest
  call: '0xcb57d171682817ad3c2dcab473770ac43725f65f'
  fn: harvestStartTime()(uint256)
  is: '1615908600'
  says: the current harvest start time, which secondarySetup accepts again because it is after the finish time
  for:
  - action
- id: total
  call: '0xcb57d171682817ad3c2dcab473770ac43725f65f'
  fn: totalStaked()(uint256)
  is: '50000000000'
  says: 50,000 USDC was staked
  for:
  - what
- id: limit
  call: '0xcb57d171682817ad3c2dcab473770ac43725f65f'
  fn: stakingLimit()(uint256)
  is: '50000000000'
  says: the staking cap is 50,000 USDC, so it is full
  for:
  - what
- id: deposit-token
  call: '0xcb57d171682817ad3c2dcab473770ac43725f65f'
  fn: depositToken()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the staked token is USDC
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
- who: r-cb57d171, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified staking contract: new accounts stake only with a signature from the whitelist key
    in slot 0x1a; the owner, a live account, can replace it with secondarySetup: migration notice, INFORMATIONAL
    (PQ-17), down from the study''s LOW. Staking closed in 2021 with its cap full, but initialSetup has no one-time
    guard, so the owner can reopen it (dormant). Bytecode evidence, a candidate; the refuter agreed. Reader: no
    correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares ecrecover with slot 0x1a (verifyAddress); owner-gated secondarySetup writes it; start/finish 1615903200/1615907700 are 2021-03-16; totalStaked == stakingLimit."
  claims: "febb53ebb6587f2a4d1fdae83ca582abbd994ee058246c85cfc41084ed53d190"
related: []
---

## What happens

New accounts stake USDC here only with a signature from a stored whitelist key. If that key's account takes real code, new accounts cannot stake; an EIP-7702 delegation still works. Staking ended in March 2021 with its cap full; the owner can open it again.

## Evidence

- The [code](https://etherscan.io/address/0xcb57d171682817ad3c2dcab473770ac43725f65f#code) compares the recovered address with the stored key and asks no account through ERC-1271.
- The stored [key](https://etherscan.io/address/0x87b262a1f0d7bebabea91183f9901efde158bbd8) has no code; the owner, an account without code that has sent 1,065 transactions, can replace it.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode. stake(uint256,bytes) first requires stakingStartTime < now < stakingFinishTime (slots 4 and 5, revert 'not a staking time'). It then calls an internal check: if isVerified[caller] (mapping slot 0x0f) is set it passes; otherwise it hashes keccak256(caller, this), recovers the signer with ecrecover (precompile 1, all gas forwarded) and requires it to equal slot 0x1a, which verifyAddress() returns (revert 'invalid password'). On success it sets isVerified[caller]. secondarySetup(uint256,address) is owner-only (slot 0 compared with the caller), requires its first argument >= stakingFinishTime, and writes it to harvestStartTime (slot 6) and the address to slot 0x1a, so the owner can replace the key by passing the current harvestStartTime again. initialSetup is owner-only with no one-time guard and rewrites stakingStartTime, stakingFinishTime and the staking limits (slots 4, 5, 0x0b, 0x0c), so the owner can reopen staking. At the block the window ended on 2021-03-16 and totalStaked equals stakingLimit (50,000 USDC); the contract holds nothing.

### Checks

- Header facts: this address alone, at block 26,438,999; 17 addresses run this code.
- Ruled out: an ERC-1271 path for a key with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a closed path: initialSetup has no one-time guard, and the owner is an account without code that has sent 1,065 transactions, so staking can reopen.
- Ruled out: a direct path: an account already marked verified stakes without a signature, but a new account needs one; the card says new accounts.
- Ruled out: a gas problem: the recovery forwards all gas (GAS before STATICCALL), so the higher price does not break it by itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
