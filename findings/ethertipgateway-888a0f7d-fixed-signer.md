---
id: ethertipgateway-888a0f7d-fixed-signer
format: 2
title: Ethertip withdrawals stop if the fixed validator key moves to real code
status: confirmed
severity: CRITICAL
justification: Works until the validator account takes real code; the key is set once and nothing can replace it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x888a0f7d4f95a191f59b529384c6e127a5fd289c'
  name: EthertipGateway
  code: verified
  code_url: https://etherscan.io/address/0x888a0f7d4f95a191f59b529384c6e127a5fd289c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 177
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
  source: '0x888a0f7d4f95a191f59b529384c6e127a5fd289c'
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
  source: '0x888a0f7d4f95a191f59b529384c6e127a5fd289c'
  file: EthertipGateway.sol
  line: 75
  has: address recoveredAddress = ecrecover(dataHash, va, ra, sa);
  says: the withdrawal signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x888a0f7d4f95a191f59b529384c6e127a5fd289c'
  file: EthertipGateway.sol
  line: 39
  has: require(validator == recovered);
  says: withdraw requires the recovered address to be the validator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x888a0f7d4f95a191f59b529384c6e127a5fd289c'
  file: EthertipGateway.sol
  lines:
  - 40
  - 46
  has: msg.sender.transfer(_transfer);
  says: only the registered user calls withdraw, and it pays that caller
  for:
  - action
  - what
  - whose
- id: send
  source: '0x888a0f7d4f95a191f59b529384c6e127a5fd289c'
  file: EthertipGateway.sol
  lines:
  - 18
  - 33
  has: require(msg.sender == validator);
  says: the fallback only takes deposits and register only maps ids; neither sends ETH
  for:
  - notes
- id: register-gate
  source: '0x888a0f7d4f95a191f59b529384c6e127a5fd289c'
  file: EthertipGateway.sol
  lines:
  - 30
  - 33
  has: require(msg.sender == validator);
  says: the validator alone maps any id to any address, itself included
  for:
  - action
  - what
- id: no-1271
  selector: '0x888a0f7d4f95a191f59b529384c6e127a5fd289c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x888a0f7d4f95a191f59b529384c6e127a5fd289c'
  is: '97900000000000000'
  says: the gateway holds 0.0979 ETH
  for:
  - evidence-2
  - what
  - whose
- id: validator
  call: '0x888a0f7d4f95a191f59b529384c6e127a5fd289c'
  fn: validator()(address)
  is: '0x4070B9D7bd36eCC2b873235f809f8B0046B8357D'
  says: the stored validator key
  for:
  - evidence-2
  - what
- id: vcode
  code: '0x4070b9d7bd36ecc2b873235f809f8b0046b8357d'
  is: empty
  says: the validator account has no code
  for:
  - evidence-2
  - justification
  - what
- id: nonce-old
  nonce: '0x4070b9d7bd36ecc2b873235f809f8b0046b8357d'
  is: 10
  at: 7000000
  says: the validator had sent 10 transactions by block 7,000,000 (2 January 2019)
  for:
  - evidence-2
  - what
- id: nonce-now
  nonce: '0x4070b9d7bd36ecc2b873235f809f8b0046b8357d'
  is: 10
  says: the validator has sent nothing since
  for:
  - evidence-2
  - what
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-888a0f7d, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-196, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EthertipGateway is a PQ-17 migration notice (INFORMATIONAL, funds-locked, whose users): withdraw
    pays a registered user''s tip balance only on a voucher from the validator key fixed in the constructor, and
    the gateway holds 0.0979 ETH. The user sends and cannot make the validator vouch, so unfixed third-party; the
    validator account has no code and nonce 10, and the key cannot be replaced. Refuter agreed; no corrections.'
- who: "reader-196"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw pays a user's tip balance only on a voucher from the fixed validator key; the user sends and cannot make it vouch, so unfixed third-party; all checks pass at block 26,438,999."
  claims: "515b7a2586f47eb9a123d296c34d55ec54a0a9b03df15de7e4599f0a5ad91a4a"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 12 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "0038ee9a373e2cf1cff72ce6705fd586061f48aec7bf8e93b20edf1796a4d909"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 12 checks and header facts re-ran ok, no other card covers this issue; the validator is set only in the constructor and register moves no ETH: CRITICAL by R3/R4."
  claims: "0038ee9a373e2cf1cff72ce6705fd586061f48aec7bf8e93b20edf1796a4d909"
related: []
---

## What happens

This gateway pays tips only against a withdrawal signed by one validator key, set at deployment, never replaceable. If that account takes real code, users cannot withdraw its 0.0979 ETH unless the validator's own code pays them; they cannot make it vouch. The validator has sent nothing since 2019.

## Evidence

- [withdraw](https://sourcify.dev/#/lookup/0x888a0f7d4f95a191f59b529384c6e127a5fd289c) requires the recovered address to equal `validator`, which only the constructor sets.
- [The gateway](https://etherscan.io/address/0x888a0f7d4f95a191f59b529384c6e127a5fd289c) holds 0.0979 ETH; its validator account has no code and has sent no transaction since 2019.

## Reviewer notes

### Mechanism

withdraw (lines 35-48) hashes (validator, id, value), recovers the signer of its EIP-191 form with ecrecover (line 75) and requires it to equal the stored validator (line 39). It then requires msg.sender to be users[_id] (line 40), pays (value - used[id]) * tipToEther to the caller (line 46) and records value as used (line 45). validator is written only in the constructor (line 15); no function writes it again, and the contract is not a proxy. register (lines 30-33) lets the validator map an id to an address by a direct call, which keeps working after migration, but it moves no ETH. The fallback only accepts deposits (lines 18-20). So the only exit for the ETH held is a withdrawal signed by the validator. The withdrawing user sends the transaction and cannot make the validator's account vouch, so the amended text does not cover it. The validator is an account with no code and nonce 10, unchanged since block 7,000,000; the gateway holds 0.0979 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A signature another party already relies on and the contract checks later: the validator can already take back what a user relies on without migrating, by re-registering the user's id to another address through register (lines 30-33), so migrating adds nothing; a notice.
- Ruled out: A second exit or owner sweep: the source has no other function that sends ETH (fallback lines 18-20, register lines 30-33).
- Ruled out: An ERC-1271 path for a validator with code: getRecoveredAddress (lines 50-77) uses ecrecover only, and the final ERC-1271 selector is not in the runtime code.
- Ruled out: A key not set or already a contract: validator() returns 0x4070B9D7bd36eCC2b873235f809f8B0046B8357D, an account with no code and nonce 10.
- Ruled out: Something that breaks with nobody migrating: the recovery is a plain ecrecover with all gas forwarded; no gas amount is fixed in the source, and the validator has no code at the block.
- Ruled out: Another deployment of the same source (0xb90e444e...) has its own card; this card's facts are this address's alone.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
