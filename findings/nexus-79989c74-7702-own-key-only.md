---
id: nexus-79989c74-7702-own-key-only
format: 2
title: Account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x79989c74996529c000d2ccc0bda5008c009ce135'
  name: Nexus
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x00000000383e8cbe298514674ea60ee1d1de50ac#code
  proxy_of: null
  copies: 4802
  family: '0x97e3eaa81529bbfbf9326a78b46365ef6cd1da66e3bca15bb61b54b6166ad766'
  upgradeable: null
  admin: null
value:
  usd: 56
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x79989c74996529c000d2ccc0bda5008c009ce135'
  is: delegation
  target: '0x00000000383e8cbe298514674ea60ee1d1de50ac'
  says: the account's code is an EIP-7702 delegation to 0x00000000
  for:
  - what
  - justification
  - evidence-2
- id: nonce
  nonce: '0x79989c74996529c000d2ccc0bda5008c009ce135'
  is: 52
  says: the account's nonce is 52
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x79989c74996529c000d2ccc0bda5008c009ce135'
  is: '36459949708045771'
  says: the account holds 0.0365 ETH
  for: &id001
  - evidence-2
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x79989c74996529c000d2ccc0bda5008c009ce135'
  is: '3053339'
  says: the account holds 3.05 USDT
  for: *id001
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x79989c74996529c000d2ccc0bda5008c009ce135'
  is: '1469119'
  says: the account holds 1.47 USDC
  for: *id001
- id: accountid
  call: '0x79989c74996529c000d2ccc0bda5008c009ce135'
  fn: accountId()(string)
  is: biconomy.nexus.1.2.0
  says: the account runs Nexus 1.2.0
  for:
  - name
  - what
- id: validators
  call: '0x79989c74996529c000d2ccc0bda5008c009ce135'
  fn: getValidatorsPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  is:
  - []
  - '0x0000000000000000000000000000000000000000'
  says: the account has no installed validator
  for:
  - what
  - notes
- id: owner
  call: '0x0000000031ef4155c978d48a8a7d4edba03b04fe'
  fn: getOwner(address)(address)
  args:
  - '0x79989c74996529c000d2ccc0bda5008c009ce135'
  is: '0x79989c74996529c000d2ccc0bda5008c009ce135'
  says: K1MeeValidator's owner for the account is the account itself
  for:
  - what
  - evidence-1
  - justification
- id: src-default
  source: '0x00000000383e8cbe298514674ea60ee1d1de50ac'
  file: ModuleManager.sol
  line: 645
  has: return _DEFAULT_VALIDATOR;
  says: with no validator named, Nexus uses the default validator
  for:
  - what
  - evidence-1
- id: src-validate
  source: '0x00000000383e8cbe298514674ea60ee1d1de50ac'
  file: Nexus.sol
  line: 141
  has: validationData = IValidator(validator).validateUserOp(userOp, userOpHash);
  says: validateUserOp asks that validator
  for:
  - what
- id: src-getowner
  source: '0x0000000031ef4155c978d48a8a7d4edba03b04fe'
  file: K1MeeValidator.sol
  line: 245
  has: 'return owner == address(0) ? smartAccount : owner;'
  says: with no owner set, the account itself is the owner
  for:
  - what
  - evidence-1
  - justification
  - action
- id: src-ecdsa
  source: '0x0000000031ef4155c978d48a8a7d4edba03b04fe'
  file: EcdsaLib.sol
  line: 19
  has: if (hash.tryRecover(signature) == expectedSigner) return true;
  says: the signature must recover to that owner
  for:
  - what
  - evidence-1
  - justification
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
sources:
- who: skylenet:T-01a25beb-24ce-715d-b647-980772a81fba (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Default K1MeeValidator with no stored owner uses the account itself; verified source lines and on-chain getOwner read confirm. Claims match checks."
  claims: "8e34c384fb1267c7b2fc3fb689675f3fe060660103eb7fa37b331df114a00cea"
related: []
---

## What happens

This account runs Nexus through an EIP-7702 delegation, which keeps working. With no owner set, its default validator accepts only signatures that recover to the account itself. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- Nexus sends every operation to its default validator, [K1MeeValidator](https://etherscan.io/address/0x0000000031ef4155c978d48a8a7d4edba03b04fe#code), which uses the account itself as owner when none is set.
- The [account](https://etherscan.io/address/0x79989c74996529c000d2ccc0bda5008c009ce135) delegates to this code, has nonce 52 and holds 0.0365 ETH, 3.05 USDT and 1.47 USDC.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x00000000383e8cbe298514674ea60ee1d1de50ac (Nexus, verified). Nexus 1.2.0 validates a user operation with the validator named in its nonce, or the immutable default validator, K1MeeValidator (Nexus.sol 139, 141; ModuleManager.sol 645). This account has no validator installed and no K1MeeValidator owner, so getOwner returns the account itself (K1MeeValidator.sol 245), and EcdsaLib accepts only a signature that recovers to it (line 19). As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 77 new accounts delegating to 0x00000000383e8cbe298514674ea60ee1d1de50ac; type-4 authorizations since 2026-10-20 show 220 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another validator or executor: none is installed for this account.
- Ruled out: a stored key: K1MeeValidator holds no owner for this account.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source and on-chain calls (task #557, row 59 of the post-snapshot proxy rows of #524).
- 2026-12-24: copies 77 -> 4,802, every account on the delegate at block 26,590,000 (#3670).
