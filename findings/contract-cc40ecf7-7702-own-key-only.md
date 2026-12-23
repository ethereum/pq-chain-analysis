---
id: contract-cc40ecf7-7702-own-key-only
format: 2
title: This batch account's funds lock if it takes its own logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; keeping the delegation avoids it.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc40ecf7eec22603ab0bdaf4ad09b4669fea6ba4'
  code: verified
  code_url: https://etherscan.io/address/0x14f223e84baa213f7c5aef47928cbd88ba5318b6#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Keep this account's EIP-7702 delegation, or move it to logic that accepts another key, before it takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0xcc40ecf7eec22603ab0bdaf4ad09b4669fea6ba4'
  is: delegation
  target: '0x14f223e84baa213f7c5aef47928cbd88ba5318b6'
  says: the account's code is an EIP-7702 delegation to the verified EIP7702Batch logic
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xcc40ecf7eec22603ab0bdaf4ad09b4669fea6ba4'
  is: 146
  says: 'the account has sent 146 transactions: an EOA in use'
  for:
  - whose
- id: bnonce
  call: '0xcc40ecf7eec22603ab0bdaf4ad09b4669fea6ba4'
  fn: nonce()(uint256)
  is: '10'
  says: the account's batch counter is 10
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcc40ecf7eec22603ab0bdaf4ad09b4669fea6ba4'
  is: '30201128511252'
  says: the account holds 30,201,128,511,252 wei
  for:
  - evidence-2
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcc40ecf7eec22603ab0bdaf4ad09b4669fea6ba4'
  is: '70446'
  says: the account holds 0.070446 USDC
  for:
  - evidence-2
  - what
- id: name
  source: '0x14f223e84baa213f7c5aef47928cbd88ba5318b6'
  file: contracts/DelegateContract.sol
  line: 7
  has: contract EIP7702Batch is EIP712 {
  says: the verified logic is EIP7702Batch
  for:
  - what
- id: caller
  source: '0x14f223e84baa213f7c5aef47928cbd88ba5318b6'
  file: contracts/DelegateContract.sol
  line: 70
  has: if (msg.sender != address(this)) revert UnauthorizedCaller();
  says: execute reverts unless the caller is the account itself
  for:
  - evidence-1
  - what
- id: recover
  source: '0x14f223e84baa213f7c5aef47928cbd88ba5318b6'
  file: contracts/DelegateContract.sol
  lines:
  - 76
  - 77
  has: if (signer != address(this)) revert BadSignature();
  says: execute recovers the signer with ECDSA and requires it to be the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: execsel
  selector: '0x14f223e84baa213f7c5aef47928cbd88ba5318b6'
  fn: execute((address,uint256,bytes)[],uint256,uint256,bytes)
  says: the logic's runtime code holds the execute selector
  for:
  - evidence-1
- id: no1271
  selector: '0x14f223e84baa213f7c5aef47928cbd88ba5318b6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature
  for:
  - notes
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
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-cc40ecf7, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-165, the reader who settled the row (also its author)
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegating to EIP7702Batch logic 0x14f223e8 (that logic''s own row is removed):
    execute runs only on a call from the account itself (line 70) and only when ECDSA recovers the account (lines
    76-77); no ERC-1271. INFORMATIONAL PQ-20 migration notice, impact funds-locked (it holds ETH and USDC). Correction:
    I replaced a sentence about real code and EIP-3607 that no check built with the pattern''s wording. Refuter
    agreed; it notes 2 of the account''s 10 batches ran under an earlier delegate.'
- who: "reader-165"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute (DelegateContract.sol:70,76-77) needs a self-call and a signature recovering the account itself; node reads delegation, batch nonce 10, ETH and USDC as stated"
  claims: "ddff40ab0ab793007a029e21df685a59304f9181ba932e53279505b6d908eb06"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (10 ok, 2 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "477b9b4ba5018c9f87dc6cfb100c31394d012e2e66c4f917d13c0c74d9673381"
related: []
---

## What happens

This account runs EIP7702Batch logic through an EIP-7702 delegation, which keeps working. Batches run only when the account calls itself and the signature recovers its own key. Once the account has real code, its signatures stop counting; it holds ETH and USDC.

## Evidence

- [execute](https://etherscan.io/address/0x14f223e84baa213f7c5aef47928cbd88ba5318b6#code) runs only for a call from the account itself and requires the signature to recover the account's own address.
- The [account](https://etherscan.io/address/0xcc40ecf7eec22603ab0bdaf4ad09b4669fea6ba4) delegates to this logic, has run 10 batches and holds 30,201,128,511,252 wei and 0.070446 USDC.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 146) whose code is the EIP-7702 indicator to the verified EIP7702Batch logic 0x14f2...18b6. execute (DelegateContract.sol, lines 64-102) reverts unless msg.sender is the account itself (line 70), checks the deadline and the batch counter, builds an EIP-712 digest of the calls, recovers it with OpenZeppelin ECDSA.recover and reverts unless the recovered address is the account itself (lines 76-77), then runs the calls. The batch counter reads 10 at the block. No stored key and no ERC-1271 path stand beside it. As a delegation the account's key keeps recovering under EIP-8151. The vouch of the amended text needs the account's own code to write it, and this logic has no code that writes it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the logic has no isValidSignature selector (0x1626ba7e absent) and execute compares the recovered address with the account itself only (lines 76-77).
- Ruled out: unused-implementation: this is the delegating account in use (nonce 146, batch counter 10), not the logic; the logic's own row was removed under the lead's ruling on #3450.
- Ruled out: breaks-by-itself: execute recovers through OpenZeppelin ECDSA.recover with no fixed gas amount, and an EIP-7702 delegation keeps recovering, so nothing breaks with nobody migrating.
- Ruled out: direct-path: as a delegation the account sends its own transactions; as real code EIP-3607 stops that, so no direct path remains.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
