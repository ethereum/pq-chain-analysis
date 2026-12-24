---
id: tkgasdelegate-39c9fb02-7702-own-key-only
format: 2
title: Account's funds lock if it takes its TKGasDelegate logic as real code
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
  address: '0x39c9fb0257c054609de6ea4f68391f072b860de3'
  name: TKGasDelegate
  project: turnkey
  code: verified
  code_url: https://etherscan.io/address/0x955d84139e7621bc571b117d8eb5d28a4a222c6f#code
  copies: 6048
  family: '0x0f6b384c86533e704d509661183bdc7b6a499c13bb9eb5fb2b8c01e700d3082c'
value:
  usd: 2426
  whose: users
  basis: held
activity:
  txs_90d: 1482
impact: funds-locked
action: Tell Turnkey account holders to keep the EIP-7702 delegation, or move to logic with another key, before
  taking real code.
evidence_level: source
checks:
- id: deleg
  code: '0x39c9fb0257c054609de6ea4f68391f072b860de3'
  is: delegation
  target: '0x955d84139e7621bc571b117d8eb5d28a4a222c6f'
  says: the account's code is an EIP-7702 delegation to the verified TKGasDelegate logic
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: cname
  source: '0x955d84139e7621bc571b117d8eb5d28a4a222c6f'
  file: src/TKGasStation/TKGasDelegate.sol
  line: 16
  has: contract TKGasDelegate is
  says: the verified logic the account delegates to is TKGasDelegate
  for:
  - name
  - what
- id: contact
  source: '0x955d84139e7621bc571b117d8eb5d28a4a222c6f'
  file: src/TKGasStation/TKGasDelegate.sol
  line: 15
  has: '@custom:security-contact security@turnkey.com'
  says: the verified logic names Turnkey's security contact
  for:
  - action
  - what
- id: anonce
  nonce: '0x39c9fb0257c054609de6ea4f68391f072b860de3'
  is: 5013
  says: the account is an EOA in use (nonce 5013)
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x39c9fb0257c054609de6ea4f68391f072b860de3'
  is: '1344542372793473175'
  says: the account holds 1.3445 ETH
  for:
  - evidence-3
- id: ctrnonce
  call: '0x39c9fb0257c054609de6ea4f68391f072b860de3'
  fn: nonce()(uint128)
  is: '3333'
  says: 'the logic''s stored nonce in this account is 3,333: that many signed actions have run through it'
  for:
  - evidence-3
- id: slot
  storage: '0x39c9fb0257c054609de6ea4f68391f072b860de3'
  slot: '0x34d5be385818fa5c8c4e7f9d5a028251d28ebab8aaf203a072d1dde2d49a1100'
  is: '0x0000000000000000000000000000000000000000000000000000000000000d05'
  says: the logic's one storage slot holds that nonce (0xd05) and nothing else
  for:
  - evidence-2
- id: domain
  call: '0x39c9fb0257c054609de6ea4f68391f072b860de3'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - TKGasDelegate
  - '1.1'
  - '1'
  - '0x39c9fb0257c054609de6ea4f68391f072b860de3'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: signatures are made under the TKGasDelegate EIP-712 domain bound to this account's address
  for:
  - notes
- id: own
  source: '0x955d84139e7621bc571b117d8eb5d28a4a222c6f'
  file: src/TKGasStation/TKGasDelegate.sol
  line: 105
  has: return ECDSA.recoverCalldata(_hash, _signature) == address(this);
  says: a signature counts only if ECDSA recovers the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: reqself
  source: '0x955d84139e7621bc571b117d8eb5d28a4a222c6f'
  file: src/TKGasStation/TKGasDelegate.sol
  line: 97
  has: require(_validateSignature(_hash, _signature), NotSelf());
  says: a signature that does not recover the account reverts
  for:
  - evidence-1
  - what
- id: valexec
  source: '0x955d84139e7621bc571b117d8eb5d28a4a222c6f'
  file: src/TKGasStation/TKGasDelegate.sol
  lines:
  - 88
  - 90
  has: _requireSelf(_hash, _signature);
  says: every signed execution checks the own-key signature before consuming the nonce
  for:
  - evidence-1
  - what
- id: exec1
  source: '0x955d84139e7621bc571b117d8eb5d28a4a222c6f'
  file: src/TKGasStation/TKGasDelegate.sol
  line: 265
  has: _validateExecute(hash, _signature, _nonceBytes);
  says: the single-call paths (execute, executeNoValueNoReturn) verify the signature before the call
  for:
  - evidence-1
  - what
- id: exec2
  source: '0x955d84139e7621bc571b117d8eb5d28a4a222c6f'
  file: src/TKGasStation/TKGasDelegate.sol
  line: 314
  has: _validateExecute(hash, _signature, _nonceBytes);
  says: the typed batch path verifies the signature before the calls
  for:
  - evidence-1
  - what
- id: exec3
  source: '0x955d84139e7621bc571b117d8eb5d28a4a222c6f'
  file: src/TKGasStation/TKGasDelegate.sol
  line: 377
  has: _validateExecute(hash, _signature, _nonceBytes);
  says: the encoded batch path verifies the signature before the calls
  for:
  - evidence-1
  - what
- id: burn
  source: '0x955d84139e7621bc571b117d8eb5d28a4a222c6f'
  file: src/TKGasStation/TKGasDelegate.sol
  line: 220
  has: _requireSelf(hash, _signature);
  says: burnNonce also needs the account's own signature
  for:
  - evidence-1
  - what
- id: state
  source: '0x955d84139e7621bc571b117d8eb5d28a4a222c6f'
  file: src/TKGasStation/TKGasDelegate.sol
  lines:
  - 55
  - 57
  has: uint128 nonce;
  says: 'the logic''s only stored state is the nonce: no owner or other key'
  for:
  - action
  - evidence-2
  - what
  - whose
- id: e1271
  source: '0x955d84139e7621bc571b117d8eb5d28a4a222c6f'
  file: src/TKGasStation/TKGasDelegate.sol
  lines:
  - 122
  - 126
  has: if (_validateSignature(_hash, _signature)) {
  says: its ERC-1271 reply accepts the same own-key signature only
  for:
  - evidence-2
  - what
- id: plain
  call: '0x39c9fb0257c054609de6ea4f68391f072b860de3'
  fn: executeNoValueNoReturn(bytes)
  args:
  - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d05ffffffff0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: '0x8baa579f'
  says: a plain caller without the account's signature cannot run a call through the account
  for:
  - what
- id: usetx
  tx: '0xb1a8f4483efd495d83d83532e380ae2435aee7b4d4b4230b58c1966f1d0ab91c'
  to: '0x5af5194b4b0909eb978e3cf1e25333852277f07d'
  ok: true
  says: a relayer ran a call signed by this account through the contract 0x5af5194b...f07d, which calls the account's
    logic
  for:
  - evidence-3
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
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-39c9fb02-own, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account (nonce 5013; 1.34 ETH) delegated to Turnkey''s verified TKGasDelegate 0x955d...2c6f.
    Every signed entry point and burnNonce require recoverCalldata(...) == address(this) (line 105), and the ERC-1271
    reply uses the same test; the only stored state is the nonce; no caller-checked path. Re-rated LOW -> INFORMATIONAL
    PQ-20 notice, impact funds-locked (the family replay reverts with the logic as real code at the account). Fix:
    keep the delegation. The older TKGasDelegate cards (d9f4a02d, 2a7465b2) still say LOW/liveness. Refuter agreed
    with no objection.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 6,048, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "602224a5a30e6ae29ad3a7c078eec7361543ecb179b3d2823a2e37dc81da778d"
related: []
---

## What happens

This account runs Turnkey's TKGasDelegate logic through an EIP-7702 delegation, which keeps working. Its signed calls, batches and nonce burns run only if the signature recovers to the account itself. As real code it could not sign, and EIP-3607 stops it sending: its funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0x955d84139e7621bc571b117d8eb5d28a4a222c6f#code) runs a signed call, batch or nonce burn only when ECDSA recovers the account's own address.
- The [same logic](https://etherscan.io/address/0x955d84139e7621bc571b117d8eb5d28a4a222c6f#code) stores only a nonce, and its ERC-1271 reply accepts the same own-key signature only.
- The [account](https://etherscan.io/address/0x39c9fb0257c054609de6ea4f68391f072b860de3) delegates to it, holds 1.34 ETH and has run 3,333 signed actions, such as [this one](https://etherscan.io/tx/0xb1a8f4483efd495d83d83532e380ae2435aee7b4d4b4230b58c1966f1d0ab91c).

## Reviewer notes

### Mechanism

The address is an EOA (nonce 5013) whose code is the EIP-7702 indicator to 0x955d84139e7621bc571b117d8eb5d28a4a222c6f (TKGasDelegate, verified, no proxy). Every state-changing path is open to any caller and gated by a signature: the execute forms reach _validateExecute at line 265, the batch forms at 314 and 377; _validateExecute (88-90) calls _requireSelf (96-97), then consumes the nonce; burnNonce calls _requireSelf (220). _validateSignature (104-105) requires ECDSA.recoverCalldata(hash, signature) == address(this); isValidSignature (122-126) uses the same test. The only stored state is the nonce (55-57; 3,333 at the block). As real code, ecrecover would return nothing for the key, every signed path would revert, and EIP-3607 would stop the key sending: the 1.34 ETH would lock.

### Checks

- Header facts: this address alone, at block 26,438,999; 6,048 accounts delegate to this code.
- Ruled out: ERC-1271 or a stored key: only the nonce is stored (55-57); isValidSignature answers only the own key (122-126).
- Ruled out: a direct path: none acts without the signature; a plain caller's executeNoValueNoReturn reverts. Today the delegated key also sends ordinary transactions, which real code would stop (EIP-3607).
- Ruled out: breaks-by-itself: replay 0xaf23...930b (account 0xc3a0...6c62, relayed via 0x5af5...f07d, limit 86,472, 84,575 used) reverts under EIP-8151 alone on its sender's tight limit: the gas question of the contract it calls, not this account's, which has no failing replay. Replay 0x9f77...c75 passes (+200 gas).
- Ruled out: replay evidence: 0x9f77...c75 (another account) reverts under eip8151_self_real_code, but it runs through 0x5af5...f07d, whose checks were not read; not cited.
- Ruled out: unused-implementation: this is a live account (3,333 signed actions); the other 6,048 accounts are their own rows.
- Ruled out: rating conflict: filed cards tkgasdelegate-39c9fb02, -d9f4a02d and -2a7465b2 (7702-own-key-only) rate this logic LOW; under the rulings a holder-migration notice is INFORMATIONAL, and with every exit own-key-gated the impact is funds-locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 6,049 -> 6,048, every account on the delegate at block 26,438,999 (#3670).
