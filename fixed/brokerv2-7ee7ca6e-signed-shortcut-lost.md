---
id: brokerv2-7ee7ca6e-signed-shortcut-lost
format: 2
title: Switcheo BrokerV2 users lose signed paths once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a user with real code; its operator is paid the signed fee, so the admin calls that wallet first.'
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  name: BrokerV2
  project: switcheo
  code: verified
  code_url: https://etherscan.io/address/0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0#code
  copies: 1
  admin: '0x5983d2aadc3a12459ef92c7c58bd1073632f3c85'
value:
  usd: 771001
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell users to finish signed withdrawals, trades, cancels and swaps before moving to real code; direct slow
  paths stay open.
evidence_level: source
checks:
- id: team
  source: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  file: BrokerV2.sol
  line: 236
  has: /// @author Switcheo Network
  says: the verified source names Switcheo Network as the team
  for:
  - project
  - what
- id: onlyadmin
  source: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  file: BrokerV2.sol
  lines:
  - 1824
  - 1827
  has: require(adminAddresses[msg.sender], "1");
  says: only an address in adminAddresses can call the admin functions
  for:
  - what
- id: sig-eip712
  source: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  file: BrokerV2.sol
  line: 748
  has: require(_user == ecrecover(eip712Hash, _v, _r, _s), "Invalid signature");
  says: the EIP-712 branch requires ecrecover to return the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: sig-prefixed
  source: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  file: BrokerV2.sol
  line: 746
  has: require(_user == ecrecover(prefixedHash, _v, _r, _s), "Invalid signature");
  says: the prefixed branch requires ecrecover to return the user named in the call
  for:
  - evidence-1
  - what
- id: withdraw-sig
  source: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  file: BrokerV2.sol
  lines:
  - 2654
  - 2676
  has: _validateSignature(
  says: withdraw is admin-only and validates the withdrawer's signature
  for:
  - action
  - evidence-2
  - what
- id: trade-sig
  source: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  file: BrokerV2.sol
  lines:
  - 2244
  - 2270
  has: Utils.validateTrades(
  says: trade is admin-only and validates every offer and fill signature
  for:
  - action
  - what
- id: trade-validate
  source: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  file: BrokerV2.sol
  lines:
  - 1465
  - 1472
  has: validateSignature(
  says: each offer or fill signature must recover the user named in the trade
  for:
  - what
- id: cancel-sig
  source: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  file: BrokerV2.sol
  lines:
  - 2422
  - 2432
  has: Utils.validateCancel(_values, _hashes, _addresses);
  says: cancel is admin-only and validates the maker's cancellation signature
  for:
  - action
  - what
- id: cancel-validate
  source: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  file: BrokerV2.sol
  lines:
  - 567
  - 574
  has: validateSignature(
  says: the cancellation signature must recover the maker named in the call
  for:
  - what
- id: swap-sig
  source: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  file: BrokerV2.sol
  lines:
  - 2803
  - 2837
  has: _validateSignature(
  says: createSwap is admin-only and validates the swap maker's signature
  for:
  - action
  - what
- id: withdraw-body
  source: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  file: BrokerV2.sol
  lines:
  - 2660
  - 2686
  has: _withdraw(
  says: withdraw validates the signature and then calls _withdraw, never the signer
  for:
  - what
- id: eth-transfer
  source: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  file: BrokerV2.sol
  lines:
  - 3163
  - 3203
  has: _receivingAddress.transfer(withdrawAmount);
  says: after the check, _withdraw pays ETH with a 2,300-gas transfer to the receiving address
  for:
  - what
- id: announce-withdraw
  source: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  file: BrokerV2.sol
  lines:
  - 2730
  - 2747
  has: require(_amount > 0 && _amount <= balances[msg.sender][_assetId], "16");
  says: announceWithdraw is a direct call by the user with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: slow-withdraw
  source: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  file: BrokerV2.sol
  lines:
  - 2756
  - 2784
  has: _withdraw(
  says: slowWithdraw pays the announced amount to the withdrawer with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: announce-cancel
  source: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  file: BrokerV2.sol
  lines:
  - 2522
  - 2537
  has: require(_maker == msg.sender, "11");
  says: announceCancel requires the maker itself to call, with no signature
  for:
  - action
  - justification
  - what
- id: slow-cancel
  source: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  file: BrokerV2.sol
  lines:
  - 2577
  - 2624
  has: _cancel(
  says: slowCancel refunds the maker's offer after the announcement with no signature
  for:
  - action
  - justification
  - what
- id: wdelay
  call: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  fn: slowWithdrawDelay()(uint256)
  is: 0
  says: the slow withdrawal delay is zero at the block
  for:
  - what
- id: cdelay
  call: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  fn: slowCancelDelay()(uint256)
  is: 0
  says: the slow cancellation delay is zero at the block
  for:
  - what
- id: state
  call: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  fn: state()(uint8)
  is: 0
  says: the exchange is Active at the block
  for:
  - notes
- id: no-proxy
  storage: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: adminstate
  call: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  fn: adminState()(uint8)
  is: 1
  says: the admin state is Escalated at the block
  for:
  - notes
- id: operator
  call: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  fn: operator()(address)
  is: '0x68390d37e8c495e703ec244444d5a1f6e7f25181'
  says: the operator is this address at the block
  for:
  - notes
- id: opadmin
  call: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  fn: isAdmin(address)(bool)
  args:
  - '0x68390d37e8c495e703ec244444d5a1f6e7f25181'
  is: false
  says: the operator is not an admin at the block
  for:
  - notes
- id: owner
  call: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  fn: owner()(address)
  is: '0x5983d2aadc3a12459ef92c7c58bd1073632f3c85'
  says: the owner is this address at the block
  for:
  - notes
- id: owner-code
  code: '0x5983d2aadc3a12459ef92c7c58bd1073632f3c85'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x5983d2aadc3a12459ef92c7c58bd1073632f3c85'
  is: 11
  says: 'the owner has sent 11 transactions: a live account'
  for:
  - notes
- id: addadmin
  source: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  file: BrokerV2.sol
  lines:
  - 1911
  - 1915
  has: function addAdmin(address _admin) external onlyOwner nonReentrant {
  says: the owner can add an admin at any time
  for:
  - notes
- id: adminwithdraw
  source: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  file: BrokerV2.sol
  lines:
  - 2699
  - 2721
  has: onlyEscalatedAdminState
  says: adminWithdraw pays a user's balance to that user with no signature while Escalated
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: a vouch needs the signer's own code to run first in the transaction; otherwise real code recovers nothing
  for:
  - what
- id: no-1271
  bytecode: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: linked-lib
  bytecode: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  has: 73d6e266d0221a2e7909fb7f9fd45a84d217e909e7
  says: the runtime code links the Utils library at this address
  for:
  - notes
- id: lib-code
  code: '0xd6e266d0221a2e7909fb7f9fd45a84d217e909e7'
  is: contract
  says: the linked Utils library has code at the block
  for:
  - notes
- id: deposit
  source: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  file: BrokerV2.sol
  lines:
  - 2004
  - 2008
  has: _increaseBalance(msg.sender, ETHER_ADDR, msg.value, REASON_DEPOSIT, 0);
  says: a deposit credits the sender's own ETH balance
  for:
  - evidence-3
  - what
  - whose
- id: withdraw-bal
  source: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  file: BrokerV2.sol
  lines:
  - 3163
  - 3169
  has: _decreaseBalance(
  says: a withdrawal debits the withdrawer's own balance
  for:
  - what
  - whose
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  is: 405808758972777161686
  says: the contract holds 405.8 ETH at the block
  for:
  - evidence-3
  - what
  - whose
- id: opbal
  call: '0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0'
  fn: balances(address,address)(uint256)
  args:
  - '0x68390d37e8c495e703ec244444d5a1f6e7f25181'
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: the operator's own ETH balance in the exchange is zero
  for:
  - whose
- id: "pays"
  source: "0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0"
  file: "BrokerV2.sol"
  line: 3175
  has: "REASON_WITHDRAW_FEE_RECEIVE,"
  says: "a signed withdrawal credits its fee to the operator"
  for:
  - what
  - justification
- id: "fee-to"
  call: "0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0"
  fn: "operator()(address)"
  is: "0x68390d37e8c495e703ec244444d5a1f6e7f25181"
  says: "the operator that receives the fees at the block"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7ee7ca6e, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-179, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Switcheo BrokerV2 (verified source, 23,335 bytes, not a proxy; holds 405.8 ETH and 13 priced tokens
    = $771,001, users'' funds, operator balance 0): validateSignature (Utils library linked at 0xd6e266d0, BrokerV2.sol
    724-750) requires ecrecover of the EIP-712 or prefixed hash to equal the user named in the call. The admin-only
    withdraw (2641-2687), trade (2244-2285), cancel (2422-2441) and createSwap (2803-2861) check it in the same
    call; no ERC-1271 branch. A user whose account takes real code loses those signed paths; direct announceWithdraw/slowWithdraw
    and announceCancel/slowCancel stay open (delays 0; state Active, adminState Escalated; owner EOA nonce 11 can
    add admins). PQ-19 INFORMATIONAL, impact liveness, unfixed: no-vouch (an admin, not the signer, sends the transaction
    and nothing calls the signer first). Refuter agreed with no objection; no correction by the reader.'
- who: "reader-179"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateSignature requires ecrecover to equal the named user (746/748); withdraw, trade, cancel and createSwap are admin-only and check it in the same call; slow paths are unsigned with zero delays; admin sends, so no-vouch holds."
  claims: "22032f53b7c3749667b45a59d987bf0d34fcc1c4dc0f5e564aacba54434020f2"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the admin sends the call and its operator is paid the signed fee, so it calls the user's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The admin sends the call and its operator is paid the signed fee, so by the sender ruling it can call the user's wallet first: covered."
  claims: "81322348014ad32097ce2ecb7088d2b68efda728a36ff502a1db0da8735e373e"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: onlyadmin, pays and fee-to show the admin sends for the exchange and the signed fee credits the exchange's operator: covered"
  claims: "81322348014ad32097ce2ecb7088d2b68efda728a36ff502a1db0da8735e373e"
related: []
---

## What happens

The exchange holds user balances; admins submit signed trades, withdrawals, cancels and swaps. Slow withdraw needs no signature. The admin sends the call and its operator is paid the signed fee, so it loses if the signature fails and can call the user's wallet first, which vouches.

## Evidence

- [validateSignature](https://etherscan.io/address/0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0#code) recovers the signer with ecrecover and requires it to equal the user named in the call.
- [withdraw](https://etherscan.io/address/0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0#code) is admin-only and checks the withdrawer's signature; announceWithdraw and slowWithdraw need no signature.
- [The contract](https://etherscan.io/address/0x7ee7ca6e75de79e618e88bdf80d0b1db136b22d0#code) holds 405.8 ETH at the block, backing users' exchange balances.

## Reviewer notes

### Mechanism

validateSignature (Utils library in BrokerV2.sol 724-750, called through the linked library 0xd6e266d0221a2e7909fb7f9fd45a84d217e909e7) builds the EIP-712 or prefixed hash and requires _user == ecrecover(hash, v, r, s). The admin-only functions withdraw (2641-2687), trade (2244-2285), cancel (2422-2441) and createSwap (2803-2861) compare the recovery with the withdrawer, maker or swapper named in the call. No ERC-1271 branch exists. Under EIP-8151 ecrecover returns nothing when the recovered account has real code (a 7702 delegation still recovers), so those signed paths revert for that user. The direct paths do not recover: announceWithdraw is called by the user itself, slowWithdraw pays the announced amount to the withdrawer, announceCancel requires _maker == msg.sender, and slowCancel refunds the maker. At the block state() is 0 (Active), adminState() is 1 (Escalated), and both slow delays are 0. The admin sends the call and its operator is paid the signed fee, so it loses by a failure and can call the user's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: no isValidSignature in the source, and selectors 0x1626ba7e and 0x20c13b0b are absent from the runtime code.
- Ruled out: a signature rechecked later: each recovery runs in the same call that moves the balance or locks the swap; none is stored.
- Ruled out: a stored signer key: the recovered address is compared with the user named in the call, not a stored key.
- Ruled out: a lock of funds: announceWithdraw/slowWithdraw and announceCancel/slowCancel are direct calls with no signature, and both delays are 0 at the block; adminState is Escalated, so adminWithdraw can pay a user's balance to that user.
- Ruled out: a closed path: state() is 0 (Active), the EIP-1967 slot is zero (not a proxy), and the owner is an EOA with nonce 11 that can add admins (addAdmin).
- Ruled out: a sender gas limit: the dossier has no replay and no transaction is cited; ecrecover gets all gas.
- Ruled out: the 2,300-gas ETH transfer: _withdraw pays ETH with _receivingAddress.transfer; the holder sends slowWithdraw itself, so its account runs first, and no receive code rejecting the stipend is shown; impact stays liveness.
- Ruled out: the operator: operator() is 0x68390D37E8C495e703eC244444D5a1f6E7f25181 and isAdmin(operator) is false at the block; the admin mapping has no listing function and the owner can add one.
- Ruled out: code elsewhere: the recovery runs in the linked Utils library 0xd6e266d0221a2e7909fb7f9fd45a84d217e909e7 by delegatecall, which this address's verified source includes; the paths and balances are this contract's.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
