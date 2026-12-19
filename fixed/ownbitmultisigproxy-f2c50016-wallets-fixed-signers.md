---
id: ownbitmultisigproxy-f2c50016-wallets-fixed-signers
format: 2
title: Ownbit 2-of-2 wallet locks its funds if either owner moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless an owner moves to real code, and the owners can move the funds to a new wallet
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf2c5001639628e63c866815e55ab5cb24bb3cae4'
  name: OwnbitMultiSigProxy
  project: ownbit
  code: verified
  code_url: https://etherscan.io/address/0xf2c5001639628e63c866815e55ab5cb24bb3cae4#code
  copies: 8
  family: 3180553b365b24f02ab3a72473104dd0
value:
  usd: 252280
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: funds-locked
action: Move this wallet's funds to a new wallet before either of its two owners moves its account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a'
  file: OwnbitMultiSig_Standard.sol
  line: 131
  has: addrs[i] = ecrecover(message, vs[i]+27, rs[i], ss[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: isowner
  source: '0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a'
  file: OwnbitMultiSig_Standard.sol
  lines:
  - 142
  - 145
  has: if (!isOwner[addrs[i]]) {
  says: every recovered address must be an owner, or the signatures are refused
  for:
  - evidence-1
  - what
- id: required
  source: '0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a'
  file: OwnbitMultiSig_Standard.sol
  line: 126
  has: require(vs.length >= required);
  says: at least `required` signatures are needed
  for:
  - evidence-1
  - what
- id: init-once
  source: '0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a'
  file: OwnbitMultiSig_Standard.sol
  lines:
  - 51
  - 62
  has: require(owners.length == 0, "Already initialized");
  says: initialize sets owners and threshold and refuses once owners exist
  for:
  - what
- id: spendcall
  source: '0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a'
  file: OwnbitMultiSig_Standard.sol
  lines:
  - 107
  - 118
  has: '(bool sent, bytes memory ret) = destination.call{value: value}(data);'
  says: a spend signed by enough owners can send any value or token call to any other address
  for:
  - action
  - justification
- id: const-impl
  source: '0xf2c5001639628e63c866815e55ab5cb24bb3cae4'
  file: OwnbitMultiSigV10(Proxy).sol
  line: 5
  has: address public constant implementation = 0x8ff6eBD112577E471530D175Ce151F1DcBDC4B8a;
  says: the proxy's implementation is a constant
  for:
  - what
- id: impl-call
  call: '0xf2c5001639628e63c866815e55ab5cb24bb3cae4'
  fn: implementation()(address)
  is: '0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a'
  says: the proxy runs the Ownbit v10 implementation
  for:
  - notes
- id: owners
  call: '0xf2c5001639628e63c866815e55ab5cb24bb3cae4'
  fn: getOwners()(address[])
  is:
  - '0x93fc850df54c07faebfdb325f265379a68efdea5'
  - '0x6dee98b1830066668eb7727c9b0bbb47e17fb8c6'
  says: the wallet has two owners
  for:
  - action
  - evidence-2
  - what
  - whose
- id: required-call
  call: '0xf2c5001639628e63c866815e55ab5cb24bb3cae4'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are required
  for:
  - action
  - evidence-1
  - what
- id: spendnonce
  call: '0xf2c5001639628e63c866815e55ab5cb24bb3cae4'
  fn: getSpendNonce()(uint256)
  is: 6
  says: the wallet has made six spends
  for:
  - notes
- id: code1
  code: '0x93fc850df54c07faebfdb325f265379a68efdea5'
  is: empty
  says: the first owner has no code
  for:
  - evidence-2
- id: code2
  code: '0x6dee98b1830066668eb7727c9b0bbb47e17fb8c6'
  is: empty
  says: the second owner has no code
  for:
  - evidence-2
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
- id: recover1271
  source: '0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a'
  file: OwnbitMultiSig_Standard.sol
  lines:
  - 245
  - 247
  has: if (a == address(0) || !isOwner[a]) return false;
  says: the wallet's own ERC-1271 answer also requires ecrecover of owners
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf2c5001639628e63c866815e55ab5cb24bb3cae4'
  is: 91389000508
  says: the wallet holds 91,389.00 USDT
  for:
  - evidence-2
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf2c5001639628e63c866815e55ab5cb24bb3cae4'
  is: 161005876602
  says: the wallet holds 161,005.88 USDC
  for:
  - evidence-2
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf2c5001639628e63c866815e55ab5cb24bb3cae4'
  is: 9000000000000000
  says: the wallet holds 0.009 ETH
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
- who: r-f2c50016, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ownbit multisig proxy, v10 code: 2-of-2, owners fixed; spends and its isValidSignature accept
    only the owners'' ECDSA signatures. Holds 91,389 USDT, 161,006 USDC and 0.009 ETH; locks if either owner moves
    to real code. Re-rated HIGH to INFORMATIONAL (PQ-17). Refuter agreed with no objection.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This Ownbit wallet moves funds only with ECDSA signatures from both of its two owners; owners and threshold are set once, at deployment, and anyone may relay a signed spend. An owner whose account takes real code stops counting (an EIP-7702 delegation still counts), so one such owner locks it.

## Evidence

- [_validSignature](https://etherscan.io/address/0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a#code) recovers each signature with ecrecover and accepts only distinct owners, at least two of them.
- [The wallet](https://etherscan.io/address/0xf2c5001639628e63c866815e55ab5cb24bb3cae4#readProxyContract) holds 91,389.00 USDT, 161,005.88 USDC and 0.009 ETH; its two owners have no code.

## Reviewer notes

### Mechanism

The address is a proxy whose implementation is a constant (OwnbitMultiSigV10(Proxy).sol line 5), so it cannot be upgraded; its constructor calls initialize once. In the implementation, initialize (lines 51-62) refuses once owners are set (line 52) and is the only writer of isOwner, owners and required. spend (107-118) refuses itself as destination (line 108), so not even a signed call can change owners, then calls _validSignature (122-135): at least `required` signatures (2 at the block), each recovered with ecrecover (line 131), and _distinctOwners (138-154) requires every recovered address to be a distinct owner. No function acts on msg.sender. The wallet's own isValidSignature (220-222), for dApps, also accepts only ecrecover of owners (_recoverPacked line 234, _isValidAggregateSignature line 247). Under EIP-8151 ecrecover returns nothing for an owner with real code; with two owners and two required, one owner with real code locks the wallet for good. An EIP-7702 delegation still recovers. The wallet is in use: six spends (getSpendNonce 6).

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for owners with code: _validSignature and _distinctOwners have none (lines 122-154); the wallet's own isValidSignature answers for the wallet and recovers its owners with ecrecover too (lines 224-254).
- Ruled out: a function that replaces owners or the threshold: addOwner, removeOwner, replaceOwner and changeRequirement are absent from the implementation; initialize refuses once owners are set (line 52).
- Ruled out: an upgrade: the proxy's implementation is a constant (line 5), and implementation() returns 0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a.
- Ruled out: a direct path for an owner as caller: no function reads msg.sender for authorisation.
- Ruled out: a fixed gas amount for ecrecover: the Solidity builtin forwards all gas (lines 131, 234).
- Ruled out: a replay: the dossier lists none for this code, so the card rests on the source.
- Ruled out: that this card speaks for every copy: the 7 other addresses running this proxy have their own owners and thresholds; each copy in use is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
