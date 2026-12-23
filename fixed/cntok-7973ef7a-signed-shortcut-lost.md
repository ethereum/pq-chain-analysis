---
id: cntok-7973ef7a-signed-shortcut-lost
format: 2
title: CNTOK holders whose accounts take real code lose permit and delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7973ef7a7bea7ae567ae96ab469d6e470fe57cd9'
  name: CNTOK
  code: verified
  code_url: https://etherscan.io/address/0xd44454ac812096dfe66ed9ddf3758f68a38733e0#code
  proxy_of: '0xd44454ac812096dfe66ed9ddf3758f68a38733e0'
  copies: 2
  family: b3c7ebb403f3a7fc6b4568adb70ea4d0
  upgradeable: 'yes'
  admin: '0x184c763beefdb25dbe7f4f1f75657cfcca18cb71'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; approve and delegate
  keep working.
evidence_level: source
checks:
- id: name
  call: '0x7973ef7a7bea7ae567ae96ab469d6e470fe57cd9'
  fn: name()(string)
  is: Carbon Negative Token
  says: the token at this address is the Carbon Negative Token
  for:
  - what
- id: supply
  call: '0x7973ef7a7bea7ae567ae96ab469d6e470fe57cd9'
  fn: totalSupply()(uint256)
  is: '295000000000000000000000000'
  says: the token has a supply at this address
  for:
  - notes
- id: safe-bal
  call: '0x7973ef7a7bea7ae567ae96ab469d6e470fe57cd9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x97f89174EF6D16B4dB664b0cb947438e60c05B3b'
  is: '235767393000000000000000000'
  says: the minting Safe holds less than the supply, so tokens have moved to other holders
  for:
  - notes
- id: paused
  call: '0x7973ef7a7bea7ae567ae96ab469d6e470fe57cd9'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: permit-recover
  source: '0xd44454ac812096dfe66ed9ddf3758f68a38733e0'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xd44454ac812096dfe66ed9ddf3758f68a38733e0'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: dbs-recover
  source: '0xd44454ac812096dfe66ed9ddf3758f68a38733e0'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 161
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - what
- id: dbs-use
  source: '0xd44454ac812096dfe66ed9ddf3758f68a38733e0'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 168
  has: _delegate(signer, delegatee);
  says: delegateBySig moves the votes of the recovered address
  for:
  - evidence-2
  - what
- id: approve-body
  source: '0xd44454ac812096dfe66ed9ddf3758f68a38733e0'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delegate-body
  source: '0xd44454ac812096dfe66ed9ddf3758f68a38733e0'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 145
  - 147
  has: _delegate(_msgSender(), delegatee);
  says: delegate moves the caller's own votes without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0xd44454ac812096dfe66ed9ddf3758f68a38733e0'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd44454ac812096dfe66ed9ddf3758f68a38733e0'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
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
- who: r-7973ef7a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CNTOK proxy: permit and delegateBySig accept only the holder''s ECDSA signature (no ERC-1271);
    approve and delegate stay open, not paused. In use (295M supply, 235.8M at the minting Safe). LOW to INFORMATIONAL
    PQ-19. Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "e66f4b19c437173692064bf125ead237bc712e808c4151614ac7e174a51eb1fa"
related: []
---

## What happens

The Carbon Negative Token lets a holder approve a spender or delegate votes with an ECDSA signature, or by calling approve or delegate directly. A holder whose account takes real code can no longer use the signed way; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xd44454ac812096dfe66ed9ddf3758f68a38733e0#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0xd44454ac812096dfe66ed9ddf3758f68a38733e0#code) moves the votes of whatever address the ECDSA signature recovers.
- [approve and delegate](https://etherscan.io/address/0xd44454ac812096dfe66ed9ddf3758f68a38733e0#code) act for the caller without a signature.

## Reviewer notes

### Mechanism

The address is a transparent proxy for the CNTOK implementation. permit (draft-ERC20PermitUpgradeable.sol, lines 56-75) checks the deadline, recovers the signer with ECDSA (line 71) and requires it to equal the holder (line 72) before setting the allowance. delegateBySig (ERC20VotesUpgradeable.sol, lines 152-169) checks the expiry, recovers the signer (line 161), consumes its nonce (line 167) and moves its votes (line 168). The only guards before each recovery are the deadline or expiry the signer chose; the pause flag (false at the block) guards token transfers only, not approvals or delegation. approve (ERC20Upgradeable.sol, line 141) and delegate (ERC20VotesUpgradeable.sol, line 145) act for the caller. Neither isValidSignature selector is in the implementation's code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code.
- Ruled out: an unused address: the token has a supply of 295,000,000 CNTOK at the block, and the initial Safe holds 235,767,393 of it, so tokens have moved to other holders.
- Ruled out: a pause that blocks the signed path: paused() is false at the block, and the pause guards transfers only.
- Ruled out: a rated issue: nothing breaks unless a holder moves its own account to real code; no gas amount is fixed for the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
