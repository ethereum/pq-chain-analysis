---
id: referralfeevaultupgradeable-067d83eb-rotate-signer-before-migrating
format: 2
title: Operator keys that sign claims and deposits must rotate before real code
status: confirmed
severity: INFORMATIONAL
justification: Operators are recovered with ECDSA; real code makes them fail, and the admin role can replace them
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x067d83eb56c8d582814b7988f4c02ba40d6c38ef'
  name: ReferralFeeVaultUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0xc443c52eba5fdfe41b20d1a4a81ac451404e5a3d#code
  proxy_of: '0xc443c52eba5fdfe41b20d1a4a81ac451404e5a3d'
  copies: 2
  family: 58f42c52bd1f52e05292b4d0d93b32cb
  upgradeable: 'yes'
  admin: '0x8deed27d625f1241a53adbd9d0af1b951d772dfe'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Have the default admin role holder replace an operator with setOperators before that operator's account
  takes real code.
evidence_level: source
checks:
- id: name
  source: '0xc443c52eba5fdfe41b20d1a4a81ac451404e5a3d'
  file: src/vaults/ReferralFeeVaultUpgradeable.sol
  line: 33
  has: contract ReferralFeeVaultUpgradeable is
  says: the verified source declares the contract ReferralFeeVaultUpgradeable
  for:
  - name
  - what
- id: impl
  storage: '0x067d83eb56c8d582814b7988f4c02ba40d6c38ef'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c443c52eba5fdfe41b20d1a4a81ac451404e5a3d'
  says: the address runs the code of the implementation 0xc443c52eba5fdfe41b20d1a4a81ac451404e5a3d
  for:
  - proxy_of
  - upgradeable
- id: padm
  storage: '0x067d83eb56c8d582814b7988f4c02ba40d6c38ef'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000008deed27d625f1241a53adbd9d0af1b951d772dfe'
  says: the proxy's upgrade admin is 0x8deed27d625f1241a53adbd9d0af1b951d772dfe
  for:
  - admin
  - upgradeable
- id: padm-owner
  call: '0x8deed27d625f1241a53adbd9d0af1b951d772dfe'
  fn: owner()(address)
  is: '0xe3dab53d685b347fa68d97c589160abb57bd64e4'
  says: the upgrade admin is owned by the same account that holds the default admin role
  for:
  - evidence-2
  - upgradeable
- id: ecdsa
  source: '0xc443c52eba5fdfe41b20d1a4a81ac451404e5a3d'
  file: src/vaults/libraries/ClaimValidator.sol
  line: 211
  has: if (!operators[ECDSA.recover(digest, signature)]) {
  says: a claim signature is recovered with ECDSA and the address must be in the operator list
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-dep
  source: '0xc443c52eba5fdfe41b20d1a4a81ac451404e5a3d'
  file: src/vaults/libraries/ClaimValidator.sol
  line: 261
  has: if (!operators[ECDSA.recover(digest, signature)]) {
  says: a deposit signature is recovered with ECDSA and the address must be in the operator list
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xc443c52eba5fdfe41b20d1a4a81ac451404e5a3d'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc443c52eba5fdfe41b20d1a4a81ac451404e5a3d'
  file: src/vaults/ReferralFeeVaultUpgradeable.sol
  line: 334
  has: function setOperators(address[] calldata operators, bool isValid) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: setOperators replaces operators and only a holder of the default admin role can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: opdoc
  source: '0xc443c52eba5fdfe41b20d1a4a81ac451404e5a3d'
  file: src/vaults/ReferralFeeVaultUpgradeable.sol
  line: 332
  has: An operator is a address that sign claims and deposits
  says: the source describes an operator as an address that signs claims and deposits
  for:
  - action
- id: admin-has
  call: '0x067d83eb56c8d582814b7988f4c02ba40d6c38ef'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xe3dab53d685b347fa68d97c589160abb57bd64e4'
  is: true
  says: the account that owns the upgrade admin holds the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x067d83eb56c8d582814b7988f4c02ba40d6c38ef'
  fn: paused()(bool)
  is: false
  says: the contract is not paused, so claims and deposits are open to a valid signature
  for:
  - what
- id: pause-claim
  source: '0xc443c52eba5fdfe41b20d1a4a81ac451404e5a3d'
  file: src/vaults/ReferralFeeVaultUpgradeable.sol
  line: 235
  has: whenNotPaused
  says: claim runs only when not paused
  for:
  - what
- id: pause-dep
  source: '0xc443c52eba5fdfe41b20d1a4a81ac451404e5a3d'
  file: src/vaults/ReferralFeeVaultUpgradeable.sol
  line: 106
  has: whenNotPaused
  says: updateBalance runs only when not paused
  for:
  - what
- id: op0
  call: '0x067d83eb56c8d582814b7988f4c02ba40d6c38ef'
  fn: isOperator(address)(bool)
  args:
  - '0xc8ff439b14157aa2c049873cc5037bf04782248a'
  is: true
  says: 0xc8ff439b14157aa2c049873cc5037bf04782248a is a listed operator
  for:
  - evidence-3
  - what
- id: opcode0
  code: '0xc8ff439b14157aa2c049873cc5037bf04782248a'
  is: empty
  says: 0xc8ff439b14157aa2c049873cc5037bf04782248a has no code
  for:
  - evidence-3
  - what
- id: op1
  call: '0x067d83eb56c8d582814b7988f4c02ba40d6c38ef'
  fn: isOperator(address)(bool)
  args:
  - '0x8f7c75702b1de36b621a11a8730e89d2773a21cb'
  is: true
  says: 0x8f7c75702b1de36b621a11a8730e89d2773a21cb is a listed operator
  for:
  - evidence-3
  - what
- id: opcode1
  code: '0x8f7c75702b1de36b621a11a8730e89d2773a21cb'
  is: empty
  says: 0x8f7c75702b1de36b621a11a8730e89d2773a21cb has no code
  for:
  - evidence-3
  - what
- id: op2
  call: '0x067d83eb56c8d582814b7988f4c02ba40d6c38ef'
  fn: isOperator(address)(bool)
  args:
  - '0x37631a1ab9c6c8faff605d01673b460e6b618988'
  is: true
  says: 0x37631a1ab9c6c8faff605d01673b460e6b618988 is a listed operator
  for:
  - evidence-3
  - what
- id: opcode2
  code: '0x37631a1ab9c6c8faff605d01673b460e6b618988'
  is: empty
  says: 0x37631a1ab9c6c8faff605d01673b460e6b618988 has no code
  for:
  - evidence-3
  - what
- id: opnonce0
  nonce: '0xc8ff439b14157aa2c049873cc5037bf04782248a'
  is: 7
  says: the first operator has sent 7 transactions
  for:
  - notes
- id: opnonce1
  nonce: '0x8f7c75702b1de36b621a11a8730e89d2773a21cb'
  is: 0
  says: the second operator has sent none
  for:
  - notes
- id: opnonce2
  nonce: '0x37631a1ab9c6c8faff605d01673b460e6b618988'
  is: 0
  says: the third operator has sent none
  for:
  - notes
- id: reg
  call: '0x067d83eb56c8d582814b7988f4c02ba40d6c38ef'
  fn: getRegisteredTokens()(address[])
  is:
  - '0x0000000000000000000000000000000000000000'
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the tokens ever supported are ETH, and two others
  for:
  - what
- id: reg-src
  source: '0xc443c52eba5fdfe41b20d1a4a81ac451404e5a3d'
  file: src/vaults/ReferralFeeVaultUpgradeable.sol
  lines:
  - 386
  - 389
  has: _registeredTokens.push(token);
  says: every token that is ever supported is added to the registered list
  for:
  - what
- id: cred0
  call: '0x067d83eb56c8d582814b7988f4c02ba40d6c38ef'
  fn: getTotalCredited(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: no balance is credited for this token
  for:
  - evidence-3
  - what
- id: cred1
  call: '0x067d83eb56c8d582814b7988f4c02ba40d6c38ef'
  fn: getTotalCredited(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 0
  says: no balance is credited for this token
  for:
  - evidence-3
  - what
- id: cred2
  call: '0x067d83eb56c8d582814b7988f4c02ba40d6c38ef'
  fn: getTotalCredited(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: 0
  says: no balance is credited for this token
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x067d83eb56c8d582814b7988f4c02ba40d6c38ef'
  is: 0
  says: the contract holds no ETH
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-067d83eb, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-86, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: operators recover with ECDSA and are looked up in a stored mapping; the
    default admin role replaces operators (setOperators); not paused; nothing credited; no ETH. Reader correction
    after the reviewer''s rejection (unproven): ''three listed operators'' implied the whole operator set (a mapping
    that cannot be enumerated), so the card now says only that the three operator accounts read have no code; the
    refuter agreed on the draft before that edit, with no objections.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim/claimAll/updateBalance/updateBalances all route to operators[ECDSA.recover(...)] (lines 211,261,289 of ClaimValidator.sol); evidence-1's \"every\" holds; path stated open."
  claims: "d40ec99b2624094a805d3e9de7dc71a5840d610f2115c551caee5a9e98ae5700"
related: []
---

## What happens

ReferralFeeVaultUpgradeable takes deposits and pays claims only on an operator's ECDSA signature. An operator whose account takes real code stops being recognised; the admin role can replace operators. Not paused; the three operator accounts read are plain accounts; no balance is credited.

## Evidence

- [ClaimValidator](https://etherscan.io/address/0xc443c52eba5fdfe41b20d1a4a81ac451404e5a3d#code) recovers every claim and deposit signature with ECDSA and accepts only operators on its list.
- [setOperators](https://etherscan.io/address/0xc443c52eba5fdfe41b20d1a4a81ac451404e5a3d#code) can be called only by a holder of the default admin role, which an account owning the upgrade admin holds.
- [The contract](https://etherscan.io/address/0x067d83eb56c8d582814b7988f4c02ba40d6c38ef) lists operator accounts that have no code (three read) and has credited nothing and holds no ETH.

## Reviewer notes

### Mechanism

ecdsa and ecdsa-dep: claim and deposit signatures are recovered with ECDSA (ecrecover) and the recovered address must be an operator on the list. setter: setOperators replaces the list, admin-has: the default admin role is held by the account that owns the upgrade admin. The path is open: paused is false, three operator accounts were read (op0 to op2, no code), nothing is credited (cred0 to cred2) and nothing is held (eth).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a path asking an operator with code: the recovered address is only looked up in the list (ecdsa, ecdsa-dep).
- Ruled out: a fault a held balance exposes: eth and cred0 to cred2 read zero.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
