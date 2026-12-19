---
id: sutd-1a871589-signed-shortcut-lost
format: 2
title: Staked UTD holders lose permit when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder migrating to real code loses signed approvals, but direct approve remains available.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a871589ab3a82de9897a180a37f792968597839'
  name: Sutd
  code: verified
  code_url: https://etherscan.io/address/0x1a871589ab3a82de9897a180a37f792968597839#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to prepare direct approve calls before moving their accounts to real code.
evidence_level: source
checks:
- id: permit
  source: '0x1a871589ab3a82de9897a180a37f792968597839'
  file: contracts/ERC20/ERC20Permit.sol
  lines:
  - 38
  - 57
  has: require(signer == owner
  says: Permit checks deadline and nonce, recovers the holder and calls _approve.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x1a871589ab3a82de9897a180a37f792968597839'
  file: contracts/cryptography/ECDSA.sol
  lines:
  - 147
  - 191
  has: address signer = ecrecover(hash, v, r, s);
  says: Recovery uses ecrecover and rejects failed recovery without a contract-signature fallback.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x1a871589ab3a82de9897a180a37f792968597839'
  file: contracts/staking/Sutd.sol
  lines:
  - 209
  - 212
  has: _approve(msg.sender, spender, value);
  says: Sutd's direct approve uses the caller without signature verification.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance
  source: '0x1a871589ab3a82de9897a180a37f792968597839'
  file: contracts/staking/Sutd.sol
  lines:
  - 248
  - 255
  has: _allowedValue[owner][spender] = value;
  says: The shared overriding _approve writes the allowance and emits Approval without additional guards.
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: name
  call: '0x1a871589ab3a82de9897a180a37f792968597839'
  fn: name()(string)
  is: Staked UTD
  says: The token identifies itself as Staked UTD.
  for:
  - what
- id: supply
  call: '0x1a871589ab3a82de9897a180a37f792968597839'
  fn: totalSupply()(uint256)
  is: 7253325020323083
  says: This address reports a token supply above its constructor amount.
  for:
  - notes
- id: direct-call
  call: '0x1a871589ab3a82de9897a180a37f792968597839'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1a871589ab3a82de9897a180a37f792968597839'
  - 0
  from: '0x00424be2d428202daea84754adfaf7ee3bf880f3'
  is: true
  says: Read-only direct approval succeeds at the pinned block.
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1a871589, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Sutd permit and its direct approve override write the same allowance mapping without global gating.
    Checked source, positive standalone supply and successful read-only direct approval support PQ-19 INFORMATIONAL:
    prepare direct approvals before account migration. No corrections or replay claims.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified permit and Sutd approval overrides share the allowance write; pinned supply and direct approval corroborate the migration-only notice."
  claims: "f80766a5ffa3b6e970d66cab0d42ed3585e255ccc01c26dfc15b283e1a6e41d8"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified permit and Sutd approval overrides share the allowance write; pinned supply and direct approval corroborate the migration-only notice."
  claims: "f80766a5ffa3b6e970d66cab0d42ed3585e255ccc01c26dfc15b283e1a6e41d8"
related: []
---

## What happens

Staked UTD accepts signed allowances through permit. Under EIP-8151, holders whose accounts take real code lose permit but can still call approve directly. An EIP-7702 delegation keeps the signed path available.

## Evidence

- [permit](https://etherscan.io/address/0x1a871589ab3a82de9897a180a37f792968597839#code) requires the recovered signer to match the holder before setting an allowance.
- [approve](https://etherscan.io/address/0x1a871589ab3a82de9897a180a37f792968597839#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

Sutd inherits ERC20Permit. permit checks the deadline, consumes the holder nonce, hashes the permit under EIP712, recovers through ECDSA and requires the holder address. ECDSA rejects failed recovery; no ERC-1271 branch exists on this path. Both permit and Sutd's overriding approve dispatch to Sutd._approve, which writes _allowedValue and emits Approval without further guards or external calls. Neither allowance path depends on staking configuration, balances, debt, a sale window or a pause. At the pinned block name is Staked UTD and totalSupply is 7253325020323083, above the constructor's initial supply. A read-only direct approve call returns true. This is a migration-only loss of the holder's signed shortcut, not a claim about activation gas or asset custody.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 fallback: the complete permit-to-recover path has none.
- Ruled out: Wrong direct implementation: Sutd overrides both approve and _approve; the checks cite those overrides, not ERC20's base allowance mapping.
- Ruled out: Permanent closure: permit has a per-call deadline and nonce, but no global disabling guard; direct approve has no signature requirement.
- Ruled out: Non-use inferred from activity: not relied upon. The address reports supply above its constructor amount; no removal is proposed.
- Ruled out: Signature rechecked after reliance: permit sets an allowance immediately; no later signature adjudication is on this path. The dossier contains no replay evidence for an activation-only gas claim.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
