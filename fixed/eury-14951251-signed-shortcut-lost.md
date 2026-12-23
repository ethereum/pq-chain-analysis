---
id: eury-14951251-signed-shortcut-lost
format: 2
title: EURY holders lose permit when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Migrating holders lose signed approvals, but can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x149512518dac674a00844e1466d7ead6d9e55503'
  name: EURY
  code: verified
  code_url: https://etherscan.io/address/0xb0d85a717d5c3a84b7e9ba1319f0e4576aff1d5c#code
  proxy_of: '0xb0d85a717d5c3a84b7e9ba1319f0e4576aff1d5c'
  copies: 2
  family: a6674a5bbb40d54de1c2724b32946582
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to switch integrations to direct approve calls before moving their accounts to real code.
evidence_level: source
checks:
- id: implementation
  storage: '0x149512518dac674a00844e1466d7ead6d9e55503'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b0d85a717d5c3a84b7e9ba1319f0e4576aff1d5c'
  says: The proxy runs the reviewed implementation.
  for:
  - what
- id: name
  call: '0x149512518dac674a00844e1466d7ead6d9e55503'
  fn: name()(string)
  is: EURY
  says: The proxy identifies its token as EURY.
  for:
  - what
- id: supply
  call: '0x149512518dac674a00844e1466d7ead6d9e55503'
  fn: totalSupply()(uint256)
  is: 5000000000
  says: This proxy has an issued token supply.
  for:
  - notes
- id: paused
  call: '0x149512518dac674a00844e1466d7ead6d9e55503'
  fn: paused()(bool)
  is: false
  says: The token is not paused at the block.
  for:
  - notes
- id: permit
  source: '0xb0d85a717d5c3a84b7e9ba1319f0e4576aff1d5c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 49
  - 72
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: Permit checks deadline, nonce and recovered holder before setting allowance.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xb0d85a717d5c3a84b7e9ba1319f0e4576aff1d5c'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 143
  - 174
  has: address signer = ecrecover(hash, v, r, s);
  says: The library uses ecrecover and rejects failed recovery without ERC-1271.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xb0d85a717d5c3a84b7e9ba1319f0e4576aff1d5c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 149
  - 153
  has: _approve(owner, spender, value);
  says: Direct approve uses the caller as holder without a signature.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approval-state
  source: '0xb0d85a717d5c3a84b7e9ba1319f0e4576aff1d5c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 303
  - 315
  has: $._allowances[owner][spender] = value;
  says: Allowance writes do not require a transfer, pause check or blacklist check.
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: transfer-guards
  source: '0xb0d85a717d5c3a84b7e9ba1319f0e4576aff1d5c'
  file: src/StablecoinBase.sol
  lines:
  - 159
  - 168
  has: _requireNotPaused();
  says: Pause and blacklist checks are in the transfer update hook.
  for:
  - notes
- id: direct-call
  call: '0x149512518dac674a00844e1466d7ead6d9e55503'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: A read-only direct approval call succeeds at the pinned block.
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-14951251, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EURY inherits ECDSA permit beside direct approve. Its transfer pause and blacklist do not guard
    allowance writes. INFORMATIONAL PQ-19 applies when holders migrate to real code; direct approval remains available.
    The reader accepted the author and refuter checks unchanged.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checked proxy source requires holder recovery for permit and uses the same allowance setter for direct approval; pause and blacklist guard transfers rather than approval writes."
  claims: "15b7b6b9a541ec1fa4597f5466aef878a514e4e1f42927505060436310bc4bf9"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checked proxy source requires holder recovery for permit and uses the same allowance setter for direct approval; pause and blacklist guard transfers rather than approval writes."
  claims: "15b7b6b9a541ec1fa4597f5466aef878a514e4e1f42927505060436310bc4bf9"
related: []
---

## What happens

EURY accepts signed allowances through permit. Under EIP-8151, holders whose accounts take real code lose permit but retain direct approve calls. An EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb0d85a717d5c3a84b7e9ba1319f0e4576aff1d5c#code) requires the recovered signer to match the holder, then sets the allowance.
- [approve](https://etherscan.io/address/0xb0d85a717d5c3a84b7e9ba1319f0e4576aff1d5c#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot identifies the verified EURY implementation. EURY inherits StablecoinBase, which inherits ERC20PermitUpgradeable without overriding permit or _approve. permit checks the supplied deadline, consumes the holder's nonce, hashes the EIP-712 permit and recovers the signer. ECDSA rejects failed recovery; permit requires the signer to equal the holder and calls _approve. The allowance setter rejects invalid addresses and writes the allowance, without pause, blacklist, supply or external-authority checks. approve uses the same setter for msg.sender without recovery. StablecoinBase's pause and blacklist checks apply to _update, not either allowance path. At the block, name is EURY, totalSupply is 5000000000 base units and paused is false. No claim of actual historical permit usage or successful fork replay is made.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 fallback: the complete permit path uses ECDSA.recover and has no account-signature callback.
- Ruled out: Unused implementation: this row is the proxy, with its own named token and nonzero supply, not the standalone implementation.
- Ruled out: Permanent closure: allowance updates have no pause, blacklist or supply gate; permit's deadline and nonce are per-message inputs, not a permanently closed window.
- Ruled out: A direct alternative exists: approve calls the same allowance setter, and a pinned read-only direct call returns true.
- Ruled out: Later rechecking: the permit sets allowance in the same call; it is not a deferred voucher settlement.
- Ruled out: The dossier supplies no replay for a sender-gas issue. The source uses Solidity ecrecover rather than an explicit fixed-gas call. No activation-day failure is asserted.
- Ruled out: Priced holdings do not establish ownership or absence of unpriced assets; whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
