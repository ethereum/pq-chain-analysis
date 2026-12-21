---
id: ownbitmultisig-f8c52a01-wallets-fixed-signers
format: 2
title: Ownbit 2-of-2 wallet locks once either fixed owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless an owner moves its account to real code; the owners are fixed, so the funds
  must move out first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280'
  name: OwnbitMultiSig
  code: verified
  code_url: https://etherscan.io/address/0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280#code
  copies: 63
  family: 73ce78627fcdb078ddccd02953cc81cc
  upgradeable: 'no'
value:
  usd: 504
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move the ETH out with a signed spend before either owner moves its account to real code.
evidence_level: source
checks:
- id: ctor
  source: '0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280'
  file: OwnbitMultiSig.sol
  lines:
  - 77
  - 87
  has: owners = _owners;
  says: the constructor stores the owners and the required count
  for:
  - justification
  - what
- id: spend
  source: '0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280'
  file: OwnbitMultiSig.sol
  lines:
  - 125
  - 132
  has: require(_validSignature(0x0000000000000000000000000000000000000000, destination, value, vs, rs, ss));
  says: spend moves ETH only after the signature check
  for:
  - action
  - evidence-1
- id: need
  source: '0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280'
  file: OwnbitMultiSig.sol
  line: 218
  has: require(vs.length >= required);
  says: a spend needs at least required signatures
  for:
  - what
- id: max
  source: '0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280'
  file: OwnbitMultiSig.sol
  line: 217
  has: require(vs.length <= owners.length);
  says: a spend carries no more signatures than there are owners
  for:
  - what
- id: rec
  source: '0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280'
  file: OwnbitMultiSig.sol
  line: 223
  has: addrs[i] = ecrecover(message, vs[i]+27, rs[i], ss[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280'
  file: OwnbitMultiSig.sol
  lines:
  - 235
  - 242
  has: if (!isOwner[addrs[i]]) {
  says: every recovered address must be a distinct stored owner
  for:
  - evidence-1
  - justification
  - what
- id: required
  call: '0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280'
  fn: getRequired()(uint256)
  is: '2'
  says: two signatures are required
  for:
  - action
  - justification
  - what
- id: owners
  call: '0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280'
  fn: getOwners()(address[])
  is:
  - '0xe667d8bb594bc18ba9f8930f8885ab2a05c7dc88'
  - '0x546732c184fba1615c0ae9c4bf7f20a3dd07d7e6'
  says: the wallet has two owners
  for:
  - action
  - what
  - whose
- id: c1
  code: '0xe667d8bb594bc18ba9f8930f8885ab2a05c7dc88'
  is: empty
  says: owner 1 holds no code
  for:
  - evidence-2
- id: c2
  code: '0x546732c184fba1615c0ae9c4bf7f20a3dd07d7e6'
  is: empty
  says: owner 2 holds no code
  for:
  - evidence-2
- id: n1
  nonce: '0xe667d8bb594bc18ba9f8930f8885ab2a05c7dc88'
  is: 0
  says: owner 1 has never sent a transaction
  for:
  - evidence-2
- id: n2
  nonce: '0x546732c184fba1615c0ae9c4bf7f20a3dd07d7e6'
  is: 0
  says: owner 2 has never sent a transaction
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280'
  is: '279213225200572505'
  says: the wallet holds 0.2792 ETH
  for:
  - evidence-3
  - what
  - whose
- id: tx1
  tx: '0xa99873d02c2e08d78a74f7d107af3fe721957fca2ff089035d09f6109d7ec7b2'
  to: '0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280'
  ok: true
  says: a real signed call on this wallet succeeded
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
- who: r-f8c52a01, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ownbit 2-of-2 (0.279 ETH): owners read from getOwners(), fixed, no setter; spends need both owners''
    ECDSA signatures, no caller path, no ERC-1271. Locks once either owner takes real code. Re-rated HIGH to INFORMATIONAL,
    PQ-17. Refuter agreed with no objection.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the two fixed owners lose; anyone, so a migrated owner itself, sends spend/spendERC20 (OwnbitMultiSig.sol:125, :140; no msg.sender check), and each migrated owner's wallet vouches for its signature first (recovery :223, owner check :235); spend's 2,300-gas transfer goes to a destination the owners sign (:132), so it can be a fresh account."
related: []
---

## What happens

This wallet spends only when both of its 2 fixed owners sign with ECDSA; anyone may submit the signatures. An owner whose account takes real code no longer counts; an EIP-7702 delegation still does. One such owner locks the 0.28 ETH it holds for good.

## Evidence

- [spend](https://etherscan.io/address/0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280#code) recovers each signature with ecrecover and requires distinct stored owners.
- [A relayed spend](https://etherscan.io/tx/0xa99873d02c2e08d78a74f7d107af3fe721957fca2ff089035d09f6109d7ec7b2) succeeded; neither owner has sent a transaction or holds code.
- [The wallet](https://etherscan.io/address/0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280) holds 0.2792 ETH.

## Reviewer notes

### Mechanism

The constructor (lines 77-87) stores the owners and the required count; no other function writes owners, isOwner or required. spend (lines 125-134), spendERC20 (lines 140-150) and every branch of compoundAction (lines 154-208) call _validSignature (lines 214-227): it requires no more signatures than owners and at least required (lines 217-218), recovers each with ecrecover (line 223) and requires every recovered address to be a distinct stored owner (_distinctOwners, lines 230-246). Nothing checks msg.sender, so anyone relays and an owner cannot act by calling. At the block required is 2 and there are 2 owners, both without code and with nonce 0. An owner with real code recovers to nothing under EIP-8151 and fails isOwner (line 235), so a single migrated owner stops every spend.

### Checks

- Header facts: this address alone, at block 26,438,999; 63 addresses run this code.
- Ruled out: a direct path for an owner with code: no function checks msg.sender; every spending path goes through _validSignature (lines 129, 145, 159-195).
- Ruled out: an ERC-1271 path: _validSignature only compares recovered addresses with stored owners (lines 214-246).
- Ruled out: a function that replaces owners or the threshold: only the constructor writes them (lines 77-87).
- Ruled out: breaks under the change alone: the recovery uses Solidity's ecrecover, which forwards all remaining gas.
- Ruled out: that this card speaks for every copy: the other addresses running this code have their own owners and balances.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
