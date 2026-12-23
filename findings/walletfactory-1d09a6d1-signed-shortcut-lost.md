---
id: walletfactory-1d09a6d1-signed-shortcut-lost
format: 2
title: Argent wallet refunds fail for owners whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a wallet owner moves to real code first; the wallet can still be created without the
  refund.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d09a6d1c45d1a9eb8cb8a8354bcd78e225f06d3'
  name: WalletFactory
  project: argent
  code: verified
  code_url: https://etherscan.io/address/0x1d09a6d1c45d1a9eb8cb8a8354bcd78e225f06d3#code
  copies: 1
  admin: '0xa5c603e1c27a96171487aea0649b01c56248d2e8'
value:
  usd: 2
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Create wallets for owners whose accounts have real code without a refund signature; that path skips the
  check.
evidence_level: source
checks:
- id: src-mgr
  source: '0x1d09a6d1c45d1a9eb8cb8a8354bcd78e225f06d3'
  file: /Users/Elena/Source/argent-contracts/contracts/infrastructure/WalletFactory.sol
  lines:
  - 80
  - 92
  has: onlyManager
  says: createCounterfactualWallet can be sent only by a manager
  for:
  - what
- id: src-mod
  source: '0x1d09a6d1c45d1a9eb8cb8a8354bcd78e225f06d3'
  file: /Users/Elena/Source/argent-contracts/contracts/infrastructure/base/Managed.sol
  line: 35
  has: 'require(managers[msg.sender] == true, "M: Must be manager");'
  says: onlyManager requires the sender to be in the managers mapping
  for:
  - what
- id: src-if
  source: '0x1d09a6d1c45d1a9eb8cb8a8354bcd78e225f06d3'
  file: /Users/Elena/Source/argent-contracts/contracts/infrastructure/WalletFactory.sol
  line: 99
  has: if (_refundAmount > 0 && _ownerSignature.length == 65) {
  says: the signature is checked only when a refund is asked for; otherwise the wallet is created without it
  for:
  - action
  - justification
  - what
- id: src-eq
  source: '0x1d09a6d1c45d1a9eb8cb8a8354bcd78e225f06d3'
  file: /Users/Elena/Source/argent-contracts/contracts/infrastructure/WalletFactory.sol
  lines:
  - 248
  - 249
  has: if (signer == _owner) {
  says: the recovered signer is compared with the owner named in the call
  for:
  - evidence-1
  - what
- id: src-pay
  source: '0x1d09a6d1c45d1a9eb8cb8a8354bcd78e225f06d3'
  file: /Users/Elena/Source/argent-contracts/contracts/infrastructure/WalletFactory.sol
  line: 251
  has: invokeWallet(_wallet, refundAddress, _refundAmount, "");
  says: on a match the new wallet pays the refund to refundAddress
  for:
  - evidence-1
  - what
- id: src-zero
  source: '0x1d09a6d1c45d1a9eb8cb8a8354bcd78e225f06d3'
  file: /Users/Elena/Source/argent-contracts/contracts/modules/common/Utils.sol
  line: 47
  has: 'require(recoveredAddress != address(0), "Utils: ecrecover returned 0");'
  says: an empty recovery reverts the call
  for:
  - evidence-1
  - justification
  - what
- id: argent
  source: '0x1d09a6d1c45d1a9eb8cb8a8354bcd78e225f06d3'
  file: /Users/Elena/Source/argent-contracts/contracts/infrastructure/WalletFactory.sol
  line: 1
  has: Argent Labs Ltd.
  says: the verified source is Argent's
  for:
  - project
  - what
- id: refund-addr
  call: '0x1d09a6d1c45d1a9eb8cb8a8354bcd78e225f06d3'
  fn: refundAddress()(address)
  args: []
  is: '0x482579F93dC13e6B434E38b5a0447ca543D88A46'
  says: the refund address is set
  for:
  - what
- id: mgr-live
  call: '0x1d09a6d1c45d1a9eb8cb8a8354bcd78e225f06d3'
  fn: managers(address)(bool)
  args:
  - '0xf7F8bbb310df9Cf0A99B2121C27A9f891507FEdb'
  is: true
  says: the sender of the last creation is a manager at the block
  for:
  - action
  - evidence-2
  - what
- id: last-tx
  tx: '0xdcdb4b3f1e75c3a9018196907b7fc48c1d09fde67694caf5f25c46627cb0b7f5'
  to: '0x1d09a6d1c45d1a9eb8cb8a8354bcd78e225f06d3'
  ok: true
  says: the last wallet creation succeeded
  for:
  - evidence-2
  - justification
- id: last-log
  logs: '0x1d09a6d1c45d1a9eb8cb8a8354bcd78e225f06d3'
  topic: '0xacd43e061b8ee386537b57919358cfa44933c4e47ccd4b2e1916e54133cec748'
  from: 23430362
  to: 23430362
  count: 1
  has: '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: WalletCreated of the last creation has a zero refund token and amount
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonce-now
  nonce: '0x1d09a6d1c45d1a9eb8cb8a8354bcd78e225f06d3'
  is: 2661
  says: the factory has created 2,660 wallets by the block
  for:
  - evidence-2
- id: nonce-before
  nonce: '0x1d09a6d1c45d1a9eb8cb8a8354bcd78e225f06d3'
  is: 2660
  at: 23430361
  says: the last creation is the one at block 23,430,362
  for:
  - evidence-2
- id: steth
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1d09a6d1c45d1a9eb8cb8a8354bcd78e225f06d3'
  is: 1097669235469114
  says: the factory holds about 0.0011 stETH
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1d09a6d1, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-182, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Argent WalletFactory: manager-only wallet creation checks the owner''s ECDSA signature only when
    a refund is requested (line 99); the same wallet can be created without a refund (the last creation, 2025-09-24,
    asked none), so it is signed-shortcut-lost (PQ-19), not entry-by-own-signature-only. INFORMATIONAL migration
    notice with unfixed: third-party: the refund recipient loses while the signer does not, and only a manager sends
    the call. Candidate: whose the ~0.0011 stETH held is (no function moves it) is an open question. Refuter agrees;
    no corrections.'
- who: "reader-182"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. Argent WalletFactory: manager-only wallet creation checks the owner's ECDSA signature only when a refund is requested (line 99); the same wallet can be created without a refund (the last creation, 2025-09-24, asked none), so it is signed-shortcut-lost (PQ-19), not entry-by-own-signature-only. INFORMATIONAL migration notice with unfixed: third-party: the refund recipient loses while the signer does not, and only a manager sends the call. Candidate: whose the ~0.0011 stETH held is (no function moves it) is an open question. Refuter agrees; no corrections."
  claims: "53f3cf476b585e68cb6ee69ebf02e168f692634ec6d3abc5146d9f5795562f7a"
related: []
---

## What happens

Argent's wallet factory lets a manager create a wallet that pays a refund if its owner signs it. If the owner's account has real code, that call reverts; the wallet can still be created without a refund. Only a manager sends it, so the owner, who would vouch, is not who loses the refund.

## Evidence

- [validateAndRefund](https://etherscan.io/address/0x1d09a6d1c45d1a9eb8cb8a8354bcd78e225f06d3#code) reverts on an empty recovery and pays the refund only when it equals the owner named in the call.
- [The last wallet creation](https://etherscan.io/tx/0xdcdb4b3f1e75c3a9018196907b7fc48c1d09fde67694caf5f25c46627cb0b7f5), in September 2025, was sent by a manager with no refund.

## Reviewer notes

### Mechanism

createCounterfactualWallet (WalletFactory.sol, lines 80-109) is onlyManager (Managed.sol line 35). It deploys the wallet by CREATE2, configures it, and only when _refundAmount > 0 and the signature is 65 bytes (line 99) calls validateAndRefund (lines 235-260). That recovers the signer of keccak(refundAmount, refundToken) through Utils.recoverSigner, which requires a non-zero result (Utils.sol line 47), and pays refundAddress from the new wallet when the signer equals _owner (lines 249-251). A different non-zero signer just skips the refund. Under EIP-8151 an owner with real code recovers to zero, so the whole creation with a refund reverts; the same call with a zero refund or no signature creates the same wallet, since the salt (line 210) does not include the refund. The owner's account is never called by this path, and only a manager sends it, so a vouch needs the owner's code to run first in the manager's transaction; the party that loses is the refund recipient, not the signer. At the block the factory's nonce is 2,661 and it last created a wallet at block 23,430,362 (2025-09-24), with no refund; that sender is still a manager.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: entry only by the owner's signature (the row's old root issue): the same wallet is created without any signature when the refund is zero or the signature is not 65 bytes (line 99), as the last creation shows, so this is a lost signed shortcut.
- Ruled out: an ERC-1271 or code-size path for an owner with code: validateAndRefund has none (lines 235-260).
- Ruled out: a signature checked later after another party acted on it: the signature is checked in the same call that uses it, and a revert undoes the creation.
- Ruled out: something that fails with nobody migrating: recoverSigner forwards all gas to the precompile, and no real transaction was replayed for this row.
- Ruled out: a sweep of what the factory holds: its verified code has no function that moves ETH or tokens out of the factory itself; invokeWallet calls only the new wallet.

### Questions

- Whose is the 0.0011 stETH this factory holds at the block? Its verified code has no function that moves tokens out, and nothing read here shows who sent it.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
