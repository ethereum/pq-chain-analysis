---
id: ethstonks-de3f362a-signed-shortcut-lost
format: 2
title: EthStonks broker grants by admin signature stop if the admin takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed claim stops if the admin's account takes real code; the admin can still grant brokers
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde3f362a8f2e89c72eece8dc7b1d7a0cf8cbdb0b'
  name: EthStonks
  label: deployed by Mr F
  code: verified
  code_url: https://etherscan.io/address/0xde3f362a8f2e89c72eece8dc7b1d7a0cf8cbdb0b#code
  copies: 1
value:
  usd: 2857
  whose: mixed
  basis: held
activity:
  txs_90d: 310
impact: liveness
action: Grant broker status with grantBroker instead of signed claims once the admin account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xde3f362a8f2e89c72eece8dc7b1d7a0cf8cbdb0b'
  file: EthStonks.sol
  lines:
  - 305
  - 306
  has: require(recoveredAddress == admin
  says: claimBroker recovers the signer with ecrecover and requires it to be the admin
  for:
  - evidence-1
  - justification
  - what
- id: grant
  source: '0xde3f362a8f2e89c72eece8dc7b1d7a0cf8cbdb0b'
  file: EthStonks.sol
  lines:
  - 277
  - 283
  has: player[addr].isBroker = true;
  says: grantBroker sets the broker flag for any address, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grant-admin
  source: '0xde3f362a8f2e89c72eece8dc7b1d7a0cf8cbdb0b'
  file: EthStonks.sol
  line: 59
  has: require(msg.sender == admin);
  says: onlyAdmin, which guards grantBroker, compares the caller with the admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  storage: '0xde3f362a8f2e89c72eece8dc7b1d7a0cf8cbdb0b'
  slot: '0x0'
  is: '0x00000000000000000000000038857ed3a8fc5951289e58e20fb56a00e88f0bbd'
  says: the admin is 0x38857ed3a8fc5951289e58e20fb56a00e88f0bbd
  for:
  - action
  - what
- id: admin-code
  code: '0x38857ed3a8fc5951289e58e20fb56a00e88f0bbd'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the admin account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: devbal-src
  source: '0xde3f362a8f2e89c72eece8dc7b1d7a0cf8cbdb0b'
  file: EthStonks.sol
  line: 202
  has: uint public devBal;         // dev fee balance
  says: devBal is the developers' fee balance
  for:
  - whose
- id: divbal-src
  source: '0xde3f362a8f2e89c72eece8dc7b1d7a0cf8cbdb0b'
  file: EthStonks.sol
  line: 201
  has: uint public divBal;         // includes bailouts, cashback, broker divs and stonk sales
  says: divBal holds players' dividends
  for:
  - whose
- id: devbal
  call: '0xde3f362a8f2e89c72eece8dc7b1d7a0cf8cbdb0b'
  fn: devBal()(uint256)
  is: '1934791194'
  says: about 1,935 USDT of what it holds is the developers' fee
  for:
  - whose
- id: divbal
  call: '0xde3f362a8f2e89c72eece8dc7b1d7a0cf8cbdb0b'
  fn: divBal()(uint256)
  is: '625672015'
  says: about 626 USDT of what it holds is players' dividends
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-de3f362a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ETHStonks (verified): claimBroker accepts only an ECDSA signature from the admin, set once in the
    constructor; but the admin can make a player a broker directly with grantBroker (onlyAdmin, no signature), so
    the issue is signed-shortcut-lost, not signer-upgrade-only: migration notice, INFORMATIONAL (PQ-19), down from
    the study''s LOW. Slot 12 is the lib address, not a proxy implementation. Funds are mixed (developers'' fee
    and players'' dividends). The refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimBroker requires ecrecover == admin (EthStonks.sol:305-306); onlyAdmin grantBroker sets the same isBroker flag directly (277-283, 59), the PQ-19 direct twin"
  claims: "70536ce747a2b8a36d8be5bbea07e9fe04f0b666c51f6002e360b91de175125e"
related: []
---

## What happens

EthStonks makes a player a broker when the player sends a message the admin signed with ECDSA. If the admin's account takes real code, these signatures stop counting; its EIP-7702 delegation today keeps working. The admin can still grant broker status by a direct call.

## Evidence

- [claimBroker](https://etherscan.io/address/0xde3f362a8f2e89c72eece8dc7b1d7a0cf8cbdb0b#code) recovers the signer with ecrecover and requires it to be the admin.
- [grantBroker](https://etherscan.io/address/0xde3f362a8f2e89c72eece8dc7b1d7a0cf8cbdb0b#code) lets the admin set the same broker flag by a direct call, with no signature.

## Reviewer notes

### Mechanism

claimBroker (lines 285-311) builds the message 'Grant stonkbroker to <caller> on chain <id>', prefixes it, recovers the signer with ecrecover (line 305) and requires it to equal the stored admin (line 306), then sets player[msg.sender].isBroker. registerNameAndClaim calls it too. grantBroker (lines 277-283) is onlyAdmin (msg.sender == admin, line 59) and sets the same flag for any address. The admin is set to the deployer in the constructor (line 239); storage slot 0 holds 0x38857ed3a8fc5951289e58e20fb56a00e88f0bbd, registered under the name 'MrF', which holds an EIP-7702 delegation today. Slot 12, which the study's table read as an implementation, is the lib address that game functions delegate-call (buy, sell, invest); claimBroker and grantBroker run in this contract's own code. Funds held: USDT, of which devBal is the developers' fee and divBal and pmDivBal are players' dividends.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy: slot 12 is the lib field (after admin, stonkRevenueService, the two name maps, player, round, r, the three balances, featuredBroker and token), set in the constructor (line 236); claimBroker does not use it.
- Ruled out: an ERC-1271 path for an admin with code: claimBroker has none (lines 285-311).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas.
- Ruled out: the admin key being unset or already real code: slot 0 is an EOA with an EIP-7702 delegation.
- Ruled out: a signature another party already holds and acted on: the signature is checked in the same call that grants the flag, so this is not a rated finding.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
