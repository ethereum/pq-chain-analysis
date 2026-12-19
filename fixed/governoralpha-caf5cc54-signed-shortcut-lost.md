---
id: governoralpha-caf5cc54-signed-shortcut-lost
format: 2
title: 'TEA governor: signed votes stop for accounts that take real code'
status: candidate
severity: INFORMATIONAL
justification: 'A signed vote beside a direct one: a voter whose account takes real code loses only the signed path.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcaf5cc5467ad1913938940063f6692a914e656d7'
  name: GovernorAlpha
  code: verified
  code_url: https://etherscan.io/address/0xcaf5cc5467ad1913938940063f6692a914e656d7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Vote by calling castVote from the voting account itself once it takes real code; an EIP-7702 delegation
  keeps castVoteBySig working.
evidence_level: source
checks:
- id: sig
  source: '0xcaf5cc5467ad1913938940063f6692a914e656d7'
  file: GovernorAlpha.sol
  lines:
  - 534
  - 536
  has: 'address signatory = ecrecover(digest, v, r, s); require(signatory != address(0), "GovernorAlpha::castVoteBySig:
    invalid signature"); return _castVote(signatory, proposalId, support);'
  says: the signed vote recovers its signer with ecrecover and votes as the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xcaf5cc5467ad1913938940063f6692a914e656d7'
  file: GovernorAlpha.sol
  lines:
  - 494
  - 497
  has: return _castVote(msg.sender, proposalId, support);
  says: the direct path votes as the caller and never calls the precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the change as written: ecrecover returns nothing for an account with real code; a 7702 delegation still
    recovers'
  for:
  - action
  - justification
  - what
- id: active
  source: '0xcaf5cc5467ad1913938940063f6692a914e656d7'
  file: GovernorAlpha.sol
  line: 546
  has: require(state(proposalId) == ProposalState.Active
  says: a vote, signed or direct, needs a proposal in its active voting window
  for:
  - notes
- id: count0
  call: '0xcaf5cc5467ad1913938940063f6692a914e656d7'
  fn: proposalCount()(uint256)
  is: 0
  says: 'the proposal count is 0 at the block: no proposal has ever been created'
  for:
  - evidence-2
  - what
- id: state1
  call: '0xcaf5cc5467ad1913938940063f6692a914e656d7'
  fn: state(uint256)(uint8)
  args:
  - '1'
  reverts_with: 'GovernorAlpha::state: invalid proposal id'
  says: 'with no proposal, a vote id is invalid: the vote paths are inert at the block'
  for:
  - evidence-2
- id: propose
  source: '0xcaf5cc5467ad1913938940063f6692a914e656d7'
  file: GovernorAlpha.sol
  lines:
  - 312
  - 322
  has: tea.getPriorVotes(msg.sender, sub256(block.number, 1)) > proposalThreshold()
  says: only an address whose prior votes beat the threshold can open a proposal
  for:
  - notes
- id: threshold
  source: '0xcaf5cc5467ad1913938940063f6692a914e656d7'
  file: GovernorAlpha.sol
  line: 188
  has: SafeMath.div(tea.initSupply(), 100)
  says: the bar to propose is 1% of the token's initial supply in voting weight
  for:
  - notes
- id: tea
  call: '0xcaf5cc5467ad1913938940063f6692a914e656d7'
  fn: tea()(address)
  is: '0xdd03d07f9a1521fb30584673b89d5850724e544f'
  says: the voting weight is read from this token contract
  for:
  - notes
- id: priorvotes
  call: '0xdd03d07f9a1521fb30584673b89d5850724e544f'
  fn: getPriorVotes(address,uint256)(uint256)
  args:
  - '0xb0586422c1d29e974b88688a8fe4d33a9da19b49'
  - 26438998
  is: 0
  says: the token answers getPriorVotes at the block, so the weight source works
  for:
  - notes
- id: timelock
  call: '0xcaf5cc5467ad1913938940063f6692a914e656d7'
  fn: timelock()(address)
  is: '0xb0586422c1d29e974b88688a8fe4d33a9da19b49'
  says: proposals run through this timelock
  for:
  - evidence-2
- id: tadmin
  call: '0xb0586422c1d29e974b88688a8fe4d33a9da19b49'
  fn: admin()(address)
  is: '0xcaf5cc5467ad1913938940063f6692a914e656d7'
  says: the timelock's admin is this governor at the block
  for:
  - evidence-2
- id: guardian0
  call: '0xcaf5cc5467ad1913938940063f6692a914e656d7'
  fn: guardian()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the guardian seat is empty at the block
  for:
  - notes
- id: teaname
  source: '0xcaf5cc5467ad1913938940063f6692a914e656d7'
  file: GovernorAlpha.sol
  line: 182
  has: string public constant name = "TEA 2.0 Governor Alpha";
  says: the contract's own name constant names the TEA 2.0 governor
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-caf5cc54, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GovernorAlpha: castVoteBySig recovers the signer with plain ecrecover beside a direct castVote; the
    governor is wired (timelock admin = the governor) but inert — proposalCount 0 at the block, so no vote has ever
    needed the signed path. PQ-19 migration notice, INFORMATIONAL, stays candidate on the author''s open question
    (no address is known to clear the 1%-propose bar; the token''s delegation logs are unreachable through the gateway).
    Refuter agreed (16 checks: no ERC-1271 anywhere, proposalCount''s only writer is propose, balances and EIP-1967
    slot all zero).'
- who: "reader-139"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card is clear, complete and factually correct."
  claims: "d6a875d85d449e6d7dcce06dc9694ff3b9bc9dfde01d0c06555f7289e4190fd2"
related: []
---

## What happens

A holder votes by signature or by a direct castVote; the signed vote recovers the signer and votes as them. A voter whose account takes real code loses the signed vote; the direct call still votes, and an EIP-7702 delegation still recovers. No proposal has ever been created here.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xcaf5cc5467ad1913938940063f6692a914e656d7#code) recovers the signer with ecrecover and votes as them; [castVote](https://etherscan.io/address/0xcaf5cc5467ad1913938940063f6692a914e656d7#code) votes as the caller.
- No proposal has ever been created — the count is 0 — and this governor is the admin of its timelock. [GovernorAlpha](https://etherscan.io/address/0xcaf5cc5467ad1913938940063f6692a914e656d7)

## Reviewer notes

### Mechanism

castVoteBySig builds the EIP-712 digest from the contract's name constant, the chain id and its own address, recovers the signatory with ecrecover, requires it not to be the zero address and votes as that signatory (lines 500-536). _castVote requires the proposal's state to be Active (line 546) and reads the voter's weight from the token's getPriorVotes at the proposal's start block (line 550). The direct castVote reaches the same _castVote with msg.sender (lines 494-497); line 534 holds the file's one ecrecover. Proposals come only from propose, which requires the caller's prior votes above 1% of the token's initial supply (lines 312-322, threshold at line 188); state() reverts for any id above the proposal count (line 473). Under the change, ecrecover returns nothing for an account that holds real code, so the require on line 535 reverts that voter's signed ballot; an EIP-7702 delegation still recovers. State at the block: the proposal count is 0, so no vote has ever been cast; the guardian seat is empty, so cancel and the timelock handover functions are unusable; the timelock's admin is this governor. The token the governor reads answers getPriorVotes and its name reads CativateTest at the block; whether any address holds more than the 1% bar is under Questions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path beside the recovery: castVoteBySig recovers with ecrecover and nothing else (lines 534-536); the study's template note named a SignatureChecker check that this code does not have.
- Ruled out: A stored signer or signer set to rotate: the recovered address is used directly as the voter; nothing here stores, compares or replaces a key.
- Ruled out: A replay of a real transaction: no proposal has ever been created, so no vote transaction exists; the dossier lists no replays.
- Ruled out: The signed path closed for good: propose stays open to any address whose prior votes beat 1% of the token's initial supply and the token still answers getPriorVotes; the empty guardian seat gates nothing on this path.
- Ruled out: A second recovery on another path: the file's one ecrecover is in castVoteBySig; propose, queue, execute, cancel and the guardian functions take no signature.
- Ruled out: A gas amount fixed in code: the recovery is the ecrecover builtin on the call's own gas, no constant; and no real vote transaction exists to fail on a sender's limit.

### Questions

- Which addresses hold more voting weight than the bar to propose (1% of the token's initial supply) at the block: the token's delegation history, which only event logs show, decides whether a proposal can be opened and the signed path used.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
