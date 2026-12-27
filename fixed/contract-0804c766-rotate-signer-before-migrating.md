---
id: contract-0804c766-rotate-signer-before-migrating
format: 2
title: Paymaster's signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key moves to real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0804c76639a56c10bdaf79c328cf139005352b6e'
  code: bytecode
  code_url: https://etherscan.io/address/0x0804c76639a56c10bdaf79c328cf139005352b6e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc9d0fc2d76ef867241bac8748f97ead142b69fa4'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 44
impact: liveness
action: Replace the signer with setSigner before moving the signer key's account to real code.
evidence_level: executed
checks:
- id: recover
  bytecode: '0x0804c76639a56c10bdaf79c328cf139005352b6e'
  has: 0390855afa1580
  says: the precompile call passes all remaining gas (GAS then STATICCALL)
  for:
  - what
- id: cmp
  bytecode: '0x0804c76639a56c10bdaf79c328cf139005352b6e'
  has: 6001549091505f906001600160a01b0380841691161415
  says: the recovered address is compared with the signer stored in slot 1; inequality marks the signature failed
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x0804c76639a56c10bdaf79c328cf139005352b6e'
  fn: signer()(address)
  is: '0xc9d0fc2d76ef867241bac8748f97ead142b69fa4'
  says: the stored signer
  for:
  - action
  - what
- id: owner
  call: '0x0804c76639a56c10bdaf79c328cf139005352b6e'
  fn: owner()(address)
  is: '0xc9d0fc2d76ef867241bac8748f97ead142b69fa4'
  says: the owner is the same key as the signer
  for:
  - action
  - justification
  - what
  - whose
- id: signer-eoa
  code: '0xc9d0fc2d76ef867241bac8748f97ead142b69fa4'
  is: empty
  says: the signer and owner key has no code yet
  for:
  - notes
- id: paused
  call: '0x0804c76639a56c10bdaf79c328cf139005352b6e'
  fn: paused()(bool)
  is: false
  says: the paymaster is not paused
  for:
  - what
- id: ep
  call: '0x0804c76639a56c10bdaf79c328cf139005352b6e'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the EntryPoint it serves
  for:
  - what
- id: maxcost
  call: '0x0804c76639a56c10bdaf79c328cf139005352b6e'
  data: '0x8f0569c1'
  is: '0x0000000000000000000000000000000000000000000000004563918244f40000'
  says: the per-operation cost cap is 5 ETH
  for:
  - notes
- id: deposit
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0804c76639a56c10bdaf79c328cf139005352b6e'
  is: 264047119777397571
  says: the paymaster's deposit at the EntryPoint, 0.264 ETH
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0804c76639a56c10bdaf79c328cf139005352b6e'
  is: 0
  says: the paymaster itself holds no ETH
  for:
  - whose
- id: withdraw
  call: '0x0804c76639a56c10bdaf79c328cf139005352b6e'
  data: '0x205c2878000000000000000000000000c9d0fc2d76ef867241bac8748f97ead142b69fa400000000000000000000000000000000000000000000000003aa1574da4bfb43'
  from: '0xc9d0fc2d76ef867241bac8748f97ead142b69fa4'
  is: 0x
  says: the owner can withdraw the whole deposit with withdrawTo
  for:
  - whose
- id: rotate
  call: '0x0804c76639a56c10bdaf79c328cf139005352b6e'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xc9d0fc2d76ef867241bac8748f97ead142b69fa4'
  is: 0x
  says: setSigner succeeds when the owner calls it directly
  for:
  - action
  - justification
  - what
- id: rotate-deny
  call: '0x0804c76639a56c10bdaf79c328cf139005352b6e'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x3cc44c0a462cd4e9c0ab15028f65b353f7df1de8'
  reverts_with: not-owner
  says: setSigner reverts for anyone but the owner
  for:
  - what
- id: no1271
  selector: '0x0804c76639a56c10bdaf79c328cf139005352b6e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
- id: no1271old
  selector: '0x0804c76639a56c10bdaf79c328cf139005352b6e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - evidence-1
- id: tx
  tx: '0xb94c4ad197823e31449abb16d29cf5e7f2c0181eff45164b2d8ef17d81b5edc5'
  to: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  ok: true
  says: a sponsored operation through the EntryPoint at block 26,352,276
  for:
  - evidence-2
  - what
- id: replay-code
  replay: '0xb94c4ad197823e31449abb16d29cf5e7f2c0181eff45164b2d8ef17d81b5edc5'
  run: eip8151_signer_code
  ok: false
  says: under EIP-8151 with real code at the signer the transaction reverts
  for:
  - evidence-2
  - justification
  - what
- id: replay-7702
  replay: '0xb94c4ad197823e31449abb16d29cf5e7f2c0181eff45164b2d8ef17d81b5edc5'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer it succeeds
  for:
  - evidence-2
  - what
- id: replay-plain
  replay: '0xb94c4ad197823e31449abb16d29cf5e7f2c0181eff45164b2d8ef17d81b5edc5'
  run: eip8151
  ok: true
  says: under EIP-8151 alone it succeeds
  for:
  - evidence-2
- id: validate-sel
  bytecode: '0x0804c76639a56c10bdaf79c328cf139005352b6e'
  has: '52b7512c'
  says: the runtime code has the validatePaymasterUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: setter-ok
  call: "0x0804c76639a56c10bdaf79c328cf139005352b6e"
  data: "0x6c19e783000000000000000000000000abababababababababababababababababababab"
  from: "0xc9d0fc2d76ef867241bac8748f97ead142b69fa4"
  is: "0x"
  says: the owner replaces the signer by a direct call (setSigner), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0x0804c76639a56c10bdaf79c328cf139005352b6e"
  data: "0x6c19e783000000000000000000000000abababababababababababababababababababab"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call the contract reads the new signer"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0804c766, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified ERC-4337 paymaster: sponsors only operations its stored ECDSA signer approves; live;
    the owner can replace the signer. PQ-17 INFORMATIONAL. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified ERC-4337 paymaster: sponsors only operations its stored ECDSA signer approves, all gas forwarded; live; owner can setSigner. Bytecode, call and replay checks back each part. PQ-17 INFORMATIONAL."
  claims: "6bcc201ae9f6112ef26916dad99dfc4fb37ab229bf0551761c0091b1a8c02c6a"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers the stored signer in the bundler's transaction, before the signer's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "e269b22caabb8ac61595b42589800ac58e5a464f142ffbcacb86b8386a5ddb14"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "ee5a78ea81094eae49d9a76f7b56418c8f7fe0e6380cd5fac3e60b09f0796191"
related: []
---

## What happens

This paymaster pays gas from its EntryPoint deposit for user operations its stored signer approves with ECDSA. The path is live: used on 2026-11-06. If the signer key moves to real code, approvals fail; no vouch can be set in the bundler's validation. Only the owner, the same key, replaces it.

## Evidence

- The [code](https://etherscan.io/address/0x0804c76639a56c10bdaf79c328cf139005352b6e#code) compares the recovered address with the stored signer, and has no ERC-1271 path.
- A [sponsored operation](https://etherscan.io/tx/0xb94c4ad197823e31449abb16d29cf5e7f2c0181eff45164b2d8ef17d81b5edc5) reverts when replayed with real code at the signer, and passes with a delegation.

## Reviewer notes

### Mechanism

Unverified ERC-4337 verifying paymaster for EntryPoint 0x4337084d (v0.8). validatePaymasterUserOp (0x52b7512c) requires the EntryPoint as caller, the paused flag clear (slot 1, byte 20) and maxCost at most the cap in slot 2 (5 ETH), then recovers the paymasterAndData signature with a STATICCALL to the precompile that forwards all gas (GAS STATICCALL at 0xf39), and compares the result with the signer in slot 1 at 0x935; a mismatch or zero address sets the validation failure bit, so the EntryPoint rejects the operation. setSigner (0x6c19e783) and transferOwnership are owner-only (revert not-owner); owner and signer are the same EOA 0xc9d0, which calls them directly without a signature, so it can still rotate after moving to code. The deposit (0.264 ETH) is withdrawable by the owner through withdrawTo.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount: the only precompile call forwards GAS.
- Ruled out: a break under EIP-8151 alone: the replay's eip8151 run succeeds; only real code at the signer reverts it.
- Ruled out: the replay failing on another signed step: the operation's sender 0x5dc7b8d9 is an EIP-7702 account with its own key, not the paymaster signer.
- Ruled out: an implementation used by proxies: the address holds its own state (signer, owner, deposit) and was called on 2026-11-06.
- Covered: the owner 0xc9d0…9fa4 replaces the signer by setSigner, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.
