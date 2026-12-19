---
id: contract-4885631c-7702-own-key-only
format: 2
title: 'Order-signing account''s funds lock if it takes its logic as real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; as an EIP-7702 delegation it keeps working.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x4885631c7335290adcdc4b6b95f97549f5a40edd"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x4885631c7335290adcdc4b6b95f97549f5a40edd#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 7
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.'
evidence_level: bytecode
checks:
- id: deleg
  code: '0x4885631c7335290adcdc4b6b95f97549f5a40edd'
  is: delegation
  target: '0xd04cace129fdedf9b81f1395fc1789c62f0e93ca'
  says: 'the account''s code is an EIP-7702 delegation to unverified logic at 0xd04cace1'
  for:
  - what
  - evidence-3
  - justification
  - whose
- id: nonce
  nonce: '0x4885631c7335290adcdc4b6b95f97549f5a40edd'
  is: 507
  says: 'the account''s transaction nonce is 507: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4885631c7335290adcdc4b6b95f97549f5a40edd'
  is: '3565946303363924'
  says: the account holds 0.00357 ETH
  for:
  - evidence-3
- id: acct
  bytecode: '0xd04cace129fdedf9b81f1395fc1789c62f0e93ca'
  has: 6024356001600160a01b038116808203610c0157308103610bf257
  says: an entry masks the address at calldata offset 0x24 and jumps to a revert (custom error 0xfd684c3b) unless it equals ADDRESS
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0xd04cace129fdedf9b81f1395fc1789c62f0e93ca'
  has: 60015afa1561222f575f516001600160a01b03168015908115613d72575b50613d6357565b638baa579f60e01b5f5260045ffd
  says: 'precompile 1 (ecrecover) is called with all gas, and a zero result reverts with 0x8baa579f'
  for:
  - evidence-1
  - what
- id: rec-cmp
  bytecode: '0xd04cace129fdedf9b81f1395fc1789c62f0e93ca'
  has: 5b6024356001600160a01b038116925082810361085057
  says: the address at calldata offset 0x24 must have clean upper bits, else a bare revert
  for:
  - evidence-1
  - what
- id: ep
  bytecode: '0xd04cace129fdedf9b81f1395fc1789c62f0e93ca'
  has: 6001600160a01b031633036132f557612e4e826129ac565b306001600160a01b03909116036132e657
  says: 'validateUserOp reverts unless CALLER equals a masked address on the stack, then unless a decoded address equals ADDRESS'
  for:
  - evidence-2
- id: ep-addr
  bytecode: '0xd04cace129fdedf9b81f1395fc1789c62f0e93ca'
  has: 71727de22e5e9d8baf0edac6f37da032
  says: the code holds the ERC-4337 v0.7 EntryPoint address
  for:
  - evidence-2
- id: v4337
  selector: '0xd04cace129fdedf9b81f1395fc1789c62f0e93ca'
  fn: 'validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)'
  says: the logic has the ERC-4337 v0.7 validateUserOp
  for:
  - evidence-2
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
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
  note: "tools/verify_card.py, another model, from --prepare: acct, rec and ep checks hold: orders must name ADDRESS and recover that account; cancel (0x23bf-0x23e2) takes a self call or the signature, then requires account == ADDRESS"
  claims: "975305f272d70a15f1afd59a1e18396458ea56b78c85c2634cdb04ed465c33ab"
related: []
---

## What happens

This account runs unverified order and ERC-4337 logic through an EIP-7702 delegation, which keeps working. Its signed orders must name this account and recover its own key. As real code its key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [account's logic](https://etherscan.io/address/0xd04cace129fdedf9b81f1395fc1789c62f0e93ca#code) recovers each order's signature and refuses an order whose named account is not the account itself.
- Its [ERC-4337 validation](https://etherscan.io/address/0xd04cace129fdedf9b81f1395fc1789c62f0e93ca#code) accepts calls only from the EntryPoint, for operations of this account.
- The [account](https://etherscan.io/address/0x4885631c7335290adcdc4b6b95f97549f5a40edd) delegates to this logic, has nonce 507 and holds 0.00357 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic at 0xd04cace129fdedf9b81f1395fc1789c62f0e93ca (17,723 bytes): an order and intent account with ERC-4337 validateUserOp and an immutable address 0x2c90211a... that is not a signer: an order field must equal it (offsets 0x20ae, 0x3023) and an address in a calldata blob must equal it (offset 0x3e2b); it is never compared with CALLER or a recovery. Each of the 12 state-changing entries requires the order's account field to equal ADDRESS (offsets 0x2c8, 0x2065, 0x23ce, 0x34a9), recovers the signature with precompile 1 (offsets 0x3d42, 0x3dd5, all gas), reverts with InvalidSignature (0x8baa579f) on a zero result, and requires the recovered key to equal that field (EQ at offsets 0x3d8a, 0x3e11). validateUserOp requires CALLER to be the v0.7 EntryPoint (offset 0x2e40), the operation's sender to be ADDRESS (offset 0x2e4f), the inner order's account to be ADDRESS (offsets 0x2fc9-0x2fe3) and an own-key order signature (offset 0x3065). cancel (0x0e791fae) accepts a call from the account itself instead of the signature (offset 0x23bf), and checks account == ADDRESS (offset 0x23ce) after that. The other 13 selectors are views or constants. Storage holds per-order state, not signers. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending, so what it holds would lock. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xd04cace129fdedf9b81f1395fc1789c62f0e93ca)
- the delegate 0xd04cace129fdedf9b81f1395fc1789c62f0e93ca is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x4885631c7335290adcdc4b6b95f97549f5a40edd: not verified
- Sourcify/Blockscout/Routescan for 0xd04cace129fdedf9b81f1395fc1789c62f0e93ca: not verified
- value at block 26,650,000: 0.00 ETH + 3 priced tokens = $7
- Ruled out: another key or owner: every recovery site found compares with the order's account field, which each entry requires to be ADDRESS; no stored signer was found.
- Ruled out: a fixed gas amount for the recovery: both STATICCALLs to precompile 1 forward GAS (offsets 0x3d41, 0x3dd4).

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; corrections: the `rec-cmp` check describes the upper-bits check; recovery offsets; the relayer is not a signer; `whose` added to the `deleg` and `nonce` checks.
