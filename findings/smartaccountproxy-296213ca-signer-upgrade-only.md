---
id: smartaccountproxy-296213ca-signer-upgrade-only
format: 2
title: Smart account locks if its owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Only a listed bundler sends its operations, so the owner cannot self-bundle to vouch; only an
  upgrade replaces the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x296213cae53a3530ce954897c6e1f445db40f057'
  name: SmartAccountProxy
  code: verified
  code_url: https://etherscan.io/address/0x296213cae53a3530ce954897c6e1f445db40f057#code
  copies: 1515
  family: 775f9f4e73d3d81e75569bdf23921cf7
value:
  usd: 711
  basis: held
activity: {}
impact: funds-locked
unfixed: no-vouch
action: Before the owner's account takes real code, sign an operation that upgrades the account to a new owner, or
  move the funds out.
evidence_level: bytecode
checks:
- id: slot0
  storage: '0x296213cae53a3530ce954897c6e1f445db40f057'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000005147ce3947a407c95687131be01a2b8d55fd0a40'
  says: slot 0 points the proxy at implementation 0x5147ce3947a407c95687131be01a2b8d55fd0a40
  for:
  - evidence-1
  - what
- id: setuponce
  call: '0x296213cae53a3530ce954897c6e1f445db40f057'
  data: '0xd1f57894000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Initialized already
  says: the one-time setup already ran and refuses to run again
  for:
  - evidence-1
  - what
- id: owner
  call: '0x296213cae53a3530ce954897c6e1f445db40f057'
  fn: getOwner()(address)
  is: '0xd928ace81df2f0646666791bba50a24f43524bee'
  says: the stored owner at the block
  for:
  - evidence-3
  - justification
  - what
- id: owncode
  code: '0xd928ace81df2f0646666791bba50a24f43524bee'
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-3
  - what
- id: ecrec
  bytecode: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  has: 20604051602081039080840390855afa
  says: a signature is recovered by a call to the ECDSA precompile
  for:
  - evidence-2
  - what
- id: onlyself
  bytecode: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  has: 5b33301461
  says: several state-changing functions require the caller to be the account itself
  for:
  - action
- id: noxfer
  selector: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  fn: transferOwnership(address)
  absent: true
  says: no transferOwnership function is dispatched
  for:
  - evidence-2
  - justification
  - what
- id: nosetowner
  selector: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  fn: setOwner(address)
  absent: true
  says: no setOwner function is dispatched
  for:
  - evidence-2
  - justification
  - what
- id: nochange
  selector: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  fn: changeOwner(address)
  absent: true
  says: no changeOwner function is dispatched
  for:
  - evidence-2
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x296213cae53a3530ce954897c6e1f445db40f057'
  is: '394039840451451346'
  says: the account holds 0.39 ETH
  for:
  - evidence-3
- id: balearly
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x296213cae53a3530ce954897c6e1f445db40f057'
  at: 26000000
  is: '294368840451451346'
  says: it held 0.29 ETH at block 26,000,000
  for:
  - evidence-3
- id: bundlergate
  source: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  file: contracts/wallet/v2/SmartAccountV2.sol
  lines:
  - 45
  - 48
  has: VALIDATIONS.validateBundlerWhiteList(tx.origin);
  says: an operation is validated only when the transaction's sender passes the allow-list contract
  for:
  - justification
  - what
- id: validateop
  source: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  file: contracts/wallet/v2/SmartAccountV2.sol
  line: 78
  has: onlyWhiteListedBundler
  says: validateUserOp carries the bundler gate
  for:
  - justification
  - what
- id: entryonly
  source: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  file: contracts/wallet/v2/SmartAccountV2.sol
  line: 92
  has: ') public onlyEntryPoint {'
  says: execution is open only to the EntryPoint
  for:
  - what
- id: entrypoint
  call: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  fn: entryPoint()(address)
  is: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  says: the implementation trusts EntryPoint v0.6
  for:
  - what
  - justification
- id: validationsowner
  call: '0x228e505d1f21948968fb52794ea823f65053a294'
  fn: owner()(address)
  is: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  says: the allow-list is controlled by another account, so the owner cannot add itself
  for:
  - justification
  - what
- id: ownercannotwhitelist
  call: '0x228e505d1f21948968fb52794ea823f65053a294'
  fn: setBundlerOfficialWhitelist(address,bool)
  args:
  - '0xd928ace81df2f0646666791bba50a24f43524bee'
  - true
  from: '0xd928ace81df2f0646666791bba50a24f43524bee'
  reverts_with: 'Ownable: caller is not the owner'
  says: the owner cannot add itself to the allow-list
  for:
  - justification
  - what
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: 0x
  says: EntryPoint v0.6 handleOps accepts a coded caller (Multicall3), so the account's allow-list is what blocks
    the owner
  for:
  - what
  - justification
- id: validations
  call: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  fn: VALIDATIONS()(address)
  is: '0x228E505D1F21948968fB52794ea823f65053A294'
  says: the allow-list contract the implementation fixes
  for:
  - notes
- id: unrestricted
  call: '0x228e505d1f21948968fb52794ea823f65053a294'
  fn: unrestrictedBundler()(bool)
  is: 'false'
  says: the allow-list is not open to every bundler at the block
  for:
  - justification
  - what
- id: ownernotbundler
  call: '0x228e505d1f21948968fb52794ea823f65053a294'
  fn: validateBundlerWhiteList(address)
  args:
  - '0xd928ace81df2f0646666791bba50a24f43524bee'
  reverts_with: called by illegal bundler
  says: the owner may not send the bundle itself
  for:
  - justification
  - what
- id: nomodule
  storage: '0x296213cae53a3530ce954897c6e1f445db40f057'
  slot: '0xcc69885fda6bcc1a4ace058b4a62bf5e179ea78fd58a1ccd71c22cc9b688792f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the module list holds only its sentinel, so no module can act for the account
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show slot0 implementation, setup reverts 'Initialized already', owner getOwner has no code, ecrecover present, no owner setter selectors; matches PQ-17 notice."
  claims: "a733c7c49a3b00721effd2d126b4a008d9cf91f24030c9895786a5c559b3a1d0"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp needs a listed bundler as tx.origin (lines 45-48, 78), which refuses owner 0xd928ace8, and no setter replaces the owner: the no-vouch case of a bundler validating a non-sender"
  claims: "3babd365e2ff43d213dfb7a63ab2519d64fba2eacdf6ddd7dfd9e682dcc78fd3"
- who: "skylenet:T-01a2a614-9138-706b-bc33-542e840db780, Ergo"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp requires an allow-listed tx.origin (bundlergate, validateop); the owner is refused (ownernotbundler) and cannot whitelist itself (ownercannotwhitelist), so no-vouch holds."
  claims: "ac1f62857d622c81405a22e5649f95074ba747b1cd46284ef220b20c3f0fff7f"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "ac1f62857d622c81405a22e5649f95074ba747b1cd46284ef220b20c3f0fff7f"
related: []
---

## What happens

This smart account runs an operation only when ECDSA recovers its stored owner, and only in a transaction sent by a bundler its allow-list names. The owner is not listed and cannot add itself, so it cannot bundle its own operation to vouch. If its account takes real code, the ETH stays.

## Evidence

- [The account](https://etherscan.io/address/0x296213cae53a3530ce954897c6e1f445db40f057) is a proxy whose one-time setup already ran; calling it again reverts "Initialized already".
- [The shared implementation](https://etherscan.io/address/0x5147ce3947a407c95687131be01a2b8d55fd0a40#code) recovers signatures with the ECDSA precompile and dispatches no owner setter.
- [The stored owner](https://etherscan.io/address/0xd928ace81df2f0646666791bba50a24f43524bee) has no code at the block; the account holds 0.39 ETH, up from 0.29 ETH at block 26,000,000.

## Reviewer notes

### Mechanism

The proxy's fallback delegatecalls the implementation named in slot 0. Its initialize(address,bytes) reverts once slot 0 is set. The implementation stores the owner at slot 2 during that setup and recovers the signature with ecrecover against it; it dispatches no transferOwnership, setOwner or changeOwner. Same implementation as the parent card's account, but this account has its own owner and balance. validateUserOp (SmartAccountV2.sol 70-79) also requires tx.origin to pass validateBundlerWhiteList of the fixed Validations contract 0x228e505d (unverified); unrestrictedBundler is false and the owner is refused, and no module is enabled; execution is EntryPoint-only. Under the amended EIP-8151 an owner with real code would have to vouch from its own code before validation, in a transaction only an allow-listed bundler sends; warming the owner costs 3,000 gas instead of 5,900 but does not make the recovery pass. The implementation trusts EntryPoint v0.6 (check entrypoint), whose handleOps takes a caller with code (check handleops-open), so the EntryPoint does not block self-bundling. The account's own allow-list does: the owner is refused (check ownernotbundler), cannot add itself (check ownercannotwhitelist) and another account owns the list (check validationsowner), so the owner cannot send its own operation and its code never runs first; the self-bundling ruling does not cover it.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,515 addresses run this code.
- Ruled out: an owner setter: transferOwnership, setOwner and changeOwner are not dispatched by the implementation.
- Ruled out: the owner already has real code: its code is empty at the block.
- Ruled out: breaks by itself: the recovery forwards the remaining gas, not a fixed amount (as the parent card's bytecode reading shows).
- Ruled out: calls in the 90 days before the block: not read; the card does not say the account is in use.
- Ruled out: self-bundling on EntryPoint v0.6: handleOps takes a caller with code (check handleops-open), but
  validateUserOp requires tx.origin on the allow-list (checks bundlergate, validateop); the owner is refused (check
  ownernotbundler), cannot add itself (check ownercannotwhitelist), unrestrictedBundler is false (check
  unrestricted), and another account owns the list (check validationsowner).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: sorted for the amended EIP-8151 (#3439): unfixed no-vouch.
- 2026-12-24: #5002: re-judged under the owner's self-bundling ruling: EntryPoint v0.6 takes a coded caller, but the
  account's allow-list refuses the owner and another account owns it, so the owner cannot bundle its own operation;
  stays no-vouch.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.

