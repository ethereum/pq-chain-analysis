---
id: vebio-f91a1274-signed-shortcut-lost
format: 2
title: veBIO stakers whose accounts take real code lose delegation by signature
status: confirmed
severity: INFORMATIONAL
justification: Signed delegation stops for an account with real code; a direct delegate call still works, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf91a12742aa609d41513a137d3c36b749f56f40c'
  name: VeBIO
  code: verified
  code_url: https://etherscan.io/address/0xc0a2ca1c2c05ac200c109f0bb571fd5710403e93#code
  proxy_of: '0xc0a2ca1c2c05ac200c109f0bb571fd5710403e93'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell stakers to delegate with a direct delegate call, not a signature, once their accounts take real code.
evidence_level: source
checks:
- id: sig-recover
  source: '0xc0a2ca1c2c05ac200c109f0bb571fd5710403e93'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 176
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-delegate
  source: '0xc0a2ca1c2c05ac200c109f0bb571fd5710403e93'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 182
  - 183
  has: _delegate(signer, delegatee);
  says: the recovered signer's votes are delegated
  for:
  - evidence-1
  - what
- id: direct-delegate
  source: '0xc0a2ca1c2c05ac200c109f0bb571fd5710403e93'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 157
  - 160
  has: _delegate(account, delegatee);
  says: delegate lets the calling account delegate without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stake-from
  source: '0xc0a2ca1c2c05ac200c109f0bb571fd5710403e93'
  file: src/veBIO.sol
  line: 162
  has: IERC20($.baseToken).safeTransferFrom(_msgSender(), address(this), amount);
  says: stake pulls the base token from the staker
  for:
  - what
  - whose
- id: units
  source: '0xc0a2ca1c2c05ac200c109f0bb571fd5710403e93'
  file: src/veBIO.sol
  lines:
  - 287
  - 289
  has: return stakedAmountOf(account);
  says: voting units are the account's staked amount
  for:
  - what
- id: base
  call: '0xf91a12742aa609d41513a137d3c36b749f56f40c'
  fn: baseToken()(address)
  is: '0xcb1592591996765ec0efc1f92599a19767ee5ffa'
  says: the staked token is BIO at 0xcb15…5ffa
  for:
  - what
- id: held
  call: '0xcb1592591996765ec0efc1f92599a19767ee5ffa'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf91a12742aa609d41513a137d3c36b749f56f40c'
  is: '59145426417418414206753302'
  says: the proxy holds about 59.1 million BIO of stakers
  for:
  - whose
- id: sym
  call: '0xcb1592591996765ec0efc1f92599a19767ee5ffa'
  fn: symbol()(string)
  is: BIO
  says: the base token's symbol is BIO
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f91a1274, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: veBIO: ECDSA-only delegateBySig, direct delegate stays. PQ-19 migration notice, INFORMATIONAL
    (was LOW): nothing breaks unless a holder moves its account to real code; the direct call stays. Refuter agreed;
    check accepted.'
- who: "reader-65"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers the signer with ECDSA and delegates its votes, no ERC-1271 path, delegate does the same for the caller; no guard stops it"
  claims: "2ded62218e3d8835b1e00c11fda975061b535d4a8021ac9cc872a6b6d4ee9164"
related: []
---

## What happens

veBIO locks BIO tokens and gives stakers voting power they can delegate. Delegation by signature recovers the staker's address with ECDSA, so it stops for an account that takes real code; an EIP-7702 delegation keeps working. The staker can still delegate by calling the contract directly.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xc0a2ca1c2c05ac200c109f0bb571fd5710403e93#code) recovers the signer with ECDSA and delegates that signer's votes; it never asks the account itself.
- [delegate](https://etherscan.io/address/0xc0a2ca1c2c05ac200c109f0bb571fd5710403e93#code) does the same for the calling account, with no signature.

## Reviewer notes

### Mechanism

The proxy runs VeBIO, which inherits OpenZeppelin VotesUpgradeable. delegateBySig (VotesUpgradeable.sol lines 165-184) checks the expiry, recovers the signer of the EIP-712 Delegation message with ECDSA.recover (line 176), uses the signer's nonce and calls _delegate(signer, delegatee). delegate (lines 157-160) calls _delegate for msg.sender. Voting units are the staked amount of the account (veBIO.sol lines 287-289); stake pulls BIO from msg.sender (line 162). Under EIP-8151 a staker whose account has real code no longer recovers, so only the signed path is lost; stake, withdraw, extend and delegate are all direct calls.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: delegateBySig calls ECDSA.recover only (line 176), with no code check.
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin, which forwards the available gas.
- Ruled out: a lock of funds: withdraw (veBIO.sol lines 200-220) is a direct call by the staker; no other function in VeBIO or its bases recovers a signature.
- Ruled out: an unused address: the proxy holds 59,145,426 BIO, equal to the past total voting supply one block earlier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
