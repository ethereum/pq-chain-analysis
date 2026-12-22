---
id: vault-d6810a81-sender-gas-limits
format: 2
title: 'Onrail Core LP: a relayer''s tight gas limit fails under EIP-8151'
status: candidate
severity: LOW
justification: 'A sender''s gas limit: the code fixes no gas amount for the recovery, so a new estimate after activation
  fixes it.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd6810a81d6539b070c8867694bcc6207ce2df461'
  name: Vault
  project: onrail
  code: verified
  code_url: https://etherscan.io/address/0xce11dc27df9112c11719e8614f7da3f4501a3e37#code
  proxy_of: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2318607c05c87ad7aa14dca14a819af7de88c911'
value:
  usd: 8596
  basis: held
activity: {}
impact: liveness
action: Have whoever runs relayer 0x44c5…8906 re-estimate gas limits of relayed calls mined after EIP-8151; no replay
  measures the extra gas yet.
evidence_level: executed
checks:
- id: impl
  storage: '0xd6810a81d6539b070c8867694bcc6207ce2df461'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000001ce11dc27df9112c11719e8614f7da3f4501a3e37'
  says: this proxy runs Vault 0xce11dc27...3e37
  for:
  - what
- id: name
  call: '0xd6810a81d6539b070c8867694bcc6207ce2df461'
  fn: name()(string)
  is: Onrail Core LP
  says: the proxy's name() is Onrail Core LP
  for:
  - what
- id: gasless
  source: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  file: project/contracts/common/Gasless.sol
  line: 65
  has: (msgSender, offset) = _parseCheckRecoverSigner(_gaslessDomainSeparator, data, offset);
  says: a gasless call's sender is the signer recovered from its signature
  for:
  - evidence-1
  - what
- id: nonzero
  source: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  file: project/contracts/common/Gasless.sol
  line: 67
  has: require(msgSender != address(0));
  says: a zero recovered signer is refused
  for:
  - notes
- id: ecrecover
  source: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  file: project/contracts/utils/Signature.sol
  line: 63
  has: signer = ecrecover(msgHash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: rec-gas
  bytecode: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  has: 60015afa15614455575f5190565b6040513d5f823e3d90fd
  says: the recovery is a STATICCALL to address 1 given GAS; a failed call reverts
  for:
  - evidence-1
  - justification
  - what
- id: claim-auth
  source: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  file: project/contracts/vault/PoolUserOps.sol
  lines:
  - 300
  - 301
  has: if (_msgSender() != owner)
  says: a claim for another owner needs at least the operator
  for:
  - notes
- id: operator
  storage: '0xd6810a81d6539b070c8867694bcc6207ce2df461'
  slot: '0xfb'
  is: '0x0000000000000000000000001d3c306e918107d034b6b3cf4ae77db612d63648'
  says: the operator is 0x1d3c306e...3648, the transaction's signer
  for:
  - notes
- id: direct-claim
  source: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  file: project/contracts/Vault.sol
  lines:
  - 220
  - 223
  has: return _claimDeposits(msg.sender);
  says: an owner can claim its deposits by its own call
  for:
  - notes
- id: tx
  tx: '0xde869231cbe6a4e8f04e862cacef6a57aeca86a08a99db2c8950d0af9c5dfd22'
  to: '0xd6810a81d6539b070c8867694bcc6207ce2df461'
  ok: true
  says: the tight claim was sent to this proxy and succeeded
  for:
  - action
  - evidence-2
  - what
- id: relayer-code
  code: '0x44c54ad6892325016fd07c7927a30f4c3f2a8906'
  is: empty
  says: the relayer has no code
  for:
  - notes
- id: relayer-nonce
  nonce: '0x44c54ad6892325016fd07c7927a30f4c3f2a8906'
  is: 105
  says: the relayer has nonce 105 at the block
  for:
  - notes
- id: r-today
  replay: '0xde869231cbe6a4e8f04e862cacef6a57aeca86a08a99db2c8950d0af9c5dfd22'
  run: today
  ok: true
  says: replayed today the claim passes as sent
  for:
  - evidence-2
  - what
- id: r-8151
  replay: '0xde869231cbe6a4e8f04e862cacef6a57aeca86a08a99db2c8950d0af9c5dfd22'
  run: eip8151
  ok: false
  says: under EIP-8151 alone it reverts at its 74,455 limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  file: 'project/contracts/Vault.sol'
  line: 5
  has: '@title Onrail Vault'
  says: 'the contract''s title names Onrail'
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d6810a81, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: name whoever sets the limit, e.g. ''Whoever runs relayer 0x44c5…8906 should re-estimate
    the gas limits of relayed gasless calls for transactions mined after EIP-8151 activates; no replay yet measures
    the extra gas.'' Nothing shows that the relayer is the team''s: it is neither the operator nor the manager.;
    what-2: ''tight'' needs its figure. Bisected by eth_call at block 26,386,084 from 0x44c5…8906 with the same
    calldata and value 0 (74,277 passes, 74,276 reverts), the 74,455 limit is 178 ab (the card was edited after
    this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Row added in this review: Onrail Core LP Vault (impl 0xce11...3e37): gasless calls recover the operator''s
    signature with no fixed gas; relayer 0x44c5...8906''s deposit claim 0xde869231 had a limit 178 above the least
    that passes (author''s and refuter''s bisects) and reverts in the EIP-8151 replay. The relayer alone sets the
    limit. 8,598.09 USDC held. LOW PQ-18, liveness, candidate (no more-gas run). Refuter objected to the action''s
    addressee and ''tight''; the reader applied the fixes and resubmitted ACCEPTED.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team onrail: Vault.sol line 5 of the verified source reads \"@title Onrail Vault\"; the card's other checks still hold on the node."
  claims: "69d14b954b58c1a491568e427cd8ba856888017c56a1d840cc69f98826c6d254"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: onrail: Vault.sol:5 reads \"@title Onrail Vault\"; 13 checks and the header facts hold on the node, 2 replays or refs not re-run here"
  claims: "3fd0343ac0e3000c529cbb6c69144a2290ee80cb2090ef815cf7ec6c6076bc0f"
related: []
---

## What happens

Onrail Core LP runs gasless calls: it recovers their signer with ecrecover, given all but 1/64 of the remaining gas, and reverts if that call fails. Under EIP-8151 a real deposit claim that relayer 0x44c5…8906 sent with a limit 178 above the least that passes reverts at that limit.

## Evidence

- [The implementation](https://etherscan.io/address/0xce11dc27df9112c11719e8614f7da3f4501a3e37#code) recovers a gasless call's signer with ecrecover; its code gives the call all but 1/64 of the remaining gas.
- [A real claim](https://etherscan.io/tx/0xde869231cbe6a4e8f04e862cacef6a57aeca86a08a99db2c8950d0af9c5dfd22) sent by relayer 0x44c5…8906 passes as sent and reverts replayed under EIP-8151.

## Reviewer notes

### Mechanism

0xd6810a81...f461 is an EIP-1967 proxy (Onrail Core LP, ONRC) of Vault 0xce11dc27...3e37. exec768 (selector 0x00000eb6) strips the selector and _dispatch calls _dispatchGasless (Dispatcher.sol line 61): when the first byte is 1, _parseCheckRecoverSigner reads r, s, v and a deadline, hashes the rest and recovers the signer with Solidity's ecrecover (Signature.sol line 63); the runtime makes it a STATICCALL to address 1 with GAS and jumps to a revert when the call fails. A zero signer is refused (Gasless.sol line 67) and the signer becomes the message sender. Transaction 0xde869231...dd22 (block 26,386,085) is relayer 0x44c54ad6892325016fd07c7927a30f4c3f2a8906 (no code, nonce 96 then, 105 at the block) sending command 0x01 CLAIM_DEPOSIT for owner 0x145c95ce...9b18, signed by 0x1d3c306e...3648, the operator in slot 251 (a claim for another owner needs at least the operator, PoolUserOps.sol lines 300-301). Limit 74,455, gasUsed 73,580. Not re-runnable here: eth_call at block 26,386,084 from the relayer with the same calldata and no value passes at 74,277 and reverts at 74,276, so the limit is 178 above the least that passes, below the 3,100 a cold recovery adds. The dossier's replay passes today and reverts under EIP-8151 alone (73,750 used); no more-gas run exists.

### Checks

- Team: line 5 of project/contracts/Vault.sol in the verified source reads "@title Onrail Vault".
- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery is a STATICCALL given GAS (all but 1/64 of what is left), so the fault is the sender's limit, not the code's.
- Ruled out: a bundled step that checks the same signer: the transaction makes one recovery and its receipt logs only this proxy's Transfer and DepositsClaimed events.
- Ruled out: breadth: the relayer's other four calls to this proxy in blocks 26,386,082-26,386,210 had roomy limits (177,619 or 219,873 against 106,359 or 123,601 used; one was the owner's own deposit request with 118,862 against 92,542), so only limits estimated this tightly before activation fail.
- Ruled out: a lasting stop: owner 0x145c95ce...9b18 can also claim its deposits by its own direct call, claimDeposits (Vault.sol lines 220-223), with no signature.
- Ruled out: the TEST LP implementation 0xc4a386a0...229c was removed in its own row; replay 0xde869231 was sent here.
- Ruled out: the filed cards vault-c4a386a0-signed-shortcut-lost and vault-c4a386a0-rotate-signer-before-migrating are about other issues and are not judged here; the operator key's notice, if any, is a separate row.

### Questions

- Replay 0xde869231cbe6a4e8f04e862cacef6a57aeca86a08a99db2c8950d0af9c5dfd22 with run eip8151_more_gas: the dossier has only today, eip8151 and the signer-code runs, so the gas this claim needs under EIP-8151 is not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
