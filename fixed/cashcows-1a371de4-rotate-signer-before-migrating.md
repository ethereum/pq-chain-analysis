---
id: cashcows-1a371de4-rotate-signer-before-migrating
format: 2
title: 'CashCows: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The signer on record lost the signing role; other holders are not known. A holder with real code breaks signed mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a371de4634c3debf7196a1efc59e620aff0915f'
  name: CashCows
  code: verified
  code_url: https://etherscan.io/address/0x1a371de4634c3debf7196a1efc59e620aff0915f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbf77342243b2f6dfb7a0b37793b0ffdeef669bb8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x1a371de4634c3debf7196a1efc59e620aff0915f'
  file: contracts/CashCows.sol
  line: 132
  has: '|| !hasRole(_MINTER_ROLE, ECDSA.recover('
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1a371de4634c3debf7196a1efc59e620aff0915f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1a371de4634c3debf7196a1efc59e620aff0915f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x1a371de4634c3debf7196a1efc59e620aff0915f'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xbf77342243b2f6dfb7a0b37793b0ffdeef669bb8'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: minter-revoked
  call: '0x1a371de4634c3debf7196a1efc59e620aff0915f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xbf77342243b2f6dfb7a0b37793b0ffdeef669bb8'
  is: false
  says: The signer on record does not hold the signing role at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: minter-revoke-event
  logs: '0x1a371de4634c3debf7196a1efc59e620aff0915f'
  topic: '0xf6391f5c32d9c69d2a47ea670b442974b53935d1edc7fd64eb21e047a839171b'
  topics:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x000000000000000000000000bf77342243b2f6dfb7a0b37793b0ffdeef669bb8'
  from: 15242596
  to: 15242596
  count: 1
  says: The signing role was revoked from the signer on record in this block
  for:
  - evidence-3
  - notes
- id: minter-grants-at-creation
  logs: '0x1a371de4634c3debf7196a1efc59e620aff0915f'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  from: 15223483
  to: 15225482
  count: 1
  says: In the first 2,000 blocks of the contract the signing role was granted once
  for:
  - notes
- id: grant-setter
  source: '0x1a371de4634c3debf7196a1efc59e620aff0915f'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 130
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: The admin of a role can grant it
  for:
  - what
  - action
  - evidence-2
  - notes
- id: minter-role-admin
  call: '0x1a371de4634c3debf7196a1efc59e620aff0915f'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: The default admin role administers the signing role
  for:
  - evidence-2
  - notes
- id: admin-holder
  call: '0x1a371de4634c3debf7196a1efc59e620aff0915f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xbf77342243b2f6dfb7a0b37793b0ffdeef669bb8'
  is: true
  says: The signer on record holds the default admin role, so it can grant the signing role again
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - justification
  - notes
- id: admin-live
  nonce: '0xbf77342243b2f6dfb7a0b37793b0ffdeef669bb8'
  min: 1
  says: The admin is an account that has sent transactions
  for:
  - action
  - notes
- id: supply-room
  call: '0x1a371de4634c3debf7196a1efc59e620aff0915f'
  fn: totalSupply()(uint256)
  is: 3
  says: The supply is far below the cap of 7,777, so the supply test does not close the signed mint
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
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (CashCows.sol:132) needs an ECDSA-recovered minter; at block 0xbf77\u20269bb8 lacks the minter role but holds the default admin role that administers it, has no code; no 1271"
  claims: "2d5c791dd3ca0590d76a6ad0c21f6746efeb36348cec036d29a8e275c7234ea7"
related: []
---

## What happens

CashCows' signed mint accepts only an ECDSA signature of a holder of its signing role, and the signer on record no longer holds it. Any holder, now or granted later by the admin, is refused once its account takes real code; EIP-7702 delegations still work.

## Evidence

- [mint](https://etherscan.io/address/0x1a371de4634c3debf7196a1efc59e620aff0915f#code) recovers the signature with ECDSA and accepts only a holder of its signing role; the code never asks that account.
- [grantRole](https://etherscan.io/address/0x1a371de4634c3debf7196a1efc59e620aff0915f#code) gives the signing role; only holders of the default admin role can call it.
- The signer on record, [0xbf77…9bb8](https://etherscan.io/address/0xbf77342243b2f6dfb7a0b37793b0ffdeef669bb8), lost the signing role; it holds the admin role and has no code.

## Reviewer notes

### Mechanism

mint (contracts/CashCows.sol, line 116) recovers a signer on line 132 and tests it on line 132 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signer on record no longer signs: line 132 needs the signing role, and hasRole(signing role, 0xbf77…9bb8) is false; a RoleRevoked event at block 15,242,596 removed it, in a revokeRole call that address sent. Signed mints read just before that block recovered 0xbf77…9bb8. Whether another address holds the role is not established: the role is not enumerable, and the grants read are the contract's first 2,000 blocks (one, to 0xbf77…9bb8) and the revocation block. Supply (3 of 7,777) does not close the mint. 0xbf77…9bb8 holds the default admin role, which administers the signing role, has no code and has sent transactions; it can grant the role with grantRole (AccessControl.sol line 130), so the path is not closed for good. It last recovered a signature on record on 2022-08-16, recovering 0xbf77…9bb8; 15 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states that the signer on record lost the signing role and that the admin can grant it again; migration notice and rating stand.
