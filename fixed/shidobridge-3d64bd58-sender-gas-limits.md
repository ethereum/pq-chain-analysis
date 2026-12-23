---
id: shidobridge-3d64bd58-sender-gas-limits
format: 2
title: Shido bridge transfers sent with tight gas limits revert under EIP-8151
status: candidate
severity: LOW
justification: A tight limit set before activation fails; the recovery has no fixed gas, so a new estimate after
  activation fixes it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d64bd587300af85ae54007d350bfd293dc24581'
  name: ShidoBridge
  code: verified
  code_url: https://etherscan.io/address/0x9ee44137984af40481663744d27c5ae79210991e#code
  proxy_of: '0x9ee44137984af40481663744d27c5ae79210991e'
  copies: 2
  family: c43de8b9c2d38727c18fb7e8c830d173
  upgradeable: 'yes'
  admin: '0xb2d43c872de4b2a5844bd229cf0dbce84fb54f92'
value:
  usd: 42686
  whose: users
  basis: held
activity:
  txs_90d: 434
impact: liveness
action: Have the app that builds crossTo and bridgeUSDC transactions re-estimate their gas limits after EIP-8151
  activates.
evidence_level: executed
checks:
- id: recover
  source: '0x9ee44137984af40481663744d27c5ae79210991e'
  file: contracts/ShidoBridge.sol
  line: 80
  has: address signer = recoverSigner(ethSignedMessageHash, signature);
  says: crossTo recovers the signer of the fee quote
  for:
  - evidence-1
  - what
- id: oracle-eq
  source: '0x9ee44137984af40481663744d27c5ae79210991e'
  file: contracts/ShidoBridge.sol
  line: 81
  has: 'require(signer == feeOracle, "ShidoBridge: invalid signature");'
  says: the recovered signer must be the stored fee oracle
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x9ee44137984af40481663744d27c5ae79210991e'
  file: contracts/ShidoBridge.sol
  line: 196
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the recovery is Solidity's plain ecrecover
  for:
  - notes
- id: rec-allgas
  bytecode: '0x9ee44137984af40481663744d27c5ae79210991e'
  has: 60015afa
  says: the code calls address 1 by STATICCALL with all remaining gas
  for:
  - justification
  - what
- id: lock
  source: '0x9ee44137984af40481663744d27c5ae79210991e'
  file: contracts/ShidoBridge.sol
  line: 95
  has: IERC20(token).safeTransferFrom(msg.sender, address(this), amount);
  says: crossTo pulls the user's tokens into the bridge
  for:
  - what
  - whose
- id: release
  source: '0x9ee44137984af40481663744d27c5ae79210991e'
  file: contracts/ShidoBridge.sol
  line: 284
  has: IERC20(token).safeTransfer(recipent, fromAmount);
  says: a crossBack message pays the locked tokens out to the recipient
  for:
  - whose
- id: oracle
  call: '0x3d64bd587300af85ae54007d350bfd293dc24581'
  fn: feeOracle()(address)
  is: '0x18E822bB42F90BeB1B8FeAEe0b3ee1321Ca1E5A6'
  says: the fee oracle is 0x18e822bb...e5a6 at the block
  for:
  - evidence-1
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3d64bd587300af85ae54007d350bfd293dc24581'
  is: '42662325908'
  says: the bridge holds 42,662.325908 USDC
  for:
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3d64bd587300af85ae54007d350bfd293dc24581'
  is: '34626911'
  says: the bridge holds 34.626911 USDT
  for:
  - notes
- id: paused
  call: '0x3d64bd587300af85ae54007d350bfd293dc24581'
  fn: paused()(bool)
  is: 'false'
  says: the bridge is not paused at the block
  for:
  - notes
- id: tx-router
  tx: '0xb5215cc1b68b8114b61cfae0924e081e10f0756144d8d415d8b991ec56264d9a'
  to: '0x59f0123fe612cd1388d58b14d2c7d51e171877c4'
  ok: true
  says: the real bridgeUSDC transaction to the router succeeded
  for:
  - action
  - evidence-2
  - what
- id: crossto-log
  logs: '0x3d64bd587300af85ae54007d350bfd293dc24581'
  topic: '0x9c423378cf27f0c8a3c114818ed506e08512bb659ae451a814734afb59c88afa'
  from: 26401273
  to: 26401273
  has: 0f5f305f
  says: this bridge's crossTo ran in that transaction's block for that USDC amount
  for:
  - evidence-2
  - what
- id: router-calls
  bytecode: '0x59f0123fe612cd1388d58b14d2c7d51e171877c4'
  has: 1075d47f
  says: the router's code holds the crossTo selector
  for:
  - action
  - what
- id: router-norec
  bytecode: '0x59f0123fe612cd1388d58b14d2c7d51e171877c4'
  has: 5afa
  absent: true
  says: the router's code holds no GAS-STATICCALL pair, the shape of an ecrecover call
  for:
  - notes
- id: r-today
  replay: '0xb5215cc1b68b8114b61cfae0924e081e10f0756144d8d415d8b991ec56264d9a'
  run: today
  ok: true
  says: replayed today the transfer reproduces its receipt (236,290 gas)
  for:
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0xb5215cc1b68b8114b61cfae0924e081e10f0756144d8d415d8b991ec56264d9a'
  run: eip8151
  ok: false
  says: under EIP-8151 it reverts after 286,587 gas at its 291,342 limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: r-deleg
  replay: '0xb5215cc1b68b8114b61cfae0924e081e10f0756144d8d415d8b991ec56264d9a'
  run: eip8151_signer_delegated
  ok: false
  says: 'with a delegated signer it reverts the same way: gas, not the signature'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-3d64bd58, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''recovered with ecrecover given all gas'' is not literally true; the STATICCALL passes
    GAS and receives all but 1/64 of the remaining gas. Say ''recovered with ecrecover with all but 1/64 of the
    remaining gas (no fixed amount)''.; justification: ''the recovery gets all gas'' is false for the same reason;
    say ''the recovery has no fixed gas amount, so a limit estimated after activation includes the new cost''.;
    conflict with the filed rotate-signer card: this gas card is not covered by it and do (the card was edited after
    this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: ShidoBridge proxy (impl 0x9ee4...991e): crossTo/crossBack recover the fee oracle 0x18e8...e5a6''s
    quote by ecrecover with no fixed gas. A USDC bridge through router 0x59f0...77c4 (no fixed gas, no recovery)
    succeeds today and reverts under EIP-8151 alone at 286,587 of its 291,342 limit (inner out-of-gas; a refuter''s
    state-override runs put the minimum at 271,423-289,071); the signer-code run fails earlier, on the signature.
    The EOA sender sets the limit. LOW PQ-18, liveness, users, candidate (no more-gas run). Refuter objected only
    to ''all gas'' wording; the reader fixed what-1, justification and notes and resubmitted ACCEPTED. Note for
    the owner: the filed 3d64bd58-rotate-signer card misdescribes the key (fee oracle on outbound quotes, replaced
    via configFee) and predates the migration-notice rule.'
related: []
---

## What happens

ShidoBridge locks tokens for the Shido chain only with a fee quote signed by its fee oracle, recovered with ecrecover with no fixed gas amount. A real USDC transfer through router 0x59f0…77c4 succeeds today and reverts under EIP-8151 at the gas limit its sender set.

## Evidence

- [crossTo](https://etherscan.io/address/0x9ee44137984af40481663744d27c5ae79210991e#code) recovers the fee oracle's signature with ecrecover and requires it to match feeOracle.
- [A real bridge transfer](https://etherscan.io/tx/0xb5215cc1b68b8114b61cfae0924e081e10f0756144d8d415d8b991ec56264d9a) succeeds today and reverts when replayed under EIP-8151 with the gas its sender gave.

## Reviewer notes

### Mechanism

crossTo and crossBack (ShidoBridge.sol 60-175) recover the fee quote's signer (line 80; plain ecrecover at line 196, no fixed gas) and require feeOracle (line 81), then pull the tokens (line 95) and dispatch a gateway message. Tx 0xb5215cc1...d9a (block 26,401,273) is a bridgeUSDC call from 0xdc67735d...6df7 to router 0x59f0123f...77c4, which calls this proxy's crossTo (CrossTo in its receipt). Limit 291,342; used 236,290 after refunds (the router's USDC balance and its allowance to the bridge both return to zero, so refunds are large). The replay reproduces it today and reverts under EIP-8151 after 286,587 gas; with a delegated signer it reverts the same way, so gas is what fails. No eip8151_more_gas run exists; the fix rests on the recovery having no fixed gas amount.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed in the code: the recovery is a STATICCALL to address 1 given all remaining gas.
- Ruled out: another step checking the same signer: the router's code has no GAS-STATICCALL pair, and the study saw one recovered address here, the fee oracle.
- Ruled out: direct crossTo calls such as 0x9b4da3f7...2156 (limit 203,431, used 166,097) have no replay in the dossier; not cited.
- Ruled out: the fee oracle's migration notice is this address's separate rotate-signer card; that old card says inbound messages are checked against the stored key, but only outbound crossTo and crossBack quotes are (inbound needs the gateway as caller, WmbApp.sol line 79).
- Ruled out: the held value: 42,662.33 USDC and 34.63 USDT locked by crossTo for crossBack releases; the owner can also move them with rescueTokens (WmbApp.sol 145-151).
- Ruled out: the family's second address is not named in the dossier; this card covers this proxy only.

### Questions

- Replay 0xb5215cc1b68b8114b61cfae0924e081e10f0756144d8d415d8b991ec56264d9a with run eip8151_more_gas: the dossier has only today, eip8151 and the signer runs, so it is not measured that more gas lets it pass (the router 0x59f0123f...77c4 is unverified and could forward a fixed amount).
- Should router 0x59f0123fe612cd1388d58b14d2c7d51e171877c4 (the contract this transaction calls) carry the sender-gas-limits row instead of, or beside, this bridge?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
