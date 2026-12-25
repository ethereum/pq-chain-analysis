---
id: contract-389559a3-7702-own-key-only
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
  address: "0x389559a3ae55cfbc121e46c9cd7b22543d8775e0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x389559a3ae55cfbc121e46c9cd7b22543d8775e0#code
  proxy_of:
  copies: 6
  family: '0x6b0d8eaadac1bf459cf62586b2c1aa9434772a79777dd1c22f4e4895030e65a8'
  upgradeable:
  admin:
value:
  usd: 2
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
  code: '0x389559a3ae55cfbc121e46c9cd7b22543d8775e0'
  is: delegation
  target: '0xf9baf65835420a75098f86ad9394d1f985e7a8f7'
  says: the account's code is an EIP-7702 delegation to 0xf9baf658
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x389559a3ae55cfbc121e46c9cd7b22543d8775e0'
  is: 4
  says: the account's nonce is 4
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x389559a3ae55cfbc121e46c9cd7b22543d8775e0'
  is: '1074160244847855'
  says: the account holds 0.0011 ETH
  for:
  - evidence-3

- id: signed
  tx: '0xcb93de368b45a0e8dbc939a6070d74549c2f5da9b135df18546de6959873a30b'
  to: '0x389559a3ae55cfbc121e46c9cd7b22543d8775e0'
  ok: true
  says: a relayer's call of the signed path (0xb0b49641) on the account succeeded
  for:
  - what
  - evidence-1
  - justification
- id: sel
  bytecode: '0xf9baf65835420a75098f86ad9394d1f985e7a8f7'
  has: 'b0b49641'
  says: the delegate dispatches the signed path 0xb0b49641
  for:
  - evidence-2
- id: sigerr
  bytecode: '0xf9baf65835420a75098f86ad9394d1f985e7a8f7'
  has: '496e76616c6964207369676e6174757265'
  says: the delegate reverts with an invalid-signature error on the signed path
  for:
  - evidence-2
  - notes
- id: no1271
  selector: '0xf9baf65835420a75098f86ad9394d1f985e7a8f7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the delegate has no ERC-1271 function
  for:
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: deleg shows the delegation; signed shows a relayed call of the signed path succeeded; sel, sigerr and no1271 back the delegate bytecode the card describes"
  claims: "fe60bd4251ebcf13b607da47d7eff7b9355f7fac90b7b628049868920ad53b69"
- who: "skylenet:T-01a261d8-a566-76db-87f5-0458e475661c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: replay of the cited relayed call shows ecrecover returning the account, compared with ADDRESS; the other function is self-only; no ERC-1271 selector"
  claims: "4ea45f44749bf138edb8da772f0e75ac6f8d306be0ea2c20062550a00f45b26b"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. A relayer may run its calls only with a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- A relayer's [call](https://etherscan.io/tx/0xcb93de368b45a0e8dbc939a6070d74549c2f5da9b135df18546de6959873a30b) of the account's signed path succeeded; the delegate checks that signature against the account itself.
- Its [delegate](https://etherscan.io/address/0xf9baf65835420a75098f86ad9394d1f985e7a8f7#code) is unverified bytecode with no other key, fixed caller or ERC-1271 path.
- The [account](https://etherscan.io/address/0x389559a3ae55cfbc121e46c9cd7b22543d8775e0) delegates to this code, has nonce 4 and holds 0.0011 ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0xf9baf65835420a75098f86ad9394d1f985e7a8f7. From the decompiled code: two functions. 0x353e6aec runs a batch of calls only when the caller is the account itself ("Invalid authority"); 0xb0b49641 runs the same batch for any caller when a 65-byte signature over the batch recovers, with ecrecover, to the account's own address ("Invalid signature"). No stored key, fixed caller or ERC-1271 path exists. As a delegation the account keeps recovering under EIP-8151; as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0xf9baf65835420a75098f86ad9394d1f985e7a8f7)
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x389559a3ae55cfbc121e46c9cd7b22543d8775e0: not verified
- Sourcify/Blockscout for 0xf9baf65835420a75098f86ad9394d1f985e7a8f7: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $2
- Delegated accounts: 6 accounts delegate to 0xf9baf658 at block 26,590,000 (XATU code diffs from block 26,438,999, each account's latest delegation); this one holds the most ETH (XATU balance diffs). Value at block 26,590,000: 0.00 ETH + 0 priced tokens = $2.
- Ruled out: the delegate's own address as the row's subject: a contract nothing uses as an account.
- The signed-path call 0xcb93de368b45a0e8dbc939a6070d74549c2f5da9b135df18546de6959873a30b was sent by 0x7fdb57227b3fe50a9989d15d3653cd13236ad1ef, not by the account, and succeeded; what it carried as a signature was not decoded here.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: confirmed for #1426 after re-reading at the block.
- 2026-12-24: copies stay 6, every account on the delegate at block 26,590,000 (#3670).
