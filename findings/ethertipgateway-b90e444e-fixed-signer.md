---
id: ethertipgateway-b90e444e-fixed-signer
format: 2
title: Ethertip tip withdrawals stop if the fixed validator key moves to real code
status: confirmed
severity: CRITICAL
justification: Works until the validator account takes real code; the key is set once and nothing can replace it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb90e444ee4ac565e1dd402498b6309c32e113b6a'
  name: EthertipGateway
  code: verified
  code_url: https://etherscan.io/address/0xb90e444ee4ac565e1dd402498b6309c32e113b6a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 18
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Sign every user's last withdrawal and let them claim before moving the validator account to real code; the
  key cannot be replaced.
evidence_level: source
checks:
- id: ctor
  source: '0xb90e444ee4ac565e1dd402498b6309c32e113b6a'
  file: EthertipGateway.sol
  lines:
  - 14
  - 16
  has: validator = _validator;
  says: the validator is set in the constructor; no other line writes it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xb90e444ee4ac565e1dd402498b6309c32e113b6a'
  file: EthertipGateway.sol
  line: 67
  has: address recoveredAddress = ecrecover(dataHash, va, ra, sa);
  says: the withdrawal signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xb90e444ee4ac565e1dd402498b6309c32e113b6a'
  file: EthertipGateway.sol
  lines:
  - 27
  - 31
  has: require(validator == recovered);
  says: withdraw requires the recovered address to be the validator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xb90e444ee4ac565e1dd402498b6309c32e113b6a'
  file: EthertipGateway.sol
  lines:
  - 32
  - 38
  has: msg.sender.transfer(_transfer);
  says: a passing withdrawal pays the registered user who calls it
  for:
  - action
  - what
  - whose
- id: send
  source: '0xb90e444ee4ac565e1dd402498b6309c32e113b6a'
  file: EthertipGateway.sol
  lines:
  - 18
  - 25
  has: require(msg.sender == validator);
  says: the fallback only takes deposits and register only maps ids; neither sends ETH
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb90e444ee4ac565e1dd402498b6309c32e113b6a'
  is: '9900000000000000'
  says: the gateway holds 0.0099 ETH
  for:
  - what
  - whose
- id: validator
  call: '0xb90e444ee4ac565e1dd402498b6309c32e113b6a'
  fn: validator()(address)
  is: '0x4070B9D7bd36eCC2b873235f809f8B0046B8357D'
  says: the stored validator key
  for:
  - notes
- id: vcode
  code: '0x4070b9d7bd36ecc2b873235f809f8b0046b8357d'
  is: empty
  says: the validator account has no code
  for:
  - what
- id: nonce-old
  nonce: '0x4070b9d7bd36ecc2b873235f809f8b0046b8357d'
  is: 10
  at: 7000000
  says: the validator had sent 10 transactions by block 7,000,000 (2 January 2019)
  for:
  - what
- id: nonce-now
  nonce: '0x4070b9d7bd36ecc2b873235f809f8b0046b8357d'
  is: 10
  says: the validator has sent nothing since
  for:
  - what
- id: register-gate
  source: '0xb90e444ee4ac565e1dd402498b6309c32e113b6a'
  file: EthertipGateway.sol
  lines:
  - 22
  - 25
  has: require(msg.sender == validator);
  says: the validator alone maps any id to any address, itself included
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b90e444e, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''the 0.0099 ETH held stays locked'' is wrong as stated. The validator''s own code can
    register an id to itself (register checks only msg.sender == validator) and withdraw with its own vouch, so
    the card should say users cannot withdraw unless the validator pays them out from its own code. (the card was
    edited after this answer)'
- who: reader-199, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EtherTipGateway: withdraw pays only against a signature from a validator key set in the constructor
    with no setter; users send it and cannot make it vouch; 0.0099 ETH held; the validator has been idle since 2019.
    PQ-17 INFORMATIONAL, funds-locked, unfixed: third-party under the owner''s PQ-17 ruling of 2026-12-19. Correction
    by the reader on the refuter''s objection: what-2 no longer says the ETH stays locked outright; users cannot
    withdraw unless the validator''s own code pays them (register checks only msg.sender == validator), with the
    refuter''s register-gate check added.'
- who: "reader-199"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. EtherTipGateway: withdraw pays only against a signature from a validator key set in the constructor with no setter; users send it and cannot make it vo"
  claims: "20c289c66f80ab9917c37c19b2f77fd130da1cc1d3d68c5cfae9bf2f7573fd1d"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 11 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "e993922cc6f0ac395c9cd807e4e071099603fd687610ab3f40e7f5d3102ede84"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 11 checks and header facts re-ran ok, no other card covers this issue; the validator is set only in the constructor and register moves no ETH: CRITICAL by R3/R4."
  claims: "e993922cc6f0ac395c9cd807e4e071099603fd687610ab3f40e7f5d3102ede84"
related: []
---

## What happens

This gateway pays a user's tips only against a withdrawal signed by one validator key, set at deployment with no way to replace it. If that account takes real code, users cannot withdraw the 0.0099 ETH held unless the validator's own code pays them; they cannot make it vouch. Idle since 2019.

## Evidence

- [withdraw](https://sourcify.dev/#/lookup/0xb90e444ee4ac565e1dd402498b6309c32e113b6a) requires the recovered address to equal `validator`, which only the constructor sets.

## Reviewer notes

### Mechanism

withdraw (lines 27-40) hashes (validator, id, value), recovers the signer with ecrecover (line 67) and requires it to equal the stored validator (line 31). It then requires msg.sender to be users[_id], pays (value - used[id]) * tipToEther to the caller and records value as used. validator is written only in the constructor (line 15); no function writes it again, and the contract is not a proxy. register (lines 22-25) lets the validator map an id to an address by a direct call, which keeps working after migration, but it moves no ETH. The fallback only accepts deposits. So the only exit for the ETH held is a withdrawal signed by the validator. The withdrawing user sends the transaction and cannot make the validator's account vouch, so the amended text does not cover it. The validator is an account with no code and nonce 10, unchanged since block 7,000,000; the balance has been 0.0099 ETH since then.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A signature already relied on and checked later (voided-by-migration): the validator can already take back what a user relies on without migrating, by re-registering the user's id to another address through register (lines 22-25), so migrating adds nothing; a notice.
- Ruled out: A second exit or owner sweep: the source has no other function that sends ETH (fallback lines 18-20, register lines 22-25).
- Ruled out: An ERC-1271 path for a validator with code: getRecoveredAddress (lines 42-70) uses ecrecover only.
- Ruled out: A key that is unset or already a contract: validator() returns an account with no code and nonce 10.
- Ruled out: Something that breaks with nobody migrating: the recovery is a plain ecrecover with all gas forwarded; no gas amount is fixed in the source.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
