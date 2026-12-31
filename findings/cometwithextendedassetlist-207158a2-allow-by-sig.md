---
id: cometwithextendedassetlist-207158a2-allow-by-sig
format: 2
title: Compound market grants withdrawal rights on a user's ECDSA signature only
status: confirmed
severity: MEDIUM
justification: "A forged user key withdraws that user's supply; a proxy upgrade fixes it, by a Safe that must swap its own keys too."
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x207158a267cbd2598bb3d611d8cbdee2709f2f8c"
  name: "CometWithExtendedAssetList"
  project: compound
  label:
  code: verified
  code_url: https://etherscan.io/address/0x207158a267cbd2598bb3d611d8cbdee2709f2f8c#code
  proxy_of: "0x1d6f91b4452f74765a2e0d3ad3791c9e270bc40d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x362739f84ffe4e5f06395301617a90f62ee1f4cf"
value:
  usd: 40096690
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade allowBySig to ask the owner's account through ERC-1271, or remove it.
evidence_level: source
checks:
- id: delegate
  call: '0x207158a267cbd2598bb3d611d8cbdee2709f2f8c'
  fn: extensionDelegate()(address)
  is: '0x0eb77e9afa9655118b14bfb6e72180e7d3b21ee2'
  says: the market's extension delegate is this CometExt
  for:
  - what
  - notes
- id: fallback
  source: '0x1d6f91b4452f74765a2e0d3ad3791c9e270bc40d'
  file: contracts/CometWithExtendedAssetList.sol
  lines:
  - 1540
  - 1544
  has: address delegate = extensionDelegate;
  says: calls the market does not know go to the extension delegate
  for:
  - what
  - notes
- id: recover
  source: '0x0eb77e9afa9655118b14bfb6e72180e7d3b21ee2'
  file: contracts/CometExt.sol
  line: 223
  has: address signatory = ecrecover(digest, v, r, s);
  says: allowBySig recovers the signer with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: is-owner
  source: '0x0eb77e9afa9655118b14bfb6e72180e7d3b21ee2'
  file: contracts/CometExt.sol
  lines:
  - 224
  - 228
  has: if (owner != signatory) revert BadSignatory();
  says: the recovered address must be the owner named in the call
  for:
  - evidence-1
  - what
- id: allow-set
  source: '0x0eb77e9afa9655118b14bfb6e72180e7d3b21ee2'
  file: contracts/CometExt.sol
  line: 228
  has: allowInternal(signatory, manager, isAllowed_);
  says: a valid signature lets the manager act for the owner
  for:
  - what
  - evidence-1
- id: no-1271
  bytecode: '0x0eb77e9afa9655118b14bfb6e72180e7d3b21ee2'
  has: 1626ba7e
  absent: true
  says: the extension never calls ERC-1271
  for:
  - evidence-1
  - action
- id: permission
  source: '0x1d6f91b4452f74765a2e0d3ad3791c9e270bc40d'
  file: contracts/CometCore.sol
  line: 91
  has: return owner == manager || isAllowed[owner][manager];
  says: an allowed manager has the owner's permission
  for:
  - evidence-2
- id: withdraw-from
  source: '0x1d6f91b4452f74765a2e0d3ad3791c9e270bc40d'
  file: contracts/CometWithExtendedAssetList.sol
  line: 1178
  has: if (!hasPermission(src, operator)) revert Unauthorized();
  says: withdrawing from an account needs that permission
  for:
  - evidence-2
  - justification
- id: direct-allow
  source: '0x0eb77e9afa9655118b14bfb6e72180e7d3b21ee2'
  file: contracts/CometExt.sol
  lines:
  - 184
  - 186
  has: allowInternal(msg.sender, manager, isAllowed_);
  says: an owner can also allow directly
  for:
  - notes
- id: team
  source: '0x1d6f91b4452f74765a2e0d3ad3791c9e270bc40d'
  file: contracts/CometConfiguration.sol
  line: 6
  has: '@author Compound'
  says: the market's verified source names Compound as its author
  for:
  - project
- id: second-need
  call: "0x76a07f14b53a205000d010af6cf96d4a41638629"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "the Safe behind the second route needs 4 of its owners"
  for: [evidence-3, notes]
- id: second-1
  call: "0x362739f84ffe4e5f06395301617a90f62ee1f4cf"
  fn: "owner()(address)"
  is: "0x76a07f14b53a205000d010af6cf96d4a41638629"
  says: "the market's proxy admin obeys the Safe"
  for: [evidence-3, notes]
- id: second-power
  call: "0x362739f84ffe4e5f06395301617a90f62ee1f4cf"
  from: "0x76a07f14b53a205000d010af6cf96d4a41638629"
  data: "0x99a88ec4000000000000000000000000207158a267cbd2598bb3d611d8cbdee2709f2f8c0000000000000000000000001d6f91b4452f74765a2e0d3ad3791c9e270bc40d"
  is: "0x"
  says: "the Safe can replace the market's code at once"
  for: [evidence-3, notes]
- id: second-stranger
  call: "0x362739f84ffe4e5f06395301617a90f62ee1f4cf"
  from: "0x9999999999999999999999999999999999999999"
  data: "0x99a88ec4000000000000000000000000207158a267cbd2598bb3d611d8cbdee2709f2f8c0000000000000000000000001d6f91b4452f74765a2e0d3ad3791c9e270bc40d"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: second-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/1fa1138554aef44da6b2c6e8c268f9926d674ed1/multisig-power/fork/no-wait.txt"
  says: "the run on a fork: the forged owner keys take what the contract holds"
  for: [evidence-3, notes]
- id: third-need
  call: "0x4f05f11ca5de8946958d58ad765f16755f23b113"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the governor is a Safe that needs three of its owners"
  for: [evidence-3, notes]
- id: third-governor
  call: "0x207158a267cbd2598bb3d611d8cbdee2709f2f8c"
  fn: "governor()(address)"
  is: "0x4f05f11ca5de8946958d58ad765f16755f23b113"
  says: "it is the governor of the market"
  for: [evidence-3, notes]
- id: third-power
  call: "0x207158a267cbd2598bb3d611d8cbdee2709f2f8c"
  data: "0xad14777c0000000000000000000000009999999999999999999999999999999999999999000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc28000000000000000000000000000000000000000000000000000000000000000"
  from: "0x4f05f11ca5de8946958d58ad765f16755f23b113"
  is: "0x"
  says: "the governor can let any account move the market’s tokens"
  for: [evidence-3, notes]
- id: third-stranger
  call: "0x207158a267cbd2598bb3d611d8cbdee2709f2f8c"
  data: "0xad14777c0000000000000000000000009999999999999999999999999999999999999999000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc28000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: third-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b5d7c0350ba4fbde1a87faf8b42223dcee0a8745/multisig-power/fork/second-doors.txt"
  says: "the run on a fork: three forged keys of the governor take every token"
  for: [evidence-3, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allowBySig recovers the signer with ecrecover, never asks ERC-1271, and an allowed manager can withdraw from the owner's account"
  claims: "6b6b86591f81a46a4653e666c16420d2bc05bb826fa0de12470674bbd88a0094"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allowBySig recovers via ecrecover (CometExt.sol:223), requires owner==signatory and sets isAllowed (228), which withdrawFrom (1178) needs; no 1271 call; PQ-19 card is a different issue."
  claims: "f54773c46588ea55fa8836e8cae1003ae2caa263754a775036bec0b0011dab1f"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM holds. Only the new line, second-* checks, related and History changed vs main; the 4-of-7 Safe owns the proxy admin directly, second-power ok, stranger refused; no timelock in the way."
  claims: "d42fa1fa39876ba2268442ac7be59e7746b79c8d969ceb1e45af2b1d2de5c17b"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The five third-* checks pass: the governor is a 3-signature Safe that can approve any account to move the market's tokens (a stranger reverts); the text matches them; MEDIUM stands."
  claims: "edf8a957f87da7c0c2800d784f9784329afe0addd95fca532a89de76b04325ec"
related: [safe-4f05f11c-admin-owner-keys, safe-76a07f14-admin-owner-keys]
---

## What happens

This Compound market lets a user grant another address the right to withdraw for it, through allowBySig, with an ECDSA signature. A quantum attacker who recovers a user's key can withdraw what that user supplied, less what its loan needs. Suppliers that are contracts can't be forged this way.

## Evidence

- [allowBySig](https://etherscan.io/address/0x0eb77e9afa9655118b14bfb6e72180e7d3b21ee2#code) recovers the signer with ecrecover, requires it to be the owner, and marks the manager as allowed; it never asks the owner's account.
- [withdrawFrom](https://etherscan.io/address/0x1d6f91b4452f74765a2e0d3ad3791c9e270bc40d#code) lets an allowed manager withdraw the owner's collateral or base balance.
- Two more routes take all the market holds at once: four forged owner keys of [the Safe](https://etherscan.io/address/0x76a07f14b53a205000d010af6cf96d4a41638629) that can replace its code, or three of [its governor](https://etherscan.io/address/0x4f05f11ca5de8946958d58ad765f16755f23b113).

## Reviewer notes

### Mechanism

The market proxy runs CometWithExtendedAssetList, whose fallback (lines 1540 to 1550) delegatecalls the extension delegate 0x0eb77e9afa9655118b14bfb6e72180e7d3b21ee2. allowBySig (CometExt.sol, lines 207 to 229) checks s and v, builds an EIP-712 digest, recovers the signatory with ecrecover (line 223), requires it to be the owner (line 225), a matching nonce and an unexpired signature, and sets isAllowed[owner][manager] (line 228). hasPermission (CometCore.sol, line 91) then lets that manager call withdrawFrom and transferFrom for the owner (line 1178). The owner can also call allow directly (line 184). The proxy admin can upgrade the market, and with it the extension it points to.

### Checks

- eth_getCode at block 26,590,000: 1,878 bytes
- value at block 26,590,000: 0.00 ETH + 5 priced tokens = $40,096,690
- Ruled out under EIP-8151: an owner whose account takes code keeps the direct allow; a migration notice at most.
- Ruled out: a pause on allowBySig; it has no pause check.
- What a forged user signature reaches, run at block 26,700,000 with a test key standing for each user's: the accounts that have a key own $15.0 million net of their loans. $11.7 million of it left at once: all 8.80 million USDC the market had not lent, and $2.9 million of collateral. The rest waits for borrowers to repay. Another $37.7 million was supplied by 59 contracts, for which ecrecover can return no signature. A signature by another key was refused.
- The value in the header is everything the market holds, contracts' collateral included. The two Safes' routes take all of it; the limits above are those of the signature route.

### History

- 2026-12-09: judgment filled from verified source and the contract's event history.
- 2026-12-09: confirmed at block 26,590,000: every check and header fact re-read on the archive node.
- 2026-12-26: run end to end for #5330; what a forger reaches added. MEDIUM kept.
- 2026-12-29: read again for #209: the market has run a new implementation, 0x17cf567a, since block 26,601,097. Its source is the same and only values fixed at deployment differ (the asset list); the extension that checks the signature is unchanged. The card stays as read at its block.
- 2026-12-30: a second route added (#209): the forged owners of Safe 0x76a07f14 reach the same money. Rating unchanged: the owners can swap their keys.
- 2026-12-31: the governor Safe added as a third route, with what each route reaches (#209). Rating unchanged.
