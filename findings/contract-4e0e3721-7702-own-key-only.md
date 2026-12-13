---
id: contract-4e0e3721-7702-own-key-only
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
  address: "0x4e0e372160ad718658ddeceda18fa5a26ecbce70"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x4e0e372160ad718658ddeceda18fa5a26ecbce70#code
  proxy_of:
  copies: 1
  family: '0x6d9e1c7a9fe21e327e14c802e65d8359ec07ff5088b942d57b9e2b3fb26b9db6'
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: onchain
checks:
- id: deleg
  code: '0x4e0e372160ad718658ddeceda18fa5a26ecbce70'
  is: delegation
  target: '0xdaa10e2a0c798c2b3c325b37c3c4e12fc6f21b31'
  says: the account's code is an EIP-7702 delegation to 0xdaa10e2a
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x4e0e372160ad718658ddeceda18fa5a26ecbce70'
  is: 582
  says: the account's nonce is 582
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4e0e372160ad718658ddeceda18fa5a26ecbce70'
  is: '0'
  says: the account holds 0.0000 ETH
  for:
  - evidence-3
- id: own1271
  call: '0x4e0e372160ad718658ddeceda18fa5a26ecbce70'
  data: '0x1626ba7ec4dfafd22d23073f25fe0941bcb543966231331bb91d7a5c17d93866ea1682c900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041bc43dce7fc3e4b710ef7c6a38d9780ebe851946e177adf9e0b965029ce34c37e6747078a2fe7e675a76fd66eec3a97be751251f31f63f62db7f2af3c789cbbcb1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0x4e0e372160ad718658ddeceda18fa5a26ecbce70'
  data: '0x1626ba7ec4dfafd22d23073f25fe0941bcb543966231331bb91d7a5c17d93866ea1682c900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041d0f971a327b5a660fa6b090e2f934d437dae138c57efd84baf5cdb5a8a2a0df67e175ca02535478bb396c379b67be4a7c7b5303a92bb9fc0b2a220a207752a0c1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0xe61013fb1046babba550c001bfaa83081c8bc591b736e80085d5f0cbeff74f94'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes

- id: ctrl
  bytecode: '0xdaa10e2a0c798c2b3c325b37c3c4e12fc6f21b31'
  has: 3f732cce9e3dcdf6551b077e0658854270e1c344
  says: the delegate's save functions name one fixed caller
  for:
  - evidence-2
  - notes

- id: dest
  bytecode: '0xdaa10e2a0c798c2b3c325b37c3c4e12fc6f21b31'
  has: fcac24b51e2f1b9c406d8d80e21078dd977da6ca
  says: and one fixed destination
  for:
  - evidence-2
  - notes

- id: ctrlcode
  code: '0x3f732cce9e3dcdf6551b077e0658854270e1c344'
  is: empty
  says: the fixed caller is an account without code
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
  claims: "3e4783d967247d467d25d2a2ca5e6fcbc8c7ce07cfdee0d854f5715a5e117679"
- who: "skylenet:T-01a261d8-a566-76db-87f5-0458e475661c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own1271/other1271 accept only the account's key; ctrl and dest name the fixed caller and destination the card states; the account holds nothing"
  claims: "8e2b673e2dcba81787b96eae00a244c1efaed7b421395b52a1190c28cdef38f2"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts only its own key, and a fixed address acts for it without a signature. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [account](https://etherscan.io/address/0x4e0e372160ad718658ddeceda18fa5a26ecbce70)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0xe61013fb1046babba550c001bfaa83081c8bc591b736e80085d5f0cbeff74f94) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0xdaa10e2a0c798c2b3c325b37c3c4e12fc6f21b31#code) is unverified bytecode that lets one fixed address move the account's ETH and USDC to another fixed address.
- The [account](https://etherscan.io/address/0x4e0e372160ad718658ddeceda18fa5a26ecbce70) delegates to this code, has nonce 582 and holds 0.0000 ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0xdaa10e2a0c798c2b3c325b37c3c4e12fc6f21b31. From the decompiled code: saveETH, saveToken and 0x6c3f3917 run only for the fixed caller 0x3f732cce9e3dcdf6551b077e0658854270e1c344, an EOA, and send the account's ETH, or USDC, to the fixed address 0xfcac24b51e2f1b9c406d8d80e21078dd977da6ca, also an EOA; isWhitelisted reads which tokens may go. The rest are token-receiver hooks, supportsInterface and isValidSignature, which compares the recovered signer with the account. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0xdaa10e2a0c798c2b3c325b37c3c4e12fc6f21b31)
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x4e0e372160ad718658ddeceda18fa5a26ecbce70: not verified
- Sourcify/Blockscout for 0xdaa10e2a0c798c2b3c325b37c3c4e12fc6f21b31: not verified
- value at block 26,590,000: 0.00 ETH + 1 priced token = $0
- Delegated accounts: 1 accounts delegate to 0xdaa10e2a at block 26,590,000 (XATU code diffs from block 26,438,999, each account's latest delegation); this one holds the most ETH (XATU balance diffs). Value at block 26,590,000: 0.00 ETH + 1 priced token = $0.
- The own-key call uses the authorization in transaction 0xe61013fb1046babba550c001bfaa83081c8bc591b736e80085d5f0cbeff74f94: the hash keccak256(0x05 || rlp([1, delegate, nonce])) and its (r, s, 27 + y_parity), which the ecrecover precompile returns as the account at the block.
- Ruled out: the delegate's own address as the row's subject: a contract nothing uses as an account.
- Impact liveness: the fixed caller can still move the account's ETH and USDC to the fixed destination after a migration; whose that destination is was not established.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: confirmed for #1426 after re-reading at the block.
