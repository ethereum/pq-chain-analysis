---
id: contract-fc383f14-signer-upgrade-only
format: 2
title: 'Traders'' margin locks if a gateway''s fixed signer takes real code'
status: confirmed
severity: HIGH
justification: 'If the signer takes real code, traders can''t get margin back or make it vouch; only new code set by the admin helps.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc383f148f221eb72e17d9a1a2f198ce90f9b46c'
  code: bytecode
  code_url: https://etherscan.io/address/0xfc383f148f221eb72e17d9a1a2f198ce90f9b46c#code
  proxy_of: '0xefe3196220114336035e63cb59f66d731476f2e4'
  copies: 2
  family: b1102d9b1952fa4cc989a92db4be12ac
  upgradeable: 'yes'
  admin: '0x716ca912728505438eeb118db014104cc74e6f0d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: funds-locked
unfixed: third-party
action: 'Install gateway code whose event signer can be replaced, before that key''s account takes real code.'
evidence_level: executed
checks:
- id: impl
  storage: '0xfc383f148f221eb72e17d9a1a2f198ce90f9b46c'
  slot: 1
  is: '0xefe3196220114336035e63cb59f66d731476f2e4'
  says: slot 1 of the proxy holds the implementation it delegate-calls
  for:
  - proxy_of
  - what
- id: implcall
  call: '0xfc383f148f221eb72e17d9a1a2f198ce90f9b46c'
  fn: implementation()(address)
  is: '0xefe3196220114336035e63cb59f66d731476f2e4'
  says: the proxy reports this implementation
  for:
  - proxy_of
- id: delegate
  bytecode: '0xfc383f148f221eb72e17d9a1a2f198ce90f9b46c'
  has: 6001546001600160a01b0316365f80375f5f365f845af4
  says: the proxy's fallback delegate-calls the address in slot 1 with the full calldata
  for:
  - proxy_of
  - what
- id: upgrade
  bytecode: '0xfc383f148f221eb72e17d9a1a2f198ce90f9b46c'
  has: 5f546001600160a01b031633146101b457604051634755657960e01b815260040160405180910390fd5b600180546001600160a01b0319166001600160a01b0383169081179091
  says: setImplementation requires the caller to be the admin in slot 0 and writes the new implementation into slot
    1
  for:
  - action
  - evidence-3
  - justification
  - upgradeable
  - what
- id: admin
  storage: '0xfc383f148f221eb72e17d9a1a2f198ce90f9b46c'
  slot: 0
  is: '0x716ca912728505438eeb118db014104cc74e6f0d'
  says: the admin in slot 0
  for:
  - action
  - evidence-3
  - justification
  - upgradeable
  - what
- id: admincode
  code: '0x716ca912728505438eeb118db014104cc74e6f0d'
  is: contract
  bytes: 7312
  says: the admin is a contract
  for:
  - action
  - evidence-3
  - upgradeable
- id: cmp
  bytecode: '0xefe3196220114336035e63cb59f66d731476f2e4'
  has: 7f0000000000000000000000004c35df6d4162a43acf6c418ec3d8cf1568d7a55b6001600160a01b0316816001600160a01b031614612de157604051638baa579f
  says: the recovered address is compared with the constant 0x4c35...a55b and the call reverts with InvalidSignature
    otherwise
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0xefe3196220114336035e63cb59f66d731476f2e4'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
- id: no1271
  selector: '0xefe3196220114336035e63cb59f66d731476f2e4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - evidence-1
- id: getter
  call: '0xfc383f148f221eb72e17d9a1a2f198ce90f9b46c'
  data: '0xc323acb6'
  is: '0x0100000000000000000000010000000000000000000000000000000000000000020000000000000000000001000000000000000000000000000000000000000000000000000000000000000006a4e8bdfa75c50382a3df261c47f8e534904218000000000000000000000000d64701cfbb1d9e11bd14aabe123826912c9abfb800000000000000000000000089eb2d7bfdd61dec26df2592e8e58d59e730d0cf000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000967ca2603ad965fdd773eb86d9e65c09417aa2f200000000000000000000000000000000000000000000000002c68af0bb140000000000000000000000000000cab40ac2799fd2acf03fb8f8cf8c052e30c5ae60000000000000000000000000000000000000000000000000000000001dcd650000000000000000000000000000000000000000000000000006f05b59d3b20000000000000000000000000000915efaef8d33634994e03355f49209c74003d56400000000000000000000000000000000000000000000000000000000000f42400000000000000000000000004c35df6d4162a43acf6c418ec3d8cf1568d7a55b'
  says: the proxy's config getter reports the signer 0x4c35...a55b as its last field
  for:
  - what
- id: signercode
  code: '0x4c35df6d4162a43acf6c418ec3d8cf1568d7a55b'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0x4c35df6d4162a43acf6c418ec3d8cf1568d7a55b'
  is: 0
  says: the signer key has sent no transaction
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfc383f148f221eb72e17d9a1a2f198ce90f9b46c'
  is: 0
  says: the proxy holds no USDC
  for:
  - notes
- id: ausdc
  call: '0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfc383f148f221eb72e17d9a1a2f198ce90f9b46c'
  is: 0
  says: the proxy holds no aUSDC
  for:
  - notes
- id: no1271b
  selector: '0xefe3196220114336035e63cb59f66d731476f2e4'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy ERC-1271 call either
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfc383f148f221eb72e17d9a1a2f198ce90f9b46c'
  is: 0
  says: the proxy holds no ETH
  for:
  - notes
- id: tx
  tx: '0xbc3a5c0c9012ba9c5f3150c7c4a8dce68f61515ca4fe2ef30f736cffb7a3a834'
  to: '0xfc383f148f221eb72e17d9a1a2f198ce90f9b46c'
  ok: true
  says: a real signed call (selector 0x1c58d9c1) went straight to this proxy and succeeded
  for:
  - evidence-2
- id: rtoday
  replay: '0xbc3a5c0c9012ba9c5f3150c7c4a8dce68f61515ca4fe2ef30f736cffb7a3a834'
  run: today
  ok: true
  says: the replay reproduces the real call
  for:
  - evidence-2
- id: r8151
  replay: '0xbc3a5c0c9012ba9c5f3150c7c4a8dce68f61515ca4fe2ef30f736cffb7a3a834'
  run: eip8151
  ok: true
  says: under the change alone the call still succeeds
  for:
  - evidence-2
- id: rcode
  replay: '0xbc3a5c0c9012ba9c5f3150c7c4a8dce68f61515ca4fe2ef30f736cffb7a3a834'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer the call reverts
  for:
  - evidence-2
  - justification
  - what
- id: rdeleg
  replay: '0xbc3a5c0c9012ba9c5f3150c7c4a8dce68f61515ca4fe2ef30f736cffb7a3a834'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer the call succeeds
  for:
  - evidence-2
  - what
- id: "who-sends"
  tx: "0x8c382b2958a44a2334060ac952394def7efe1a2758399076f809ddf46f1c5139"
  to: "0xfc383f148f221eb72e17d9a1a2f198ce90f9b46c"
  ok: true
  says: "a trader deposited USDC as margin with a call that needs no signature"
  for:
  - what
  - justification
  - notes
- id: "pays-back"
  tx: "0x372da6defb848fa39a3b6c6cb7c33cd56a8f62dd434c589baa4c58df474813bf"
  to: "0xfc383f148f221eb72e17d9a1a2f198ce90f9b46c"
  ok: true
  says: "finishRemoveMargin, with the signature, paid that trader back"
  for:
  - what
  - justification
  - notes
- id: "paid"
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000fc383f148f221eb72e17d9a1a2f198ce90f9b46c"]
  from: 25792175
  to: 25792175
  has: "bf0169"
  says: "USDC went from the gateway to the trader in that block"
  for:
  - notes
  - what
- id: "admin-sets"
  call: "0xfc383f148f221eb72e17d9a1a2f198ce90f9b46c"
  data: "0xd784d426000000000000000000000000efe3196220114336035e63cb59f66d731476f2e4"
  from: "0x716ca912728505438eeb118db014104cc74e6f0d"
  is: "0x"
  says: "the admin can install new code"
  for:
  - notes
  - what
  - justification
  - action
- id: "admin-only"
  call: "0xfc383f148f221eb72e17d9a1a2f198ce90f9b46c"
  data: "0xd784d426000000000000000000000000efe3196220114336035e63cb59f66d731476f2e4"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "nobody else can"
  for:
  - notes
  - what
- id: msig-admins
  call: "0x716ca912728505438eeb118db014104cc74e6f0d"
  fn: "getAllAdmins()(address[])"
  is: ["0x67bfd33a75d8b17e838bebdaf7e646344936dde6", "0xfaa8e0400317d90d3006ddcc49d94d01661492c0", "0xf89d02465310b1574f2d007ff6d5d3788917bef9", "0xa8e6642e1244b8286254e57eee6354b674e13c67"]
  says: "that contract is a multisig with 4 admins"
  for: [justification, action, notes]
- id: msig-required
  call: "0x716ca912728505438eeb118db014104cc74e6f0d"
  fn: "numConfirmationsRequired()(uint256)"
  is: 3
  says: "three of them must confirm a transaction"
  for: [justification, action, notes]
- id: msig-run
  source: "0x716ca912728505438eeb118db014104cc74e6f0d"
  file: "MultiSigWallet.sol"
  lines: [179, 200]
  has: "(bool success, ) = transaction.to.call{value: transaction.value}(transaction.data);"
  says: "an admin executes any call once enough admins confirmed it"
  for: [justification, action, notes]
- id: msig-admin-1
  code: "0x67bfd33a75d8b17e838bebdaf7e646344936dde6"
  is: empty
  says: "one of its admins is a plain account"
  for: [notes]
- id: admin-only-1
  call: "0xfc383f148f221eb72e17d9a1a2f198ce90f9b46c"
  data: "0x490065390000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x47556579"
  says: "function 0x49006539 refuses anyone but the admin, with the same error as the code change"
  for: [notes]
- id: admin-only-2
  call: "0xfc383f148f221eb72e17d9a1a2f198ce90f9b46c"
  data: "0x6c0784b80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x47556579"
  says: "function 0x6c0784b8 refuses anyone but the admin, with the same error as the code change"
  for: [notes]
- id: admin-only-3
  call: "0xfc383f148f221eb72e17d9a1a2f198ce90f9b46c"
  data: "0x85fda8e50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x47556579"
  says: "function 0x85fda8e5 refuses anyone but the admin, with the same error as the code change"
  for: [notes]
- id: admin-only-4
  call: "0xfc383f148f221eb72e17d9a1a2f198ce90f9b46c"
  data: "0xe56690470000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x47556579"
  says: "function 0xe5669047 refuses anyone but the admin, with the same error as the code change"
  for: [notes]
- id: usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0xfc383f148f221eb72e17d9a1a2f198ce90f9b46c"]
  is: 0
  says: "the proxy holds no USDT"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fc383f14, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-16, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A proxy (code at slot 1, 0xefe3…f2e4, unverified) whose five signed functions accept only one
    key built into the code, 0x4c35…a55b; if that key''s account takes real code they revert until the admin, a
    7,312-byte multisig with an execution delay, points the proxy at new code. Re-rated from LOW to INFORMATIONAL
    PQ-17 on the same root issue; an EIP-7702 delegation keeps working. The refuter agreed; it holds $0 and whose
    funds stays unset.'
- who: "reader-16"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cmp, rec and no1271 show ecrecover compared with the constant 0x4c35...a55b and no ERC-1271 path; upgrade, admin and admincode show only the contract admin can replace the code"
  claims: "04646e0e16b93a70f9fe055c305a9ac08c6e49a4220eca3935e0f950bd002a2a"
- who: "skylenet:T-01a2bf91-99cb-70cb-8be2-5f00e3de5956, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA constant comparison, replay with code at signer failing, admin 3-of-4 MultiSigWallet upgrade and admin-only unsigned functions ruled out settle the gateway lock."
  claims: "e9065e0bccddd2f99062db475974349338c54a33742d2ceb2a2b7dc87b047819"
related: []
---

## What happens

Traders deposit margin through this gateway, and it pays them back only in calls that carry an ECDSA signature of one key written into its code. If that key's account takes real code, margin stays in the gateway's vaults until the admin installs new code, and traders can't make it vouch.

## Evidence

- The [code](https://etherscan.io/address/0xefe3196220114336035e63cb59f66d731476f2e4#code) recovers the signer with ecrecover and reverts unless it equals one key written into the code.
- A [real call](https://etherscan.io/tx/0xbc3a5c0c9012ba9c5f3150c7c4a8dce68f61515ca4fe2ef30f736cffb7a3a834) succeeds under the change and reverts when the signer's account is given real code.
- The [proxy](https://etherscan.io/address/0xfc383f148f221eb72e17d9a1a2f198ce90f9b46c#code) lets its admin, a contract, replace the code it runs.

## Reviewer notes

### Mechanism

The address is a 613-byte proxy: admin in slot 0, implementation in slot 1; its fallback delegate-calls the implementation, and setImplementation (0xd784d426) and setAdmin (0x704b6c02) are open only to the admin. The implementation (0xefe3...f2e4, unverified) has five functions that share one check (offset 0x2d1d): it hashes a per-function constant with the chain id, this address and the payload, applies the Ethereum signed-message prefix, recovers the signer through the precompile with all remaining gas, and reverts with InvalidSignature (0x8baa579f) unless the result equals a constant compiled into the code (0x4c35...a55b). The constant appears only there and in the config getter 0xc323acb6. The selectors behind the check are 0x1c58d9c1, 0x3ae01726, 0x53264eda (which also needs the admin as caller), 0x9b1a2e94 and 0xcd18dde3. Replacing the key needs new implementation code set by the admin. Who loses: traders. 0xbf0169 put in 2,200.83 USDC at block 25,791,804 and got 2,199.83 back at 25,792,175, in finishRemoveMargin, which a relayer sent with the key's signature. The proxy itself holds nothing: deposits sit in vaults it draws on. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Rated HIGH: others' funds would lock for good, and an upgrade by the admin prevents it. Its admin is a 3-of-4 multisig, 0x716ca912 (MultiSigWallet), which can execute any call.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation code.
- Ruled out: a gas amount fixed in the code: the recovery passes all remaining gas (GAS before STATICCALL), and the replay under the change alone succeeds.
- Ruled out: a stored, replaceable key: the comparison reads a constant from the code, not storage; no function compares the caller with the signer.
- In use: a real call to this proxy succeeded in block 26,417,005.
- Ruled out: a way out through the four functions that need no signature (0x49006539, 0x6c0784b8, 0x85fda8e5, 0xe5669047): only the admin can call them, and an admin's own choice to pay is no way out for users (the census on #6055).
- Ruled out: the signer key has no code and has sent no transaction at the block; the proxy holds no ETH, USDC, USDT or aUSDC at the block. The only other token on Etherscan's list is an unasked airdrop that reports made-up balances.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to HIGH: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: who acts for the admin contract is now read, and that four unsigned functions are the admin's alone (#6034).
- 2026-12-29: every token the proxy received was read (batch 23, #6034).
