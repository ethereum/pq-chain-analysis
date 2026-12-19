---
id: ownbitmultisigproxy-6a9e92df-wallets-fixed-signers
format: 2
title: Ownbit 2-of-5 wallet locks if four of its owners move to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless four owners move to real code, and the owners can move the funds to a new wallet
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a9e92dfef4f6b2dfbca4c076f070877167a6894'
  name: OwnbitMultiSigProxy
  code: verified
  code_url: https://etherscan.io/address/0x6a9e92dfef4f6b2dfbca4c076f070877167a6894#code
  copies: 8
  family: 3180553b365b24f02ab3a72473104dd0
value:
  usd: 8593
  basis: held
activity: {}
impact: funds-locked
action: Move this wallet's funds to a new wallet before four of its five owners move their accounts to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a'
  file: OwnbitMultiSig_Standard.sol
  has: addrs[i] = ecrecover(message, vs[i]+27, rs[i], ss[i]);
  says: each signature is recovered with ecrecover
  line: 131
  for:
  - evidence-1
  - what
- id: isowner
  source: '0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a'
  file: OwnbitMultiSig_Standard.sol
  has: if (!isOwner[addrs[i]]) {
  says: every recovered address must be an owner
  lines:
  - 142
  - 145
  for:
  - evidence-1
  - what
- id: required
  source: '0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a'
  file: OwnbitMultiSig_Standard.sol
  has: require(vs.length >= required);
  says: at least `required` signatures are needed
  line: 126
  for:
  - evidence-1
  - what
- id: init-once
  source: '0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a'
  file: OwnbitMultiSig_Standard.sol
  has: require(owners.length == 0, "Already initialized");
  says: initialize sets owners once and refuses afterwards
  lines:
  - 51
  - 62
  for:
  - what
- id: const-impl
  source: '0x6a9e92dfef4f6b2dfbca4c076f070877167a6894'
  file: OwnbitMultiSigV10(Proxy).sol
  line: 5
  has: address public constant implementation = 0x8ff6eBD112577E471530D175Ce151F1DcBDC4B8a;
  says: the proxy's implementation is a constant
  for:
  - what
- id: impl-call
  call: '0x6a9e92dfef4f6b2dfbca4c076f070877167a6894'
  fn: implementation()(address)
  is: '0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a'
  says: the proxy runs the Ownbit v10 implementation
  for:
  - what
- id: owners
  call: '0x6a9e92dfef4f6b2dfbca4c076f070877167a6894'
  fn: getOwners()(address[])
  is:
  - '0x2e791cb9100e57eda27a543730652be73a30e2d1'
  - '0x1b74a783b2c0c0475e1001ab29fc994427f5441e'
  - '0xa8c4f1aec53e4e33a0175cbd380791e9cdeb0184'
  - '0xbd7826e6c39633600699b5bfe0d54c47c71be585'
  - '0x915704afd79c84ee199c4ee970feebc50b361cf4'
  says: the wallet has five owners
  for:
  - action
  - justification
  - what
- id: required-call
  call: '0x6a9e92dfef4f6b2dfbca4c076f070877167a6894'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are required
  for:
  - action
  - justification
  - what
- id: spendnonce
  call: '0x6a9e92dfef4f6b2dfbca4c076f070877167a6894'
  fn: getSpendNonce()(uint256)
  is: 34
  says: the wallet has made 34 spends
  for:
  - justification
- id: code1
  code: '0x2e791cb9100e57eda27a543730652be73a30e2d1'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
  - what
- id: code2
  code: '0x1b74a783b2c0c0475e1001ab29fc994427f5441e'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
  - what
- id: code3
  code: '0xa8c4f1aec53e4e33a0175cbd380791e9cdeb0184'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-2
  - what
- id: code4
  code: '0xbd7826e6c39633600699b5bfe0d54c47c71be585'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-2
  - what
- id: code5
  code: '0x915704afd79c84ee199c4ee970feebc50b361cf4'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-2
  - what
- id: no-add
  selector: '0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a'
  fn: addOwner(address)
  absent: true
  says: there is no addOwner function
  for:
  - what
- id: no-remove
  selector: '0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a'
  fn: removeOwner(address)
  absent: true
  says: there is no removeOwner function
  for:
  - what
- id: no-replace
  selector: '0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a'
  fn: replaceOwner(address,address)
  absent: true
  says: there is no replaceOwner function
  for:
  - what
- id: no-change
  selector: '0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a'
  fn: changeRequirement(uint256)
  absent: true
  says: there is no changeRequirement function
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6a9e92dfef4f6b2dfbca4c076f070877167a6894'
  is: 8000004078
  says: the wallet holds 8,000.00 USDT
  for:
  - evidence-2
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6a9e92dfef4f6b2dfbca4c076f070877167a6894'
  is: 600703524
  says: the wallet holds 600.70 USDC
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show spend needs ecrecover'd owners (OwnbitMultiSig_Standard.sol:131,142-145), owners fixed (initialize once, no add/remove/replace), 5 owners no code, required 2; no other spend path."
  claims: "084552f40818a0773e2d0e10323e97644770dd19f55f8ccae84560f700dcc3e4"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This Ownbit wallet spends only on ECDSA signatures from two of its five owners. The owners are set once and cannot change. An owner whose account takes real code stops counting; an EIP-7702 delegation still counts. If four do, no spend can pass.

## Evidence

- [_validSignature](https://etherscan.io/address/0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a#code) recovers each signature with ecrecover and accepts only distinct owners, at least two of them.
- [The wallet](https://etherscan.io/address/0x6a9e92dfef4f6b2dfbca4c076f070877167a6894#readProxyContract) holds 8,000.00 USDT and 600.70 USDC; its five owners have no code.

## Reviewer notes

### Mechanism

The address is a proxy whose implementation is a constant (line 5), so it cannot be upgraded; its constructor calls initialize once. In the implementation, initialize (lines 51-62) refuses once owners are set and is the only writer of owners and required. spend calls _validSignature: at least `required` signatures, each recovered with ecrecover (line 131), and every recovered address must be an owner (lines 142-145). addOwner, removeOwner, replaceOwner and changeRequirement are absent. At the block there are 5 owners and required is 2, so spends stop only when fewer than two owners can still be recovered.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the signature path has none (lines 122-154).
- Ruled out: a function that replaces owners or the threshold: the four selectors are absent.
- Ruled out: an upgrade: the implementation is a constant.
- Ruled out: that this card repeats the parent's facts: it is another address with its own five owners, threshold 2, and 8,000 USDT and 601 USDC.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
