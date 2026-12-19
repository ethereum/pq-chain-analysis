---
id: cointreasury-25802587-signed-shortcut-lost
format: 2
title: Treasury agent loses its relayed signatures if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the agent's relayed signatures stop if its account takes real code; it can still call the same
  functions itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25802587eb04c14635f54137dc65989e67943997'
  name: CoinTreasury
  code: verified
  code_url: https://etherscan.io/address/0x25802587eb04c14635f54137dc65989e67943997#code
  copies: 13
  family: 3a8da17e90db4c93c43cead4a6dfc004
  upgradeable: 'no'
value:
  usd: 22
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Send proposeModule, payCredits and cancelPending from the agent's own account once it takes real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0x25802587eb04c14635f54137dc65989e67943997'
  has: 363d3d373d3d3d363d73e5773be38f963635440ffff8925f2fcdaa683fa65af43d82803e903d91602b57fd5bf3
  says: the address is an EIP-1167 minimal clone delegating to CoinTreasury 0xe5773be3
  for:
  - name
  - upgradeable
  - what
- id: factory
  call: '0x25802587eb04c14635f54137dc65989e67943997'
  fn: FACTORY()(address)
  is: '0xda8e170898b27fb32473a03c9d88c8b3433a6251'
  says: the clone's factory is BlobsFactory
  for:
  - notes
- id: impl
  call: '0xda8e170898b27fb32473a03c9d88c8b3433a6251'
  fn: treasuryImpl()(address)
  is: '0xe5773be38f963635440ffff8925f2fcdaa683fa6'
  says: the factory's treasury implementation is 0xe5773be3
  for:
  - notes
- id: is-treasury
  call: '0xda8e170898b27fb32473a03c9d88c8b3433a6251'
  fn: isTreasury(address)(bool)
  args:
  - '0x25802587eb04c14635f54137dc65989e67943997'
  is: true
  says: the factory records this address as one of its treasuries
  for:
  - notes
- id: token
  call: '0x25802587eb04c14635f54137dc65989e67943997'
  fn: token()(address)
  is: '0x81de408e8e875a6c3e7956de2ebbcdcce5906cfc'
  says: the clone is initialized for coin 0x81de408e
  for:
  - notes
- id: name
  source: '0xe5773be38f963635440ffff8925f2fcdaa683fa6'
  file: src/CoinTreasury.sol
  line: 97
  has: contract CoinTreasury is IUnlockCallback, ReentrancyGuardTransient {
  says: the implementation is the verified contract CoinTreasury
  for:
  - name
- id: agent
  call: '0x25802587eb04c14635f54137dc65989e67943997'
  fn: agent()(address)
  is: '0x39b73e0c18221eb4ecc351d5b7045045bf18081f'
  says: the clone's agent at the block
  for:
  - action
  - what
- id: agent-args
  source: '0xe5773be38f963635440ffff8925f2fcdaa683fa6'
  file: src/CoinTreasury.sol
  lines:
  - 287
  - 291
  has: agent = a;
  says: init sets the agent from the clone's immutable arguments
  for:
  - notes
- id: agent-eoa
  code: '0x39b73e0c18221eb4ecc351d5b7045045bf18081f'
  is: empty
  says: the agent account has no code at the block
  for:
  - action
- id: agent-nonce
  nonce: '0x39b73e0c18221eb4ecc351d5b7045045bf18081f'
  is: 0
  says: the agent account has a nonce of 0
  for:
  - notes
- id: agent-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x39b73e0c18221eb4ecc351d5b7045045bf18081f'
  is: 0
  says: the agent account holds no ETH
  for:
  - notes
- id: tnonce
  call: '0x25802587eb04c14635f54137dc65989e67943997'
  fn: nonce()(uint256)
  is: 0
  says: 'the treasury''s agent nonce is 0: no agent action has run here yet'
  for:
  - notes
- id: barred
  call: '0xda8e170898b27fb32473a03c9d88c8b3433a6251'
  fn: barred(address)(bool)
  args:
  - '0x39b73e0c18221eb4ecc351d5b7045045bf18081f'
  is: true
  says: the factory bars the agent from payouts
  for:
  - notes
- id: propose
  source: '0xe5773be38f963635440ffff8925f2fcdaa683fa6'
  file: src/CoinTreasury.sol
  lines:
  - 621
  - 622
  has: _agentAuth(keccak256(abi.encode(PROPOSE_TYPEHASH, m, nonce, deadline)), deadline, sig);
  says: proposeModule is authorised by _agentAuth
  for:
  - what
- id: credits
  source: '0xe5773be38f963635440ffff8925f2fcdaa683fa6'
  file: src/CoinTreasury.sol
  lines:
  - 691
  - 692
  has: _agentAuth(keccak256(abi.encode(CREDITS_TYPEHASH, amount, runId, nonce, deadline)), deadline, sig);
  says: payCredits is authorised by _agentAuth
  for:
  - what
- id: cancel
  source: '0xe5773be38f963635440ffff8925f2fcdaa683fa6'
  file: src/CoinTreasury.sol
  lines:
  - 720
  - 721
  has: if (msg.sender != FACTORY.guardian()) _agentAuth(
  says: cancelPending is authorised by the guardian or by _agentAuth
  for:
  - what
- id: auth-direct
  source: '0xe5773be38f963635440ffff8925f2fcdaa683fa6'
  file: src/CoinTreasury.sol
  lines:
  - 705
  - 708
  has: if (msg.sender != a) {
  says: _agentAuth skips the signature when the agent itself calls
  for:
  - action
  - evidence-1
  - justification
  - what
- id: auth-recover
  source: '0xe5773be38f963635440ffff8925f2fcdaa683fa6'
  file: src/CoinTreasury.sol
  line: 710
  has: if (ECDSA.recover(keccak256(abi.encodePacked("\x19\x01", domainSeparator(), structHash)), sig) != a) {
  says: otherwise the signature is recovered with ECDSA and must be the agent's
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-ver
  source: '0xe5773be38f963635440ffff8925f2fcdaa683fa6'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 2
  has: OpenZeppelin Contracts (last updated v5.1.0) (utils/cryptography/ECDSA.sol)
  says: the recovery library is OpenZeppelin ECDSA 5.1.0, which is ECDSA only
  for:
  - what
- id: no-1271
  bytecode: '0xe5773be38f963635440ffff8925f2fcdaa683fa6'
  has: 1626ba7e
  absent: true
  says: the implementation never calls ERC-1271 isValidSignature
  for:
  - evidence-1
  - justification
  - what
- id: direct-ok
  call: '0x25802587eb04c14635f54137dc65989e67943997'
  fn: cancelPending(uint64,bytes)()
  args:
  - 18446744073709551615
  - 0x
  from: '0x39b73e0c18221eb4ecc351d5b7045045bf18081f'
  reverts_with: '0x175c1aea'
  says: a call from the agent with no signature passes the check and stops only at NothingPending
  for:
  - action
  - evidence-2
  - justification
  - what
- id: wrong-signer
  call: '0x25802587eb04c14635f54137dc65989e67943997'
  fn: cancelPending(uint64,bytes)()
  args:
  - 18446744073709551615
  - '0x67c6ff1e6296be61f3a5d0531fc42448c1fa9cda50c25bab5ca6fcf9e04b79ab21b76dd66b2fbcaaba8efcf8cdc559b57be766d0f00360a7441f618e18e7263a1b'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x0d9ab13f'
  says: a relayed call whose signature recovers another address reverts with NotAgent
  for:
  - evidence-2
- id: no-pending
  call: '0x25802587eb04c14635f54137dc65989e67943997'
  fn: pendingModule()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no module is pending at the block
  for:
  - notes
- id: module
  call: '0x25802587eb04c14635f54137dc65989e67943997'
  fn: module()(address)
  is: '0x0dd4fc2a27e6fc6617c3b9054e5f4b6c535470d2'
  says: a module is live at the block
  for:
  - notes
- id: not-paused
  call: '0x25802587eb04c14635f54137dc65989e67943997'
  fn: pausedUntil()(uint64)
  is: 0
  says: the module is not paused
  for:
  - notes
- id: holders
  source: '0xe5773be38f963635440ffff8925f2fcdaa683fa6'
  file: src/CoinTreasury.sol
  line: 86
  has: ETH goes only to addresses with no code (wallets) holding the coin
  says: the treasury pays its ETH out only to the coin's holders
  for:
  - whose
- id: noowner
  source: '0xe5773be38f963635440ffff8925f2fcdaa683fa6'
  file: src/CoinTreasury.sol
  line: 96
  has: There is no owner, no upgrade and no withdrawal.
  says: the treasury has no owner, no upgrade and no withdrawal
  for:
  - upgradeable
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x25802587eb04c14635f54137dc65989e67943997'
  is: 12313991422453797
  says: the clone holds about 0.0123 ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-25802587, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CoinTreasury clone: agent''s relayed signatures OZ 5.1 ECDSA only, agent can call directly; PQ-19
    INFORMATIONAL. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. CoinTreasury clone: agent's relayed signatures OZ 5.1 ECDSA only, agent can call directly; PQ-19 INFORMATIONAL. Refuter agreed."
  claims: "efa66eca232a7a0552f1d3b480cdec457dd1201bd842a697f8988f7b040e64d8"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the agent's ECDSA-only relayed path and its direct-call alternative are both checked at the block; only the signed path dies on real code"
  claims: "95da7b327ee6748cc0a5f6ec00071e152ebc1fac939b130c81198cd06b31bae1"
related: []
---

## What happens

This coin treasury lets its agent propose modules, pay for AI credits and cancel a pending module by an ECDSA signature anyone relays, or by calling itself. If the agent's account takes real code, its signatures stop counting; direct calls and an EIP-7702 delegation still work.

## Evidence

- [_agentAuth](https://etherscan.io/address/0xe5773be38f963635440ffff8925f2fcdaa683fa6#code) skips the signature when the agent calls, else requires ECDSA.recover to return the agent; it has no ERC-1271 path.
- At this [treasury](https://etherscan.io/address/0x25802587eb04c14635f54137dc65989e67943997), a call from the agent passes the check; a relayed signature that recovers another address is refused.

## Reviewer notes

### Mechanism

The address is a 109-byte EIP-1167 clone of the verified CoinTreasury implementation 0xe5773be3 (Sourcify match), the treasury of BlobsFactory 0xda8e1708's platform coin 0x81de408e, with immutable arguments creator 0 and agent 0x39b73e0c. init copies them into storage (lines 287-291); no function changes agent. proposeModule (621-622), payCredits (691-692) and cancelPending (720-721, which the factory's guardian may call without a signature) call _agentAuth (705-715): agent must be set; if msg.sender is the agent the signature is skipped; otherwise the deadline is checked and OpenZeppelin 5.1.0 ECDSA.recover of the EIP-712 digest must return the agent, else NotAgent. ECDSA only, no ERC-1271, no code check. State at block 26,438,999: agent set, an account with no code, a nonce of 0 and no ETH; the treasury's own signature nonce is 0, so the agent has not used either path here yet; a module is live, nothing pending, not paused. The factory bars the agent from payouts (barred true), which _agentAuth does not read. A call from the agent passes the check (cancelPending then reverts NothingPending); a wrong signature reverts NotAgent. The treasury's ETH leaves only through module steps paid to coin-holding wallets, buys, liquidity and capped credits to the platform; there is no owner, upgrade or withdrawal.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch: _agentAuth calls only ECDSA.recover (line 710), and selector 0x1626ba7e is absent from the implementation's code.
- Ruled out: a closed path: agent is set and a direct call from it passes the check at the block; proposeModule, payCredits and cancelPending have no pause of their own.
- Ruled out: breaks by itself: OpenZeppelin ECDSA uses Solidity's ecrecover with all remaining gas; the fixed gas budgets in poke go to the module, not the precompile.
- Ruled out: the barred flag: FACTORY.barred is read only in _canReceive (payouts), not on the agent's signed path.
- Ruled out: an unused implementation: this address is an initialized clone (token and agent set, isTreasury true at the factory) holding 0.0123 ETH; the factory's other treasuries run the same code with their own agents and are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
