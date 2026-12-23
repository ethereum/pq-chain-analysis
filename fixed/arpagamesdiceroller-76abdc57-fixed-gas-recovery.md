---
id: arpagamesdiceroller-76abdc57-fixed-gas-recovery
format: 2
title: Dice game can never settle a bet once EIP-8151 is live
status: confirmed
severity: CRITICAL
justification: Its randomness proof check gets a fixed 3,000 gas and always fails after the change; the code cannot
  be changed.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x76abdc570c37c8f9756b3506eafac501609177cc'
  name: ArpaGamesDiceRoller
  code: verified
  code_url: https://etherscan.io/address/0x76abdc570c37c8f9756b3506eafac501609177cc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x08697bac1e8e5d8e734c7bba42fb9216bdb5f07a'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the game paused and retire it before EIP-8151 activates; deploy a version without the fixed gas to
  continue.
evidence_level: source
checks:
- id: fixed-gas
  bytecode: '0x76abdc570c37c8f9756b3506eafac501609177cc'
  has: 60006001610bb8f1
  says: the deployed code calls the precompile 0x01 with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gas-src
  source: '0x76abdc570c37c8f9756b3506eafac501609177cc'
  file: ArpaGamesDiceRoller.sol
  line: 1301
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the recovery a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x76abdc570c37c8f9756b3506eafac501609177cc'
  file: ArpaGamesDiceRoller.sol
  line: 1166
  has: safer_ecrecover(_tosignh, 27, sigr, sigs)
  says: the proof's signatures are checked through safer_ecrecover
  for:
  - what
- id: returncode
  source: '0x76abdc570c37c8f9756b3506eafac501609177cc'
  file: ArpaGamesDiceRoller.sol
  lines:
  - 1207
  - 1210
  has: return 2;
  says: a proof that does not verify gives a nonzero return code
  for:
  - evidence-2
  - what
- id: refund
  source: '0x76abdc570c37c8f9756b3506eafac501609177cc'
  file: ArpaGamesDiceRoller.sol
  line: 2292
  has: playerTempAddress[_queryId].call.value(playerTempBetValue[_queryId])
  says: on a failed proof the callback refunds the player's bet
  for:
  - evidence-2
  - what
  - whose
- id: no-proxy
  storage: '0x76abdc570c37c8f9756b3506eafac501609177cc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0x76abdc570c37c8f9756b3506eafac501609177cc'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: paused
  call: '0x76abdc570c37c8f9756b3506eafac501609177cc'
  fn: gamePaused()(bool)
  is: true
  says: new bets are paused at the block
  for:
  - action
  - what
- id: owner
  call: '0x76abdc570c37c8f9756b3506eafac501609177cc'
  fn: owner()(address)
  is: '0x08697bac1e8e5d8e734c7bba42fb9216bdb5f07a'
  says: the owner, who can pause, unpause or retire the game
  for:
  - action
- id: owner-live
  nonce: '0x08697bac1e8e5d8e734c7bba42fb9216bdb5f07a'
  is: 69
  says: the owner is an account that has sent transactions
  for:
  - action
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x76abdc570c37c8f9756b3506eafac501609177cc'
  is: 0
  says: the game holds no ETH
  for:
  - what
- id: oraclize-a-old
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: oracle sender count in 2021
  for:
  - what
- id: oraclize-a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: oraclize-b-2021
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: oracle sender count in August 2021
  for:
  - what
- id: oraclize-b-2022
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: oracle sender count in January 2022
  for:
  - what
- id: oraclize-b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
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
- who: r-76abdc57, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: ARPA games dice roller (verified): every bet settles through a proof check with a fixed 3,000-gas
    recovery; a failed proof refunds the bet. no proxy and no upgrade or setter for that call, so CRITICAL PQ-14
    (fixed gas, no update path, whatever it holds); the oracle''s known senders have sent nothing since January
    2022, which the card says. Re-rated from MEDIUM; paused, holds 0 ETH. The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safer_ecrecover uses call(3000, 1, ...) (line 1301; bytecode 610bb8f1), and __callback (2262-2300) refunds every failed proof; no owner function changes the gas"
  claims: "654bd7beb4bae773f4b8eb5be982b27930b7c6163604fbb6916872c9e0f0d459"
related: []
---

## What happens

The dice game settles bets with a random number whose proof it checks by signature recovery with a fixed 3,000 gas. After EIP-8151 every proof fails, so every bet is refunded and none settles. The game is paused, holds no ETH, and the oracle's known senders have sent nothing since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x76abdc570c37c8f9756b3506eafac501609177cc#code) calls the recovery with a constant 3,000 gas; the deployed code does the same.
- The [callback](https://etherscan.io/address/0x76abdc570c37c8f9756b3506eafac501609177cc#code) refunds the bet whenever the proof check fails.

## Reviewer notes

### Mechanism

__callback (lines 2262-2300) calls provable_randomDS_proofVerify__returnCode; a nonzero code refunds the bet. The proof check (proofVerify__main, line 1253; sessionKeyValidity, lines 1187 and 1198) uses verifySig, which recovers through safer_ecrecover (line 1301): call(3000, 1, ...). Under EIP-8151 recovery costs more than 3,000, the call fails, the recovered address never matches the key, and every proof is rejected. The contract is not a proxy, has no upgrade function, and the owner can only pause, change settings, move ETH or selfdestruct; none changes the gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: the EIP-1967 slot is empty and the code has no upgradeTo; owner functions cannot change the verification.
- Ruled out: funds loss: a failed proof refunds the bet (line 2292), so bets end refunded rather than paid wrongly; impact is liveness.
- Ruled out: erc1271 or signer code: the signer is the oracle's ledger key compared by public key hash, not an account.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
