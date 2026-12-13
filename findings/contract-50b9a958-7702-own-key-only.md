---
id: contract-50b9a958-7702-own-key-only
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
  address: "0x50b9a95883ca1d387a63f3f05990bfb944f134c8"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x50b9a95883ca1d387a63f3f05990bfb944f134c8#code
  proxy_of:
  copies: 1
  family: '0xa246d7f5587feec6c76d70b667ecc05f2fd293d5f4029dcf78eb089c32f5eca0'
  upgradeable:
  admin:
value:
  usd: 75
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
  code: '0x50b9a95883ca1d387a63f3f05990bfb944f134c8'
  is: delegation
  target: '0x794096aa65abef78aacc23b94a3e5a9b02e0822c'
  says: the account's code is an EIP-7702 delegation to 0x794096aa
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x50b9a95883ca1d387a63f3f05990bfb944f134c8'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x50b9a95883ca1d387a63f3f05990bfb944f134c8'
  is: '0'
  says: the account holds 0.0000 ETH
  for:
  - evidence-3

- id: signed
  tx: '0xba8c90e0bd7fadfb5967d350368e300b7582ec7002d6e692551f812440a62e65'
  to: '0x50b9a95883ca1d387a63f3f05990bfb944f134c8'
  ok: true
  says: a relayer's call of the signed path (0xd570ea2f) on the account succeeded
  for:
  - what
  - evidence-1
  - justification
- id: sel
  bytecode: '0x794096aa65abef78aacc23b94a3e5a9b02e0822c'
  has: 'd570ea2f'
  says: the delegate dispatches the signed path 0xd570ea2f
  for:
  - evidence-2
- id: sigerr
  bytecode: '0x794096aa65abef78aacc23b94a3e5a9b02e0822c'
  has: '8baa579f'
  says: the delegate reverts with an invalid-signature error on the signed path
  for:
  - evidence-2
  - notes
- id: no1271
  selector: '0x794096aa65abef78aacc23b94a3e5a9b02e0822c'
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
  claims: "8d2e469212593142d6e0e81b6b976b1e1ab3d6aea09119ddcf1ade8b0777a005"
- who: "skylenet:T-01a261d8-a566-76db-87f5-0458e475661c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: replay of the cited relayed call shows ecrecover returning the account, compared with ADDRESS; execute and executeBatch are self-only"
  claims: "15d0c8e883010d049a5740cd200d152b45b41b7b07632a9fcea9cd213dcb3643"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. A relayer may run its calls only with a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- A relayer's [call](https://etherscan.io/tx/0xba8c90e0bd7fadfb5967d350368e300b7582ec7002d6e692551f812440a62e65) of the account's signed path succeeded; the delegate checks that signature against the account itself.
- Its [delegate](https://etherscan.io/address/0x794096aa65abef78aacc23b94a3e5a9b02e0822c#code) is unverified bytecode with no other key, fixed caller or ERC-1271 path.
- The [account](https://etherscan.io/address/0x50b9a95883ca1d387a63f3f05990bfb944f134c8) delegates to this code, has nonce 1 and holds 0.0000 ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0x794096aa65abef78aacc23b94a3e5a9b02e0822c. From the decompiled code: execute (0xb61d27f6) and executeBatch (0x34fcd5be) run only for the account itself; 0xd570ea2f runs a batch for any caller when a signature over it and the account's nonce recovers, with ecrecover, to the account's own address; nonces and a view helper complete it. No stored key, fixed caller or ERC-1271 path exists. As a delegation the account keeps recovering under EIP-8151; as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0x794096aa65abef78aacc23b94a3e5a9b02e0822c)
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x50b9a95883ca1d387a63f3f05990bfb944f134c8: not verified
- Sourcify/Blockscout for 0x794096aa65abef78aacc23b94a3e5a9b02e0822c: not verified
- value at block 26,590,000: 0.00 ETH + 2 priced tokens = $75
- Delegated accounts: 1 accounts delegate to 0x794096aa at block 26,590,000 (XATU code diffs from block 26,438,999, each account's latest delegation); this one holds the most ETH (XATU balance diffs). Value at block 26,590,000: 0.00 ETH + 2 priced tokens = $75.
- Ruled out: the delegate's own address as the row's subject: a contract nothing uses as an account.
- The signed-path call 0xba8c90e0bd7fadfb5967d350368e300b7582ec7002d6e692551f812440a62e65 was sent by 0xdc665fbafb5c05e72b5699f85c23fdf16634a305, not by the account, and succeeded; what it carried as a signature was not decoded here.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: confirmed for #1426 after re-reading at the block.
