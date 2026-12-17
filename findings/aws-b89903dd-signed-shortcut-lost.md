---
id: aws-b89903dd-signed-shortcut-lost
format: 2
title: AurusSILVER holders whose accounts take real code lose relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when a holder moves its account to real code; direct transfers and approvals stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb89903dde3899f0280b99913168ee833a7896b93'
  name: AWS
  code: verified
  code_url: https://etherscan.io/address/0xb89903dde3899f0280b99913168ee833a7896b93#code
  copies: 1
  upgradeable: 'no'
  admin: '0x795b8dc0c4722061abbff6b780a7d76feb2219ba'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that relayed feeless transfers stop once their account takes real code; direct transfer and
  approve keep working.
evidence_level: source
checks:
- id: name
  call: '0xb89903dde3899f0280b99913168ee833a7896b93'
  fn: name()(string)
  is: AurusSILVER
  says: the token's name is AurusSILVER
  for:
  - what
- id: recover
  source: '0xb89903dde3899f0280b99913168ee833a7896b93'
  file: AWS.sol
  line: 1062
  has: msgSender = ECRecovery.recover(hash, sig);
  says: the relayed call recovers the signer of the hash with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xb89903dde3899f0280b99913168ee833a7896b93'
  file: AWS.sol
  line: 990
  has: return ecrecover(hash, v, r, s);
  says: recover calls the ecrecover precompile
  for:
  - notes
- id: match
  source: '0xb89903dde3899f0280b99913168ee833a7896b93'
  file: AWS.sol
  line: 1063
  has: 'require(msgSender == sender, "Feeless: Unexpected sender");'
  says: the recovered address must equal the sender named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: feeless-transfer
  source: '0xb89903dde3899f0280b99913168ee833a7896b93'
  file: AWS.sol
  lines:
  - 1228
  - 1229
  has: _transfer(msgSender, account, value);
  says: transferFeeless moves the signer's tokens
  for:
  - what
- id: feeless-approve
  source: '0xb89903dde3899f0280b99913168ee833a7896b93'
  file: AWS.sol
  lines:
  - 1236
  - 1237
  has: _approve(msgSender, spender, value);
  says: approveFeeless approves for the signer
  for:
  - what
- id: transfer
  source: '0xb89903dde3899f0280b99913168ee833a7896b93'
  file: AWS.sol
  lines:
  - 833
  - 834
  has: function transfer(address to, uint256 value) public whenNotPaused returns (bool) {
  says: transfer acts for the caller without a signature, when not paused
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0xb89903dde3899f0280b99913168ee833a7896b93'
  file: AWS.sol
  lines:
  - 841
  - 842
  has: function approve(address spender, uint256 value) public whenNotPaused returns (bool) {
  says: approve acts for the caller without a signature, when not paused
  for:
  - action
  - what
- id: paused
  call: '0xb89903dde3899f0280b99913168ee833a7896b93'
  fn: paused()(bool)
  is: true
  says: the token is paused at the block
  for:
  - what
- id: paused-transfer
  call: '0xb89903dde3899f0280b99913168ee833a7896b93'
  fn: transferFeeless(address,uint256)()
  args:
  - '0x795b8dc0c4722061abbff6b780a7d76feb2219ba'
  - 1
  from: '0x795b8dc0c4722061abbff6b780a7d76feb2219ba'
  reverts_with: 'Pausable: paused'
  says: a feeless transfer reverts on the pause at the block
  for:
  - what
- id: unpause
  call: '0xb89903dde3899f0280b99913168ee833a7896b93'
  data: '0x3f4ba83a'
  from: '0x795b8dc0c4722061abbff6b780a7d76feb2219ba'
  is: 0x
  says: unpause() called by the owner succeeds at the block
  for:
  - what
- id: owner
  call: '0xb89903dde3899f0280b99913168ee833a7896b93'
  fn: owner()(address)
  is: '0x795b8dc0c4722061abbff6b780a7d76feb2219ba'
  says: the owner at the block
  for:
  - what
- id: owner-pauser
  call: '0xb89903dde3899f0280b99913168ee833a7896b93'
  fn: isPauser(address)(bool)
  args:
  - '0x795b8dc0c4722061abbff6b780a7d76feb2219ba'
  is: true
  says: the owner holds the pauser role
  for:
  - what
- id: owner-live
  nonce: '0x795b8dc0c4722061abbff6b780a7d76feb2219ba'
  is: 671
  says: the owner account has sent 671 transactions
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb89903dde3899f0280b99913168ee833a7896b93'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: self-balance
  call: '0xb89903dde3899f0280b99913168ee833a7896b93'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb89903dde3899f0280b99913168ee833a7896b93'
  is: 0
  says: the contract holds none of its own token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-b89903dd, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "27d730dd4cd44f7729095e050c98d9b1444dbfa3f1c0471aa12fa54c6ed4631a"
related: []
---

## What happens

The AurusSILVER token lets a relayer send a holder's ECDSA-signed transfer or approval; the holder can also call transfer or approve directly. A holder whose account takes real code loses the relayed path; an EIP-7702 delegation keeps working. The token is paused; its owner can unpause it.

## Evidence

- [performFeelessTransaction](https://etherscan.io/address/0xb89903dde3899f0280b99913168ee833a7896b93#code) recovers the signer with ECDSA and requires it to equal the named sender.
- [transfer](https://etherscan.io/address/0xb89903dde3899f0280b99913168ee833a7896b93#code) moves the caller's own tokens without a signature, when the token is not paused.

## Reviewer notes

### Mechanism

performFeelessTransaction (lines 1052-1069) requires the target to be this contract, hashes target, data and nonce with the eth_sign prefix, recovers the signer with ECRecovery.recover (ecrecover, line 990), requires it to equal the sender argument (line 1063), checks and bumps the sender's nonce, and calls this contract with the data while msgSender holds the signer. transferFeeless (line 1228) and approveFeeless (line 1236) act for msgSender; both carry whenNotPaused. Under EIP-8151 a signer with real code recovers nothing, recover gives no address equal to the sender, and the call reverts. transfer and approve (lines 833-843) act for msg.sender, also behind whenNotPaused, and stay open to any account. At the block paused() is true, so both paths revert with 'Pausable: paused'; the owner 0x795b8dc0c4722061abbff6b780a7d76feb2219ba is a pauser, an account without code with 671 transactions, and an unpause call from it succeeds. The contract holds no ETH and none of its own token. Guards on the signed path: target check, sender match, nonce, whenNotPaused (fails at the block), the blacklist level 3 in _transfer, and the fee manager call (feeManager is the zero address at the block).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: performFeelessTransaction has none (lines 1052-1069); recover only calls ecrecover.
- Ruled out: a fixed gas amount: recover uses Solidity's ecrecover, which forwards all gas (line 990).
- Ruled out: a closed path: the pause is liftable; the owner holds the pauser role and an unpause call from it succeeds at the block.
- Ruled out: funds held here: the address holds 0 ETH and 0 of its own token at the block; holders' balances are in the token's ledger. Whose balances they are is not settled, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
