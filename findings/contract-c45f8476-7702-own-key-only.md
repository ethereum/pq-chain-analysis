---
id: contract-c45f8476-7702-own-key-only
format: 2
title: Self-signing account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xc45f8476e5f7ab7574a2c12d468f41540e53fdab"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc45f8476e5f7ab7574a2c12d468f41540e53fdab#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 60
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xc45f8476e5f7ab7574a2c12d468f41540e53fdab'
  is: delegation
  target: '0x88b67b2ce608c2b9886bd55558934043602466d3'
  says: the account's code is an EIP-7702 delegation to the logic at 0x88b67b2c
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xc45f8476e5f7ab7574a2c12d468f41540e53fdab'
  is: 1032
  says: 'the account''s transaction nonce is 1032: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc45f8476e5f7ab7574a2c12d468f41540e53fdab'
  is: '23699011206769021'
  says: the account holds 0.0237 ETH
  for:
  - evidence-3
- id: sel1271
  selector: '0x88b67b2ce608c2b9886bd55558934043602466d3'
  fn: isValidSignature(bytes32,bytes)
  says: the logic has the ERC-1271 isValidSignature function
  for:
  - evidence-1
  - what
- id: own
  bytecode: '0x88b67b2ce608c2b9886bd55558934043602466d3'
  has: 5b905030145f6105e756
  says: the bytes JUMPDEST SWAP1 POP ADDRESS EQ PUSH0 PUSH2 0x05e7 JUMP, which compare a value with the address the code
    runs at
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x88b67b2ce608c2b9886bd55558934043602466d3'
  has: 60015afa156102
  says: the bytes PUSH1 0x01 GAS STATICCALL ISZERO PUSH2, a call to the ecrecover precompile with all gas
  for:
  - evidence-1
  - what
- id: selfsel
  bytecode: '0x88b67b2ce608c2b9886bd55558934043602466d3'
  has: 63f277ec7e03
  says: the bytes PUSH4 0xf277ec7e SUB, the dispatch of the logic's other entry, 0xf277ec7e
  for:
  - evidence-2
  - what
- id: self
  bytecode: '0x88b67b2ce608c2b9886bd55558934043602466d3'
  has: 5f943033036103ff57
  says: the bytes PUSH0 SWAP5 ADDRESS CALLER SUB PUSH2 0x03ff JUMPI, which jump away when the caller is not the address
    the code runs at
  for:
  - action
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own-key ERC-1271 and self-only sweep: checks own, recover, self, selfsel find the ADDRESS comparisons in the delegate; deleg, nonce 1032 and 0.0237 ETH re-read ok"
  claims: "01a631e2286ea9eb666300e9a047752188f1f42d1d3a9074317b44e7a0697c77"
related: []
---

## What happens

This account runs unverified logic through an EIP-7702 delegation, which keeps working. It accepts a signature for other contracts only when it recovers the account itself, and its other entry needs the account's own call. As real code it could neither sign nor send, so what it holds locks.

## Evidence

- The [logic's code](https://etherscan.io/address/0x88b67b2ce608c2b9886bd55558934043602466d3#code) answers ERC-1271 signature checks by comparing the recovered signer with the account itself.
- Its [other entry](https://etherscan.io/address/0x88b67b2ce608c2b9886bd55558934043602466d3#code) runs only when the caller is the account itself.
- The [account](https://etherscan.io/address/0xc45f8476e5f7ab7574a2c12d468f41540e53fdab) delegates to this logic, has nonce 1032 and holds 0.0237 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0x88b67b2ce608c2b9886bd55558934043602466d3. Its dispatcher has three entries: onERC721Received (0x150b7a02), isValidSignature (0x1626ba7e) and 0xf277ec7e (no public name). isValidSignature recovers the signer with the ecrecover precompile (pc 0x5ca-0x5cd), requires a non-zero result equal to ADDRESS (pc 0x5de-0x608) and only then returns the magic value. 0xf277ec7e reverts unless CALLER equals ADDRESS (pc 0xbb-0xc1, revert at 0x3ff); it makes external calls (balanceOf, withdraw and others), a sweep run by the account itself. The code has no SLOAD or SSTORE, so no stored signer, owner or module. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, its ERC-1271 answers would fail, and EIP-3607 would stop it sending: what it holds locks. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x88b67b2ce608c2b9886bd55558934043602466d3)
- the delegate 0x88b67b2ce608c2b9886bd55558934043602466d3 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xc45f8476e5f7ab7574a2c12d468f41540e53fdab: not verified
- Sourcify/Blockscout/Routescan for 0x88b67b2ce608c2b9886bd55558934043602466d3: not verified
- value at block 26,650,000: 0.02 ETH + 1 priced token = $60
- Etherscan's getsourcecode for the delegate returned no source at 2026-12-18.
- Bytecode read (disassembly of the runtime code at the block): the dispatcher's three selectors; the ecrecover STATICCALL at pc 0x5cd; the recovered address compared with ADDRESS at pc 0x607-0x608; CALLER compared with ADDRESS at pc 0xbb-0xbd. Each checked byte sequence occurs once in the code.
- Ruled out: another key, owner or module: the code has no SLOAD, SSTORE or DELEGATECALL.
- Ruled out: a fixed gas amount: the ecrecover call forwards GAS.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it.
