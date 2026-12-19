---
id: contract-3cd1469d-fixed-signer
format: 2
title: Four-of-four token guard stops its signed changes once one owner takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only when an owner moves its account to real code; it holds no tokens at the block.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3cd1469dd02062f1b0a48da745db04ed57175b33'
  code: decompiled
  code_url: code/0x9b0c9f1540334ab1430fc2d8cc69842274bb67cb8124b11289e7bc04425ba18e.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Before any of the four owners moves its account to real code, deploy a guard whose owners can change and
  switch users to it.
evidence_level: bytecode
checks:
- id: owners
  call: '0x3cd1469dd02062f1b0a48da745db04ed57175b33'
  fn: owners()(address[])
  is:
  - '0x0c5bb9e8c3d365b0dffc554b566fcf8466eef5e9'
  - '0x9531cb286946da2613aecedce5716739807bea8c'
  - '0x997e40fd1e7c4233d74a6b2e6487af858a39c108'
  - '0xd969cd0dc9e2d732bb1cf0497664b82c13b60171'
  says: the contract has four owners
  for:
  - action
  - justification
  - what
- id: cnt
  storage: '0x3cd1469dd02062f1b0a48da745db04ed57175b33'
  slot: 2
  is: 4
  says: the owner count in slot 2 is four
  for:
  - action
  - justification
  - what
- id: eqcnt
  bytecode: '0x3cd1469dd02062f1b0a48da745db04ed57175b33'
  has: 5b60028054905082829050146110b6576040517fd653288f
  says: the signature count must equal the owner count
  for:
  - action
  - justification
  - what
- id: ownord
  bytecode: '0x3cd1469dd02062f1b0a48da745db04ed57175b33'
  has: 8773ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1611158061130c575060035f
  says: each recovered address must exceed the previous one and be flagged as an owner
  for:
  - what
- id: ecrec
  bytecode: '0x3cd1469dd02062f1b0a48da745db04ed57175b33'
  has: 20604051602081039080840390855afa
  says: each signature is recovered by the precompile with all remaining gas
  for:
  - what
- id: disp
  bytecode: '0x3cd1469dd02062f1b0a48da745db04ed57175b33'
  has: 63affe39c11161006f578063affe39c114610291578063affed0e0146102af578063cf9e41ef146102cd578063e93abc55146102e9578063f67c3b8e1461030757610109565b806364242887146102095780637ab8119e146102275780638456cb591461025757806398afdfe31461026157610109565b806342f4264f116100dc57806342f4264f14610195578063561e8319146101b15780635c975abb146101cd5780635d9bab98146101eb57610109565b80632dd853411461010d5780632f54bf6e14610129
  says: the dispatcher lists sixteen functions; none sets owners
  for:
  - action
  - what
- id: pausecall
  bytecode: '0x3cd1469dd02062f1b0a48da745db04ed57175b33'
  has: 60035f3373ffffffffffffffffffffffffffffffffffffffff
  says: pause checks that the caller is flagged as an owner
  for:
  - what
- id: no1271a
  bytecode: '0x3cd1469dd02062f1b0a48da745db04ed57175b33'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0x3cd1469dd02062f1b0a48da745db04ed57175b33'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: entx
  tx: '0x378be4e0366779fafc7edacb671ed46b48744bb70097ddd3d71791735a7fbe12'
  to: '0x3cd1469dd02062f1b0a48da745db04ed57175b33'
  ok: true
  says: a signed enableToken succeeded
  for:
  - evidence-1
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3cd1469dd02062f1b0a48da745db04ed57175b33'
  is: 0
  says: the contract holds no DAI
  for:
  - justification
- id: pyusd
  call: '0x6c3ea9036406852006290770bedfcaba0e23a0e8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3cd1469dd02062f1b0a48da745db04ed57175b33'
  is: 0
  says: the contract holds no PYUSD
  for:
  - justification
- id: c0
  code: '0x0c5bb9e8c3d365b0dffc554b566fcf8466eef5e9'
  is: empty
  says: owner 1 has no code
  for:
  - justification
- id: c1
  code: '0x9531cb286946da2613aecedce5716739807bea8c'
  is: empty
  says: owner 2 has no code
  for:
  - justification
- id: c2
  code: '0x997e40fd1e7c4233d74a6b2e6487af858a39c108'
  is: empty
  says: owner 3 has no code
  for:
  - justification
- id: c3
  code: '0xd969cd0dc9e2d732bb1cf0497664b82c13b60171'
  is: empty
  says: owner 4 has no code
  for:
  - justification
- id: pgate
  bytecode: '0x3cd1469dd02062f1b0a48da745db04ed57175b33'
  has: 5b60015f9054906101000a900460ff16156105f2576040517f1309a563
  says: the withdrawal reverts 0x1309a563 when the pause flag is set
  for:
  - what
- id: pausedq
  call: '0x3cd1469dd02062f1b0a48da745db04ed57175b33'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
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
- who: r-3cd1469d-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified token guard, not a wallet: unpausing, enabling a token and a third function need all
    four fixed owners'' ordered signatures (no owner setter); any owner can pause directly; withdrawals run only
    while unpaused (corrected after PR #96''s verifier); so once one owner takes code, a pause can never be lifted.
    It holds nothing priced; who reads paused()/enabled() is open. Moved to fixed-signer, INFORMATIONAL PQ-17 (candidate).
    A second refuter round agreed with the correction.'
related: []
---

## What happens

Unpausing, enabling a token and withdrawing each need ECDSA signatures of all four fixed owners. Withdrawals run only while unpaused; any owner can pause directly. Once one owner takes real code (not an EIP-7702 delegation), the signed acts stop for good and a pause stays.

## Evidence

- [An enableToken call](https://etherscan.io/tx/0x378be4e0366779fafc7edacb671ed46b48744bb70097ddd3d71791735a7fbe12) signed by all four owners succeeded.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. The shared check at 0x1075 requires the signature count to equal slot 2 (the owner count, 4), builds an EIP-712 digest, recovers each 65-byte signature with the precompile forwarding all gas (0x126f), and requires each recovered address to be above the previous one and flagged in the owner mapping (slot 3), else reverts 0xd653288f. Unpause (0x561e8319), enableToken (0xcf9e41ef), a per-address flag toggle (0x2dd85341) and a withdrawal (0x42f4264f) all go through it; the withdrawal first reverts 0x1309a563 when the pause flag (slot 1, byte 0) is set, so it runs only while unpaused. pause (0x8456cb59) checks only that the caller is an owner and sets the flag; only the four-owner unpause clears it. The contract is not paused at the block. The runtime writes the pause flag, the token maps and the nonce; nothing writes the owner list, count or mapping, and there is no proxy or delegatecall. The four owners are empty accounts that never sent a transaction; a relayer submits their signatures.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a direct path for an owner: the caller is checked only in pause; unpause, enableToken and the withdrawal never read the caller.
- Ruled out: a fund lock: the contract holds no DAI or PYUSD, the two tokens enabled in the latest calls.
- Ruled out: owners already with code: all four owners are empty accounts at the block.
- Ruled out: a contract that relies on this guard: the dossier's dependents scan lists none, so who reads paused() or enabled() is unconfirmed.

### Questions

- Which contracts read paused() or enabled() on this address, so the card can name who relies on it?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
