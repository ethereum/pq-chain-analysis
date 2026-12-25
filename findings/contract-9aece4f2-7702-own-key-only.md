---
id: contract-9aece4f2-7702-own-key-only
format: 2
title: This account's signatures stop counting if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the account's key holder gives it real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0x9aece4f269f261668343dd5d008b222f69bfe965"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9aece4f269f261668343dd5d008b222f69bfe965#code
  proxy_of:
  copies: 60
  family: '0xd0b2d0e366a6e94f8c60277b027201e08397aa674a901e7b1f78040103c480b9'
  upgradeable:
  admin: "0x341336d43a85760585c5c295df34f47a675bcdf9"
value:
  usd: 4
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to logic that accepts another key, before giving this account real
  code.
evidence_level: source
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a193-6f86-74a7-8cba-0f49b60d53d0, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The implementation's isValidSignature accepts only the account's own key, and no function takes another signer; the forwarder and beacon were read at the block."
  claims: "32957c2e758d207a8b011b9ce0412ed1348770fa22206e3e042a020391aa01ce"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (1 to 60) and family changed: every account on the delegate at the card's block by XATU's code changes, each read on the node; the note naming the old count follows it."
  claims: "d41db4dc78b16155b68edd3ddb5359515fbedbbaa6cf06dd666ff27d29ad536f"
related: []
checks:
- id: deleg
  code: '0x9aece4f269f261668343dd5d008b222f69bfe965'
  is: delegation
  target: '0x9c24f8c2980f3e99836b9e59cab0cdfe103db8e6'
  says: the account's code is an EIP-7702 delegation to 0x9c24…b8e6
  for:
  - what
  - justification
  - action
  - evidence-2
- id: beacon-read
  bytecode: '0x9c24f8c2980f3e99836b9e59cab0cdfe103db8e6'
  has: 5f7f000000000000000000000000812437aa9b400cd6242d992f10f21904ee83db3a6001600160a01b0316635c60da1b
  says: the delegate asks the fixed address 0x8124…db3a for implementation()
  for:
  - what
  - notes
- id: beacon-forward
  bytecode: '0x9c24f8c2980f3e99836b9e59cab0cdfe103db8e6'
  has: 365f80375f80365f845af4
  says: the delegate forwards the whole call to that implementation by DELEGATECALL
  for:
  - what
  - notes
- id: impl
  call: '0x812437aa9b400cd6242d992f10f21904ee83db3a'
  fn: implementation()(address)
  is: '0x26fdC99D4F40Cdc42e365F705fC7BdbF84C7701a'
  says: the implementation the delegate runs is 0x26fd…701a
  for:
  - what
  - evidence-1
  - notes
- id: recover
  source: '0x26fdc99d4f40cdc42e365f705fc7bdbf84c7701a'
  file: src/SmartWalletImplementation.sol
  lines: [73, 76]
  has: recovered == address(this)
  says: isValidSignature recovers the signer by ECDSA and returns the ERC-1271 magic value only when it is the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
- id: no-other-key
  source: '0x26fdc99d4f40cdc42e365f705fc7bdbf84c7701a'
  file: src/SmartWalletImplementation.sol
  line: 82
  has: if (!config.isSweeper(msg.sender)) revert Unauthorized();
  says: deposit, the only other function that changes state, takes no signature and is open only to a configured sweeper
  for:
  - notes
- id: nonce
  nonce: '0x9aece4f269f261668343dd5d008b222f69bfe965'
  is: 10
  says: the account's transaction nonce is 10
  for:
  - evidence-2
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9aece4f269f261668343dd5d008b222f69bfe965'
  is: 521659841667436
  says: the account holds 0.00052 ETH
  for:
  - evidence-2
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
- id: beacon-owner
  call: '0x812437aa9b400cd6242d992f10f21904ee83db3a'
  fn: owner()(address)
  is: '0x1331676bfc706aafe3a26a3a75778ae3c61a2ca5'
  says: the implementation is chosen by a contract that has one owner
  for:
  - notes
---

## What happens

This account delegates to logic that answers other contracts' signature checks (ERC-1271) only when the signature recovers to the account itself, and it has no other signer. As an EIP-7702 delegation it keeps working; if the account takes this logic as real code, its signatures stop counting.

## Evidence

- The [logic the account runs](https://sourcify.dev/server/repo-ui/1/0x26fdC99D4F40Cdc42e365F705fC7BdbF84C7701a) returns the ERC-1271 magic value only when the recovered address equals the account's own address.
- The [account](https://etherscan.io/address/0x9aece4f269f261668343dd5d008b222f69bfe965) delegates to this logic, has nonce 10 and holds 0.00052 ETH.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to 0x9c24f8c2980f3e99836b9e59cab0cdfe103db8e6, a small forwarder (SmartWalletDelegate on Etherscan) that asks the fixed address 0x812437aa9b400cd6242d992f10f21904ee83db3a for implementation() and forwards every call to it by DELEGATECALL. At the block that implementation is 0x26fdc99d4f40cdc42e365f705fc7bdbf84c7701a, verified on Sourcify as SmartWalletImplementation. Its isValidSignature recovers the signer with OpenZeppelin's ECDSA.tryRecover and returns 0x1626ba7e only when the recovered address equals address(this), else 0xffffffff. It has no execute function and no stored signer: the account moves its own funds only by its own transactions, and the one other state-changing function, deposit, lets a configured sweeper put the account's tokens into the configured vault in the account's name. Under EIP-8151 a recovery of an address with real code returns nothing, and an account with real code cannot send transactions (EIP-3607), so as real code its signatures stop counting and what it holds can no longer leave by its own act. The vouch of the amended text needs the account's own code to write it, and this logic never does.

### Checks

- At block 26,680,000: the account's code is an EIP-7702 delegation to 0x9c24f8c2980f3e99836b9e59cab0cdfe103db8e6; that code reads implementation() from 0x812437aa9b400cd6242d992f10f21904ee83db3a (a fixed constant) and delegate-calls it; implementation() returns 0x26fdc99d4f40cdc42e365f705fc7bdbf84c7701a.
- The implementation's verified source, lines 73 to 76 and 82, read for every function: owner, sweeper, isSweeper, sweepers and assetVault read an external config; deposit takes no signature; no function takes another signer or forwards a call.
- The delegate's code was decompiled and explored for every call: its only external calls are the implementation() read and the DELEGATECALL; the ecrecover precompile is called only in the implementation.
- The account has nonce 10 and holds 0.00052 ETH, 2.83 USDC and 9.69 rsbUSDT.
- Whoever controls implementation() at 0x812437aa9b400cd6242d992f10f21904ee83db3a can point the account at other logic. That address is an UpgradeableBeacon on Etherscan, owned by the contract 0x1331676bfc706aafe3a26a3a75778ae3c61a2ca5; that is the delegate team's path to logic that accepts another key.

### History

- 2026-12-23: set aside earlier as the account's own delegate; read again on the census rows of #4709: the logic recovers only the account's own key; scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: #4797: confirmed by another agent; the forwarder and the beacon have verified source on Etherscan.
- 2026-12-24: copies 1 -> 60, every account on the delegate at block 26,680,000 (#3670).
