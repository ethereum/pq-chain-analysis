---
id: contract-fa61edf2-7702-own-key-only
format: 2
title: Atlas account's own signatures stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa61edf2aaf38c103461f7f6493ba36cb16e42dc'
  code: verified
  code_url: https://etherscan.io/address/0x3d965cfdda791589ccab955498d509f2f7e30b79#code
  copies: 222
  family: '0xbc2fabfd04378da39d86f931899bd9d222bf7f0129f7c5e571c82039813f2429'
value:
  usd: 39
  whose: users
  basis: held
activity:
  txs_90d: 31
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the ETH or switch to logic with another key, before this account takes
  real code.
evidence_level: source
checks:
- id: deleg
  code: '0xfa61edf2aaf38c103461f7f6493ba36cb16e42dc'
  is: delegation
  target: '0x3d965cfdda791589ccab955498d509f2f7e30b79'
  says: the account's code is an EIP-7702 delegation to the Atlas logic
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xfa61edf2aaf38c103461f7f6493ba36cb16e42dc'
  is: 458
  says: the account has sent 458 transactions
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfa61edf2aaf38c103461f7f6493ba36cb16e42dc'
  is: '21735767549825075'
  says: the account holds about 0.0217 ETH
  for:
  - action
  - evidence-3
  - what
  - whose
- id: txself
  tx: '0x092e6d85fc3ecd7eeda57de02b1b3ad40641845aa7b0757d0d742bf27dbfb1e2'
  to: '0xfa61edf2aaf38c103461f7f6493ba36cb16e42dc'
  ok: true
  says: a recent transaction to the account itself succeeded
  for:
  - evidence-3
- id: own
  source: '0x3d965cfdda791589ccab955498d509f2f7e30b79'
  file: src/Atlas.sol
  lines:
  - 99
  - 100
  has: require(recoveredAddress == address(this), InvalidSigner());
  says: a signed call must recover to the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ownb
  source: '0x3d965cfdda791589ccab955498d509f2f7e30b79'
  file: src/Atlas.sol
  lines:
  - 134
  - 135
  has: require(recoveredAddress == address(this), InvalidSigner());
  says: a signed batch uses the same check
  for:
  - evidence-1
  - what
- id: self
  source: '0x3d965cfdda791589ccab955498d509f2f7e30b79'
  file: src/Atlas.sol
  lines:
  - 144
  - 146
  has: require(msg.sender == address(this), Unauthorized());
  says: the unsigned call runs only when the account calls itself
  for:
  - action
  - evidence-2
  - what
- id: selfb
  source: '0x3d965cfdda791589ccab955498d509f2f7e30b79'
  file: src/Atlas.sol
  lines:
  - 150
  - 152
  has: require(msg.sender == address(this), Unauthorized());
  says: the unsigned batch runs only when the account calls itself
  for:
  - evidence-2
  - what
- id: erc
  source: '0x3d965cfdda791589ccab955498d509f2f7e30b79'
  file: src/Atlas.sol
  lines:
  - 157
  - 158
  has: 'return recovered == address(this) ? this.isValidSignature.selector : bytes4(0);'
  says: ERC-1271 answers yes only for a signature that recovers to the account
  for:
  - evidence-1
- id: store
  source: '0x3d965cfdda791589ccab955498d509f2f7e30b79'
  file: src/Atlas.sol
  lines:
  - 72
  - 76
  has: mapping(uint256 => bool) isNonceUsed;
  says: the logic's only storage is the used-nonce mapping
  for:
  - evidence-2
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
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fa61edf2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-38, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An account delegated by EIP-7702 to Atlas (0x3d965cfd..., verified): Atlas runs a call only with
    an ECDSA signature that recovers to the account''s own address, or when the account calls itself, and its ERC-1271
    answer compares with the same address; it stores only used nonces, no owner or key. As a delegation it keeps
    working under EIP-8151; if the account took this logic as real code, its own key would recover nothing and it
    could not send transactions, so the ETH it holds would be locked. PQ-20, INFORMATIONAL (was LOW), impact funds-locked
    as patterns.md says for PQ-20. Fix: keep the delegation or move to logic with another key first. Card is this
    account''s own (nonce 458, ~0.0217 ETH, a recent self-call); the family''s replay belongs to another account
    and is not cited. Refuter agreed, no objection; no correction.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Atlas.sol lines 99-100, 134-135, 145, 151, 157-158 accept only address(this) with no other key; deleg, bal, nonce checks pass and tx 0x092e6d85 was sent by the account to itself"
  claims: "b5f0280f0cd746f7fbbf4896ec1ae92d35336d49fc3569551d53ff00d6b8209a"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 222, the accounts on the delegate at block 26,590,000, each read on the node and in its list. Judgment unchanged."
  claims: "dcb858d13cb22c4832f5b05d305a9a2cddfdcdada683addead44ca0e3e2c4894"
related: []
---

## What happens

This account runs Atlas through an EIP-7702 delegation, which keeps working. A call runs only with a signature that recovers to the account, or when the account calls itself. As real code, its own key would recover nothing and it could not send transactions, so its ETH would be locked.

## Evidence

- [Signed calls](https://etherscan.io/address/0x3d965cfdda791589ccab955498d509f2f7e30b79#code) run only when ECDSA recovers the account's own address; its ERC-1271 answer compares with it too.
- [Unsigned calls](https://etherscan.io/address/0x3d965cfdda791589ccab955498d509f2f7e30b79#code) run only when the account calls itself; the logic stores only used nonces, no owner or key.
- The [account](https://etherscan.io/address/0xfa61edf2aaf38c103461f7f6493ba36cb16e42dc) delegates to this logic, has nonce 458, holds about 0.0217 ETH, and [called itself](https://etherscan.io/tx/0x092e6d85fc3ecd7eeda57de02b1b3ad40641845aa7b0757d0d742bf27dbfb1e2).

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to Atlas 0x3d965cfdda791589ccab955498d509f2f7e30b79 (verified, no admin, not upgradeable). executeCall and executeCalls with (v, r, s) build an EIP-712 digest over this address and require ECDSA.recover to equal address(this) (lines 99-100, 134-135). The unsigned executeCall and executeCalls require msg.sender == address(this) (lines 145, 151). isValidSignature compares the recovered address with address(this) (lines 157-158). The only storage is the used-nonce mapping (lines 72-76): no owner, module or second key. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, so the signed paths revert, and EIP-3607 stops it sending, so the self-call path is closed too: the ETH it holds would stay. The account is in use: nonce 458 at the block, and its latest transactions call its own unsigned executeCalls (selector 0x1726fa81).

### Checks

- Header facts: this address alone, at block 26,438,999; 222 accounts delegate to this code at block 26,590,000.
- Ruled out: an ERC-1271 or second-key path for a signer with code: every check compares with address(this) (lines 100, 135, 145, 151, 158) and the storage holds only nonces (lines 72-76).
- Ruled out: a direct path that survives migration: the unsigned calls need the account to call itself, which EIP-3607 stops once it has real code.
- Ruled out: breaks by itself: the family's replay (tx 0x25f9df76…, account 0xc862c89a…, another account running this code) succeeds under EIP-8151 alone and reverts only with the logic as real code at that account; it is another account's transaction, so it is not cited here.
- Ruled out: unused address: the account sent transactions (nonce 458) and its latest, at block 26,436,012, succeeds as a call to itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 207 -> 222, every account on the delegate at block 26,590,000 (#3670).
