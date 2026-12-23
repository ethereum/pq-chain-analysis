---
id: trx-50327c6c-signed-shortcut-lost
format: 2
title: TRON token meta-transactions stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still transfer and approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x50327c6c5a14dcade707abad2e27eb517df87ab5'
  name: TRX
  code: verified
  code_url: https://etherscan.io/address/0x50327c6c5a14dcade707abad2e27eb517df87ab5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 464
  basis: held
activity: {}
impact: liveness
action: Tell TRON holders whose accounts will take real code to transfer and approve directly; an EIP-7702 delegation
  keeps meta-transactions.
evidence_level: source
checks:
- id: name
  call: '0x50327c6c5a14dcade707abad2e27eb517df87ab5'
  fn: name()(string)
  is: TRON
  says: the token's name is TRON
  for:
  - what
- id: symbol
  call: '0x50327c6c5a14dcade707abad2e27eb517df87ab5'
  fn: symbol()(string)
  is: TRX
  says: the token's symbol is TRX
  for:
  - what
- id: verify
  source: '0x50327c6c5a14dcade707abad2e27eb517df87ab5'
  file: TRX.sol
  lines:
  - 833
  - 841
  has: ecrecover(
  says: verify requires a non-zero user and that ecrecover returns it, and asks nothing else
  for:
  - evidence-1
  - justification
  - what
- id: named
  source: '0x50327c6c5a14dcade707abad2e27eb517df87ab5'
  file: TRX.sol
  lines:
  - 783
  - 786
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the recovered address must be the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x50327c6c5a14dcade707abad2e27eb517df87ab5'
  file: TRX.sol
  lines:
  - 798
  - 800
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relayed call runs the holder's chosen function on the token with the holder's address appended
  for:
  - evidence-1
  - what
- id: sender
  source: '0x50327c6c5a14dcade707abad2e27eb517df87ab5'
  file: TRX.sol
  line: 1646
  has: return ContextMixin.msgSender();
  says: the token takes the appended holder as the caller on a relayed call, else the real caller
  for:
  - what
- id: transfer-src
  source: '0x50327c6c5a14dcade707abad2e27eb517df87ab5'
  file: TRX.sol
  line: 441
  has: _transfer(_msgSender(), recipient, amount);
  says: transfer moves the caller's own coins with no signature
  for:
  - justification
  - what
- id: approve-src
  source: '0x50327c6c5a14dcade707abad2e27eb517df87ab5'
  file: TRX.sol
  line: 460
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - justification
  - what
- id: direct
  call: '0x50327c6c5a14dcade707abad2e27eb517df87ab5'
  data: '0xa9059cbb00000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3e8b2c6610f38d9c7c7d90b2f65a4edf6b3f96da'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a holder moves its own coins by a direct call with no signature
  for:
  - action
  - justification
  - what
- id: meta-ok
  call: '0x50327c6c5a14dcade707abad2e27eb517df87ab5'
  data: '0x0c53c51c0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000a0d47644539acec3da5e3ecf5fe8863c628a9c97e8b71e9ea9167a6f4f83c03c321d1e5903e9f4d3212b64f6f35a3860248a63fa98fbd055760fc9cc2dddda1ef4000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044095ea7b30000000000000000000000000000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001'
  says: a relayed approve whose meta-transaction the named holder signed with its ECDSA key succeeds
  for:
  - what
- id: meta-wrong
  call: '0x50327c6c5a14dcade707abad2e27eb517df87ab5'
  data: '0x0c53c51c0000000000000000000000003e8b2c6610f38d9c7c7d90b2f65a4edf6b3f96da00000000000000000000000000000000000000000000000000000000000000a0d47644539acec3da5e3ecf5fe8863c628a9c97e8b71e9ea9167a6f4f83c03c321d1e5903e9f4d3212b64f6f35a3860248a63fa98fbd055760fc9cc2dddda1ef4000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044095ea7b30000000000000000000000000000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Signer and signature do not match
  says: the same signature naming another holder reverts
  for:
  - evidence-1
  - what
- id: meta-tx
  tx: '0x9c841ccdfb797b6befcea5950709627c3d418e1e150bfad9a6d413c74447d6a6'
  to: '0x00000000000000cf9e3c5a26621af382fa17f24f'
  ok: true
  says: the 2026-11-17 swap transaction, sent to the relaying contract, succeeded
  for:
  - evidence-2
  - what
- id: meta-log
  logs: '0x50327c6c5a14dcade707abad2e27eb517df87ab5'
  topic: '0x5845892132946850460bff5a0083f71031bc5bf9aadcd40f1de79423eac9b10b'
  from: 26437025
  to: 26437025
  has: 1d961488989276498908a1903f667eb67db7925c
  says: the token emitted MetaTransactionExecuted for holder 0x1d961488 at block 26,437,025
  for:
  - evidence-2
  - what
- id: direct-tx
  tx: '0x37d4df018b12b07e89115530f1376ca4375d0d568e93f5adab03da668f364e58'
  to: '0x50327c6c5a14dcade707abad2e27eb517df87ab5'
  ok: true
  says: a holder called transfer on the token directly on 2026-11-18
  for:
  - evidence-3
- id: direct-log
  logs: '0x50327c6c5a14dcade707abad2e27eb517df87ab5'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x00000000000000000000000066ceeb831af028fcf20ff63cb6242964d2fb8531'
  - '0x0000000000000000000000003e8b2c6610f38d9c7c7d90b2f65a4edf6b3f96da'
  from: 26438393
  to: 26438393
  count: 1
  says: that direct transfer moved TRX from 0x66ceeb83 to 0x3e8b2c66 at block 26,438,393
  for:
  - evidence-3
- id: direct-code
  code: '0x66ceeb831af028fcf20ff63cb6242964d2fb8531'
  is: empty
  says: the sender is a plain account
  for:
  - evidence-3
- id: no-1271
  bytecode: '0x50327c6c5a14dcade707abad2e27eb517df87ab5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x50327c6c5a14dcade707abad2e27eb517df87ab5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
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
- who: r-50327c6c, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (TRX token, the CryptoTabCoin family''s richest): executeMetaTransaction
    requires the holder''s ECDSA signature (no ERC-1271), in real relayed use, beside direct transfer and approve;
    whose unset (tokens stuck at the token address). INFORMATIONAL PQ-19, liveness. Refuter agreed with no objection.'
related: []
---

## What happens

The TRON (TRX) token lets a relayer run transfers and approvals for a holder on that holder's ECDSA signature; a relayed swap used it on 2026-11-17. A holder whose account takes real code loses only that signed path and can still call transfer and approve; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x50327c6c5a14dcade707abad2e27eb517df87ab5#code) requires ecrecover to return the named holder, with no ERC-1271 branch, then calls the token as that holder.
- A [relayed approval](https://etherscan.io/tx/0x9c841ccdfb797b6befcea5950709627c3d418e1e150bfad9a6d413c74447d6a6) signed by a holder, run inside a swap on 2026-11-17.
- A holder [sent TRX directly](https://etherscan.io/tx/0x37d4df018b12b07e89115530f1376ca4375d0d568e93f5adab03da668f364e58) with transfer on 2026-11-18, without a signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (TRX.sol, lines 770-804) builds an EIP-712 digest over the holder's relay nonce, the holder's address and the call data; verify (lines 826-842) requires a non-zero userAddress and that ecrecover of the digest equals it. There is no ERC-1271 branch and neither isValidSignature selector is in the code. On success it bumps the nonce and calls the token itself with userAddress appended (lines 798-800); ContextMixin.msgSender (lines 850-869) reads that address back when the caller is the token, and _msgSender (lines 1640-1647) uses it. transfer, approve, transferFrom, increaseAllowance and decreaseAllowance take the caller from _msgSender, so each is open by a direct call from the holder. mint is limited to PREDICATE_ROLE, held only by the Polygon bridge predicate 0x9277a463...2433 (a contract, which cannot sign); DEFAULT_ADMIN_ROLE has no member. ecrecover is the Solidity builtin with no fixed gas amount (all but 1/64 is forwarded). Under EIP-8151 a holder whose account has real code no longer recovers, so only the relayed path stops; an EIP-7702 delegation still recovers. A meta-transaction signed with a test key (private key 1) calling approve(0x1234, 0) succeeds at the block from a plain caller; the same signature naming another holder reverts with 'Signer and signature do not match'.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-first route for holders with code: verify compares ecrecover's result with userAddress only (lines 834-841); neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: no direct path: transfer and approve take the caller through _msgSender; a plain holder's transfer returns true at the block, and a holder sent a direct transfer on 2026-11-18.
- Ruled out: a break with nobody migrating: ecrecover gets no fixed gas amount. The family's replay of the 2026-11-17 relayed approval (listed in the dossier of the copy 0xb95e2384...dd1f) succeeds under EIP-8151 alone, as it does today.
- Ruled out: a signature another party already relies on: a relayed call is checked in the same call that uses it, and the holder can cancel a pending one by spending its nonce or moving its coins directly.
- Ruled out: an unused address: 53 Transfer logs in blocks 26,437,000-26,438,999, and a MetaTransactionExecuted log for holder 0x1d961488...925c at block 26,437,025.
- Ruled out: the $464 the token's own address holds: tokens sent to the token contract, which no function moves; EIP-8151 does not change that, and whose loss they were is not shown, so whose is left unset.
- Ruled out: the family: 22 addresses share this code; this is the family's richest address. The copy CryptoTabCoin 0xb95e2384...dd1f was removed in this review as unused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
