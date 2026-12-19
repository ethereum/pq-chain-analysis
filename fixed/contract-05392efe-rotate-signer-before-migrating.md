---
id: contract-05392efe-rotate-signer-before-migrating
format: 2
title: Purchases stop if the sale's signing key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Purchases need the admin key's signature; the live owner can replace that key with setAdmin.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05392efed3da53a35dabaf31be763a25461ba93d'
  code: bytecode
  code_url: https://etherscan.io/address/0x05392efed3da53a35dabaf31be763a25461ba93d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4475f712004d52964644cdf54280d1d9e58ce378'
value:
  usd: 370
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the admin key with setAdmin before its account moves to real code; an EIP-7702 delegation keeps
  working.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0x05392efed3da53a35dabaf31be763a25461ba93d'
  has: 60065490915061010090046001600160a01b031661142082856119b2565b6001600160a01b03161494
  says: the signature check loads the admin from slot 6 and compares it with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x05392efed3da53a35dabaf31be763a25461ba93d'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash carries the Ethereum signed message prefix
  for:
  - what
- id: ecrec
  bytecode: '0x05392efed3da53a35dabaf31be763a25461ba93d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signer is recovered by a static call to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: buyerc20
  bytecode: '0x05392efed3da53a35dabaf31be763a25461ba93d'
  has: 637891ea69
  says: the token purchase entry point is in the dispatcher
  for:
  - evidence-2
  - what
- id: setadmin
  bytecode: '0x05392efed3da53a35dabaf31be763a25461ba93d'
  has: 5b610c8461161d565b6001600160a01b038116610caa5760405162461bcd60e51b81526004016105a090612bb6565b60068054610100600160a81b0319166101006001600160a01b03841690810291909117909155
  says: setAdmin runs the owner check and writes the new admin into slot 6
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyowner
  call: '0x05392efed3da53a35dabaf31be763a25461ba93d'
  fn: setAdmin(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x464b01d24e1542fabf96c22fb6ea4bc84bea96d3'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone but the owner, the admin included, cannot replace the admin
  for:
  - evidence-1
  - justification
  - what
- id: ownerok
  call: '0x05392efed3da53a35dabaf31be763a25461ba93d'
  data: '0x704b6c020000000000000000000000000000000000000000000000000000000000000001'
  from: '0x4475f712004d52964644cdf54280d1d9e58ce378'
  is: 0x
  says: the owner can replace the admin at the block
  for:
  - action
  - justification
  - what
- id: admin
  call: '0x05392efed3da53a35dabaf31be763a25461ba93d'
  fn: admin()(address)
  is: '0x464b01d24e1542fabf96c22fb6ea4bc84bea96d3'
  says: the stored admin key is 0x464b01d2
  for:
  - what
- id: owner
  call: '0x05392efed3da53a35dabaf31be763a25461ba93d'
  fn: owner()(address)
  is: '0x4475f712004d52964644cdf54280d1d9e58ce378'
  says: the owner is 0x4475f712
  for:
  - notes
- id: ownernonce
  nonce: '0x4475f712004d52964644cdf54280d1d9e58ce378'
  min: 424
  says: the owner is a plain account that has sent transactions
  for:
  - justification
- id: admincode
  code: '0x464b01d24e1542fabf96c22fb6ea4bc84bea96d3'
  is: empty
  says: the admin key's account has no code today
  for:
  - action
  - what
- id: paused
  call: '0x05392efed3da53a35dabaf31be763a25461ba93d'
  fn: paused()(bool)
  is: 'false'
  says: purchases are not paused at the block
  for:
  - what
- id: tx
  tx: '0x88b85c377a5576fc2793c761fd9f938957ea98830910f8ff9444d9cf2bf970bf'
  to: '0x05392efed3da53a35dabaf31be763a25461ba93d'
  ok: true
  says: a token purchase through the signed path succeeded
  for:
  - evidence-2
- id: withdrawowner
  call: '0x05392efed3da53a35dabaf31be763a25461ba93d'
  fn: withdraw()
  from: '0x464b01d24e1542fabf96c22fb6ea4bc84bea96d3'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner withdraws the ETH the contract holds
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x05392efed3da53a35dabaf31be763a25461ba93d'
  is: '205000000000000000'
  says: the contract holds 0.205 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-05392efe, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified sale contract: purchases need a signature from the stored admin key in slot 6; the
    live owner (424 txs) replaces it with setAdmin. PQ-17, INFORMATIONAL (re-rated from LOW), candidate on bytecode.
    Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares ecrecover result with slot-6 admin; setAdmin is owner-only and the live owner can call it; tx 0x88b85c37 used token entry 0x7891ea69 with no ETH."
  claims: "e2826a56af03cf77ff39ec3dac4aed2b8634c6f05a4e43d56406b933ad5d6ba9"
related: []
---

## What happens

This contract takes payments in ETH or tokens for purchases only with a signature from its stored admin key. If that key's account takes real code, every purchase fails until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x05392efed3da53a35dabaf31be763a25461ba93d#code) compares the recovered signer with the stored admin; only the owner can replace it.
- [A purchase](https://etherscan.io/tx/0x88b85c377a5576fc2793c761fd9f938957ea98830910f8ff9444d9cf2bf970bf) paid with a token passed this signature check.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. Three purchase entry points (selector 0x7891ea69 pays an ERC-20 token, 0x120e70cd and 0xe313e35b pay ETH) check that sales are not paused, that the nonce is at least a stored floor, hash the caller and the order fields, and call the check at 0x13b2. That check adds the Ethereum signed message prefix, recovers the signer through the ecrecover precompile with all remaining gas (0x2095 to 0x2149), and compares it with the admin address stored in slot 6 (bytes 1 to 20; byte 0 is the pause flag). A mismatch reverts with Invalid signature. setAdmin (0x704b6c02, body at 0x0c7c) first runs the owner check at 0x161d (slot 4 against the caller) and then writes slot 6. At the block the admin is 0x464b01d2 (no code, nonce 0, it signs off chain) and the owner is 0x4475f712, a plain account with 424 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas, so nothing breaks under the change while the key stays a plain account.
- Ruled out: a closed path: paused() is false at the block, and the owner can also pause or unpause; setAdmin from the owner succeeds in a call at the block.
- Ruled out: a direct path: every purchase entry point calls the same signature check; the owner functions (setAdmin, pause, nonce floor, partners, withdraw) do not buy.
- Ruled out: the purchase functions also require a caller without code (tx.origin and extcodesize); that already excludes accounts with code or an EIP-7702 delegation today and is not an effect of the change.
- Ruled out: withdraw sends ETH to two partner addresses set by the owner with 2,300-gas transfers; a partner moving to real code is a separate notice, and the owner can replace the partners.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
