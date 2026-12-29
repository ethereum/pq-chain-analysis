---
id: launchpadpool-3a2a4001-fixed-signer
format: 2
title: "Launch pool buyers can't claim or get refunds once its fixed key takes real code"
status: confirmed
severity: CRITICAL
justification: "Buyers who paid in could get neither their tokens nor a refund: both need the key, and nothing replaces it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a2a400114a509fe96b817a10c0e376c9dc80155'
  name: LaunchPadPool
  code: verified
  code_url: https://etherscan.io/address/0x3a2a400114a509fe96b817a10c0e376c9dc80155#code
  copies: 1
  upgradeable: 'no'
  admin: '0x864c4afd1dce0f36eef5c6d0272e3dabd8033ef1'
value:
  usd: 9
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: "Pay out or refund every open deposit, and open no new sale here, before the signing key takes real code."
evidence_level: source
checks:
- id: recover
  source: '0x3a2a400114a509fe96b817a10c0e376c9dc80155'
  file: LaunchPadPool.sol
  line: 1800
  has: 'require(ecrecover(digest, v, r, s) == cSigner, "LaunchPadPool: Invalid signer");'
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3a2a400114a509fe96b817a10c0e376c9dc80155'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3a2a400114a509fe96b817a10c0e376c9dc80155'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x3a2a400114a509fe96b817a10c0e376c9dc80155'
  file: LaunchPadPool.sol
  line: 1694
  has: cSigner = _signer;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3a2a400114a509fe96b817a10c0e376c9dc80155'
  fn: cSigner()(address)
  is: '0x9f90899bbfc8b538722424b4888237647038e680'
  says: A signer fixed at deployment is 0x9f90899bbfc8b538722424b4888237647038e680 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x9f90899bbfc8b538722424b4888237647038e680'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "who-sends"
  source: "0x3a2a400114a509fe96b817a10c0e376c9dc80155"
  file: "LaunchPadPool.sol"
  line: 1775
  has: "UserInfo storage user = userInfo[_pid][ msg.sender ];"
  says: "claim pays its sender: the participant sends it"
  for:
  - what
  - justification
  - notes
- id: "pays"
  source: "0x3a2a400114a509fe96b817a10c0e376c9dc80155"
  file: "LaunchPadPool.sol"
  line: 1819
  has: "TransferHelper.safeTransfer( address(pool.payToken), msg.sender , _refundAmount );"
  says: "the refund leaves only inside the signed claim"
  for:
  - what
  - notes
- id: "owner-exit"
  source: "0x3a2a400114a509fe96b817a10c0e376c9dc80155"
  file: "LaunchPadPool.sol"
  line: 1848
  has: "function withdrawEmergency(address tokenaddress,address to) public onlyOwner{"
  says: "the owner can move any token out without a signature"
  for:
  - what
  - action
  - notes
- id: "usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3a2a400114a509fe96b817a10c0e376c9dc80155"]
  is: 9052000
  says: "the contract holds 9.052 USDT"
  for:
  - what
  - notes
  - whose
- id: "open-1"
  call: "0x3a2a400114a509fe96b817a10c0e376c9dc80155"
  data: "0x93f1a40b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000007ad819fe79cf09238ed864e0b95a80a93f6cf04d"
  is: "0x00000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "one participant paid 1 USDT in pool 0 and has not claimed"
  for:
  - notes
  - whose
- id: "open-2"
  call: "0x3a2a400114a509fe96b817a10c0e376c9dc80155"
  data: "0x93f1a40b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000057c2914245fbf23ab3d18ea6c89e929708a71e33"
  is: "0x000000000000000000000000000000000000000000000000000000000000c350000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "another paid 0.05 USDT in pool 0 and has not claimed"
  for:
  - notes
  - whose
- id: owner
  call: '0x3a2a400114a509fe96b817a10c0e376c9dc80155'
  fn: owner()(address)
  is: '0x864c4afd1dce0f36eef5c6d0272e3dabd8033ef1'
  says: "the pool's owner"
  for: [action, notes]
- id: owner-code
  code: '0x864c4afd1dce0f36eef5c6d0272e3dabd8033ef1'
  is: empty
  says: "the owner is an account with no code"
  for: [action, notes]
- id: owner-nonce
  nonce: '0x864c4afd1dce0f36eef5c6d0272e3dabd8033ef1'
  is: 9
  says: "the owner has sent 9 transactions"
  for: [action, notes]
- id: owner-exit-runs
  call: '0x3a2a400114a509fe96b817a10c0e376c9dc80155'
  data: '0x93f26a4c000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000003333333333333333333333333333333333333333'
  from: '0x864c4afd1dce0f36eef5c6d0272e3dabd8033ef1'
  is: '0x'
  says: "the owner can send the pool's USDT to any account"
  for: [action, what, notes]
- id: owner-exit-refused
  call: '0x3a2a400114a509fe96b817a10c0e376c9dc80155'
  data: '0x93f26a4c000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000003333333333333333333333333333333333333333'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: "Ownable: caller is not the owner"
  says: "nobody else can"
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "skylenet:T-01a2bfcb-33d5-7071-bccc-293bab2bfbad, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks settle immutable cSigner, ECDSA-only claim paying USDT refunds, 9.052 USDT balance, two unclaimed deposits and the owner's withdrawEmergency."
  claims: "ed0f15547808fcf2830ad6fda504d2b7ece053c54eb1492b948b73f53f340977"
related: []
---

## What happens

Buyers pay into this launch pool and get tokens and refunds back only by a claim that one fixed key signed with ECDSA. If its account takes real code, every claim reverts, nothing replaces the key, and buyers have no other way to their money. Two buyers have not claimed yet.

## Evidence

- [claim](https://etherscan.io/address/0x3a2a400114a509fe96b817a10c0e376c9dc80155#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x3a2a400114a509fe96b817a10c0e376c9dc80155#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0x9f90…e680](https://etherscan.io/address/0x9f90899bbfc8b538722424b4888237647038e680), an account without code.

## Reviewer notes

### Mechanism

claim (LaunchPadPool.sol, line 1773) recovers a signer on line 1800 and tests it on line 1800 against a signer fixed at deployment (cSigner() returns 0x9f90899bbfc8b538722424b4888237647038e680). Neither isValidSignature selector is in the code, so that account is never asked. cSigner is written on line 1694 of LaunchPadPool.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: participants send the key's signature and lose the tokens or refund they paid for when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Two participants have paid 1.05 USDT into pool 0 and not claimed it; most of the rest is a direct transfer of 8 USDT that no participant is credited with. The owner's withdrawEmergency (1848) sends any token where the owner chooses. An owner's own choice to pay is no way out for users (the census on #6055). No update path: CRITICAL.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: a closed path: a claim opens when its pool ends and has no deadline.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
- 2026-12-28: INFORMATIONAL to CRITICAL: buyers pay before the signed claim, and only the owner's own choice could pay them (the census's rule on #6055, #6070).
- 2026-12-29: the owner was read, and its withdrawal run (#6034).
