---
id: contract-4b078cfb-7702-own-key-only
format: 2
title: Account's own signed calls stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; keeping its EIP-7702 delegation avoids
  it.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b078cfbbb5af94e0785ebe69026efff5d19a10f'
  code: bytecode
  code_url: https://etherscan.io/address/0x4b078cfbbb5af94e0785ebe69026efff5d19a10f#code
  copies: 423
  family: '0x01aa73b0c0235e8d45f04139a4b4b6825ff1a92503f315d1137d06d630f1d935'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the EIP-7702 delegation, or move the ETH out or switch to logic with another key, before this account
  takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x4b078cfbbb5af94e0785ebe69026efff5d19a10f'
  is: delegation
  target: '0x40a4382dcd16c92690f6b0af71335a833ee98cab'
  says: the account's code is an EIP-7702 delegation to this logic
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x4b078cfbbb5af94e0785ebe69026efff5d19a10f'
  is: 2
  says: the account's nonce is 2
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4b078cfbbb5af94e0785ebe69026efff5d19a10f'
  is: '179127598063262'
  says: the account holds about 0.00018 ETH
  for:
  - action
  - evidence-3
  - what
  - whose
- id: store
  storage: '0x4b078cfbbb5af94e0785ebe69026efff5d19a10f'
  slot: 0
  is: 1
  says: 'the logic''s nonce in slot 0 is 1 at this account: one signed call ran'
  for:
  - evidence-2
  - evidence-3
  - what
- id: own
  bytecode: '0x40a4382dcd16c92690f6b0af71335a833ee98cab'
  has: 6001600160a01b0381163014
  says: the recovered address is masked and compared with ADDRESS, the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecr
  bytecode: '0x40a4382dcd16c92690f6b0af71335a833ee98cab'
  has: 60019060a0016020604051602081039080840390855afa
  says: the logic calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: badsig
  bytecode: '0x40a4382dcd16c92690f6b0af71335a833ee98cab'
  has: '62616420736967'
  says: the failed comparison reverts with "bad sig"
  for:
  - evidence-1
- id: valzero
  bytecode: '0x40a4382dcd16c92690f6b0af71335a833ee98cab'
  has: 5f865af1
  says: the signed call's CALL sends zero value
  for:
  - evidence-2
  - what
- id: sel1271
  selector: '0x40a4382dcd16c92690f6b0af71335a833ee98cab'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 answer
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4b078cfb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-38, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Account with an EIP-7702 delegation to unverified logic 0x40a4382d (read from bytecode): a signed
    call runs only when ECDSA recovers the account''s own address, else it reverts; no ERC-1271 path, no stored
    key; its one CALL sends no ETH. As real code its key would recover nothing and EIP-3607 stops its transactions,
    so its small ETH balance would lock; as a delegation all keeps working. PQ-20, INFORMATIONAL (was LOW), funds-locked.
    Candidate on bytecode evidence; who holds the key is not established. The family''s replays belong to other
    accounts and are not cited. Refuter agreed, no objection; no correction.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg, own (recovered == ADDRESS), sel1271 absent and valzero settle the own-key-only 7702 logic; bal and store back the holdings and the one signed call"
  claims: "3cc8a2070ed522f308361f6add4a986986e4ef87146bba82cf91db2331557aac"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run ok: signed call recovers to ADDRESS only (bad sig), zero-value CALL, no 1271, three selectors, nonce and ETH balance match; no duplicate."
  claims: "eb4204f0a081c0bac8978ff161aa276343c72ceba053a0144859f97109174736"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own and badsig show the signed call reverts 'bad sig' unless ECDSA recovers ADDRESS; sel1271 absent, valzero shows its CALL sends no ETH; deleg, store and bal back evidence-3"
  claims: "5ad8dbbb6104f3bd9764c5b909a5f93a79d69e40e83c8a9336f127682a8de582"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (9 ok, 2 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "6c73633561519c479d878b3d46ffa6db25ff2d29168a7f6fbd1d6c88ff560bcb"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 159 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "da2cae84ff689465c009a6ace9e916d73d56cccde44a5e58729e0856adef8026"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 423, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "fd4b2a3b1358bf996c20178b58d3984b4905dfcd725df4a3c8c0152508f5ec94"
related: []
---

## What happens

This account runs its logic through an EIP-7702 delegation, which keeps working. Its signed call runs only when ECDSA recovers the account itself; no other key counts. As real code its key recovers nothing and it cannot send transactions; the logic sends no ETH, so its ETH stays.

## Evidence

- The [logic](https://etherscan.io/address/0x40a4382dcd16c92690f6b0af71335a833ee98cab#code) recovers the signer and reverts with "bad sig" unless it is the account's own address.
- The [logic](https://etherscan.io/address/0x40a4382dcd16c92690f6b0af71335a833ee98cab#code) has no ERC-1271 answer, stores only a nonce, and its one call sends no ETH.
- The [account](https://etherscan.io/address/0x4b078cfbbb5af94e0785ebe69026efff5d19a10f) delegates to it, has nonce 2, holds about 0.00018 ETH, and its logic nonce of 1 shows one signed call ran.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x40a4382dcd16c92690f6b0af71335a833ee98cab (unverified, 1,211 bytes, no admin, read from its disassembly). Three selectors: 0x8b084ec9 (a signed call: target, data, deadline, v, r, s), 0xaffed0e0 (reads the nonce in slot 0) and 0xeb18ef5b (the hash). The signed call checks the deadline, hashes chainid, address(this), the slot-0 nonce, the target, keccak(data) and the deadline, wraps it in the Ethereum Signed Message prefix, calls the ecrecover precompile with all remaining gas, and reverts with "bad sig" unless the result is non-zero and equal to ADDRESS. It then increments the nonce and CALLs the target with zero value. The whole code rejects any call value at entry. There is no msg.sender branch, no stored key and no ERC-1271 function. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for its key, so the signed call reverts, and EIP-3607 stops it sending transactions; the logic never sends ETH, so the ETH it holds would stay.

### Checks

- Header facts: this address alone, at block 26,438,999; 424 addresses run this code.
- Ruled out: an ERC-1271 or second-key path: isValidSignature(bytes32,bytes) is absent, the code has only the three selectors above, and its only storage is the nonce in slot 0 (1 at the block).
- Ruled out: breaks by itself: the recovery forwards all remaining gas (GAS before STATICCALL), so no gas amount is fixed; the family's replays (0x2c38675f..., 0x589d695c...) are other accounts' transactions that succeed under EIP-8151 alone, and are not cited.
- Ruled out: a direct path that survives migration: the logic checks no caller; the account's only other way to act is sending transactions as an EOA, which EIP-3607 stops once it has real code.
- Ruled out: unused address: nonce 2 and logic nonce 1 at the block; transaction 0x1369d977... (block 26,422,191, to Multicall3) carries this account's delegation in its authorization list, read with cast tx.
- Copies (#3670): 423 accounts delegate to this code at the card's block; the copies list names them all.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: copies 424 -> 159, in use (#3670).
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
- 2026-12-24: copies 159 -> 423, every account on the delegate at the block (#4188).
