---
id: ownbitmultisigproxy-6ee9c261-wallets-fixed-signers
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
  address: '0x6ee9c26111e37544e7c0b4ebe220a2eb0c9802dc'
  name: OwnbitMultiSigProxy
  code: verified
  code_url: https://etherscan.io/address/0x6ee9c26111e37544e7c0b4ebe220a2eb0c9802dc#code
  copies: 8
  family: 3180553b365b24f02ab3a72473104dd0
value:
  usd: 250324
  basis: held
activity: {}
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
  has: if (!isOwner[addrs[i]]) {
  says: every recovered address must be an owner, or the signatures are refused
  lines:
  - 142
  - 145
  for:
  - evidence-1
  - justification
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
- id: spendcall
  source: '0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a'
  file: OwnbitMultiSig_Standard.sol
  has: '(bool sent, bytes memory ret) = destination.call{value: value}(data);'
  says: a spend signed by enough owners can send any value or token call
  lines:
  - 107
  - 118
  for:
  - action
  - justification
- id: const-impl
  source: '0x6ee9c26111e37544e7c0b4ebe220a2eb0c9802dc'
  file: OwnbitMultiSigV10(Proxy).sol
  line: 5
  has: address public constant implementation = 0x8ff6eBD112577E471530D175Ce151F1DcBDC4B8a;
  says: the proxy's implementation is a constant
  for:
  - what
- id: impl-call
  call: '0x6ee9c26111e37544e7c0b4ebe220a2eb0c9802dc'
  fn: implementation()(address)
  is: '0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a'
  says: the proxy runs the Ownbit v10 implementation
  for:
  - what
- id: owners
  call: '0x6ee9c26111e37544e7c0b4ebe220a2eb0c9802dc'
  fn: getOwners()(address[])
  is:
  - '0x793d01de406e4b426b4810f620a63c2b18fa075d'
  - '0x0f148273859bfc60e967d257a83916660f5f32ba'
  says: the wallet has two owners
  for:
  - action
  - what
- id: required-call
  call: '0x6ee9c26111e37544e7c0b4ebe220a2eb0c9802dc'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are required
  for:
  - notes
- id: spendnonce
  call: '0x6ee9c26111e37544e7c0b4ebe220a2eb0c9802dc'
  fn: getSpendNonce()(uint256)
  is: 0
  says: the wallet has made no spend
  for:
  - what
- id: code1
  code: '0x793d01de406e4b426b4810f620a63c2b18fa075d'
  is: empty
  says: the first owner has no code
  for:
  - evidence-2
  - what
- id: code2
  code: '0x0f148273859bfc60e967d257a83916660f5f32ba'
  is: empty
  says: the second owner has no code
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
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6ee9c26111e37544e7c0b4ebe220a2eb0c9802dc'
  is: 250387084460
  says: the wallet holds 250,387.08 USDC
  for:
  - evidence-2
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: spend's _validSignature (lines 126-145) ecrecovers distinct owners; owners are fixed (initialize only, no owner-change selectors), constant impl, no other spend path."
  claims: "9f17b841f68da7c336981197c5bac7596ee0e67837c5c5b919bfb11aa3ce5630"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This Ownbit wallet moves funds only on ECDSA signatures from both of its two fixed owners. It holds 250,387 USDC and has made no spend. An owner whose account takes real code stops counting, which locks it; an EIP-7702 delegation still counts.

## Evidence

- [_validSignature](https://etherscan.io/address/0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a#code) recovers each signature with ecrecover and accepts only distinct owners, at least two.
- [The wallet](https://etherscan.io/address/0x6ee9c26111e37544e7c0b4ebe220a2eb0c9802dc#readProxyContract) holds 250,387 USDC; its two owners have no code.

## Reviewer notes

### Mechanism

The address is a proxy whose implementation is a constant (OwnbitMultiSigV10(Proxy).sol line 5), so it cannot be upgraded. In the implementation, initialize (lines 51-62) refuses once owners are set and is the only writer of owners and required; addOwner, removeOwner, replaceOwner and changeRequirement are absent. spend (107-118) calls _validSignature (122-135): at least `required` signatures (2 at the block), each recovered with ecrecover (line 131), and every recovered address must be a distinct owner (142-145). No ERC-1271 path for owners. Owners here are not the parent card's.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the recovery has none (lines 122-154).
- Ruled out: a function that replaces owners or the threshold: the four selectors are absent.
- Ruled out: an upgrade: the implementation is a constant (proxy line 5).
- Ruled out: a fixed gas amount for ecrecover: the Solidity builtin forwards all gas.
- Ruled out: the parent card's wallet: this address has its own two owners, 250,387 USDC and no spend; the other copies are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
