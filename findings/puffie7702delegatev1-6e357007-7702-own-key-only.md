---
id: puffie7702delegatev1-6e357007-7702-own-key-only
format: 2
title: Account's funds lock if it takes its Puffie delegate logic as real code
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
  address: '0x6e357007614ce9f4f203eef6696a9128eb4a55d7'
  name: Puffie7702DelegateV1
  code: verified
  code_url: https://etherscan.io/address/0xa09d0df9bbe050462c1ab6e7c5fd8b39414276d1#code
  copies: 4
  family: '0x658222615ce4a7f39d9c5f13c5ba3e78f5eaa95480af22af7018e9aab19bf623'
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 19
impact: funds-locked
action: Tell holders to keep the EIP-7702 delegation, or move to logic with another key, before taking this logic
  as real code.
evidence_level: source
checks:
- id: deleg
  code: '0x6e357007614ce9f4f203eef6696a9128eb4a55d7'
  is: delegation
  target: '0xa09d0df9bbe050462c1ab6e7c5fd8b39414276d1'
  bytes: 23
  says: the account's code is a 23-byte EIP-7702 delegation to the verified Puffie logic
  for:
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x6e357007614ce9f4f203eef6696a9128eb4a55d7'
  is: 40
  says: 'the account has nonce 40: an EOA in use'
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6e357007614ce9f4f203eef6696a9128eb4a55d7'
  is: '985228503889002'
  says: the account holds 0.000985 ETH
  for:
  - evidence-3
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6e357007614ce9f4f203eef6696a9128eb4a55d7'
  is: '404518'
  says: the account holds 0.404518 USDC
  for:
  - evidence-3
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6e357007614ce9f4f203eef6696a9128eb4a55d7'
  is: '264212'
  says: the account holds 0.264212 USDT
  for:
  - evidence-3
  - whose
- id: name
  source: '0xa09d0df9bbe050462c1ab6e7c5fd8b39414276d1'
  file: src/gas/Puffie7702DelegateV1.sol
  line: 11
  has: contract Puffie7702DelegateV1 {
  says: the verified logic is Puffie7702DelegateV1
  for:
  - name
- id: ownkey
  source: '0xa09d0df9bbe050462c1ab6e7c5fd8b39414276d1'
  file: src/gas/Puffie7702DelegateV1.sol
  line: 133
  has: '!= address(this)) revert InvalidSignature();'
  says: a batch runs only when the recovered address is the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xa09d0df9bbe050462c1ab6e7c5fd8b39414276d1'
  file: src/gas/Puffie7702DelegateV1.sol
  lines:
  - 181
  - 182
  has: signer = ecrecover(digest, v, r, s); if (signer == address(0)) revert InvalidSignature();
  says: the logic reverts when ecrecover returns no address
  for:
  - action
  - evidence-2
  - what
- id: sponsor
  source: '0xa09d0df9bbe050462c1ab6e7c5fd8b39414276d1'
  file: src/gas/Puffie7702DelegateV1.sol
  line: 110
  has: if (msg.sender != sponsor || !puffieSponsorRegistry.isSponsor(sponsor)) revert InvalidSponsor();
  says: a batch is accepted only from a sponsor the registry lists
  for:
  - what
- id: implguard
  source: '0xa09d0df9bbe050462c1ab6e7c5fd8b39414276d1'
  file: src/gas/Puffie7702DelegateV1.sol
  line: 109
  has: if (address(this) == _implementation) revert DirectImplementationCall();
  says: the logic refuses to run at the implementation's own address
  for:
  - notes
- id: no1271
  selector: '0xa09d0df9bbe050462c1ab6e7c5fd8b39414276d1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: btx
  tx: '0x922525b98a8fc0ec93c42d9a2fa9dfe8efe4927aceb3aacf625ebc38c29a2a30'
  to: '0x6e357007614ce9f4f203eef6696a9128eb4a55d7'
  ok: true
  says: a sponsor's transaction to the account succeeded
  for:
  - evidence-3
- id: blog
  logs: '0x6e357007614ce9f4f203eef6696a9128eb4a55d7'
  topic: '0x0181a5646cae550965d98b05e62f0091f938725418ef705e7503207f1b0e4bd2'
  from: 26297289
  to: 26297289
  count: 1
  says: the account logged one BatchExecuted in that block
  for:
  - evidence-3
- id: replay-eip
  replay: '0xcd2e23d6ec75d7b4f54a1c829039d4344b38beb59790d1725b0ac53cea34016b'
  run: eip8151
  ok: true
  says: a batch on another account of this code still succeeds under the change
  for:
  - notes
- id: replay-self
  replay: '0xcd2e23d6ec75d7b4f54a1c829039d4344b38beb59790d1725b0ac53cea34016b'
  run: eip8151_self_real_code
  ok: false
  says: the same batch reverts when that account's code is this logic
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; a 7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with code cannot send transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6e357007, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Puffie7702DelegateV1: a PQ-20 migration notice, kept. The account''s code is a 23-byte EIP-7702 delegation
    to the verified logic; execute accepts a batch only when the recovered address is address(this) (line 133) and
    reverts on a zero recovery (181-182), with no ERC-1271 path and no other value path, so if the account took
    this logic as real code its ETH, USDC and USDT would have no exit (EIP-3607). It holds $2 and ran a relayed
    batch at block 26,297,289. The refuter agreed; the two replay checks are skipped in the study''s published record,
    which the verify_card note records.'
- who: "reader-70"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the account's 23-byte delegation targets logic whose execute accepts a batch only when the recovered address is address(this) (line 133) and reverts on a zero recovery (181-182), with no ERC-1271 path; EIP-3607 then leaves an account with that code no way to send."
  claims: "4868860c2c1fea7b2ecf44ed4357c1c4ee53e096f0f58ce3271de6ce1ebf8cba"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok at the block: the account is an EOA (nonce 40) whose code is a 23-byte EIP-7702 delegation to the verified Puffie logic, which recovers each batch with ecrecover and requires the result to be address(this) itself, reverting on a zero result; a relayed batch succeeded on chain and the ETH, USDC and USDT balances read as claimed."
  claims: "4868860c2c1fea7b2ecf44ed4357c1c4ee53e096f0f58ce3271de6ce1ebf8cba"
related: []
---

## What happens

This account runs Puffie's batch logic by EIP-7702 delegation: a sponsor its registry lists submits a batch, which runs only on the account's own signature. The delegation keeps working; as real code, its key's signatures recover nothing and it could not send transactions, so its funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0xa09d0df9bbe050462c1ab6e7c5fd8b39414276d1#code) recovers each batch signature with ECDSA and accepts it only when the recovered address is the account itself.
- The [recovery](https://etherscan.io/address/0xa09d0df9bbe050462c1ab6e7c5fd8b39414276d1#code) reverts when the precompile answers with no address, so a batch it cannot verify does not run at all.
- The [account](https://etherscan.io/address/0x6e357007614ce9f4f203eef6696a9128eb4a55d7) holds 0.00099 ETH, 0.40 USDC and 0.26 USDT, and [ran a relayed batch](https://etherscan.io/tx/0x922525b98a8fc0ec93c42d9a2fa9dfe8efe4927aceb3aacf625ebc38c29a2a30).

## Reviewer notes

### Mechanism

The address is an EOA (nonce 40) whose code is the 23-byte EIP-7702 delegation indicator to Puffie7702DelegateV1 0xa09d0df9bbe050462c1ab6e7c5fd8b39414276d1 (verified, not a proxy). execute (lines 99-152) refuses to run at the implementation itself (line 109), requires msg.sender to be the sponsor named in the call and listed by puffieSponsorRegistry (line 110), checks the deadline, tx.gasprice and the gas left, and requires the nonce to equal the account's stored executionNonce. It hashes the batch into an EIP-712 digest, recovers it with ecrecover (lines 170-183) and requires the result to be address(this) (line 133); a zero result reverts InvalidSignature (line 182). The rest of the code is two views, a receive and public constants: no stored key, no ERC-1271. As a delegation the account keeps signing under EIP-8151; if this logic were its real code, ecrecover would return nothing for it, line 182 would revert, and EIP-3607 stops an account with code from sending, so its 0.00099 ETH, 0.40 USDC and 0.26 USDT would have no exit.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: erc1271 or a stored key: the logic keeps only a nonce in storage, has no isValidSignature (the selector is absent from the runtime code) and compares the recovery with address(this) alone (line 133).
- Ruled out: direct path: execute is the only function that makes calls; the two views and receive move nothing, and execute takes a listed sponsor as caller plus the account's own signature, so no unsigned path moves the funds.
- Ruled out: breaks-by-itself: ecrecover is called with all gas, and the family's replay of a real batch on another account of this code (0xcd2e23d6ec75d7b4f54a1c829039d4344b38beb59790d1725b0ac53cea34016b) succeeds under EIP-8151 with the delegation in place.
- Ruled out: cannot-be-real-code: execute refuses to run at the implementation itself (line 109), so a fresh deployment of this source cannot use it; but the implementation's runtime code placed at an account passes that test, and the same replay reverts in the run that puts this code at that account.
- Ruled out: unused: a live EOA (nonce 40) holding 0.00099 ETH, 0.40 USDC and 0.26 USDT that ran a relayed batch at block 26,297,289; the dossier counts 4 addresses with this code, of which this one is the richest.
- Ruled out: old card: filed LOW; an own-key notice is INFORMATIONAL and, with no exit but the own key, funds-locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies stay 4, every account on the delegate at block 26,438,999 (#3670), and one card's account that joined later.
