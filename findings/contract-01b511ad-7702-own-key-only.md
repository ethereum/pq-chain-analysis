---
id: contract-01b511ad-7702-own-key-only
format: 2
title: Delegated account's signed requests and funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01b511ad1fe4ed0d7ad915e928b403535d82f256'
  code: bytecode
  code_url: https://etherscan.io/address/0x01b511ad1fe4ed0d7ad915e928b403535d82f256#code
  copies: 30
  family: '0x606db67621655bab4cac50ff633bd49330cb77538dad357767f9be8800fdd7d5'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x01b511ad1fe4ed0d7ad915e928b403535d82f256'
  is: delegation
  target: '0x9fbc730fb42b78de92383e58c1c9dc438d066074'
  says: the account's code is an EIP-7702 delegation to 0x9fbc730f
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x01b511ad1fe4ed0d7ad915e928b403535d82f256'
  is: 11
  says: the account has sent 11 transactions; its key is in use
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x01b511ad1fe4ed0d7ad915e928b403535d82f256'
  is: '231451917679653'
  says: the account holds 0.00023 ETH
  for:
  - evidence-3
- id: recover
  bytecode: '0x9fbc730fb42b78de92383e58c1c9dc438d066074'
  has: 60015afa15
  says: the logic calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: cmpself
  bytecode: '0x9fbc730fb42b78de92383e58c1c9dc438d066074'
  has: 5b90503014155f61030056
  says: the recovered address is compared with the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sponsor
  bytecode: '0x9fbc730fb42b78de92383e58c1c9dc438d066074'
  has: 8116330361043e57
  says: the signed function requires the caller to be the sponsor named in the request
  for:
  - evidence-1
  - what
- id: selfgate
  bytecode: '0x9fbc730fb42b78de92383e58c1c9dc438d066074'
  has: '30330361021857'
  says: the unsigned entry to the same action reverts unless the account calls itself
  for:
  - evidence-2
  - what
- id: selfsel
  bytecode: '0x9fbc730fb42b78de92383e58c1c9dc438d066074'
  has: 63ab59e3281461014957
  says: the dispatcher sends selector 0xab59e328 to the entry whose self-call gate is above
  for:
  - evidence-2
- id: no1271
  selector: '0x9fbc730fb42b78de92383e58c1c9dc438d066074'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature
  for:
  - action
  - evidence-1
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
- id: stranger-ab59e328
  call: '0x01b511ad1fe4ed0d7ad915e928b403535d82f256'
  data: '0xab59e32800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x29c3b7ee'
  says: entry 0xab59e328, called at the account by another address, reverts 0x29c3b7ee before it acts
  for:
  - evidence-2
  - what
  - notes
- id: stranger-3f707e6b
  call: '0x01b511ad1fe4ed0d7ad915e928b403535d82f256'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x29c3b7ee'
  says: entry 0x3f707e6b, called at the account by another address, reverts 0x29c3b7ee before it acts
  for:
  - evidence-2
  - what
  - notes
- id: stranger-62c06767
  call: '0x01b511ad1fe4ed0d7ad915e928b403535d82f256'
  data: '0x62c0676700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x29c3b7ee'
  says: entry 0x62c06767, called at the account by another address, reverts 0x29c3b7ee before it acts
  for:
  - evidence-2
  - what
  - notes
- id: stranger-4205c074
  call: '0x01b511ad1fe4ed0d7ad915e928b403535d82f256'
  data: '0x4205c074000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x29c3b7ee'
  says: entry 0x4205c074, called at the account by another address, reverts 0x29c3b7ee before it acts
  for:
  - evidence-2
  - what
  - notes
- id: self-passes-guard
  call: '0x01b511ad1fe4ed0d7ad915e928b403535d82f256'
  data: '0xab59e32800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x01b511ad1fe4ed0d7ad915e928b403535d82f256'
  reverts_with: '0x203d82d8'
  says: the same call from the account itself gets past that check and fails later (0x203d82d8), so 0x29c3b7ee is the caller check
  for:
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-01b511ad, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegating to unverified logic at 0x9fbc730f: the signed request is accepted
    only when it recovers the account itself, no ERC-1271 path, other entry points only for self-calls. INFORMATIONAL
    PQ-20 notice, funds-locked if the account takes this logic as real code. Bytecode evidence, so a candidate.
    Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 0x98e4eb20 reverts unless ecrecover is nonzero and == ADDRESS (0x2ec-0x41e, disassembled), with sponsor==CALLER; other entries need CALLER==ADDRESS; the account is a 7702 delegation and holds ETH"
  claims: "1179a3d38607661c28d25ab221a2d293032120d46156676cb03cb120b33cd743"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Recovery compares with ADDRESS, the sponsor gate and self-call gates are in the bytecode, no ERC-1271; a live user account (nonce 11) holding 0.00023 ETH."
  claims: "b593aef4c07301e9ae8851883d29864e24b86218715a17baffbea02c7ffd16d6"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Recovery compared with ADDRESS, sponsor and self-call gates in bytecode, stranger calls revert 0x29c3b7ee while the self call passes, no 0x1626ba7e; live delegation holding 0.00023 ETH"
  claims: "2645914dee3e91f1072816d21c6b457b4a179c26e6b689d722b780cc14d56ab0"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (9 ok, 2 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "c81ad16838be98eb373e1b742e171e72056835dd513ace541067a91e00b18dc8"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 30 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "754d5f602a5ee590b89e412c190e542bf4a086e157391332355e8b1f2b4e81cb"
related: []
---

## What happens

This account runs unverified logic through an EIP-7702 delegation, which keeps working. Its main action runs when the account calls itself, or when a sponsor sends a request signed by the account's own key. As real code its key would recover nothing and it could not send transactions.

## Evidence

- The [delegated logic](https://etherscan.io/address/0x9fbc730fb42b78de92383e58c1c9dc438d066074#code) accepts a sponsor's request only when the signature recovers the account itself, and has no ERC-1271 path.
- Its other [entry points](https://etherscan.io/address/0x9fbc730fb42b78de92383e58c1c9dc438d066074#code) that act for the account run only when the account calls itself.
- The [account](https://etherscan.io/address/0x01b511ad1fe4ed0d7ad915e928b403535d82f256) delegates to this logic, has nonce 11 and holds 0.00023 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic at 0x9fbc730fb42b78de92383e58c1c9dc438d066074. Read from its runtime code: function 0x98e4eb20 requires the caller to equal an address argument (the sponsor, offset 0x287), calls the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL at 0x2e3), and reverts unless the recovered address is nonzero and equal to ADDRESS, the account itself (0x419). It then marks the request hash used and jumps to the shared action routine at 0x1dae (deadline, fee at most 10,000 basis points). Function 0xab59e328 reaches the same routine with no signature, but only when CALLER equals ADDRESS (0x17e); 0x3f707e6b, 0x4205c074 and 0x62c06767 carry the same self-call gate. 0x91dd7346 is a callback that answers only a fixed caller under a transient flag set inside the account's own call. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending, so its ETH would lock.

### Checks

- Header facts: this address alone, at block 26,438,999; 31 addresses run this code.
- Ruled out: an ERC-1271 path or stored key: the selector 0x1626ba7e is absent from the runtime code, there is one call to the precompile, and its result is compared only with ADDRESS.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile forwards GAS, all remaining gas.
- Ruled out: the dossier's latest transactions (selector 0x39ecce49) as uses of this logic: they are the account's own transactions to another contract, 0x227be0f88ecb7899a0e6e0347888b909d622c8e1, so they show the account is in use but not a recovery here.
- Ruled out: the 30 other accounts that run this code: each is its own row; this card is about this account's state only.
- Copies (#3670): 30 accounts on this code are in use at the card's block (they hold ETH, or were called in the 90 days to block 26,660,000) and form its copies list; the earlier count, 31, was every account the scan found on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: copies 31 -> 30, the in-use accounts, with their list (#3670, parithosh:01a25a43-beea).
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
