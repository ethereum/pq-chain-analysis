---
id: auryn-4006caa1-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose this token's permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops, for holders who move to real code; approve stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4006caa11c8e763e37eef1f9d6dd1dcc131dd3ab'
  name: Auryn
  code: verified
  code_url: https://etherscan.io/address/0x4006caa11c8e763e37eef1f9d6dd1dcc131dd3ab#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly, not sign permits, once their accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0x4006caa11c8e763e37eef1f9d6dd1dcc131dd3ab'
  fn: name()(string)
  is: test
  says: the token's name at the block
  for:
  - what
- id: permit
  source: '0x4006caa11c8e763e37eef1f9d6dd1dcc131dd3ab'
  file: npm/@openzeppelin/contracts@4.9.6/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 64
  - 65
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to equal owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x4006caa11c8e763e37eef1f9d6dd1dcc131dd3ab'
  file: npm/@openzeppelin/contracts@4.9.6/token/ERC20/ERC20.sol
  lines:
  - 136
  - 140
  has: address owner = _msgSender();
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: supply
  call: '0x4006caa11c8e763e37eef1f9d6dd1dcc131dd3ab'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: mintfn
  source: '0x4006caa11c8e763e37eef1f9d6dd1dcc131dd3ab'
  file: project/contracts/Auryn.sol
  lines:
  - 34
  - 36
  has: onlyRole(MINTER_ROLE)
  says: an address with MINTER_ROLE can mint
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for real code, not a 7702 delegation; the account can vouch in the same transaction
  for:
  - what
- id: admin
  call: '0x4006caa11c8e763e37eef1f9d6dd1dcc131dd3ab'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9c108f05f1f5a4974842af081958bc6661154501'
  is: true
  says: 0x9c10…4501 holds DEFAULT_ADMIN_ROLE, which grants the minter role
  for:
  - what
- id: admin-nonce
  nonce: '0x9c108f05f1f5a4974842af081958bc6661154501'
  min: 526
  says: the admin account has sent transactions
  for:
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
- who: r-4006caa1, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Auryn, a token named test: permit is ECDSA-only, approve stays open. Supply 0; the reader answered
    the author''s question about the admin from the logs. PQ-19, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only and approve stays open; supply is 0 and the live admin can name a minter, both read at the block: PQ-19, INFORMATIONAL."
  claims: "74cff801989b5b4d491e1ffa6e18de9a9e28c0c93b471e28dbf02b70577931b0"
related: []
---

## What happens

This token, named "test", lets holders approve a spender by an ECDSA signature (permit) or by a direct call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. No tokens exist at this block. Its admin, a live account, can still name a minter.

## Evidence

- [permit](https://etherscan.io/address/0x4006caa11c8e763e37eef1f9d6dd1dcc131dd3ab#code) recovers the signer with ECDSA and requires it to be the owner, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0x4006caa11c8e763e37eef1f9d6dd1dcc131dd3ab#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 49-68) builds the EIP-712 hash, recovers the signer with ECDSA.recover (line 64) and requires it to equal owner (line 65), then approves. Under EIP-8151 the recovery returns nothing for an account with real code, so permit fails for such a holder unless its wallet vouches in the same transaction (amended text). approve (ERC20.sol, lines 136-140) acts for msg.sender with no signature. Auryn.sol overrides only transfer and transferFrom (a recipient check against the token itself), mint (MINTER_ROLE) and burn. At the block totalSupply is 0 and the token's name and symbol are "test".

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none, and no isValidSignature appears in the verified source.
- Ruled out: a fixed gas amount: ECDSA.recover calls the compiler's ecrecover, which forwards all gas.
- Ruled out: a rechecked signature: a permit acts at once; nobody holds a signature the contract checks later.
- Ruled out: a locked balance: the token holds no ETH and no listed token, and its supply is zero at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
