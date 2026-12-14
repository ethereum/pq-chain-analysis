---
id: referralfeevaultupgradeable-2c9d75dc-rotate-signer-before-migrating
format: 2
title: Claim-signing operator keys must rotate before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless an operator moves its account to real code, and the admin can replace that
  key before it does.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2c9d75dc61ba8372aaf791a13fe3308149841270'
  name: ReferralFeeVaultUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0x22ac91ba36eec6cf53a026b263bc48034f7eada1#code
  proxy_of: '0x22ac91ba36eec6cf53a026b263bc48034f7eada1'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8295421a1223cc346bcb24cf15f0ee2750ad228e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace any operator key with setOperators before moving that operator's account to real code.
evidence_level: source
checks:
- id: impl
  storage: '0x2c9d75dc61ba8372aaf791a13fe3308149841270'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x22ac91ba36eec6cf53a026b263bc48034f7eada1'
  says: the proxy's implementation slot holds the ReferralFeeVaultUpgradeable implementation
  for:
  - evidence-3
- id: init
  storage: '0x2c9d75dc61ba8372aaf791a13fe3308149841270'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: 'the proxy''s initializer has run: its Initializable slot is at version 1'
  for:
  - evidence-3
- id: claim
  source: '0x22ac91ba36eec6cf53a026b263bc48034f7eada1'
  file: src/vaults/ReferralFeeVaultUpgradeable.sol
  lines:
  - 178
  - 185
  has: ClaimValidator.validateWithDeadline(
  says: claim validates the operator signature before it pays anything
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x22ac91ba36eec6cf53a026b263bc48034f7eada1'
  file: src/vaults/libraries/ClaimValidator.sol
  line: 211
  has: if (!operators[ECDSA.recover(digest, signature)]) {
  says: the recovered address must be on the stored operator list
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x22ac91ba36eec6cf53a026b263bc48034f7eada1'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x22ac91ba36eec6cf53a026b263bc48034f7eada1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is not in the runtime code
  for:
  - evidence-1
- id: no1271-legacy
  selector: '0x22ac91ba36eec6cf53a026b263bc48034f7eada1'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is not in the runtime code either
  for:
  - notes
- id: setter
  source: '0x22ac91ba36eec6cf53a026b263bc48034f7eada1'
  file: src/vaults/ReferralFeeVaultUpgradeable.sol
  line: 280
  has: function setOperators(address[] calldata operators, bool isValid) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: setOperators writes the operator list and only the default admin role can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-has
  call: '0x2c9d75dc61ba8372aaf791a13fe3308149841270'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xe3dab53d685b347fa68d97c589160abb57bd64e4'
  is: true
  says: the default admin role is held by the Safe that owns the upgrade admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe
  call: '0xe3dab53d685b347fa68d97c589160abb57bd64e4'
  fn: VERSION()(string)
  is: 1.4.1
  says: the default admin role holder is a Safe of version 1.4.1
  for:
  - evidence-2
- id: safe-threshold
  call: '0xe3dab53d685b347fa68d97c589160abb57bd64e4'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe executes a call only with two of its owners
  for:
  - action
  - evidence-2
- id: owners
  call: '0xe3dab53d685b347fa68d97c589160abb57bd64e4'
  fn: getOwners()(address[])
  is:
  - '0xdc6203d29f8c067fc6639cbacaa8908a6e0172f5'
  - '0x68b58d316d12dcc61d83e77f7224dbfcb313ede7'
  - '0xa388dd6b53bf5b5201c0d8c66ded45503f15c4ed'
  says: the Safe's three owners
  for:
  - evidence-2
- id: padm-owner
  call: '0x8295421a1223cc346bcb24cf15f0ee2750ad228e'
  fn: owner()(address)
  is: '0xe3dab53d685b347fa68d97c589160abb57bd64e4'
  says: the proxy's upgrade admin is owned by the same Safe
  for:
  - evidence-2
- id: paused
  call: '0x2c9d75dc61ba8372aaf791a13fe3308149841270'
  fn: paused()(bool)
  is: false
  says: the vault is not paused
  for:
  - evidence-3
  - what
- id: op0
  call: '0x2c9d75dc61ba8372aaf791a13fe3308149841270'
  fn: isOperator(address)(bool)
  args:
  - '0xc8ff439b14157aa2c049873cc5037bf04782248a'
  is: true
  says: the first operator account is listed
  for:
  - evidence-3
  - what
- id: op1
  call: '0x2c9d75dc61ba8372aaf791a13fe3308149841270'
  fn: isOperator(address)(bool)
  args:
  - '0x8f7c75702b1de36b621a11a8730e89d2773a21cb'
  is: true
  says: the second operator account is listed
  for:
  - evidence-3
  - what
- id: op2
  call: '0x2c9d75dc61ba8372aaf791a13fe3308149841270'
  fn: isOperator(address)(bool)
  args:
  - '0x37631a1ab9c6c8faff605d01673b460e6b618988'
  is: true
  says: the third operator account is listed
  for:
  - evidence-3
  - what
- id: opcode0
  code: '0xc8ff439b14157aa2c049873cc5037bf04782248a'
  is: empty
  says: the first operator account has no code
  for:
  - evidence-3
- id: opcode1
  code: '0x8f7c75702b1de36b621a11a8730e89d2773a21cb'
  is: empty
  says: the second operator account has no code
  for:
  - evidence-3
- id: opcode2
  code: '0x37631a1ab9c6c8faff605d01673b460e6b618988'
  is: empty
  says: the third operator account has no code
  for:
  - evidence-3
- id: reg
  call: '0x2c9d75dc61ba8372aaf791a13fe3308149841270'
  fn: getRegisteredTokens()(address[])
  is: []
  says: 'no token has ever been credited: the registered token list is empty'
  for:
  - evidence-3
  - what
- id: credit-src
  source: '0x22ac91ba36eec6cf53a026b263bc48034f7eada1'
  file: src/vaults/ReferralFeeVaultUpgradeable.sol
  lines:
  - 119
  - 122
  has: _registeredTokens.push(token);
  says: a token is added to the registered list when a balance is first credited
  for:
  - what
- id: claim-bal
  source: '0x22ac91ba36eec6cf53a026b263bc48034f7eada1'
  file: src/vaults/libraries/ClaimValidator.sol
  lines:
  - 189
  - 200
  has: revert InsufficientBalance(balance, claimInfo.amount);
  says: a claim needs a positive credited balance for its uuid and token
  for:
  - notes
- id: rescue
  source: '0x22ac91ba36eec6cf53a026b263bc48034f7eada1'
  file: src/vaults/ReferralFeeVaultUpgradeable.sol
  lines:
  - 357
  - 361
  has: function rescueBalance(uint256 uuid, address token, uint256 amount, address recipient)
  says: the default admin can move a credited balance with rescueBalance
  for:
  - notes
- id: credit-role
  source: '0x22ac91ba36eec6cf53a026b263bc48034f7eada1'
  file: src/vaults/ReferralFeeVaultUpgradeable.sol
  line: 93
  has: function updateBalances(UpdateInfo[] calldata updates) external whenNotPaused onlyRole(EXCHANGE_ROLE) {
  says: updateBalances credits balances and only the exchange role can call it
  for:
  - notes
- id: exchange
  call: '0x2c9d75dc61ba8372aaf791a13fe3308149841270'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x28d62fc77014de57a1bbaa8212ff0979fa61ab00d377b4b8d9762048fb419961'
  - '0x8d731ae4a51f854a609663fb63d341ac40499112'
  is: true
  says: the exchange role is held at the block
  for:
  - notes
- id: excode
  code: '0x8d731ae4a51f854a609663fb63d341ac40499112'
  is: contract
  says: the exchange role holder is a contract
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
- who: r-2c9d75dc, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-89, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The referral-fee vault behind the proxy 0x2c9d75dc runs the implementation 0x22ac91ba''s code: it
    pays a claim only on a listed operator''s ECDSA signature, with no ERC-1271 path, and setOperators is writable
    by the 2-of-3 Safe holding the default admin role. INFORMATIONAL, PQ-17: nothing fails unless an operator''s
    account takes real code, and another operator or the Safe can replace the key first. The vault is not paused
    and has credited nothing at the block, so the claim path is dormant by state rather than closed. Candidate because
    it is a discovery and because a future credit is open. Refuter agreed.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The vault accepts a claim only against an operator's ECDSA signature with no ERC-1271 path; setOperators needs the default admin role, held by a 2-of-3 Safe that also owns the proxy's upgrade admin. PQ-17 and INFORMATIONAL fit; the vault has credited nothing, which the card states. Candidate because its row is a discovery and a future credit is open."
  claims: "f6e8da4a26657ddb7d63029c2a4e7977ad098b1a2f2610cbb7d125a7d1f0e912"
related: []
---

## What happens

The vault pays a claim only against an operator's ECDSA signature. An operator whose account takes real code stops counting, so its claims fail; another operator can sign them, or the admin can replace the key. Operator accounts are listed, it is not paused, and no balance is credited yet.

## Evidence

- [ClaimValidator](https://eth.blockscout.com/address/0x22ac91ba36eec6cf53a026b263bc48034f7eada1?tab=contract) recovers each claim signature with ECDSA and accepts only an operator on its list; the code has no ERC-1271 check.
- [setOperators](https://eth.blockscout.com/address/0x22ac91ba36eec6cf53a026b263bc48034f7eada1?tab=contract) needs the default admin role, held by a 2-of-3 Safe that also owns the proxy's upgrade admin.
- [The vault](https://eth.blockscout.com/address/0x2c9d75dc61ba8372aaf791a13fe3308149841270?tab=contract) lists three operator accounts with no code (three read), is not paused, and has credited nothing.

## Reviewer notes

### Mechanism

claim (ReferralFeeVaultUpgradeable.sol, lines 178-194) and claimAll (206-244) validate a signature first: ClaimValidator.validateWithDeadline hashes the claim, the uuid's next nonce and the deadline, and _validateOperatorSignature (ClaimValidator.sol, lines 203-214) recovers the signer with ECDSA.recover (line 211; the builtin at ECDSA.sol line 148) and requires operators[recovered], so any listed operator can sign any claim. No function asks the recovered account: neither isValidSignature selector is in the runtime code. setOperators (line 280) writes that mapping, onlyRole(DEFAULT_ADMIN_ROLE), held at the block by a Safe 1.4.1 with threshold 2 of three owners, which also owns the proxy's upgrade admin. claim is whenNotPaused and paused() is false. Under EIP-8151 a recovery returns no address for an account with real code, so such an operator's claim cannot pass; a delegated account still recovers. Nothing is credited yet: lines 119-122 register a token on credit, the list is empty, and a claim needs a positive balance (ClaimValidator.sol 189-200).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for an operator with code: neither isValidSignature selector is in the runtime code, and the recovered address is only looked up in the stored mapping (ecdsa, no1271, no1271-legacy).
- Ruled out: a claim that needs no operator signature: claim and claimAll validate first; the only balance movement without one is the default admin's rescueBalance, which pays a recipient the admin names (rescue).
- Ruled out: a signature another party holds and the contract re-checks later (a rated finding): the operator's signature is checked in the call that pays it, and no earlier off-chain step that a third party relies on is recorded here.
- Ruled out: a fixed gas amount for the recovery: the source calls the ecrecover builtin and the runtime code forwards the gas left (gas).
- Ruled out: an unused implementation: the proxy's Initializable slot is 1 and its implementation slot holds 0x22ac91ba36eec6cf53a026b263bc48034f7eada1, so this is an initialized vault with its own roles, operators and pause state (init, impl, admin-has, op0, paused).
- Ruled out: an empty or contract key set: three operator accounts are listed, each without code (op0-op2, opcode0-opcode2); the setter is live: the default admin role is held by a 1.4.1 Safe, threshold 2, with three owners without code (admin-has, safe, safe-threshold, owners).
- Ruled out: a path closed for good: updateBalances credits balances and is onlyRole(EXCHANGE_ROLE), a role held at the block, so a credit can open the claim path.

### Questions

- Whether the vault's exchange role will credit a balance, which would open the claim path, is not established; the vault has credited nothing at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
