---
id: ethertipgateway-ac1b45f9-fixed-signer
format: 2
title: Ethertip users cannot withdraw tips if the validator key takes real code
status: confirmed
severity: CRITICAL
justification: Works until the validator account takes real code; users lose the payouts, and no function replaces the key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac1b45f9ab422195b013d47c23fe13b2cd9929d3'
  name: EthertipGateway
  code: verified
  code_url: https://etherscan.io/address/0xac1b45f9ab422195b013d47c23fe13b2cd9929d3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 9
  whose: operator
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Have pending withdrawals claimed and the 0.005 ETH withdrawn before the validator account takes real code;
  an EIP-7702 delegation is safe.
evidence_level: source
checks:
- id: withdraw
  source: '0xac1b45f9ab422195b013d47c23fe13b2cd9929d3'
  file: EthertipGateway.sol
  lines:
  - 21
  - 33
  has: uint _transfer = (_value - used[_id]) * tipToEther;
  says: withdraw pays the caller (value - used[id]) * tipToEther against a validator signature
  for:
  - what
- id: recover
  source: '0xac1b45f9ab422195b013d47c23fe13b2cd9929d3'
  file: EthertipGateway.sol
  line: 60
  has: address recoveredAddress = ecrecover(dataHash, va, ra, sa);
  says: the signer is recovered with ecrecover alone
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xac1b45f9ab422195b013d47c23fe13b2cd9929d3'
  file: EthertipGateway.sol
  line: 25
  has: require(validator == recovered);
  says: withdraw requires the recovered address to equal the validator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xac1b45f9ab422195b013d47c23fe13b2cd9929d3'
  file: EthertipGateway.sol
  lines:
  - 13
  - 15
  has: validator = _validator;
  says: the constructor sets the validator; no other line writes it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xac1b45f9ab422195b013d47c23fe13b2cd9929d3'
  file: EthertipGateway.sol
  lines:
  - 28
  - 31
  has: msg.sender.transfer(_transfer);
  says: a passing withdrawal pays the caller
  for:
  - action
  - evidence-3
  - what
  - whose
- id: deposit
  source: '0xac1b45f9ab422195b013d47c23fe13b2cd9929d3'
  file: EthertipGateway.sol
  lines:
  - 17
  - 19
  has: emit Deposit(msg.sender, msg.value);
  says: the fallback only takes ETH and sends none
  for:
  - evidence-3
- id: whole
  source: '0xac1b45f9ab422195b013d47c23fe13b2cd9929d3'
  file: EthertipGateway.sol
  lines:
  - 1
  - 65
  has: function withdraw(uint _id, uint _value, bytes _sig) public {
  says: 'whole source: only the constructor writes validator and withdraw is the only ETH exit'
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
  - whose
- id: validator
  call: '0xac1b45f9ab422195b013d47c23fe13b2cd9929d3'
  fn: validator()(address)
  is: '0x4070B9D7bd36eCC2b873235f809f8B0046B8357D'
  says: the stored validator key at the block
  for:
  - evidence-2
  - what
- id: vcode
  code: '0x4070b9d7bd36ecc2b873235f809f8b0046b8357d'
  is: empty
  says: the validator account has no code at the block
  for:
  - evidence-2
- id: nonce-old
  nonce: '0x4070b9d7bd36ecc2b873235f809f8b0046b8357d'
  is: 10
  at: 7000000
  says: the validator had sent 10 transactions by block 7,000,000 (2 January 2019)
  for:
  - evidence-2
- id: nonce-now
  nonce: '0x4070b9d7bd36ecc2b873235f809f8b0046b8357d'
  is: 10
  says: the validator has sent nothing since block 7,000,000
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xac1b45f9ab422195b013d47c23fe13b2cd9929d3'
  is: '5000000000000000'
  says: the gateway holds 0.005 ETH
  for:
  - evidence-3
  - what
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: real code recovers nothing unless its own code vouched; EIP-7702 delegations recover
  for:
  - action
  - justification
  - what
- id: live
  call: '0xac1b45f9ab422195b013d47c23fe13b2cd9929d3'
  data: '0x744fb6ca00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000412024066516f25e5a6d3720be55cdb8f6236a8be7984722bf4658e7bafd10b436281d02d54428f1efe8f3b0fc7fda94db8c8d9713e589efe57be8970b274383a41b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  override:
    '0xac1b45f9ab422195b013d47c23fe13b2cd9929d3':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  says: a withdrawal signed by a test key passes when the validator slot is overridden to it
  for:
  - notes
- id: badsig
  call: '0xac1b45f9ab422195b013d47c23fe13b2cd9929d3'
  data: '0x744fb6ca00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000412024066516f25e5a6d3720be55cdb8f6236a8be7984722bf4658e7bafd10b436281d02d54428f1efe8f3b0fc7fda94db8c8d9713e589efe57be8970b274383a41b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: 'the same withdrawal reverts without the override: the stored validator must sign'
  for:
  - notes
- id: deposit-src
  source: '0xac1b45f9ab422195b013d47c23fe13b2cd9929d3'
  file: EthertipGateway.sol
  lines:
  - 17
  - 19
  has: emit Deposit(msg.sender, msg.value);
  says: the fallback only takes ETH and emits Deposit
  for:
  - notes
- id: slot1
  storage: '0xac1b45f9ab422195b013d47c23fe13b2cd9929d3'
  slot: '0x1'
  is: '0x0000000000000000000000004070b9d7bd36ecc2b873235f809f8b0046b8357d'
  says: storage slot 1 holds the validator
  for:
  - notes
- id: no1271
  bytecode: '0xac1b45f9ab422195b013d47c23fe13b2cd9929d3'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: sel-withdraw
  selector: '0xac1b45f9ab422195b013d47c23fe13b2cd9929d3'
  fn: withdraw(uint256,uint256,bytes)
  says: the runtime code has the withdraw selector
  for:
  - notes
- id: sel-validator
  selector: '0xac1b45f9ab422195b013d47c23fe13b2cd9929d3'
  fn: validator()
  says: the runtime code has the validator selector
  for:
  - notes
- id: gas-forward
  bytecode: '0xac1b45f9ab422195b013d47c23fe13b2cd9929d3'
  has: 6000865af1
  says: the ecrecover call forwards all remaining gas
  for:
  - notes
- id: bytecode-prefix
  bytecode: '0xac1b45f9ab422195b013d47c23fe13b2cd9929d3'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code carries the Ethereum Signed Message prefix
  for:
  - notes
- id: deposit-log
  logs: '0xac1b45f9ab422195b013d47c23fe13b2cd9929d3'
  topic: '0xe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c'
  from: 6506369
  to: 6508368
  count: 1
  has: aad0bb0dffaef8c2b0c07dc9ba9603083e8be1f5
  says: the only deposit in the creation window is from the deployer
  for:
  - action
  - evidence-3
  - what
  - whose
- id: deposit-amt
  logs: '0xac1b45f9ab422195b013d47c23fe13b2cd9929d3'
  topic: '0xe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c'
  from: 6506369
  to: 6508368
  count: 1
  has: 16345785d8a0000
  says: that deposit is 0.1 ETH
  for:
  - action
  - evidence-3
  - what
  - whose
- id: withdraw-early
  logs: '0xac1b45f9ab422195b013d47c23fe13b2cd9929d3'
  topic: '0x884edad9ce6fa2440d8a54cc123490eb96d2768479d49ff9c7366125a9424364'
  from: 6506369
  to: 6508368
  count: 3
  has: aad0bb0dffaef8c2b0c07dc9ba9603083e8be1f5
  says: three early withdrawals, one paying the deployer 0.0001 ETH
  for:
  - evidence-3
  - what
- id: withdraw-late
  logs: '0xac1b45f9ab422195b013d47c23fe13b2cd9929d3'
  topic: '0x884edad9ce6fa2440d8a54cc123490eb96d2768479d49ff9c7366125a9424364'
  from: 6512000
  to: 6513999
  count: 1
  has: 14bd2ce1e058000
  says: the last withdrawal paid 0.0934 ETH
  for:
  - evidence-3
  - what
- id: used-id
  call: '0xac1b45f9ab422195b013d47c23fe13b2cd9929d3'
  fn: used(uint256)(uint256)
  args:
  - '0x05c6a147b2820001'
  is: '950'
  says: used(id) is 950
  for:
  - action
  - evidence-3
  - what
  - whose
- id: tip
  call: '0xac1b45f9ab422195b013d47c23fe13b2cd9929d3'
  fn: tipToEther()(uint256)
  is: '100000000000000'
  says: tipToEther is 0.0001 ETH
  for:
  - action
  - evidence-3
  - what
  - whose
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ac1b45f9, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the 0.005 ETH is the leftover of the deployer''s 0.1 ETH deposit, not users'' funds; 950
    of 1000 units were paid and the remaining 50 units are the operator''s unspent float (no recorded user claim).
    The card should say operator, not users.; unfixed: with the money the operator''s own, the one who loses is
    the operator/validator (the signer), whose account can vouch in its own transaction and withdraw the balance
    to itself; the amended text covers it, so unfixed: third-party is wrong and the  (the card was edited after
    this answer)'
- who: reader-198, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EthertipGateway (verified, not a proxy): withdraw pays (_value - used[id]) * 0.0001 ETH to the caller
    when ecrecover matches the immutable validator key set in the constructor; no setter, owner or sweep. The only
    deposit is the deployer''s 0.1 ETH at block 6,506,383; 950 of 1000 units were paid (used(id)=950) leaving 0.005
    ETH of the operator''s own unspent deposit, and the validator can sign a voucher for the rest and call withdraw
    itself. PQ-17 INFORMATIONAL, impact funds-locked, covered (no unfixed), whose operator: the balance is the operator''s
    own and the validator''s account can vouch in its own transaction. Refuter disagreed on whose (operator, not
    users), unfixed (covered, not third-party) and action (claim before the move, not sign vouchers); reader agreed,
    corrected the draft with the deposit/withdraw log checks, used-id and tip, removed unfixed, rewrote title, what-3,
    action, evidence-3, mechanism and ruled_out. Corrected draft accepted.'
- who: "reader-198"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card holds: withdraw requires the fixed validator's ECDSA signature; the 0.005 ETH is the deployer's unspent deposit and the validator can claim it itself, so the operator's own-money case covers it."
  claims: "48356c86dc297d094d8c3f34efae054b88930281488dfcce9bc421b75fb74e52"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Users submit the fixed validator's vouchers and lose the payout; only the constructor writes the key. Checks re-ran ok."
  claims: "a1e51f8af2afb432b0735d223a2e42a50b474884e8bb5200985d7f5a344e9c23"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 28 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "bf01d04ed4e543c66e14311994855f5db6d2b2cf4e4e0b27e01694bed6bc3743"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 28 checks and header facts re-ran ok, no other card covers this issue; users lose the payouts, and the validator taking its own balance is the signer acting, not a fix: CRITICAL by R3/R4."
  claims: "bf01d04ed4e543c66e14311994855f5db6d2b2cf4e4e0b27e01694bed6bc3743"
related: []
---

## What happens

This gateway pays a tip when a user calls withdraw with a voucher signed by one validator key, set at deployment. If that key's account takes real code, vouchers fail and users go unpaid. They cannot make the key vouch, and nothing replaces it. The 0.005 ETH left in it is the operator's.

## Evidence

- [withdraw](https://etherscan.io/address/0xac1b45f9ab422195b013d47c23fe13b2cd9929d3#code) recovers the signer with ECDSA and requires it to equal `validator`, which only the constructor sets.
- The [validator](https://etherscan.io/address/0x4070B9D7bd36eCC2b873235f809f8B0046B8357D) has no code and has sent nothing since 2019.
- The gateway holds [0.005 ETH](https://etherscan.io/address/0xac1b45f9ab422195b013d47c23fe13b2cd9929d3), the unspent part of the deployer's 0.1 ETH deposit after 950 of 1000 units were paid.

## Reviewer notes

### Mechanism

withdraw (lines 21-33) hashes validator, _id and _value, prefixes the hash, recovers the signer with ecrecover (line 60) and requires it to equal the stored validator (line 25). It then requires used[_id] < _value, records used[_id] = _value and pays (_value - used[_id]) * tipToEther to msg.sender (lines 26-31). validator is written only in the constructor (line 14); no function writes it again, the contract has no owner and is not a proxy. The fallback (lines 17-19) only accepts ETH, so withdraw is the only ETH exit. The only deposit is 0.1 ETH from the deployer at block 6,506,383; 950 of the 1000 units were paid out (used(id) = 950, tipToEther = 0.0001 ETH), leaving 0.005 ETH. The validator can sign a voucher for the remaining units and call withdraw itself (msg.sender is paid, lines 28-31), so the operator can still take its own balance out if its wallet vouches. The gateway exists to pay users, though: they send withdraw with a voucher, they lose the payout when the key does not vouch, and its holder loses nothing by that. Users cannot make the key's code run, and only the constructor writes the key, so no direct call at this address replaces it: third-party, as the lead ruled for a fixed controller key (#4284) and for paymasters, whose deposit is also the operator's (#4423). The validator is an account with no code and nonce 10, unchanged since block 7,000,000.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a validator with code: getRecoveredAddress (lines 35-63) uses ecrecover alone and withdraw makes no call to the validator account.
- Ruled out: A second exit or owner sweep: the source has no owner, setter or sweep; the fallback (lines 17-19) only takes deposits and withdraw is the only function that sends ETH.
- Ruled out: A key that is unset or already a contract: validator() returns 0x4070... with no code and nonce 10 at the block.
- Ruled out: The signed path closed: withdraw is public and not paused; a withdrawal signed by a test key passes when the validator slot is overridden to that key.
- Ruled out: A signature another party relied on and checked later: the voucher is checked in the same call that pays it, and the validator can take a voucher back without migrating by withdrawing a larger _value for the same id, which raises used[_id] (lines 26-31).
- Ruled out: Users' funds held: the 0.005 ETH is the rest of the deployer's own deposit. That decides whose the balance is, not who loses the payouts.
- Ruled out: Something that breaks with nobody migrating: line 60 is a plain ecrecover and the source fixes no gas amount.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: rewritten from re-run checks.
- 2026-12-22: sorted for #4522: unfixed third-party added (it was read as covered); users lose the payouts, the key's holder does not.
- 2026-12-25: INFORMATIONAL to CRITICAL (R3/R4, the owner, 2026-12-25).
