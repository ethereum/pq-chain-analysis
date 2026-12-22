---
id: cointreasury-7f6a71d3-signed-shortcut-lost
format: 2
title: The treasury's agent loses relayed signatures if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Only the agent's relayed signatures stop if its account takes real code; it can still call the same
  functions itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f6a71d3da5d3adfe73607b9841a6055f70c9f4f'
  name: CoinTreasury
  code: verified
  code_url: https://etherscan.io/address/0x7f6a71d3da5d3adfe73607b9841a6055f70c9f4f#code
  copies: 1
value:
  usd: 23
  basis: held
activity: {}
impact: liveness
action: Have the agent call proposeModule, payCredits and cancelPending itself once its account takes real code;
  its signatures stop counting.
evidence_level: source
checks:
- id: clone
  bytecode: '0x7f6a71d3da5d3adfe73607b9841a6055f70c9f4f'
  has: 363d3d373d3d3d363d7353a8cafd06500d1e677972dc078b363904174e185af43d82803e903d91602b57fd5bf3
  says: the address is an EIP-1167 minimal clone delegating to CoinTreasury 0x53a8cafd
  for:
  - name
  - what
- id: factory
  call: '0x7f6a71d3da5d3adfe73607b9841a6055f70c9f4f'
  fn: FACTORY()(address)
  is: '0xc7e90dc9768F8201C29357b68D9C766733993097'
  says: the clone's factory
  for:
  - notes
- id: impl
  call: '0xc7e90dc9768f8201c29357b68d9c766733993097'
  fn: treasuryImpl()(address)
  is: '0x53a8cafd06500d1e677972dc078b363904174e18'
  says: the factory's treasury implementation is CoinTreasury 0x53a8cafd
  for:
  - notes
- id: is-treasury
  call: '0xc7e90dc9768f8201c29357b68d9c766733993097'
  fn: isTreasury(address)(bool)
  args:
  - '0x7f6a71d3da5d3adfe73607b9841a6055f70c9f4f'
  is: true
  says: the factory records this address as one of its treasuries
  for:
  - notes
- id: clone-args
  bytecode: '0x7f6a71d3da5d3adfe73607b9841a6055f70c9f4f'
  has: 000000000000000000000000e43c4486612c10afde536e4f5cde37aa17fe9be2
  says: the clone's immutable arguments carry the agent address
  for:
  - notes
- id: name
  source: '0x53a8cafd06500d1e677972dc078b363904174e18'
  file: src/CoinTreasury.sol
  line: 97
  has: contract CoinTreasury is IUnlockCallback, ReentrancyGuardTransient {
  says: the implementation is the verified contract CoinTreasury
  for:
  - name
- id: agent
  call: '0x7f6a71d3da5d3adfe73607b9841a6055f70c9f4f'
  fn: agent()(address)
  is: '0xE43C4486612C10afDe536e4f5cDe37Aa17FE9be2'
  says: the clone's agent at the block
  for:
  - what
- id: agent-args
  source: '0x53a8cafd06500d1e677972dc078b363904174e18'
  file: src/CoinTreasury.sol
  lines:
  - 287
  - 291
  has: agent = a;
  says: init sets the agent from the clone's immutable arguments
  for:
  - notes
- id: agent-eoa
  code: '0xe43c4486612c10afde536e4f5cde37aa17fe9be2'
  is: empty
  says: the agent account has no code at the block
  for:
  - action
- id: agent-nonce
  nonce: '0xe43c4486612c10afde536e4f5cde37aa17fe9be2'
  is: 12
  says: the agent account has a nonce of 12
  for:
  - notes
- id: propose
  source: '0x53a8cafd06500d1e677972dc078b363904174e18'
  file: src/CoinTreasury.sol
  lines:
  - 621
  - 622
  has: _agentAuth(keccak256(abi.encode(PROPOSE_TYPEHASH, m, nonce, deadline)), deadline, sig);
  says: proposeModule is authorised by _agentAuth
  for:
  - what
- id: credits
  source: '0x53a8cafd06500d1e677972dc078b363904174e18'
  file: src/CoinTreasury.sol
  lines:
  - 691
  - 692
  has: _agentAuth(keccak256(abi.encode(CREDITS_TYPEHASH, amount, runId, nonce, deadline)), deadline, sig);
  says: payCredits is authorised by _agentAuth
  for:
  - what
- id: cancel
  source: '0x53a8cafd06500d1e677972dc078b363904174e18'
  file: src/CoinTreasury.sol
  lines:
  - 720
  - 721
  has: if (msg.sender != FACTORY.guardian()) _agentAuth(
  says: cancelPending is authorised by the guardian or by _agentAuth
  for:
  - what
- id: auth-direct
  source: '0x53a8cafd06500d1e677972dc078b363904174e18'
  file: src/CoinTreasury.sol
  lines:
  - 706
  - 708
  has: if (msg.sender != a) {
  says: _agentAuth skips the signature when the agent itself calls
  for:
  - action
  - evidence-1
  - justification
  - what
- id: auth-recover
  source: '0x53a8cafd06500d1e677972dc078b363904174e18'
  file: src/CoinTreasury.sol
  line: 710
  has: if (ECDSA.recover(keccak256(abi.encodePacked("\x19\x01", domainSeparator(), structHash)), sig) != a) {
  says: otherwise the signature is recovered with ECDSA and must be the agent's
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-ver
  source: '0x53a8cafd06500d1e677972dc078b363904174e18'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 2
  has: OpenZeppelin Contracts (last updated v5.1.0) (utils/cryptography/ECDSA.sol)
  says: the recovery library is OpenZeppelin ECDSA 5.1.0, which is ECDSA only
  for:
  - what
- id: no-1271
  bytecode: '0x53a8cafd06500d1e677972dc078b363904174e18'
  has: 1626ba7e
  absent: true
  says: the implementation never calls ERC-1271 isValidSignature
  for:
  - evidence-1
  - justification
  - what
- id: direct-ok
  call: '0x7f6a71d3da5d3adfe73607b9841a6055f70c9f4f'
  fn: cancelPending(uint64,bytes)()
  args:
  - 18446744073709551615
  - 0x
  from: '0xE43C4486612C10afDe536e4f5cDe37Aa17FE9be2'
  reverts_with: '0x175c1aea'
  says: a call from the agent with no signature passes the check and stops only at NothingPending
  for:
  - action
  - justification
  - what
- id: wrong-signer
  call: '0x7f6a71d3da5d3adfe73607b9841a6055f70c9f4f'
  fn: cancelPending(uint64,bytes)()
  args:
  - 18446744073709551615
  - '0x67c6ff1e6296be61f3a5d0531fc42448c1fa9cda50c25bab5ca6fcf9e04b79ab21b76dd66b2fbcaaba8efcf8cdc559b57be766d0f00360a7441f618e18e7263a1b'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x0d9ab13f'
  says: a relayed call whose signature recovers another address reverts with NotAgent
  for:
  - evidence-1
- id: no-pending
  call: '0x7f6a71d3da5d3adfe73607b9841a6055f70c9f4f'
  fn: pendingModule()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no module is pending at the block
  for:
  - notes
- id: module
  call: '0x7f6a71d3da5d3adfe73607b9841a6055f70c9f4f'
  fn: module()(address)
  is: '0xd80350E10B2Ab089D63855d087FC6a8D8162777f'
  says: a module is live at the block
  for:
  - notes
- id: not-paused
  call: '0x7f6a71d3da5d3adfe73607b9841a6055f70c9f4f'
  fn: pausedUntil()(uint64)
  is: 0
  says: the module is not paused
  for:
  - notes
- id: credits-cap
  call: '0x7f6a71d3da5d3adfe73607b9841a6055f70c9f4f'
  fn: payCredits(uint256,bytes32,uint64,bytes)()
  args:
  - 1
  - '0x0101010101010101010101010101010101010101010101010101010101010101'
  - 18446744073709551615
  - 0x
  from: '0xE43C4486612C10afDe536e4f5cDe37Aa17FE9be2'
  reverts_with: '0xd0720a7e'
  says: payCredits is at its lifetime credits cap at the block
  for:
  - notes
- id: cap-line
  source: '0x53a8cafd06500d1e677972dc078b363904174e18'
  file: src/CoinTreasury.sol
  line: 694
  has: if ((creditsOut + amount) * 10_000 > income * CREDITS_LIFETIME_BPS) revert OverLifetimeCredits();
  says: the credits cap grows with lifetime income
  for:
  - notes
- id: fund
  source: '0x53a8cafd06500d1e677972dc078b363904174e18'
  file: src/CoinTreasury.sol
  lines:
  - 305
  - 308
  has: income += msg.value;
  says: anyone can add income through fund()
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7f6a71d3da5d3adfe73607b9841a6055f70c9f4f'
  is: 12544087142896037
  says: the clone holds about 0.0125 ETH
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
- who: r-7f6a71d3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: a confirmed card must state whose money it is; the treasury''s ETH is coin fee income
    and gifts spent for the coin''s holders (users), not ''not established'' (the card was edited after this answer)'
- who: reader-45, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CoinTreasury clone (EIP-1167 of removed implementation 0x53a8cafd): the agent proposes modules,
    pays credits and cancels pending modules by an OpenZeppelin 5.1.0 ECDSA signature anyone relays, or by calling
    itself; no ERC-1271. LOW to INFORMATIONAL signed-shortcut notice (PQ-19), candidate. Corrections: on the refuter''s
    objection (whose empty on a confirmed card), whose is now an open question; proxy_of dropped from the header
    because the tool does not read this clone as a proxy and checks verification at the clone itself (code: bytecode);
    the clone relationship stays in the notes with its checks.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _agentAuth skips the signature for a direct agent call, else requires ECDSA.recover to return the agent, no ERC-1271 (auth-direct, auth-recover, no-1271); direct calls work (direct-ok)"
  claims: "f8d382c5ac5cb1ec137da468a2a6e706adf79881bc3ca958512ae8fdb8cceb22"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim checks at the block: agent EOA, ECDSA-only relay path with NotAgent on a wrong signer, and the direct call that passes"
  claims: "4d9e40edd1752e39229fc675697751752fded0ca98fe30d9f0c20d8ac38414a9"
related: []
---

## What happens

This coin treasury lets its agent propose modules, pay for AI credits and cancel a pending module by an ECDSA signature anyone relays, or by calling itself. If the agent's account takes real code, its signatures stop counting; direct calls still work, as does an EIP-7702 delegation.

## Evidence

- [_agentAuth](https://etherscan.io/address/0x53a8cafd06500d1e677972dc078b363904174e18#code) skips the signature when the agent calls, else requires ECDSA.recover to return the agent; it has no ERC-1271 path.

## Reviewer notes

### Mechanism

The address is a 109-byte EIP-1167 clone of the verified CoinTreasury implementation 0x53a8cafd (Sourcify full match) with two immutable arguments appended: creator 0 and agent 0xe43c4486612c10afde536e4f5cde37aa17fe9be2. init copies them into storage (lines 287-291); no function changes agent. proposeModule (621-622), payCredits (691-692) and cancelPending (720-721, which the factory's guardian may also call without a signature) call _agentAuth (705-715): agent must be set; if msg.sender is the agent the signature is skipped; otherwise the deadline is checked and OpenZeppelin 5.1.0 ECDSA.recover of the EIP-712 digest must return the agent, else NotAgent. ECDSA only, no ERC-1271. State at the block: agent set and an account with no code and a nonce of 12; module set, nothing pending, not paused; nonce 11. A call from the agent passes the check (cancelPending reverts later with NothingPending); a call from another address with a wrong signature reverts NotAgent. payCredits is at its lifetime cap (creditsOut equals 35% of income, a call reverts OverLifetimeCredits) until more income arrives, which anyone can send through fund(); proposeModule and cancelPending are live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _agentAuth calls only ECDSA.recover (line 710), and selector 0x1626ba7e is absent from the implementation's code.
- Ruled out: a closed path: agent is set, and a direct call from it passes the check at the block; payCredits is only capped until new income.
- Ruled out: a fixed gas amount on the recovery: OpenZeppelin ECDSA uses Solidity's ecrecover with all remaining gas; the fixed budgets in poke go to the module, not the precompile.
- Ruled out: an unused implementation: this address is an initialized clone (token and agent set) holding 0.0125 ETH; the implementation itself is a separate row.

### Questions

- Whose money is the 0.0125 ETH the clone holds: the coin holders (fee income and gifts its modules spend for them) or the agent or operator? No check shows it yet.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
