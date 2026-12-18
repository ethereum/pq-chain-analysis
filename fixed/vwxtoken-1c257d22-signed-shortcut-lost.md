---
id: vwxtoken-1c257d22-signed-shortcut-lost
format: 2
title: VWX holders taking real code lose signed approvals and delegation
status: confirmed
severity: INFORMATIONAL
justification: Migrating holders lose signed approvals and delegation, but retain direct approve and delegate calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c257d22bc5a0d6fc4f0bda8a0530ee1d1d4bb44'
  name: VWXToken
  code: verified
  code_url: https://etherscan.io/address/0x1c257d22bc5a0d6fc4f0bda8a0530ee1d1d4bb44#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to switch to direct approve and delegate calls before moving their accounts to real code.
evidence_level: source
checks:
- id: permit
  source: '0x1c257d22bc5a0d6fc4f0bda8a0530ee1d1d4bb44'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  lines:
  - 49
  - 68
  has: require(signer == owner
  says: Permit checks deadline and nonce, recovers the holder and sets allowance.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: votes
  source: '0x1c257d22bc5a0d6fc4f0bda8a0530ee1d1d4bb44'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 139
  - 163
  has: _delegate(_msgSender(), delegatee);
  says: Direct delegation uses the caller; signed delegation recovers the signer and checks expiry and nonce.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x1c257d22bc5a0d6fc4f0bda8a0530ee1d1d4bb44'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 140
  has: _approve(owner, spender, amount);
  says: Approve sets the caller's allowance without a signature.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x1c257d22bc5a0d6fc4f0bda8a0530ee1d1d4bb44'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 147
  - 173
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA uses the recovery precompile and rejects failed recovery.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x1c257d22bc5a0d6fc4f0bda8a0530ee1d1d4bb44'
  fn: totalSupply()(uint256)
  is: 0
  says: No VWX supply is issued at the pinned block.
  for:
  - what
- id: direct-approve
  call: '0x1c257d22bc5a0d6fc4f0bda8a0530ee1d1d4bb44'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 0
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: A read-only direct approval succeeds at the pinned block.
  for:
  - notes
- id: direct-delegate
  call: '0x1c257d22bc5a0d6fc4f0bda8a0530ee1d1d4bb44'
  data: '0x5c19a95c0000000000000000000000000000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  is: 0x
  says: A read-only direct delegation succeeds at the pinned block.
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
- who: r-1c257d22, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: VWXToken has no issued supply at the block, disclosed on the card, but permit and signed delegation
    have no supply gate and direct alternatives succeed. PQ-19 INFORMATIONAL concerns migration only; prepare direct
    approvals and delegation. Mint availability is not claimed. Author and refuter agree; no corrections.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Inherited permit and delegation retain direct equivalents; the signed paths have no supply gate, and the card discloses zero supply without asserting active minting."
  claims: "e2da1dc298a59a63282819570b0d7624999a84698203722e9f30e975791df5be"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Inherited permit and delegation retain direct equivalents; the signed paths have no supply gate, and the card discloses zero supply without asserting active minting."
  claims: "e2da1dc298a59a63282819570b0d7624999a84698203722e9f30e975791df5be"
related: []
---

## What happens

VWXToken has no issued supply at the block. Under EIP-8151, holders moving to real code lose permit and delegateBySig; direct approve and delegate remain available. EIP-7702 delegations keep the signed paths.

## Evidence

- [permit](https://etherscan.io/address/0x1c257d22bc5a0d6fc4f0bda8a0530ee1d1d4bb44#code) recovers the holder's signature before setting an allowance.
- [Voting code](https://etherscan.io/address/0x1c257d22bc5a0d6fc4f0bda8a0530ee1d1d4bb44#code) offers delegate beside delegateBySig; approve also needs no signature.

## Reviewer notes

### Mechanism

VWXToken inherits ERC20Permit and ERC20Votes without overriding permit, approve, delegate or delegateBySig. Permit checks deadline, consumes the holder nonce, hashes the typed message, recovers and matches the holder, then calls _approve. delegateBySig checks expiry, recovers the delegator, validates its nonce and calls _delegate. ECDSA rejects a failed recovery. Under EIP-8151 a signer taking real code therefore loses these signatures, not the direct caller-authorized alternatives. _approve records allowances after address validity checks. _delegate records the delegate and moves voting checkpoints for the balance. Neither signed entry has a pause, phase, supply or operator gate. Supply is 0 at the block; no claim is made that minting is active. Read-only calls confirm direct approve and delegate are callable at this address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the inherited signed entries call ECDSA.recover and have no contract-signature fallback.
- Ruled out: Wrong code: XToken and WToken in the same source file use a validator signature, but VWXToken inherits the permit and vote extensions instead.
- Ruled out: Closed path: permit and delegateBySig have caller-supplied deadlines and per-account nonces, not a permanent disable switch. Zero issued supply does not disable either entry.
- Ruled out: No replay was supplied, so no sender-gas-limit regression is claimed. This is source evidence, not an executed EIP-8151 reproduction.
- Ruled out: The dossier's priced holdings do not establish all assets held; whose is left empty and no all-assets claim is made.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
