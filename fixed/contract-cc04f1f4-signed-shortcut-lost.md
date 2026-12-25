---
id: contract-cc04f1f4-signed-shortcut-lost
format: 2
title: Smart account's signed operations stop if its owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc04f1f4ea249ea2d540e47fb225a469c199eb8c'
  code: bytecode
  code_url: https://etherscan.io/address/0xcc04f1f4ea249ea2d540e47fb225a469c199eb8c#code
  proxy_of: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  copies: 8
  family: 97e0c34d975106d2f446b1ef359824f1
  upgradeable: 'yes'
  admin: '0x9077429735d106dbf8e76ccc22874d76a6bf09f3'
value:
  usd: 92
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call the account directly, or upgrade it to logic that accepts the new account, before moving the owner
  key's account to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  has: 60019060a0016020604051602081039080840390855afa
  says: the logic calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the operation hash is signed as an Ethereum signed message
  for:
  - what
- id: owner-cmp
  bytecode: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  has: 5b6001546c01000000000000000000000000900473ffffffffffffffffffffffffffffffffffffffff90811691
  says: the recovered address is compared with the owner stored in slot 1
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  has: 1626ba7e
  absent: true
  says: the logic holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  has: 20c13b0b
  absent: true
  says: the logic holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: impl
  storage: '0xcc04f1f4ea249ea2d540e47fb225a469c199eb8c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004cc8335e1368e1f7fcadced71d34da6e60a8a699'
  says: the proxy runs the logic at 0x4cc8335e
  for:
  - evidence-1
- id: owner
  call: '0xcc04f1f4ea249ea2d540e47fb225a469c199eb8c'
  fn: owner()(address)
  is: '0x9077429735d106dbf8e76ccc22874d76a6bf09f3'
  says: the account's owner key
  for:
  - what
  - whose
- id: ep
  call: '0xcc04f1f4ea249ea2d540e47fb225a469c199eb8c'
  fn: entryPoint()(address)
  is: '0x0576a174d229e3cfa37253523e645a78a0c91b57'
  says: the ERC-4337 entry point the account trusts
  for:
  - what
- id: op-nonce
  call: '0xcc04f1f4ea249ea2d540e47fb225a469c199eb8c'
  fn: nonce()(uint256)
  is: '37'
  says: the account has validated 37 signed operations
  for:
  - what
- id: owner-eoa
  code: '0x9077429735d106dbf8e76ccc22874d76a6bf09f3'
  is: empty
  says: the owner has no code today, so its signatures recover
  for:
  - what
- id: owner-nonce
  nonce: '0x9077429735d106dbf8e76ccc22874d76a6bf09f3'
  is: 0
  says: the owner has never sent a transaction itself
  for:
  - notes
- id: exec-owner
  call: '0xcc04f1f4ea249ea2d540e47fb225a469c199eb8c'
  data: '0xb61d27f60000000000000000000000009077429735d106dbf8e76ccc22874d76a6bf09f3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9077429735d106dbf8e76ccc22874d76a6bf09f3'
  is: 0x
  says: execute succeeds when the owner calls it directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0xcc04f1f4ea249ea2d540e47fb225a469c199eb8c'
  data: '0xb61d27f60000000000000000000000009077429735d106dbf8e76ccc22874d76a6bf09f3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: execute refuses a caller that is neither the owner nor the entry point
  for:
  - evidence-2
  - what
- id: upg-owner
  call: '0xcc04f1f4ea249ea2d540e47fb225a469c199eb8c'
  data: '0x3659cfe60000000000000000000000004cc8335e1368e1f7fcadced71d34da6e60a8a699'
  from: '0x9077429735d106dbf8e76ccc22874d76a6bf09f3'
  is: 0x
  says: the owner can upgrade the account directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upg-other
  call: '0xcc04f1f4ea249ea2d540e47fb225a469c199eb8c'
  data: '0x3659cfe60000000000000000000000004cc8335e1368e1f7fcadced71d34da6e60a8a699'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: upgradeTo refuses anyone but the owner
  for:
  - evidence-2
  - what
- id: init
  call: '0xcc04f1f4ea249ea2d540e47fb225a469c199eb8c'
  fn: initialize(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  reverts_with: 'Initializable: contract is already initialized'
  says: the owner cannot be reset through initialize
  for:
  - notes
- id: deposit
  call: '0x0576a174d229e3cfa37253523e645a78a0c91b57'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcc04f1f4ea249ea2d540e47fb225a469c199eb8c'
  is: '19103043655047974'
  says: the account's deposit at the entry point
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcc04f1f4ea249ea2d540e47fb225a469c199eb8c'
  is: '51197209400355561'
  says: the account holds about 0.0512 ETH
  for:
  - what
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; a delegation still recovers
  for:
  - what
- id: validate-sel
  bytecode: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  has: '3a871cdd'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-open
  call: '0x0576a174d229e3cfa37253523e645a78a0c91b57'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "the EntryPoint 0x0576a174... runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cc04f1f4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: The 0x4cc8335e family''s parent (richest proxy): user operations run only when ecrecover, given
    all remaining gas, returns owner 0x9077 in slot 1, with no ERC-1271 selector; the owner can still call execute
    and upgradeTo directly, and other callers are refused. Moved from signer-upgrade-only to signed-shortcut-lost,
    INFORMATIONAL (PQ-19), a candidate because the logic is unverified. It holds 0.0512 ETH (the 0.019 ETH EntryPoint
    deposit is not counted); 37 operations validated. The refuter agrees; no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the bytecode ecrecover against the owner in slot 1, the operation count, and the owner direct execute and upgradeTo paths with other callers refused. PQ-19 at INFORMATIONAL fits; the card stays a candidate on bytecode evidence."
  claims: "1520824fb10065cc0e7221db5920b36e8c05f08c65200705a10a06ddc77f2003"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "a5caeb50afb8977aa4674a82fcd0622f621f4a1be8ea689725af35049db7153a"
related: []
---

## What happens

This ERC-4337 smart account holds 0.05 ETH and has run 37 operations its owner signed with ECDSA; the owner can also call and upgrade it directly. If the owner's account takes real code, it can send its own operation to the EntryPoint: its wallet runs first and vouches.

## Evidence

- The [account's logic](https://etherscan.io/address/0x4cc8335e1368e1f7fcadced71d34da6e60a8a699#code) recovers the signer with ecrecover and accepts the operation only when it is the stored owner.
- The [account](https://etherscan.io/address/0xcc04f1f4ea249ea2d540e47fb225a469c199eb8c#code) accepts execute and upgradeTo from its owner directly, and refuses other callers.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot holds 0x4cc8335e (unverified, SimpleAccount-style strings). validateUserOp, callable only by the entry point 0x0576a174, hashes the operation with the Ethereum signed-message prefix, recovers it through the ecrecover precompile with all remaining gas, and compares the result with the owner stored in slot 1 (upper 20 bytes); a mismatch fails validation. No ERC-1271 selector (final or legacy) is in the logic. execute accepts the entry point or the owner; upgradeTo accepts the owner only (eth_call from the owner succeeds, from another address it reverts). initialize reverts as already initialized, so the owner changes only through an upgrade the owner makes. The owner 0x9077 has no code and has sent no transaction itself; the operation nonce is 37. Under EIP-8151 an owner with real code no longer recovers, so user operations stop, while direct calls keep working.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: the row's earlier root issue (a key only an upgrade can replace): the owner can still execute and upgrade by direct calls, so what is lost is the signed path beside them.
- Ruled out: an ERC-1271 path for an owner with code: neither 0x1626ba7e nor 0x20c13b0b is in the logic's code.
- Ruled out: a fixed gas amount: the ecrecover call forwards all remaining gas (GAS before STATICCALL in the matched bytes).
- Ruled out: a key that cannot act: the owner has no code at the block and is presumed live although it has never sent a transaction.
- Ruled out: re-initialising to another owner: initialize reverts as already initialized.
- Ruled out: a break with nobody migrating: the dossier lists no replays for this code.
- Ruled out: the account's EntryPoint deposit (about 0.019 ETH, read with balanceOf on the entry point) is not counted in the value; the copies 0x4c451b29 and 0x3f17598e have their own cards.
- Covered by the amended text: the signer can be its own bundler: the EntryPoint 0x0576a174... takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
