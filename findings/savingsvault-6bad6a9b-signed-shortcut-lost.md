---
id: savingsvault-6bad6a9b-signed-shortcut-lost
format: 2
title: USDC Savings Vault holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops once a holder's account takes real code, but approve grants the same allowance, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6bad6a9bcfda3fd60da6834ace5f93b8cfed9598'
  name: SavingsVault
  code: verified
  code_url: https://etherscan.io/address/0x4030de8f22f17822e325287ce3c8d97c36982b67#code
  proxy_of: '0x4030de8f22f17822e325287ce3c8d97c36982b67'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve directly before moving their accounts to real code; permit stops working for
  them.
evidence_level: source
checks:
- id: permit-recover
  source: '0x4030de8f22f17822e325287ce3c8d97c36982b67'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: the permit signature is recovered
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x4030de8f22f17822e325287ce3c8d97c36982b67'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovery must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x4030de8f22f17822e325287ce3c8d97c36982b67'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 141
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve grants the same allowance from the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x6bad6a9bcfda3fd60da6834ace5f93b8cfed9598'
  fn: totalSupply()(uint256)
  is: '266118118965397669390'
  says: the token has a supply at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6bad6a9b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A proxy over the SavingsVault implementation 0x4030de8f whose ERC20Permit recovers the signer
    and requires it to equal the owner, next to approve, which grants the same allowance from the caller; no ERC-1271
    path exists. PQ-19 migration notice, severity moved from the study''s LOW to INFORMATIONAL. The refuter agreed:
    a real signature returns 0x at the proxy, another owner reverts, and supportsInterface(0x1626ba7e) is false.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC20Permit recovers with ECDSA and requires signer == owner (lines 71-72), approve (ERC20Upgradeable.sol line 141) grants the same allowance from the caller, and no ERC-1271 selector exists."
  claims: "6a52456b8928925cb8b0fc8a777efc665c91b989c7cae6ee4636dc7fe4b73737"
related: []
---

## What happens

This token's permit grants an allowance from an off-chain ECDSA signature, accepted only when it recovers to the owner named in the call. A holder whose account takes real code recovers nothing, so permit stops working; approve, a direct call, still works.

## Evidence

- [The implementation](https://etherscan.io/address/0x4030de8f22f17822e325287ce3c8d97c36982b67#code) recovers the permit signature and requires it to equal the owner named in the call.
- [The same source](https://etherscan.io/address/0x4030de8f22f17822e325287ce3c8d97c36982b67#code) approves from the caller with no signature, so a holder keeps the direct path.

## Reviewer notes

### Mechanism

The proxy runs the implementation 0x4030de8f22f17822e325287ce3c8d97c36982b67. Its permit recovers the signer at line 71 and requires it to equal the owner at line 72; approve at line 141 grants the same allowance from the caller. The token's supply at this address is 266118118965397669390 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the comparison is ECDSA recovery against the owner, with no signature check on that account.
- Ruled out: a direct path for the same act: approve grants the same allowance from the caller.
- Ruled out: a closed path: the token has a supply at the block.
- Ruled out: a fault usable today: the permit only moves the owner's own allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
