---
id: contract-13018835-7702-own-key-only
format: 2
title: Account's own signatures stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x1301883568f3c49d5ca3e92f9480fa057bf89baf'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xd2b71fcf23e5e99e0a7a4f52f276ef9b9adadc28#code
  proxy_of: null
  copies: 16
  family: '0x2491d22db28e65ffd60fdf47c077a8759adc795fd95090d464b28c2149f5a0c4'
  upgradeable: null
  admin: null
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x1301883568f3c49d5ca3e92f9480fa057bf89baf'
  is: delegation
  target: '0xd2b71fcf23e5e99e0a7a4f52f276ef9b9adadc28'
  says: the account's code is an EIP-7702 delegation to 0xd2b71fcf
  for:
  - what
  - justification
  - evidence-2
- id: nonce
  nonce: '0x1301883568f3c49d5ca3e92f9480fa057bf89baf'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1301883568f3c49d5ca3e92f9480fa057bf89baf'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-2
- id: cmp
  bytecode: '0xd2b71fcf23e5e99e0a7a4f52f276ef9b9adadc28'
  has: fa156101f2575f516001600160a01b0316301490565b
  says: the recovered address is masked and compared with ADDRESS
  for:
  - what
  - evidence-1
  - justification
  - action
  - notes
- id: sel-1271
  selector: '0xd2b71fcf23e5e99e0a7a4f52f276ef9b9adadc28'
  fn: isValidSignature(bytes32,bytes)
  says: the delegate answers ERC-1271 for the account
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
sources:
- who: skylenet:T-01a25beb-24ce-715d-b647-980772a81fba (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegate recovers the hash argument directly (no wrap) and requires the signer to be address(this); decompile plus live probe of a dummy signature settle the open question. Claims match checks."
  claims: "c04f440c100d9df9130ced725e4595d976760350651c6065b61c8d8dc7fa4e36"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. That code recovers a signature and accepts it only from the account's own address. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0xd2b71fcf23e5e99e0a7a4f52f276ef9b9adadc28#code) recovers a signature and returns whether the signer equals the account's own address.
- The [account](https://etherscan.io/address/0x1301883568f3c49d5ca3e92f9480fa057bf89baf) delegates to this code, has nonce 1 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xd2b71fcf23e5e99e0a7a4f52f276ef9b9adadc28 (unverified). An ERC-4337 account (validateUserOp, isValidSignature, ENTRY_POINT). Its signature helper recovers the signer (precompile at 0x94e) and returns signer == ADDRESS; there is no stored key. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 1 new accounts delegating to 0xd2b71fcf23e5e99e0a7a4f52f276ef9b9adadc28; type-4 authorizations since 2026-10-20 show 3 accounts delegating to it at the block, and this one holds the most.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas.
- 2026-12-10: decompiled the delegate (heimdall). isValidSignature recovers the hash argument directly with the 65-byte signature, no ERC-191 prefix and no EIP-712 domain wrap, and returns the magic value only when the recovered signer is address(this); a 65-byte dummy signature returns 0xffffffff rather than reverting. The earlier probe's non-magic return came from presenting the EIP-7702 authorization digest, which this helper never hashes itself. (task #849)

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode (task #557, row 49 of the post-snapshot proxy rows of #524).
- 2026-12-10: confirmed on a second reading; the open question was answered by decompiling the delegate and probing isValidSignature (task #849).
- 2026-12-24: copies 1 -> 16, every account on the delegate at block 26,668,129 (#3670).
