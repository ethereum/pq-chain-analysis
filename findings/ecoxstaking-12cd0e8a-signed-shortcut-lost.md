---
id: ecoxstaking-12cd0e8a-signed-shortcut-lost
format: 2
title: Staked ECOx holders lose signed approvals after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Moving a holder to real code stops its signed approvals; direct approve remains available.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12cd0e8a2bd86bc17e773b500e7bbc316901b75e'
  name: ECOxStaking
  code: verified
  code_url: https://etherscan.io/address/0x12cd0e8a2bd86bc17e773b500e7bbc316901b75e#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to prepare direct approve calls before moving their accounts to real code.
evidence_level: source
checks:
- id: inherit
  source: '0x12cd0e8a2bd86bc17e773b500e7bbc316901b75e'
  file: contracts/governance/community/ECOxStaking.sol
  line: 12
  has: contract ECOxStaking is VoteCheckpoints, PolicedUtils
  says: The staking contract inherits the voting and token implementation.
  for:
  - what
- id: permit
  source: '0x12cd0e8a2bd86bc17e773b500e7bbc316901b75e'
  file: contracts/currency/ERC20Permit.sol
  lines:
  - 46
  - 74
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: Permit binds a deadline and nonce to the holder's recovered signature and sets an allowance.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x12cd0e8a2bd86bc17e773b500e7bbc316901b75e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 149
  - 177
  has: address signer = ecrecover(hash, v, r, s);
  says: Recovery uses ecrecover and rejects a failed recovery without a contract-signature alternative.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x12cd0e8a2bd86bc17e773b500e7bbc316901b75e'
  file: contracts/currency/ERC20.sol
  lines:
  - 159
  - 166
  has: _approve(msg.sender, spender, amount);
  says: A caller sets its own allowance directly.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance
  source: '0x12cd0e8a2bd86bc17e773b500e7bbc316901b75e'
  file: contracts/currency/ERC20.sol
  lines:
  - 378
  - 387
  has: _allowances[owner][spender] = amount;
  says: Approval stores the allowance after checking the spender, without pause or role guards.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nontransfer
  source: '0x12cd0e8a2bd86bc17e773b500e7bbc316901b75e'
  file: contracts/governance/community/ECOxStaking.sol
  lines:
  - 86
  - 96
  has: revert("sECOx is non-transferrable");
  says: Both transfer entry points revert independently of approval.
  for:
  - what
- id: supply
  call: '0x12cd0e8a2bd86bc17e773b500e7bbc316901b75e'
  fn: totalSupply()(uint256)
  is: 5132453700000000000
  says: This address has its own outstanding stake supply.
  for:
  - notes
- id: pause
  call: '0x12cd0e8a2bd86bc17e773b500e7bbc316901b75e'
  fn: paused()(bool)
  is: false
  says: The contract is not paused at the block.
  for:
  - notes
- id: implementation
  call: '0x12cd0e8a2bd86bc17e773b500e7bbc316901b75e'
  fn: implementation()(address)
  is: '0x12cd0e8a2bd86bc17e773b500e7bbc316901b75e'
  says: The custom implementation getter returns this address itself.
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
- who: r-12cd0e8a, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ECOx staking accepts ECDSA permits beside direct approvals. INFORMATIONAL PQ-19 applies when
    the holder migrates to real code. The notice is limited to approval writes and explicitly states that stake
    is non-transferable; it claims neither a withdrawal failure nor particular delegation eligibility. The reader
    accepted the author and refuter checks unchanged.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified permit requires holder recovery and direct approve reaches the same allowance write; the notice correctly limits its claim to approvals on non-transferable stake."
  claims: "483506224742657db12fad5ffb125498781985e625045d1b2c9e8e64e762fa3b"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified permit requires holder recovery and direct approve reaches the same allowance write; the notice correctly limits its claim to approvals on non-transferable stake."
  claims: "483506224742657db12fad5ffb125498781985e625045d1b2c9e8e64e762fa3b"
related: []
---

## What happens

Staked ECOx accepts signed approvals through permit. A holder moving to real code loses that shortcut but can still call approve directly. The staking token is non-transferable; an EIP-7702 delegation keeps the signed shortcut.

## Evidence

- [Permit](https://etherscan.io/address/0x12cd0e8a2bd86bc17e773b500e7bbc316901b75e#code) checks the recovered holder before setting an allowance.
- [Approve](https://etherscan.io/address/0x12cd0e8a2bd86bc17e773b500e7bbc316901b75e#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

ERC20Permit.permit checks the deadline, consumes the holder nonce, hashes the typed permit, recovers the holder and calls _approve. ECDSA rejects a failed recovery; there is no ERC-1271 branch. ERC20.approve calls the same _approve with msg.sender. _approve requires a nonzero spender and stores the allowance without pause, balance or role guards. ECOxStaking overrides transfer and transferFrom to revert, so this notice does not imply transferable stake or a withdrawal failure. Its own totalSupply is 5132453700000000000 and paused is false at the block. The inherited delegateBySig also uses ECDSA and has direct delegate alongside it; no claim is made that a particular delegator/delegatee pair currently meets its mapping and balance guards.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Unused implementation removal is not supported: this address has its own nonzero staking supply, even though implementation() returns itself.
- Ruled out: No ERC-1271 fallback exists in the permit recovery path.
- Ruled out: Permit has no global activation, pause, role or supply guard; its deadline and nonce are per authorization, and approve remains callable directly.
- Ruled out: This is not a claim that allowances can transfer stake: ECOxStaking disables transfer and transferFrom. The signed approval itself is the affected shortcut.
- Ruled out: There is no published replay in this dossier; no executed EIP-8151 result or sender-gas conclusion is asserted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
