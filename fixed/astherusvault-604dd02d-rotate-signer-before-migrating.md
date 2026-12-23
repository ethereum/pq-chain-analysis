---
id: astherusvault-604dd02d-rotate-signer-before-migrating
format: 2
title: Aster vault validators must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if validators move their own accounts to real code; the admin can register a new set
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x604dd02d620633ae427888d41bfd15e38483736e'
  name: AstherusVault
  project: aster
  code: verified
  code_url: https://etherscan.io/address/0x2cc878ac49c3bf8b0f2b053af7845ba6590eec4f#code
  proxy_of: '0x2cc878ac49c3bf8b0f2b053af7845ba6590eec4f'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 182970758
  whose: users
  basis: held
activity: {}
impact: liveness
action: Register a replacement validator set with addValidator before any validator's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2cc878ac49c3bf8b0f2b053af7845ba6590eec4f'
  file: contracts/AstherusVault.sol
  line: 434
  has: address recover = validatorDigest.recover(validatorSignatures[i]);
  says: each validator signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x2cc878ac49c3bf8b0f2b053af7845ba6590eec4f'
  file: contracts/AstherusVault.sol
  line: 447
  has: require(power >= totalPower * 2 / 3, "validator signature illegal");
  says: the matched signers must hold two thirds of the set's power
  for:
  - evidence-1
  - what
- id: operate
  source: '0x2cc878ac49c3bf8b0f2b053af7845ba6590eec4f'
  file: contracts/AstherusVault.sol
  line: 328
  has: whenNotPaused onlyRole(OPERATE_ROLE)
  says: the quorum withdrawal is callable only by an operator while not paused
  for:
  - what
- id: vset-power
  call: '0x604dd02d620633ae427888d41bfd15e38483736e'
  fn: availableValidators(bytes32)(uint256)
  args:
  - '0x5b27f4b3a264145f4decbca5cf5b3a407ed230172d38a35b7be691035815a528'
  is: '90'
  says: that set is registered with total power 90
  for:
  - what
- id: p2
  source: '0x2cc878ac49c3bf8b0f2b053af7845ba6590eec4f'
  file: contracts/AstherusVault.sol
  line: 381
  has: WITHDRAW_VALIDATOR.withdrawCheck(userRequestInfo, businessInfo, signatureInfo);
  says: the second withdrawal is approved by the external withdraw validator
  for:
  - notes
- id: imm
  source: '0x2cc878ac49c3bf8b0f2b053af7845ba6590eec4f'
  file: contracts/AstherusVault.sol
  line: 84
  has: IAsterWithdrawValidator public immutable WITHDRAW_VALIDATOR;
  says: the withdraw validator is fixed in the implementation
  for:
  - what
- id: v-biz-const
  bytecode: '0x1006511304aada32ea80a259dcf140a6ecbd30dc'
  has: 71c91e0cff08242739ebc4411f36deb400523bd0
  says: the business signer is a constant in the code
  for:
  - what
- id: upgrade
  source: '0x2cc878ac49c3bf8b0f2b053af7845ba6590eec4f'
  file: contracts/AstherusVault.sol
  line: 148
  has: function _authorizeUpgrade(address newImplementation) internal onlyTimeLock override {}
  says: only the timelock can upgrade the vault
  for:
  - notes
- id: safe-threshold
  call: '0x1fe3fe2ddd19ab58b0c56054a5af217afb27ecea'
  fn: getThreshold()(uint256)
  is: '4'
  says: the Safe needs four of its owners
  for:
  - evidence-2
  - what
- id: deposit
  source: '0x2cc878ac49c3bf8b0f2b053af7845ba6590eec4f'
  file: contracts/AstherusVault.sol
  line: 294
  has: emit Deposit(msg.sender, currency, false, erc20.balanceOf(address(this)) - before, broker);
  says: the tokens held are users' deposits credited to them
  for:
  - whose
- id: addv
  source: '0x2cc878ac49c3bf8b0f2b053af7845ba6590eec4f'
  file: contracts/AstherusVault.sol
  has: function addValidator(ValidatorInfo[] calldata validators) external onlyRole(ADMIN_ROLE) {
  says: ADMIN_ROLE adds validator sets
  line: 157
  for:
  - action
  - evidence-2
  - justification
  - what
- id: removev
  source: '0x2cc878ac49c3bf8b0f2b053af7845ba6590eec4f'
  file: contracts/AstherusVault.sol
  has: function removeValidator(ValidatorInfo[] calldata validators) external onlyRole(ADMIN_ROLE) {
  says: ADMIN_ROLE removes validator sets
  line: 171
  for:
  - action
  - evidence-2
  - what
- id: admin
  call: '0x604dd02d620633ae427888d41bfd15e38483736e'
  fn: getRoleMember(bytes32,uint256)(address)
  is: '0x1fe3fe2ddd19ab58b0c56054a5af217afb27ecea'
  says: the ADMIN_ROLE member is the Safe
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-n
  call: '0x604dd02d620633ae427888d41bfd15e38483736e'
  fn: getRoleMemberCount(bytes32)(uint256)
  is: '1'
  says: ADMIN_ROLE has one member
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-604dd02d, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Aster vault validators must be replaced before moving to real code. Aster''s vault pays a withdrawal
    an operator submits with ECDSA signatures from validators holding two thirds of a registered set''s power. If
    too many validators move to real code, those withdrawals stop until the admin Safe registers a new set. The
    second path''s two signers are fixed in code. Register a replacement validator set with addValidator before
    any validator''s account moves to real code. INFORMATIONAL PQ-17 (confirmed), re-rated from the old unrated
    entry. Refuter agreed.'
related: []
---

## What happens

Aster's vault pays a withdrawal an operator submits with ECDSA signatures from validators holding two thirds of a registered set's power. If too many validators move to real code, those withdrawals stop until the admin Safe registers a new set. The second path's two signers are fixed in code.

## Evidence

- [verifyValidatorSignature](https://etherscan.io/address/0x2cc878ac49c3bf8b0f2b053af7845ba6590eec4f#code) recovers each signature with ECDSA and requires two thirds of the power.
- [addValidator](https://etherscan.io/address/0x2cc878ac49c3bf8b0f2b053af7845ba6590eec4f#code) and removeValidator are open to ADMIN_ROLE, held by one 4-of-7 Safe.

## Reviewer notes

### Mechanism

withdraw (lines 328-348, OPERATE_ROLE) checks validator signatures in verifyValidatorSignature: each is recovered with OpenZeppelin ECDSA (line 434) and the matched power must reach two thirds of the set's total (line 447). Sets are added and removed by ADMIN_ROLE (lines 157, 171), whose one member is Safe 0x1fe3fe2d (threshold 4). The second withdraw (line 381) asks the immutable WITHDRAW_VALIDATOR (line 84), whose two signer keys are constants in its code; only an upgrade through the timelock (line 148) replaces it. The vault holds users' deposits (line 294).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators with code: verifyValidatorSignature uses ECDSA only (line 434).
- Ruled out: the withdraw validator's fixed signers (BUSINESS_SIGNER, LEDGER_SIGNER) are a separate fixed-key concern replaceable only by a timelock upgrade (line 148).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
