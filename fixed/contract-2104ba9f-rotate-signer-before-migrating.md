---
id: contract-2104ba9f-rotate-signer-before-migrating
format: 2
title: Wallet admins must add a new admin key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until an admin key moves to real code; an admin can first add a replacement admin directly.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2104ba9ff91548e601d269058637112a04d731e5'
  code: bytecode
  code_url: https://etherscan.io/address/0x2104ba9ff91548e601d269058637112a04d731e5#code
  proxy_of: '0x8853bcf112054a7d675fb130c1fef66bb302364e'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf7f787e72167f6b69a95e5d9627b788166fcae26'
value:
  usd: 1
  basis: held
activity: {}
impact: liveness
action: Add a replacement admin with addWhitelistAdmin before an admin's account moves to real code, then renounce
  the old key.
evidence_level: bytecode
checks:
- id: slot-impl
  storage: '0x2104ba9ff91548e601d269058637112a04d731e5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x8853bcf112054a7d675fb130c1fef66bb302364e'
  says: the EIP-1967 implementation slot points to 0x8853bcf1
  for:
  - proxy_of
- id: slot-admin
  storage: '0x2104ba9ff91548e601d269058637112a04d731e5'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0xf7f787e72167f6b69a95e5d9627b788166fcae26'
  says: the EIP-1967 admin slot holds the ProxyAdmin 0xf7f787e7
  for:
  - admin
  - upgradeable
- id: pa-owner
  call: '0xf7f787e72167f6b69a95e5d9627b788166fcae26'
  fn: owner()(address)
  is: '0x259f872a24bcc095ba1d9798b9c2c52423ca9bcf'
  says: the ProxyAdmin is owned by 0x259f872a
  for:
  - upgradeable
- id: pa-owner-eoa
  nonce: '0x259f872a24bcc095ba1d9798b9c2c52423ca9bcf'
  min: 1
  says: the ProxyAdmin's owner is an account that has sent transactions
  for:
  - upgradeable
- id: pa-owner-code
  code: '0x259f872a24bcc095ba1d9798b9c2c52423ca9bcf'
  is: empty
  says: the ProxyAdmin's owner is a key with no code, which can sign an upgrade
  for:
  - upgradeable
- id: sel-issue
  selector: '0x8853bcf112054a7d675fb130c1fef66bb302364e'
  fn: issueRebalancingSetFromERC20(address,uint256,address,uint256,(address,uint256,uint8[],address[],uint256[],address[],uint256[]),bytes,uint256,bytes)
  says: the code has the signed issue entry point
  for:
  - what
- id: sel-redeem
  selector: '0x8853bcf112054a7d675fb130c1fef66bb302364e'
  fn: redeemRebalancingSetIntoERC20(address,uint256,address,(address,uint256,uint8[],address[],uint256[],address[],uint256[]),bytes,address,uint256,bytes)
  says: the code has the signed redeem entry point
  for:
  - what
- id: prefix
  bytecode: '0x8853bcf112054a7d675fb130c1fef66bb302364e'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code builds the Ethereum signed-message hash it recovers from
  for:
  - evidence-1
  - what
- id: notadmin-msg
  bytecode: '0x8853bcf112054a7d675fb130c1fef66bb302364e'
  has: 7369676e6572206973206e6f7420616e2061646d696e
  says: the code holds the revert text "signer is not an admin"
  for:
  - evidence-1
  - what
- id: notadmin
  call: '0x2104ba9ff91548e601d269058637112a04d731e5'
  data: '0xdb624af0000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041581e4fe1ff0f14a6d3922499a45d428e2a7ce442ab1e9348692def08af1f8d363bb8905e35a45863d2d38bfa4bc91ac1f18c34b78b13f8c23a6a719d76af59e91b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: signer is not an admin
  says: a valid ECDSA signature from a key that is not an admin is recovered and refused with "signer is not an
    admin"
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x8853bcf112054a7d675fb130c1fef66bb302364e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271-legacy
  selector: '0x8853bcf112054a7d675fb130c1fef66bb302364e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - what
- id: tx-create
  tx: '0x61ae90783a161101e914fa4a00c3e8df4f2854dff01de0df419119d6efcd10d7'
  ok: true
  says: the transaction that created and initialized the proxy succeeded
  for:
  - evidence-2
- id: log-admin
  logs: '0x2104ba9ff91548e601d269058637112a04d731e5'
  topic: '0x22380c05984257a1cb900161c713dd71d39e74820f1aea43bd3f1bdd20961299'
  from: 10563102
  to: 10563102
  count: 1
  has: c2012999a6639b772d9f92454b524379fffe1cf6
  says: at creation the proxy emitted WhitelistAdminAdded for 0xc2012999
  for:
  - evidence-2
- id: isadmin
  call: '0x2104ba9ff91548e601d269058637112a04d731e5'
  fn: isWhitelistAdmin(address)(bool)
  args:
  - '0xc2012999a6639b772d9f92454b524379fffe1cf6'
  is: true
  says: 0xc2012999 holds the admin role at the block
  for:
  - evidence-2
- id: addadmin
  call: '0x2104ba9ff91548e601d269058637112a04d731e5'
  data: '0x7362d9c8000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xc2012999a6639b772d9f92454b524379fffe1cf6'
  is: 0x
  says: the admin can add another admin directly with addWhitelistAdmin
  for:
  - action
  - justification
- id: addadmin-other
  call: '0x2104ba9ff91548e601d269058637112a04d731e5'
  data: '0x7362d9c8000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: caller does not have the WhitelistAdmin role
  says: an account without the admin role cannot add one
  for:
  - justification
- id: renounce
  call: '0x2104ba9ff91548e601d269058637112a04d731e5'
  data: '0x4c5a628c'
  from: '0xc2012999a6639b772d9f92454b524379fffe1cf6'
  is: 0x
  says: the admin can renounce its own role
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r46-2104ba9f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Wallet proxy (copy in use of 0x1856b007''s code, unverified): issue and redeem need a whitelist
    admin''s ECDSA signature, no unsigned twin, no ERC-1271; an admin can add a replacement directly. PQ-17 migration
    notice, INFORMATIONAL; candidate. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode issue and redeem revert 'signer is not an admin' without an admin signature; addWhitelistAdmin direct; no 1271"
  claims: "ee3c27bce5cc6fa5fd48cac90055006a3288eead870afa7f37e741ff178b8f9e"
related: []
---

## What happens

This proxy wallet issues and redeems rebalancing sets with its tokens when a whitelist admin signs the order with ECDSA. An admin whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- The [wallet's code](https://etherscan.io/address/0x8853bcf112054a7d675fb130c1fef66bb302364e#code) recovers each signer with ECDSA and reverts with "signer is not an admin" unless it holds the admin role.
- The [creation transaction](https://etherscan.io/tx/0x61ae90783a161101e914fa4a00c3e8df4f2854dff01de0df419119d6efcd10d7) made 0xc2012999a6639b772d9f92454b524379fffe1cf6 an admin, and it still is one.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code at 0x8853bcf1. Four entry points take an ECDSA signature: addSignedWhitelisted and addSignedWhitelistAdmin (hash of the function name, the account and the wallet, with the Ethereum signed-message prefix), and the two signed trade entries issueRebalancingSetFromERC20 and redeemRebalancingSetIntoERC20 (with a nonce kept in a replay map). Each recovers the signer with the precompile, forwarding all gas, reverts with "Invalid signature" when it gets address zero and with "signer is not an admin" unless the signer holds the whitelist admin role, a stored role map. A trade then spends the wallet's own token balance through the issuance module. An admin can add another admin directly (addWhitelistAdmin) or by signature, and can renounce its role, so the trusted key set can be rotated. The proxy itself is upgradeable through a ProxyAdmin whose owner is an EOA.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for an admin with code: neither isValidSignature(bytes32,bytes) nor the legacy isValidSignature(bytes,bytes) selector is in the code.
- Ruled out: A fixed gas amount: the recovery's STATICCALL forwards GAS, so the repricing alone breaks nothing.
- Ruled out: A direct path for the trades: the only trade selectors this contract dispatches are the two signed ones; issueRebalancingSetWithERC20, redeemRebalancingSetIntoERC20(...,bool), issueRebalancingSet and redeemRebalancingSet appear only as outgoing calls to the issuance module. Adding whitelist entries or admins does have a direct path (addWhitelisted and addWhitelistAdmin succeed from the admin and revert for others).
- Ruled out: Not in use: this proxy was initialized at creation with an admin who still holds the role. The byte-identical implementation at 0x1856b007 was settled as not affected because it was never initialized; this proxy runs a different implementation address with the same code.

### Questions

- Which accounts hold the whitelist admin role at block 26,438,999? Only the admin added at creation is checked; the WhitelistAdminAdded and WhitelistAdminRemoved logs of this proxy from block 10,563,102 need a reader.
- Who runs this wallet, and is it still used? No verified source or team page names it, and its recent transactions were not read.
- Whose money do the wallet's tokens represent? Withdrawals go only to admin addresses, but it is not shown whether the admin is the operator or a user.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
