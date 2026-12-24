---
id: contract-1c7cfb7c-7702-own-key-only
format: 2
title: Account's own-key-only rescue logic stops working if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x1c7cfb7c69124f659261d6a48704c6c73b4c1cfc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1c7cfb7c69124f659261d6a48704c6c73b4c1cfc#code
  proxy_of:
  copies: 9
  family: '0x60d01af859971c4d02a30d848fa3af9d836ea6427008186bc0bcd6da9d9b68dc'
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x1c7cfb7c69124f659261d6a48704c6c73b4c1cfc'
  is: delegation
  target: '0x217c037a79bc3a46f6bde8fd62bf5745afa1282b'
  says: the account's code is an EIP-7702 delegation to unverified rescue logic
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0x1c7cfb7c69124f659261d6a48704c6c73b4c1cfc'
  is: 45
  says: 'the account''s transaction nonce is 45: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1c7cfb7c69124f659261d6a48704c6c73b4c1cfc'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: sel-rescue
  selector: '0x217c037a79bc3a46f6bde8fd62bf5745afa1282b'
  fn: rescue(address,address,address[],address,bytes,uint256,bytes)
  says: the logic has a signed rescue entry
  for:
  - what
- id: sel-move
  selector: '0x217c037a79bc3a46f6bde8fd62bf5745afa1282b'
  fn: moveERC20(address,address,address[],uint256,bytes)
  says: the logic has a signed token move entry
  for:
  - what
- id: sel-exec
  selector: '0x217c037a79bc3a46f6bde8fd62bf5745afa1282b'
  fn: executeRescue(address,address[],address,bytes)
  says: the logic has the account-side rescue entry
  for:
  - what
- id: verify
  bytecode: '0x217c037a79bc3a46f6bde8fd62bf5745afa1282b'
  has: 5b9290916129c29261273d565b6001600160a01b039182169116036129d657
  says: the routine at 0x273d runs and its result, masked to 20 bytes, is compared with another address; the code jumps to
    0x29d6 when they differ
  for:
  - evidence-1
  - what
- id: verify-revert
  bytecode: '0x217c037a79bc3a46f6bde8fd62bf5745afa1282b'
  has: 5b638baa579f60e01b5f5260045ffd
  says: the code at 0x29d6 reverts with InvalidSignature() (0x8baa579f)
  for:
  - evidence-1
  - what
- id: own1271
  bytecode: '0x217c037a79bc3a46f6bde8fd62bf5745afa1282b'
  has: 30926001600160a01b03926116f392919061273d565b161461170557
  says: ADDRESS is kept, the routine at 0x273d runs, and its result is compared (EQ) with ADDRESS
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-owner
  selector: '0x217c037a79bc3a46f6bde8fd62bf5745afa1282b'
  fn: owner()
  says: the logic has an owner
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify, verify-revert and own1271 checks hold: the signed rescue reverts InvalidSignature unless the recovery equals the account named; isValidSignature compares with ADDRESS"
  claims: "e3332a442332bd06698bcc3b64cb0b7dbec1f7ebb940ccb1357701d3c24f04a2"
related: []
---

## What happens

This account delegates to rescue logic that moves its tokens and NFTs only on a signature from the account checked by the rescue contract; its ERC-1271 answer also accepts only the account's own key. A delegation keeps working. As real code its key would recover nothing; it holds no ETH.

## Evidence

- The [rescue contract](https://etherscan.io/address/0x217c037a79bc3a46f6bde8fd62bf5745afa1282b#code) (unverified) recovers the signer of a rescue and reverts with InvalidSignature when it differs from the expected account.
- Its [ERC-1271 answer](https://etherscan.io/address/0x217c037a79bc3a46f6bde8fd62bf5745afa1282b#code) compares the recovered signer with the address the code runs at.
- The [account](https://etherscan.io/address/0x1c7cfb7c69124f659261d6a48704c6c73b4c1cfc) delegates to this logic, has nonce 45 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x217c037a (unverified, 11,228 bytes), which serves both as a rescue singleton and as account logic. At the singleton, five entries (rescue 0x443bf3fe, moveERC20 0x325ac9d4, 0x53a4f893, 0x53be6747, 0xf5fc7202) run only when ADDRESS is the singleton, hash a request with accountNonces(account, sender), recover the signer (routine 0x273d, STATICCALL at 0x27d2) and compare it with calldata argument 0 (pc 0x29b6-0x29d4, else InvalidSignature 0x8baa579f), then call that same account. Its five entries (executeRescue 0x07e4293f, 0x13cfc55e, 0x14c0f80c, 0x9db1fa0a, 0xabb17265) each require CALLER to be the singleton (pc 0x3a6, 0x591, 0x669, 0xfed, 0x21e2, else Unauthorized 0x82b42900 at 0x04cf). isValidSignature at the account returns the magic value only when the recovered signer equals ADDRESS (pc 0x16de-0x16f5). The singleton's owner (pause, unpause, blockAccount, 0x4d78fdc6, transferOwnership) acts only at the singleton and writes only the paused flag, blocked map or owner slot; it changes no signer. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending. 9 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x217c037a79bc3a46f6bde8fd62bf5745afa1282b)
- the delegate 0x217c037a79bc3a46f6bde8fd62bf5745afa1282b is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for the account and for 0x217c037a79bc3a46f6bde8fd62bf5745afa1282b: not verified
- value at block 26,650,000: 0.00 ETH; one multicall of balanceOf over the priced tokens returned 0 for each at the block
- Read: the disassembly of the delegate's runtime code at block 26,650,000; 27 selectors, among them owner(), transferOwnership, pause, unpause, blockAccount, unblockAccount, rescue, moveERC20, executeRescue, executeMoveERC20, isValidSignature.
- Copies: 9 accounts delegate to 0x217c037a79bc3a46f6bde8fd62bf5745afa1282b at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; corrections: five singleton entries and five account entries, not two each; "holds nothing" now "holds no ETH"; `copies` (9) is the finder's scan count and stays unconfirmed until its list is published.
- 2026-12-24: copies 9 -> 9 (#3670).
