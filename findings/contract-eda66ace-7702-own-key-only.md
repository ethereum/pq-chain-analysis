---
id: contract-eda66ace-7702-own-key-only
format: 2
title: Account's own-key signatures stop if it takes this unverified logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xeda66aceffbfe5a3420942b4db38f0ecaef4dad0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xeda66aceffbfe5a3420942b4db38f0ecaef4dad0#code
  proxy_of:
  copies: 50
  family: '0xd7485cf542b80db30cefde6629929b2c14f5206333b0eb17c12fdb8014549274'
  upgradeable:
  admin:
value:
  usd: 6
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: onchain
checks:
- id: deleg
  code: '0xeda66aceffbfe5a3420942b4db38f0ecaef4dad0'
  is: delegation
  target: '0xc0c31ca6f12ee51f4239add433991da7d0eeb46c'
  says: the account's code is an EIP-7702 delegation to 0xc0c31ca6
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0xeda66aceffbfe5a3420942b4db38f0ecaef4dad0'
  is: 10
  says: the account's nonce is 10
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xeda66aceffbfe5a3420942b4db38f0ecaef4dad0'
  is: '4564465800452748'
  says: the account holds 0.0046 ETH
  for:
  - evidence-3
- id: own1271
  call: '0xeda66aceffbfe5a3420942b4db38f0ecaef4dad0'
  data: '0x1626ba7e521b11fce42830ef51ab92049aaea6cb504d5f059a458c828375a42d410e380a0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004102a7af6b560f26d54c6abdc913fadc0ca40e72f1bcf8596f7f06dc6f7fbbe77361834af41d4c1ed049fe7f8d61f26c66a6e36fbc7ce1b93dab9e7e346f617abf1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0xeda66aceffbfe5a3420942b4db38f0ecaef4dad0'
  data: '0x1626ba7e521b11fce42830ef51ab92049aaea6cb504d5f059a458c828375a42d410e380a00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041b4f3cdeedc9001ae6b80bbcd6b891be3ff28e7d38cabc6a9e992cbc7d49e5f224e0e746fb4f0233f88c37b0607e90088d636a3d0bbf2a3eb6491b837644a219c1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0xfdc89fd1e7becfa169874a781d73f0ced4f4f2510613c89a3f1a52be9a7cd427'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes

- id: ctrl
  bytecode: '0xc0c31ca6f12ee51f4239add433991da7d0eeb46c'
  has: a436edf96ce69006e409091d0094576b6df18543
  says: the delegate's restricted functions name one fixed caller
  for:
  - evidence-2
  - notes

- id: ctrlcode
  code: '0xa436edf96ce69006e409091d0094576b6df18543'
  is: contract
  says: the fixed caller is a contract
  for:
  - notes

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
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg shows the delegation; own1271 and other1271 show the ERC-1271 check accepts the account own key only; the bytecode checks name the other caller the card describes"
  claims: "d328a2568f11f2472ea465ad45ba9d1188ef0912580a3b01e72a341caf08e8eb"
- who: "skylenet:T-01a261d8-a566-76db-87f5-0458e475661c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own1271/other1271 accept only the account's key; the fixed caller's paths spend no account ETH (mint forwards CALLVALUE), so the held ETH locks"
  claims: "e1e3dd3168aa4c2aa273a7441e147e40602f316e02cec10dcbe8760ac973484f"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts only its own key, and a fixed contract acts for it without a signature. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [account](https://etherscan.io/address/0xeda66aceffbfe5a3420942b4db38f0ecaef4dad0)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0xfdc89fd1e7becfa169874a781d73f0ced4f4f2510613c89a3f1a52be9a7cd427) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0xc0c31ca6f12ee51f4239add433991da7d0eeb46c#code) is unverified bytecode that lets one fixed contract mint through SeaDrop and move tokens for the account.
- The [account](https://etherscan.io/address/0xeda66aceffbfe5a3420942b4db38f0ecaef4dad0) delegates to this code, has nonce 10 and holds 0.0046 ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0xc0c31ca6f12ee51f4239add433991da7d0eeb46c. From the decompiled code: three functions (0xae69a19d, 0x31bd9347 and sweep) run only for the fixed caller 0xa436edf96ce69006e409091d0094576b6df18543, a contract: one makes the account call a token's transferFrom, one makes it call SeaDrop's mintPublic (0x161ac21f) with the account as minter, and sweep sends tokens and NFTs to a fixed SWEEP_TO address. None of them can spend the account's ETH: the mint forwards only the value its caller sends (CALLVALUE), and no path reads the account's balance, so the ETH it holds would be locked by a migration. No function runs for the account's own key except isValidSignature, which recovers a 65-byte signature and compares it with the account's address. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0xc0c31ca6f12ee51f4239add433991da7d0eeb46c)
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xeda66aceffbfe5a3420942b4db38f0ecaef4dad0: not verified
- Sourcify/Blockscout for 0xc0c31ca6f12ee51f4239add433991da7d0eeb46c: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $6
- Delegated accounts: 51 accounts delegate to 0xc0c31ca6 at block 26,590,000 (XATU code diffs from block 26,438,999, each account's latest delegation); this one holds the most ETH (XATU balance diffs). Value at block 26,590,000: 0.00 ETH + 0 priced tokens = $6.
- The own-key call uses the authorization in transaction 0xfdc89fd1e7becfa169874a781d73f0ced4f4f2510613c89a3f1a52be9a7cd427: the hash keccak256(0x05 || rlp([1, delegate, nonce])) and its (r, s, 27 + y_parity), which the ecrecover precompile returns as the account at the block.
- Ruled out: the delegate's own address as the row's subject: a contract nothing uses as an account.
- Impact liveness: the fixed caller keeps moving the account's assets whatever key the account has; what the account loses by migrating is its own signature.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: confirmed for #1426 after re-reading at the block; impact changed from liveness to funds-locked: the account holds ETH that no path but its own key can move.
- 2026-12-24: copies 51 -> 50, every account on the delegate at block 26,590,000 (#3670); 1 left out, in another delegate's list.
