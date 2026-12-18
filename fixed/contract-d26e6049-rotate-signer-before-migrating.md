---
id: contract-d26e6049-rotate-signer-before-migrating
format: 2
title: Wrapped Karma bridge stops minting if its signers take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until a signer's account takes real code, and the set can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd26e6049521b536f5e91364e6c9250622191a8e6'
  code: bytecode
  code_url: https://etherscan.io/address/0xd26e6049521b536f5e91364e6c9250622191a8e6#code
  proxy_of: '0x3d05eed17d6a4dcaafee8902108a6346ac153eeb'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8ccdce2acccaabdbabdcb3061950616a3ac971f1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a signer's key before that signer moves its account to real code; an EIP-7702 delegation needs no
  change.
evidence_level: bytecode
checks:
- id: count
  call: '0xd26e6049521b536f5e91364e6c9250622191a8e6'
  fn: signerCount()(uint256)
  is: 5
  says: the proxy reports five signers at the block
  for:
  - evidence-1
  - what
- id: thr
  call: '0xd26e6049521b536f5e91364e6c9250622191a8e6'
  fn: threshold()(uint256)
  is: 3
  says: a mint needs three signatures
  for:
  - evidence-1
  - what
- id: paused
  call: '0xd26e6049521b536f5e91364e6c9250622191a8e6'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - evidence-1
- id: wrapped
  call: '0xd26e6049521b536f5e91364e6c9250622191a8e6'
  fn: wrapped()(address)
  is: '0xb8986009b556aa5e8607adf241371b690efe9c27'
  says: the wrapped token the bridge mints and burns
  for:
  - what
- id: tname
  call: '0xb8986009b556aa5e8607adf241371b690efe9c27'
  fn: name()(string)
  is: Wrapped Karma
  says: the token's name is Wrapped Karma
  for:
  - evidence-3
  - what
- id: supply
  call: '0xb8986009b556aa5e8607adf241371b690efe9c27'
  fn: totalSupply()(uint256)
  is: '135571000000000000000'
  says: 135.571 wKARMA are in circulation
  for:
  - evidence-3
- id: wbal
  call: '0xb8986009b556aa5e8607adf241371b690efe9c27'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd26e6049521b536f5e91364e6c9250622191a8e6'
  is: 0
  says: the bridge holds no wKARMA
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd26e6049521b536f5e91364e6c9250622191a8e6'
  is: 0
  says: the bridge holds no ETH
  for:
  - notes
- id: bridge-role
  call: '0xb8986009b556aa5e8607adf241371b690efe9c27'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x52ba824bfabc2bcfcdf7f0edbb486ebb05e1836c90e78047efeb949990f72e5f'
  - '0xd26e6049521b536f5e91364e6c9250622191a8e6'
  is: true
  says: the token gives the bridge its BRIDGE_ROLE
  for:
  - evidence-3
- id: ecrecover
  bytecode: '0x3d05eed17d6a4dcaafee8902108a6346ac153eeb'
  has: '0x82805260015afa'
  says: signatures are recovered through the ecrecover precompile with all gas forwarded
  for:
  - evidence-2
  - what
- id: signerset
  bytecode: '0x3d05eed17d6a4dcaafee8902108a6346ac153eeb'
  has: '0x600291985f52525f205416'
  says: the recovered address is looked up in the signer mapping at slot 2
  for:
  - evidence-2
  - justification
  - what
- id: belowthr
  bytecode: '0x3d05eed17d6a4dcaafee8902108a6346ac153eeb'
  has: '0x600454116138945756'
  says: the count of valid signatures is compared with slot 4 and the call reverts below it
  for:
  - evidence-2
  - what
- id: mint
  bytecode: '0x3d05eed17d6a4dcaafee8902108a6346ac153eeb'
  has: '0x6340c10f1960'
  says: the mint path calls the wrapped token's mint(address,uint256)
  for:
  - what
- id: burn
  bytecode: '0x3d05eed17d6a4dcaafee8902108a6346ac153eeb'
  has: '0x632770a7eb'
  says: the outbound path calls the wrapped token's burn(address,uint256)
  for:
  - what
- id: setsigner-sel
  selector: '0x3d05eed17d6a4dcaafee8902108a6346ac153eeb'
  fn: setSigner(address,bool)
  says: a function adds or removes one signer
  for:
  - action
  - justification
  - what
- id: updateset-sel
  selector: '0x3d05eed17d6a4dcaafee8902108a6346ac153eeb'
  fn: updateSignerSet(address[],address[],uint256)
  says: a function replaces the signer set and the threshold in one call
  for:
  - action
  - justification
- id: setsigner-write
  bytecode: '0x3d05eed17d6a4dcaafee8902108a6346ac153eeb'
  has: '0x6001600160a01b0316801561179957805f52600260205260405f20805460ff81161561360357505050565b60019060ff1916179055'
  says: setSigner writes the signer mapping at slot 2
  for:
  - notes
- id: no1271
  selector: '0x3d05eed17d6a4dcaafee8902108a6346ac153eeb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: 'no ERC-1271 check: a signer whose account has real code is not asked through it'
  for:
  - notes
- id: admin-gate
  call: '0xd26e6049521b536f5e91364e6c9250622191a8e6'
  data: '0x31cb610500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xe2517d3f'
  says: setSigner refuses a caller without the admin role, with AccessControlUnauthorizedAccount
  for:
  - justification
  - what
- id: admin-ok
  call: '0xd26e6049521b536f5e91364e6c9250622191a8e6'
  data: '0xfe91b45f000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0xd26e6049521b536f5e91364e6c9250622191a8e6':
      stateDiff:
        '0xd33f5d677c66445957070b0e00fd69eaae69cee7477dd3e7fae8685758c91bca': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with the admin role granted in an override, updateSignerSet installs a signer and threshold four
  for:
  - action
  - justification
- id: impl-empty
  call: '0x3d05eed17d6a4dcaafee8902108a6346ac153eeb'
  fn: signerCount()(uint256)
  is: 0
  says: the implementation's own storage holds no signer set
  for:
  - notes
- id: thr-live
  call: '0xd26e6049521b536f5e91364e6c9250622191a8e6'
  data: '0xd146bf0a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004b41524d4100010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x59fa4a93'
  says: one signature is below the threshold of three and the mint reverts
  for:
  - evidence-2
  - what
- id: dupe
  call: '0xd26e6049521b536f5e91364e6c9250622191a8e6'
  data: '0xd146bf0a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004b41524d4100010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000038d7ea4c680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a10000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b0000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0xbcdce5d9'
  says: a repeated signature is refused, so the three must come from different signers
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d26e6049, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Wrapped Karma bridge, a 787-byte proxy at 0xd26e6049 of the unverified implementation 0x3d05eed1,
    so the card is bytecode evidence and a candidate: a mint needs ECDSA signatures from three of five stored signers
    (set in slot 2, threshold in slot 4, repeats refused), and the set is replaced through setSigner, updateSignerSet
    and setThreshold, gated by AccessControl DEFAULT_ADMIN_ROLE. A signer whose account takes real code cannot contribute,
    so three such signers stop mints until the set is replaced; an EIP-7702 delegation still works. The refuter
    refined the mechanism: under EIP-8151 ecrecover returns nothing and OZ tryRecover reverts ECDSAInvalidSignature,
    so a mint carrying that signer''s signature reverts rather than skipping it, while a mint built from three working
    signers still passes, so the card''s three-signer conclusion holds. Three of the five current signers are the
    initial EOAs 0x4c74, 0x0d87 and 0xd672 (no code); the other two were replaced after deployment and are unidentified
    without a wide log scan. The admin role sits on a TimelockController 0x3496f7ed (three-day delay) whose proposer
    and executor is a Safe 0x0535bed6, which the card leaves as its open question. The refuter agreed. INFORMATIONAL,
    liveness.'
- who: "reader-62"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Five stored signers with threshold three and an admin-gated setter are read at the block, and the unverified runtime counts matching recoveries and reverts below three, so three code-bearing signers stop mints."
  claims: "d0bc2699dbe66f291019959f192e9b5f1a5a3746e66868a9a6e384bac3f3469c"
related: []
---

## What happens

The bridge mints and burns wrapped Karma. A mint needs ECDSA signatures from three of its five stored signers. A signer whose account takes real code stops counting, so three such signers stop mints until the set is replaced; an EIP-7702 delegation still works.

## Evidence

- [The proxy](https://etherscan.io/address/0xd26e6049521b536f5e91364e6c9250622191a8e6#code) has five signers and a threshold of three at block 26,438,999, and is not paused.
- [Code](https://etherscan.io/address/0x3d05eed17d6a4dcaafee8902108a6346ac153eeb#code) recovers each signature, counts those that match the stored signer set and reverts below three; a repeated signature is refused.
- [Wrapped Karma](https://etherscan.io/address/0xb8986009b556aa5e8607adf241371b690efe9c27#code) gives the bridge its bridge role; the bridge holds none of the 135.571 wKARMA in circulation.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode of the implementation. Storage slot 2 is the signer mapping, slot 3 its count (5), slot 4 the threshold (3); signerCount(), threshold() and wrapped() (slot 0) return them. The mint path 0xd146bf0a checks the chain id, the 0x004b41524d410001 tag in slot 1, a deadline and the fee, then loops over the signature array: each 65-byte signature is recovered through the ecrecover precompile with all gas forwarded, and the recovered address is looked up in the signer mapping (keccak256(address, 2)); each hit adds one to a counter. After the loop the counter is compared with slot 4 and the call reverts below it; the message is marked used, the daily limit applied, and the code calls wrapped().mint(recipient, amount) (selector 0x40c10f19). The outbound path calls wrapped().burn (0x9dc29fac). setSigner(address,bool) writes the mapping and the count, updateSignerSet(address[],address[],uint256) writes the set and the threshold; both are gated by AccessControl's DEFAULT_ADMIN_ROLE, and a caller without it gets AccessControlUnauthorizedAccount(account, 0). The set keeps threshold <= count < 2*threshold, so with five signers and threshold three a removal and an addition each pass, while a sixth signer without a higher threshold is refused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the runtime code has neither isValidSignature selector (0x1626ba7e, 0x20c13b0b), so a signer whose account takes real code is not asked through its code.
- Ruled out: a fixed gas amount: the precompile call forwards all gas (GAS, then STATICCALL), so nothing fails on the day the change activates.
- Ruled out: signature-rechecked: the mint verifies the signatures in the same call that mints and marks the message used there.
- Ruled out: the caller's own key: the recovered address is compared with the stored set, not with msg.sender, so no direct call does the same.
- Ruled out: closed for good: not paused, five signers set; with the admin role granted in a state override updateSignerSet([0x2222...], [], 4) returns, so the set can still be replaced.
- Ruled out: the upgrade admin 0x8ccdce2acccaabdbabdcb3061950616a3ac971f1: refused when it calls through the proxy (ProxyDeniedAdminAccess), so it can only upgrade; who holds the admin role is the question.
- Ruled out: the implementation on its own: its storage holds no signer set (signerCount 0, threshold 0, wrapped 0x0), so this card is about the proxy alone.
- Ruled out: a replay: the dossier lists none.
- Ruled out: the second mint-shaped function 0x571ddec0: not judged here; the card rests on 0xd146bf0a, which verifies the signatures itself.

### Questions

- Which account holds the bridge's DEFAULT_ADMIN_ROLE, the role that can replace a signer? Only the role's grant logs show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
