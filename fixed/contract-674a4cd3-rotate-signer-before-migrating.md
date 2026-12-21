---
id: contract-674a4cd3-rotate-signer-before-migrating
format: 2
title: Smart account's user operations stop if its owner key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its own account to real code; the account holds nothing priced.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x674a4cd3499303499b4e0aeeff395cf84073903a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x674a4cd3499303499b4e0aeeff395cf84073903a#code
  proxy_of: "0xb1682ecf1564e6afe010d73700796b2082abfa5a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Before the owner key takes real code, send a user operation that has the account upgrade its own logic; the key has no setter.
evidence_level: trace
checks:
- id: impl-slot
  storage: '0x674a4cd3499303499b4e0aeeff395cf84073903a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b1682ecf1564e6afe010d73700796b2082abfa5a'
  says: the EIP-1967 slot names the logic 0xb1682ecf
  for:
  - what
- id: owner-slot
  storage: '0x674a4cd3499303499b4e0aeeff395cf84073903a'
  slot: '0x1'
  is: '0x00000000000000000000bea3649a68d4eebe006143ee9abc12a0b8f46e640001'
  says: slot 1 stores the owner key 0xbea3649a
  for:
  - what
  - evidence-1
- id: owner-code
  code: '0xbea3649a68d4eebe006143ee9abc12a0b8f46e64'
  is: empty
  says: the owner's account has no code today
  for:
  - justification
- id: entry-point
  call: '0x674a4cd3499303499b4e0aeeff395cf84073903a'
  fn: entryPoint()(address)
  is: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  says: the account runs user operations from the ERC-4337 entry point
  for:
  - what
- id: execute-owner
  call: '0x674a4cd3499303499b4e0aeeff395cf84073903a'
  fn: execute(address,uint256,bytes)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  - 0x
  from: '0xbea3649a68d4eebe006143ee9abc12a0b8f46e64'
  reverts_with: '0x7ea4b59f'
  says: the owner cannot call execute directly; only the entry point or the account itself can
  for:
  - what
  - notes
- id: execute-ep
  call: '0x674a4cd3499303499b4e0aeeff395cf84073903a'
  fn: execute(address,uint256,bytes)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  - 0x
  from: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  is: []
  says: the entry point can call execute
  for:
  - notes
- id: signed-op
  tx: '0x337c3f0985f4476c97a5b8ea8da645d43c2fa5a64b65d6af398b4bc23d8a6a5e'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: a user operation for this account succeeded; its call trace shows the account recovering the owner key
  for:
  - what
  - evidence-2
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/cb450684de17c6136eb42531c929481fa893d39e/review/sweeps/post-snapshot-proxy-rows.tsv#L1925
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for:
  - what
- id: upgrade-fn
  selector: '0xb1682ecf1564e6afe010d73700796b2082abfa5a'
  fn: upgradeTo(address)
  says: the logic has an upgrade entry, upgradeTo
  for:
  - upgradeable
- id: upgrade-gate
  call: '0x674a4cd3499303499b4e0aeeff395cf84073903a'
  fn: upgradeTo(address)()
  args:
  - '0xb1682ecf1564e6afe010d73700796b2082abfa5a'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0xedccfee7'
  says: a stranger's upgrade call is refused (ACCOUNT__NOTOWNER)
  for:
  - upgradeable
- id: upgrade-self
  call: '0x674a4cd3499303499b4e0aeeff395cf84073903a'
  fn: upgradeTo(address)()
  args:
  - '0xb1682ecf1564e6afe010d73700796b2082abfa5a'
  from: '0x674a4cd3499303499b4e0aeeff395cf84073903a'
  is: []
  says: a call from the account itself passes the gate and completes
  for:
  - upgradeable
  - action
- id: init-lock
  call: '0x674a4cd3499303499b4e0aeeff395cf84073903a'
  fn: initialize(address)()
  args:
  - '0x000000000000000000000000000000000000bEEF'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: 'Initializable: contract is already initialized'
  says: the owner key has no setter; initialize is burned
  for:
  - action
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25c2a-91a3-73fa-85c0-fa914438ea25 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Upgrade gate corrected to the account itself; no owner setter; self-upgrade userOp fix backed by probes."
  claims: "4213914cd1e720d6db7b65e967e1e94935a56435eace5a38a0f43eea8ee1921b"
related: []
---

## What happens

This ERC-4337 account runs only user operations signed by its stored owner key, recovered with ECDSA; the owner cannot call it directly. If the owner moves its own account to real code, its operations stop validating and what the account holds stays there. An EIP-7702 delegation keeps working.

## Evidence

- The [account](https://etherscan.io/address/0x674a4cd3499303499b4e0aeeff395cf84073903a#code) stores owner 0xbea3649a and refuses direct calls from it.
- A [user operation](https://etherscan.io/tx/0x337c3f0985f4476c97a5b8ea8da645d43c2fa5a64b65d6af398b4bc23d8a6a5e) for the account validated by recovering the owner key.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for unverified logic 0xb1682ecf (entryPoint, getNonce, upgradeTo, execute, executeBatch). In the traced user operation the account recovered 0xbea3649a with ecrecover during validation, the key stored in slot 1. execute answers the entry point and the account itself; upgradeTo answers only the account itself (the owner, strangers and the entry point are all refused with ACCOUNT__NOTOWNER). The owner key has no setter: initialize is burned (already initialized). The owner can still act before migrating: a signed user operation can have the account call its own upgradeTo, so the owner can swap the logic for one that accepts new keys or post-quantum verification. Under EIP-8151 an owner key whose account has real code is not recovered.

### Checks

- eth_getCode at block 26,590,000: 833 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xb1682ecf1564e6afe010d73700796b2082abfa5a
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x674a4cd3499303499b4e0aeeff395cf84073903a: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0xb1682ecf1564e6afe010d73700796b2082abfa5a: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- debug_traceTransaction (callTracer) of 0x337c3f09 read on an archive node; no check re-runs it.
- The logic names isValidSignature (ERC-1271) for the account's own signatures, not for checking the owner.
- The account holds about 0.00025 ETH at the block.
- upgradeTo probes at block 26,590,000: calls from the owner key, a stranger and the entry point all revert ACCOUNT__NOTOWNER (0xedccfee7); a call from the account itself, re-targeting the present logic, completes. initialize from a stranger reverts "Initializable: contract is already initialized".

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode and one traced user operation (task #558, row 132).
- 2026-12-10: confirmed on a second reading; corrected the upgrade gate (the account itself only, not the entry point) and answered the key question (no setter; the owner's fix is a self-upgrade user operation), probed at block 26590000 (task #849).
