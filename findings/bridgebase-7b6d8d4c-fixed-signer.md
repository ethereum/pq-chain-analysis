---
id: bridgebase-7b6d8d4c-fixed-signer
format: 2
title: Bridge users cannot withdraw if the admin's account takes real code
status: confirmed
severity: CRITICAL
justification: Withdrawals need the admin's ECDSA signature, set once at deployment, and users send them; its migration
  stops them.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b6d8d4c9ccb2417b66184a03239447c80b28871'
  name: BridgeBase
  code: verified
  code_url: https://etherscan.io/address/0x7b6d8d4c9ccb2417b66184a03239447c80b28871#code
  copies: 1
  upgradeable: 'no'
  admin: '0x991ada7a6805ea714fbdac1ef24d4c54e9e2e155'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Keep the admin account an EOA or EIP-7702 delegation, or have the admin withdraw the tokens before it takes
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7b6d8d4c9ccb2417b66184a03239447c80b28871'
  file: BridgeBase.sol
  line: 121
  has: require(admin == ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)), sign.v,
    sign.r, sign.s), "Owner sign verification failed");
  says: withdraw requires the ECDSA-recovered signer to equal the admin
  for:
  - action
  - evidence-1
  - justification
  - what
- id: hash
  source: '0x7b6d8d4c9ccb2417b66184a03239447c80b28871'
  file: BridgeBase.sol
  line: 120
  has: bytes32 hash = keccak256(abi.encodePacked(txId,to,amount));
  says: the signed hash binds the transaction id, recipient and amount
  for:
  - evidence-1
- id: ctor
  source: '0x7b6d8d4c9ccb2417b66184a03239447c80b28871'
  file: BridgeBase.sol
  lines:
  - 114
  - 117
  has: admin = msg.sender;
  says: the constructor sets admin to the deployer
  for:
  - evidence-1
  - justification
  - what
- id: bind
  source: '0x7b6d8d4c9ccb2417b66184a03239447c80b28871'
  file: BridgeBase.sol
  line: 135
  has: verifySign(txID, msg.sender, amount, sign);
  says: withdraw checks the signature over the caller as recipient
  for:
  - justification
  - what
- id: payout
  source: '0x7b6d8d4c9ccb2417b66184a03239447c80b28871'
  file: BridgeBase.sol
  lines:
  - 132
  - 137
  has: token.transfer(msg.sender, amount);
  says: withdraw pays the caller the amount after the signature check
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: deposit
  source: '0x7b6d8d4c9ccb2417b66184a03239447c80b28871'
  file: BridgeBase.sol
  lines:
  - 124
  - 128
  has: token.transferFrom(msg.sender, address(this), amount);
  says: deposit pulls the token from the caller into the contract
  for:
  - whose
- id: admin
  call: '0x7b6d8d4c9ccb2417b66184a03239447c80b28871'
  fn: admin()(address)
  is: '0x991ada7a6805ea714fbdac1ef24d4c54e9e2e155'
  says: admin() returns 0x991ada7a6805ea714fbdac1ef24d4c54e9e2e155 at the block
  for:
  - evidence-2
  - what
- id: admin-code
  code: '0x991ada7a6805ea714fbdac1ef24d4c54e9e2e155'
  is: empty
  says: the admin account has no code at the block
  for:
  - action
  - evidence-2
  - what
- id: admin-nonce
  nonce: '0x991ada7a6805ea714fbdac1ef24d4c54e9e2e155'
  is: 17
  says: the admin account has sent 17 transactions
  for:
  - notes
- id: admin-token
  call: '0x502fcb8ea75fcf9aa192b7fa0209e8462f85b04a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x991ada7a6805ea714fbdac1ef24d4c54e9e2e155'
  is: '0'
  says: the admin account holds none of this token at the block
  for:
  - what
- id: token
  call: '0x7b6d8d4c9ccb2417b66184a03239447c80b28871'
  fn: token()(address)
  is: '0x502fcb8ea75fcf9aa192b7fa0209e8462f85b04a'
  says: token() returns 0x502fcb8ea75fcf9aa192b7fa0209e8462f85b04a at the block
  for:
  - evidence-2
  - what
- id: balance
  call: '0x502fcb8ea75fcf9aa192b7fa0209e8462f85b04a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7b6d8d4c9ccb2417b66184a03239447c80b28871'
  is: '89999998998000000000000'
  says: the contract holds 899,999,989.98 CELA at the block
  for:
  - evidence-2
  - what
- id: symbol
  call: '0x502fcb8ea75fcf9aa192b7fa0209e8462f85b04a'
  fn: symbol()(string)
  is: CELA
  says: the token's symbol is CELA
  for:
  - evidence-2
  - what
- id: decimals
  call: '0x502fcb8ea75fcf9aa192b7fa0209e8462f85b04a'
  fn: decimals()(uint8)
  is: 14
  says: the token has 14 decimals
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0x7b6d8d4c9ccb2417b66184a03239447c80b28871'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature function
  for:
  - evidence-3
  - what
- id: no-setter
  selector: '0x7b6d8d4c9ccb2417b66184a03239447c80b28871'
  fn: setAdmin(address)
  absent: true
  says: the code has no setAdmin function
  for:
  - evidence-3
- id: no-owner
  selector: '0x7b6d8d4c9ccb2417b66184a03239447c80b28871'
  fn: transferOwnership(address)
  absent: true
  says: the code has no transferOwnership function
  for:
  - evidence-3
- id: no-upgrade
  selector: '0x7b6d8d4c9ccb2417b66184a03239447c80b28871'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: txdetails
  call: '0x7b6d8d4c9ccb2417b66184a03239447c80b28871'
  fn: getTxdetails(bytes32)(bool)
  args:
  - '0x000000000000000000000000000000000000000000000000000000000000dead'
  is: false
  says: the tx id used below is unused at the block
  for:
  - evidence-3
- id: withdraw-reverts
  call: '0x7b6d8d4c9ccb2417b66184a03239447c80b28871'
  fn: withdraw(bytes32,uint256,(uint8,bytes32,bytes32))
  args:
  - '0x000000000000000000000000000000000000000000000000000000000000dead'
  - 1
  - - 27
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: Owner sign verification failed
  says: a withdrawal with a bad signature reaches the signer check and reverts
  for:
  - evidence-3
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7b6d8d4c, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-195, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BridgeBase''s withdrawals pay the caller on an ECDSA signature recovered to the admin key set once
    in the constructor (no setter, proxy or upgrade, no ERC-1271); the admin is an EOA and the contract holds 899,999,989.98
    CELA. PQ-17 INFORMATIONAL funds-locked notice, unfixed third-party: users send the withdrawals and cannot make
    the admin''s account vouch; the admin loses nothing. Refuter agreed; no corrections.'
- who: "reader-195"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: withdrawals pay the caller on an ECDSA signature recovering to the admin key set once in the constructor, with no setter, proxy or upgrade and no ERC-1271 path; the admin is an EOA with nonce 17 and the contract holds 899,999,989.98 CELA; users send the withdrawals and cannot make the admin's account vouch; unfixed third-party."
  claims: "f5623e6843413a8cca8e9e5421d71b1af3c1fd5219078c81c699125155432551"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 20 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "80cac1b39449234bfe86079604bd1bfa1bb90dc9cb0ba0039e0cf49279e1fc9f"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 20 checks and header facts re-ran ok, no other card covers this issue; users lose their withdrawals and the admin key is set once with no setter or upgrade: CRITICAL by R3/R4."
  claims: "80cac1b39449234bfe86079604bd1bfa1bb90dc9cb0ba0039e0cf49279e1fc9f"
related: []
---

## What happens

Withdrawals pay the caller on a signature recovering to the admin key, set once. The admin is an EOA; the contract holds 899,999,989.98 CELA. If the admin's account takes real code (an EIP-7702 delegation still works), users' withdrawals fail; they cannot make it vouch, and the admin loses nothing.

## Evidence

- [The verified source](https://etherscan.io/address/0x7b6d8d4c9ccb2417b66184a03239447c80b28871#code) checks each withdrawal with ecrecover against the admin, set once in the constructor, and pays the caller.
- [The admin account](https://etherscan.io/address/0x991ada7a6805ea714fbdac1ef24d4c54e9e2e155) is an EOA at the block; the contract holds 899,999,989.98 CELA, its [token](https://etherscan.io/address/0x502fcb8ea75fcf9aa192b7fa0209e8462f85b04a).
- [The code](https://etherscan.io/address/0x7b6d8d4c9ccb2417b66184a03239447c80b28871#code) has no ERC-1271 path and no admin setter; a withdrawal with a bad signature reverts.

## Reviewer notes

### Mechanism

verifySign (lines 119-122) hashes (txId, to, amount), prefixes the EIP-191 personal-sign prefix, recovers the signer with ecrecover and requires it to equal the stored admin. withdraw (lines 132-140) requires the balance to exceed the amount and the txID to be unused, calls verifySign with msg.sender as recipient, transfers the token to msg.sender and marks txList[txID]. The constructor sets admin = msg.sender (line 115); no other function in the verified source writes admin, the runtime has no setAdmin or upgradeTo selector and no DELEGATECALL, and the address is not a proxy. At block 26,438,999 admin() is 0x991ada7a6805ea714fbdac1ef24d4c54e9e2e155, an EOA with no code and nonce 17; the contract holds 899,999,989.98 CELA (token 0x502fcb8ea75fcf9aa192b7fa0209e8462f85b04a, 14 decimals). Under EIP-8151 ecrecover returns nothing once the admin's account has real code, so admin == ecrecover(...) fails and no withdrawal passes. The signature binds msg.sender as recipient (line 135), so the user sends the withdrawal and loses; the admin holds no CELA and does not lose. The contract never calls the admin's account, so the user's transaction cannot make it vouch; the amended text does not cover it (third-party).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the admin: verifySign calls ecrecover directly (lines 119-122) and the runtime has no isValidSignature selector; the contract never calls the admin address.
- Ruled out: a way to replace the admin: the constructor is the only assignment (line 115), the verified source has only deposit, withdraw and getTxdetails besides verifySign and the getters, and the code has no setAdmin, transferOwnership or upgradeTo selector.
- Ruled out: a closed path at the block: admin is an EOA (code empty) with nonce 17, the contract holds 899,999,989.98 CELA, and a withdraw call with an unused txID and a bad signature reverts 'Owner sign verification failed'.
- Ruled out: a rated issue: nothing shows a party relied on a voucher before the check; withdraw checks the admin's signature in the call that pays the caller, so this is a migration notice.
- Ruled out: another way for the tokens to leave: the verified source has no sweep or owner transfer; deposit only moves tokens in and withdraw is the only function that transfers out, gated by verifySign.
- Ruled out: an EIP-7702 delegation as the breaking case: it still recovers as today; only an account with real code stops recovering.
- Ruled out: the signer sending the checking call: the signature binds msg.sender as the recipient (line 135), so the admin cannot send a user's withdrawal; the user sends and loses, which keeps this third-party.
- Ruled out: copies: none listed; this address alone.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: rewritten from re-run checks.
- 2026-12-25: INFORMATIONAL to CRITICAL (R3/R4, the owner, 2026-12-25).
