---
id: contract-1609cca9-signer-upgrade-only
format: 2
title: Smart account locks if its owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Only a listed bundler sends its operations, so the owner's code cannot vouch; only an upgrade replaces
  the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1609cca90126a4f51b4800418ba5bbd81d4b9ac6'
  code: verified
  code_url: https://etherscan.io/address/0x5147ce3947a407c95687131be01a2b8d55fd0a40#code
  proxy_of: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  copies: 1515
  family: 775f9f4e73d3d81e75569bdf23921cf7
value:
  usd: 3452
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-vouch
action: Before the owner's account takes real code, sign an operation that upgrades the account to post-quantum
  verification, or move the funds out.
evidence_level: bytecode
checks:
- id: slot0
  storage: '0x1609cca90126a4f51b4800418ba5bbd81d4b9ac6'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000005147ce3947a407c95687131be01a2b8d55fd0a40'
  says: the proxy's slot 0 points to implementation 0x5147ce3947a407c95687131be01a2b8d55fd0a40
  for:
  - action
  - evidence-1
  - proxy_of
  - what
- id: setuponce
  call: '0x1609cca90126a4f51b4800418ba5bbd81d4b9ac6'
  data: '0xd1f57894000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Initialized already
  says: the proxy's own one-time setup already ran and refuses to run again, before ever reaching the implementation
  for:
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x1609cca90126a4f51b4800418ba5bbd81d4b9ac6'
  fn: getOwner()(address)
  is: '0x546dea49678c1ad9968cd5248fc79b5842ddd60c'
  says: the stored owner at the block
  for:
  - evidence-3
  - what
  - whose
- id: isowner
  call: '0x1609cca90126a4f51b4800418ba5bbd81d4b9ac6'
  fn: isOwner(address)(bool)
  args:
  - '0x546dea49678c1ad9968cd5248fc79b5842ddd60c'
  is: true
  says: this address is recognised as the account's owner
  for:
  - whose
- id: owncode
  code: '0x546dea49678c1ad9968cd5248fc79b5842ddd60c'
  is: empty
  says: the owner has no code
  for:
  - evidence-3
- id: ecrec
  bytecode: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  has: 20604051602081039080840390855afa
  says: a signature is recovered by a call to the ECDSA precompile
  for:
  - evidence-2
  - justification
  - what
- id: onlyself
  bytecode: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  has: 5b33301461
  says: several state-changing functions require the caller to be the account's own address (CALLER == ADDRESS)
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
- id: pasttx
  tx: '0x78a53dc58c168dc9289fbb5d01637101649073d9793e25aeb184a852583a5080'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: a user operation recovering this owner's signature, routed through the entry point, succeeded
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1609cca90126a4f51b4800418ba5bbd81d4b9ac6'
  is: '1912822458258276266'
  says: the account holds 1.91 ETH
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
- id: validations
  call: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  fn: VALIDATIONS()(address)
  is: '0x228e505d1f21948968fb52794ea823f65053a294'
  says: the allow-list contract the implementation fixes
  for:
  - notes
- id: unrestricted
  call: '0x228e505d1f21948968fb52794ea823f65053a294'
  fn: unrestrictedBundler()(bool)
  is: false
  says: the allow-list is not open to every bundler at the block
  for:
  - justification
  - what
- id: ownernotbundler
  call: '0x228e505d1f21948968fb52794ea823f65053a294'
  fn: validateBundlerWhiteList(address)
  args:
  - '0x546dea49678c1ad9968cd5248fc79b5842ddd60c'
  reverts_with: called by illegal bundler
  says: the owner may not send the bundle itself
  for:
  - evidence-3
  - justification
  - what
- id: nomodule
  storage: '0x1609cca90126a4f51b4800418ba5bbd81d4b9ac6'
  slot: '0xcc69885fda6bcc1a4ace058b4a62bf5e179ea78fd58a1ccd71c22cc9b688792f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the module list holds only its sentinel, so no module can act for the account
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800
    gas, plus 3,100 cold or 200 warm"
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
- who: r-1609cca9, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: the 1.91 ETH is held by the account, not by its owner (owner balance 0, nonce 0);
    say ''the account holds 1.91 ETH; its owner has sent no transaction itself'' (the card was edited after this
    answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Biconomy-style SmartAccountV2 proxy (1,515 copies; the card is this address''s 1.91 ETH): user
    operations need the stored owner''s ECDSA signature; no setter replaces the owner and the owner cannot act directly
    (entry point, self and module gates reject it), but it can authorize an upgrade before migrating, which the
    old card denied. Re-rated HIGH to INFORMATIONAL, PQ-17. The refuter objected only that evidence-3 gave the account''s
    ETH to its owner; the reader reworded it and the card passed again.'
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every fact and check re-read at the block holds; code now names the backed proxy_of '0x5147ce3, verified on Sourcify or Blockscout (#1114)"
  claims: "25b1bb682987e828571ffb3c9b0f13eb259e6d0019f4670d06723100cd33c5c7"
- who: "skylenet:T-01a29b4d-363d-73b0-9a1b-e18d88ecca10, Amazon Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp runs in a listed bundler's transaction and the allow-list refuses the owner, so the owner's code cannot vouch; no setter replaces the key."
  claims: "e0fe84f52b525ff846f9e28dc7f0f8efef5e0f691b7a6a18fa40262f23ce297a"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "70ed0388b2a8c7fa1aafe3f8b15a6db993e8469ff02e5e3940c0216c3d49a302"
related: []
---

## What happens

This smart account runs a user operation only when it recovers the stored owner's ECDSA signature. Only a bundler its allow-list names can send it, and the owner is not one. No function replaces the owner. If its account takes real code, its code cannot run first to vouch, and the ETH stays locked.

## Evidence

- [The account's code](https://etherscan.io/address/0x1609cca90126a4f51b4800418ba5bbd81d4b9ac6) is a proxy whose one-time setup already ran; calling it again reverts "Initialized already".
- [The shared implementation](https://etherscan.io/address/0x5147ce3947a407c95687131be01a2b8d55fd0a40) recovers signatures with the ECDSA precompile, has no owner setter, and gates validateUserOp on its bundler allow-list.
- The stored owner is not on that allow-list; the account holds 1.91 ETH after a [user operation](https://etherscan.io/tx/0x78a53dc58c168dc9289fbb5d01637101649073d9793e25aeb184a852583a5080) that recovered the owner's signature.

## Reviewer notes

### Mechanism

0x1609cca9... is a minimal proxy whose own dispatcher recognises only masterCopy() and a one-time setup(address,bytes); setup already ran (slot 0 holds implementation 0x5147ce39...), and calling it again reverts "Initialized already", so the proxy cannot be repointed by that path. Every other call delegatecalls 0x5147ce39..., which stores the owner at slot 2 and recovers a user operation's or isValidSignature's signature with ecrecover, requiring it to match that owner. None of the implementation's 30 dispatched functions sets the owner (transferOwnership, setOwner and changeOwner are absent); the functions that can repoint the implementation require CALLER == ADDRESS, reachable only through a call the owner authorizes by signing. validateUserOp (SmartAccountV2.sol 70-79) also requires tx.origin to pass validateBundlerWhiteList of the fixed Validations contract 0x228e505d; unrestrictedBundler is false and the owner is refused, and the module list holds only its sentinel. Under the amended EIP-8151 an owner with real code would have to vouch from its own code before validation, in a transaction only an allow-listed bundler sends; warming the owner costs 3,000 gas instead of 5,900 but does not make the recovery pass. The only way to a post-quantum verification scheme is an upgrade the still-unmigrated owner authorizes by its own ECDSA-signed call.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,515 addresses run this code.
- Ruled out: an external admin upgrade: the proxy has no admin and no upgrade function of its own; only the implementation's self-gated path (CALLER==ADDRESS) can repoint it, which needs the current owner's own signed call.
- Ruled out: breaks by itself: the recovery is a call to the precompile forwarding remaining gas, not a fixed amount.
- Ruled out: the owner already with code: the stored owner is an empty account with no code at the block.
- Ruled out: the owner sending its own operation: validateBundlerWhiteList reverts for it at the block and unrestrictedBundler is false.
- Ruled out: a module acting for the account: the module list holds only its sentinel.
- Ruled out: path closed for good: the owner is a live, unmigrated key that can still authorize an upgrade; the account is dormant (no call in the 90 days before the block) but not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: code names the implementation the backed proxy_of runs, #1114.
- 2026-12-22: sorted for the amended EIP-8151 (#4385): unfixed no-vouch.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.

