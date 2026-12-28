---
id: contract-fbd54886-signed-shortcut-lost
format: 2
title: Smart wallet owner loses signed operations once its account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'The owner''s wallet can''t vouch: this entry point refuses a sender with code. Its direct calls to the wallet still work.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfbd54886b8b5d242f9da8cd3c9e8a5fa09088450'
  code: bytecode
  code_url: https://etherscan.io/address/0xfbd54886b8b5d242f9da8cd3c9e8a5fa09088450#code
  proxy_of: '0xbadb54a46fd7ca7a6f0030d3cef70eccdf463d26'
  copies: 1
  upgradeable: 'yes'
  admin: '0x71b05a078a24c3ca33f93ee02e9689365341f9f4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: no-vouch
action: Upgrade the wallet to logic that accepts the new account before moving the owner to real code, or call the
  wallet directly.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0xbadb54a46fd7ca7a6f0030d3cef70eccdf463d26'
  has: 60015afa
  says: the logic calls the ECDSA recovery precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: impl
  storage: '0xfbd54886b8b5d242f9da8cd3c9e8a5fa09088450'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xbadb54a46fd7ca7a6f0030d3cef70eccdf463d26'
  says: the wallet runs the logic at 0xbadb54a4
  for:
  - notes
- id: owner-slot
  call: '0xfbd54886b8b5d242f9da8cd3c9e8a5fa09088450'
  fn: owner()(address)
  is: '0x71b05a078a24c3ca33f93ee02e9689365341f9f4'
  says: the wallet's stored owner
  for:
  - evidence-1
  - what
- id: owner-code
  code: '0x71b05a078a24c3ca33f93ee02e9689365341f9f4'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: owner-live
  nonce: '0x71b05a078a24c3ca33f93ee02e9689365341f9f4'
  is: 43
  says: the owner key has sent 43 transactions
  for:
  - action
- id: ep
  call: '0xfbd54886b8b5d242f9da8cd3c9e8a5fa09088450'
  fn: entryPoint()(address)
  is: '0xceb6e002b787c3987b7029051f876947aaaede2b'
  says: the entry point allowed to submit signed operations
  for:
  - notes
- id: ep-nonce
  call: '0xceb6e002b787c3987b7029051f876947aaaede2b'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0xfbd54886b8b5d242f9da8cd3c9e8a5fa09088450'
  - 0
  is: 3
  says: the entry point has run three signed operations for this wallet
  for:
  - notes
- id: vu-fail
  call: '0xfbd54886b8b5d242f9da8cd3c9e8a5fa09088450'
  data: '0x19822f7c000000000000000000000000000000000000000000000000000000000000006033333333333333333333333333333333333333333333333333333333333333330000000000000000000000000000000000000000000000000000000000000000000000000000000000000000fbd54886b8b5d242f9da8cd3c9e8a5fa09088450000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d824d6ad64a0e35f616c951886c5720c532b0c6fd6fcafd86744a64c6a13bd71585d99642d1585563a2d2741fec6d80a04bd6d7478dc8cabd9b0afb866ab80881b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xceb6e002b787c3987b7029051f876947aaaede2b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: validateUserOp with a valid ECDSA signature by another key returns 1, validation failed
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xbadb54a46fd7ca7a6f0030d3cef70eccdf463d26'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 function
  for:
  - evidence-1
  - what
- id: no-setter
  selector: '0xbadb54a46fd7ca7a6f0030d3cef70eccdf463d26'
  fn: transferOwnership(address)
  absent: true
  says: the logic has no transferOwnership function
  for:
  - notes
- id: exec-owner
  call: '0xfbd54886b8b5d242f9da8cd3c9e8a5fa09088450'
  data: '0xb61d27f600000000000000000000000071b05a078a24c3ca33f93ee02e9689365341f9f4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x71b05a078a24c3ca33f93ee02e9689365341f9f4'
  is: 0x
  says: execute succeeds when the owner calls it directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0xfbd54886b8b5d242f9da8cd3c9e8a5fa09088450'
  data: '0xb61d27f600000000000000000000000071b05a078a24c3ca33f93ee02e9689365341f9f4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x62018a31'
  says: execute refuses a caller that is neither the owner nor the entry point
  for:
  - evidence-2
- id: upg-owner
  call: '0xfbd54886b8b5d242f9da8cd3c9e8a5fa09088450'
  data: '0x4f1ef286000000000000000000000000badb54a46fd7ca7a6f0030d3cef70eccdf463d2600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x71b05a078a24c3ca33f93ee02e9689365341f9f4'
  is: 0x
  says: upgradeToAndCall succeeds when the owner calls it directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upg-other
  call: '0xfbd54886b8b5d242f9da8cd3c9e8a5fa09088450'
  data: '0x4f1ef286000000000000000000000000badb54a46fd7ca7a6f0030d3cef70eccdf463d2600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xcbce04d8'
  says: upgradeToAndCall refuses a caller other than the owner or the wallet
  for:
  - evidence-2
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: "handleops-refused"
  call: "0xceb6e002b787c3987b7029051f876947aaaede2b"
  data: "0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xca11bde05977b3631167028862be2a173976ca11"
  reverts_with: "0xab143c06"
  says: "the entry point refuses handleOps from a caller with code"
  for:
  - what
  - justification
- id: "handleops-plain"
  call: "0xceb6e002b787c3987b7029051f876947aaaede2b"
  data: "0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7777777777777777777777777777777777777777"
  is: "0x"
  says: "the same call from an account without code passes"
  for:
  - notes
- id: signer-no-setowner
  selector: '0xbadb54a46fd7ca7a6f0030d3cef70eccdf463d26'
  fn: setOwner(address)
  absent: true
  says: the logic has no setOwner function
  for:
  - notes
- id: signer-no-changeowner
  selector: '0xbadb54a46fd7ca7a6f0030d3cef70eccdf463d26'
  fn: changeOwner(address)
  absent: true
  says: the logic has no changeOwner function
  for:
  - notes
- id: signer-no-reinit
  call: '0xfbd54886b8b5d242f9da8cd3c9e8a5fa09088450'
  fn: initialize(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x71b05a078a24c3ca33f93ee02e9689365341f9f4'
  reverts_with: '0xf92ee8a9'
  says: initialize reverts even for the owner, so it cannot reset the owner key
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-fbd54886, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ERC-4337 wallet proxy to unverified 0xbadb54a4 (bytecode): relayed operations count only for the
    owner''s ECDSA signature (0x71b0...f9f4, no code, 43 txs; no ERC-1271; no transferOwnership, initialize reverts),
    but the owner can call execute and upgradeToAndCall directly, so it is signed-shortcut-lost (PQ-19): moved.
    Three operations ran; holds /bin/bash (the owner''s). Candidate. INFORMATIONAL. Refuter agreed.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-4337 wallet proxy to unverified 0xbadb54a4 (bytecode): relayed operations count only for the owner's ECDSA signature (0x71b0...f9f4, no code, 43 txs; no ERC-1271; no transferOwnership, initiali..."
  claims: "6615d9c8e7393c914f487d49472f9341b5dbb93c49bb0b841f9f3cfe3c2dead3"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "2c62a5b3bc23397e7da6c3b29f392df48aa7baeefa00e6a47d8989d60f13dbb9"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. An account without code sends the call and the entry point refuses any other sender, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "b2f5bd6ced18f93a60facf0a730ad5f580591a6d3e3c6ae486c41ac83efdfdd6"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: no-vouch stands: no setOwner/changeOwner/transferOwnership, initialize reverts for the owner, only upgradeToAndCall changes the owner key; entry point refuses handleOps from code."
  claims: "5d33e82eb7414866adb1dda4dc1df03d2b865590025120d4ec143dffeacca084"
related: []
---

## What happens

This wallet runs a relayed operation only when its stored owner key signs it with ECDSA. If the owner's account takes real code, those signatures stop counting: the recovery runs before any code of the owner. The owner can still call the wallet directly.

## Evidence

- [The wallet's logic](https://etherscan.io/address/0xbadb54a46fd7ca7a6f0030d3cef70eccdf463d26#code) recovers an operation's signer with ECDSA and returns a failure unless it is the owner.
- [The wallet](https://etherscan.io/address/0xfbd54886b8b5d242f9da8cd3c9e8a5fa09088450) runs execute and upgradeToAndCall for direct calls from its owner and refuses other callers.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified ERC-4337 account logic (SimpleAccount-style, entry point 0xceb6e002b787c3987b7029051f876947aaaede2b fixed in the code). validateUserOp, callable only by that entry point, recovers the signer with the ECDSA precompile (forwarding all gas) and returns 1 (validation failed) unless the signer is the owner in slot 0; there is no ERC-1271 path. execute and executeBatch accept the entry point or the owner as caller; upgradeToAndCall accepts the owner or the wallet itself. No function replaces the owner except an upgrade. At the block the owner is an account without code that has sent 43 transactions, and the entry point's nonce for this wallet is 3, so the signed path is open and has been used. A migrated owner keeps its direct path (it can call execute or upgrade), so only the relayed, signed path is lost; nothing is locked. This entry point refuses handleOps from a caller with code (handleops-refused), so the owner's wallet cannot send its own operation and vouch first: `unfixed: no-vouch`.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the only call to the ECDSA precompile forwards all remaining gas (PUSH1 1, GAS, STATICCALL).
- Ruled out: an ERC-1271 path for an owner with real code: the logic has no isValidSignature selector.
- Ruled out: a function that replaces the owner key (transferOwnership, setOwner, changeOwner): none is in the logic; only upgradeToAndCall by the owner can change it, so the direct call, not a key rotation, is what keeps the owner in control.
- Ruled out: a dormant or closed path: the owner has no code and nonce 43, the logic slot points at 0xbadb54a46fd7ca7a6f0030d3cef70eccdf463d26, and the entry point's nonce for this wallet is 3.
- Ruled out: other copies: the dossier lists no other address running this code or pointing at this logic, and listing proxies needs log scans the review cannot make; the reader may want to check for sibling wallets of the same logic.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5010: re-judged by the owner's sender ruling of 2026-12-23: an account without code sends the call and the entry point refuses any other sender, so it stays no-vouch.
- 2026-12-27: stays unfixed: no-vouch under the census ruling of 2026-12-27 (#5704): no function replaces the owner key; only upgradeToAndCall does (replaced only by an upgrade), and initialize reverts.
