---
id: proxy-b580d2ee-signed-shortcut-lost
format: 2
title: Wallet owner whose account takes real code loses relayed signed calls
status: confirmed
severity: INFORMATIONAL
justification: Only relayed signed calls stop for an owner whose account takes real code; the owner's direct calls
  stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb580d2eead23edf54facb7dc35d52b9148863f5c'
  name: Proxy
  code: verified
  code_url: https://etherscan.io/address/0xb580d2eead23edf54facb7dc35d52b9148863f5c#code
  copies: 3772
  family: 038a8573826139158513f122ea542069
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call forward directly from the owner account, instead of signing relayed calls, once that account takes
  real code.
evidence_level: executed
checks:
- id: delegate
  bytecode: '0xb580d2eead23edf54facb7dc35d52b9148863f5c'
  has: 73837e85498f90f9320273d2a328b5ab402b24eed6
  says: the address is an 86-byte proxy whose code names 0x837e8549 as the constant code it delegate-calls
  for:
  - evidence-1
- id: ecrec
  bytecode: '0x837e85498f90f9320273d2a328b5ab402b24eed6'
  has: 60008661646e5a03f1
  says: the signed routines call the recovery precompile at address 1 with all gas but 25,710
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x837e85498f90f9320273d2a328b5ab402b24eed6'
  has: 70496e76616c6964207369676e6174757265
  says: a recovery of zero takes the 'Invalid signature' error branch
  for:
  - what
- id: sel-fob
  selector: '0x837e85498f90f9320273d2a328b5ab402b24eed6'
  fn: forwardOnBehalf(address,uint256,bytes,uint256,uint8,bytes32,bytes32)
  says: the code has the signed forwardOnBehalf function
  for:
  - evidence-1
- id: sel-forward
  selector: '0x837e85498f90f9320273d2a328b5ab402b24eed6'
  fn: forward(address,uint256,bytes)
  says: the code has the direct forward function
  for:
  - action
- id: signed-sim
  call: '0xb580d2eead23edf54facb7dc35d52b9148863f5c'
  data: '0x72262699000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001b5d5d8908fe9414c41e9d446a6de09d9fdc5cbfccf032e78bfea4118a4a07d0e9025ef2e68927d245e7b8c06c7e7812116cc7d1a9c11ddb9d48f17569dff498540000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xb580d2eead23edf54facb7dc35d52b9148863f5c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x00000000000000000000010119e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
    '0xeac557aaa26ccc221fd6b9c5a6cbd96b01383bdd':
      code: '0x60006000fd'
  reverts: true
  says: with the owner slot set to a test key, forwardOnBehalf signed by that key and sent by anyone reaches the
    asset proxy
  for:
  - evidence-1
  - justification
  - what
- id: signed-other
  call: '0xb580d2eead23edf54facb7dc35d52b9148863f5c'
  data: '0x72262699000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001b5d5d8908fe9414c41e9d446a6de09d9fdc5cbfccf032e78bfea4118a4a07d0e9025ef2e68927d245e7b8c06c7e7812116cc7d1a9c11ddb9d48f17569dff498540000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xeac557aaa26ccc221fd6b9c5a6cbd96b01383bdd':
      code: '0x60006000fd'
  is: 0x
  says: 'the same signature against the real owner does not reach the asset proxy: the recovered address must equal
    the stored owner'
  for:
  - evidence-1
  - justification
  - what
- id: zero-recovery
  call: '0xb580d2eead23edf54facb7dc35d52b9148863f5c'
  data: '0x72262699000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xb580d2eead23edf54facb7dc35d52b9148863f5c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000001010000000000000000000000000000000000000000'
    '0xeac557aaa26ccc221fd6b9c5a6cbd96b01383bdd':
      code: '0x60006000fd'
  is: 0x
  says: a signature that recovers zero does not reach the asset proxy, even with the owner slot set to zero
  for:
  - what
- id: direct-owner
  call: '0xb580d2eead23edf54facb7dc35d52b9148863f5c'
  data: '0xd7f31eb9000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa35558fcbcd039d000f3d8169b0d71f191d9f9dd'
  override:
    '0xeac557aaa26ccc221fd6b9c5a6cbd96b01383bdd':
      code: '0x60006000fd'
  reverts: true
  says: forward sent directly by the owner reaches the asset proxy (replaced by a revert), with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-other
  call: '0xb580d2eead23edf54facb7dc35d52b9148863f5c'
  data: '0xd7f31eb9000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xeac557aaa26ccc221fd6b9c5a6cbd96b01383bdd':
      code: '0x60006000fd'
  is: 0x
  says: forward sent by another account does not reach the asset proxy
  for:
  - evidence-1
  - justification
- id: owner
  call: '0xb580d2eead23edf54facb7dc35d52b9148863f5c'
  fn: contractOwner()(address)
  is: '0xA35558fcBCD039d000f3d8169B0D71f191D9F9DD'
  says: the wallet's owner
  for:
  - action
  - evidence-2
  - what
- id: owner-code
  code: '0xa35558fcbcd039d000f3d8169b0d71f191d9f9dd'
  is: empty
  says: the owner's account has no code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0xa35558fcbcd039d000f3d8169b0d71f191d9f9dd'
  is: 0
  says: the owner's account has never sent a transaction
  for:
  - evidence-2
- id: secure
  call: '0xb580d2eead23edf54facb7dc35d52b9148863f5c'
  fn: alwaysRequireCosignature()(bool)
  is: false
  says: 'secure mode is off: forward needs no cosigner approval'
  for:
  - evidence-2
- id: last-nonce
  call: '0xb580d2eead23edf54facb7dc35d52b9148863f5c'
  fn: lastNonce()(uint256)
  is: 1
  says: the wallet's last used signed-call nonce is 1
  for:
  - notes
- id: proxy
  call: '0xb580d2eead23edf54facb7dc35d52b9148863f5c'
  fn: proxy()(address)
  is: '0xeAc557aAA26Ccc221fD6B9C5A6CBD96b01383bdD'
  says: the asset proxy that forward calls
  for:
  - evidence-3
  - what
- id: proxy-owner
  call: '0xeac557aaa26ccc221fd6b9c5a6cbd96b01383bdd'
  fn: contractOwner()(address)
  is: '0xB580d2eeAD23edF54fAcb7DC35d52B9148863f5C'
  says: this wallet owns the asset proxy
  for:
  - what
- id: eth-w
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb580d2eead23edf54facb7dc35d52b9148863f5c'
  is: 0
  says: the wallet holds no ETH
  for:
  - evidence-3
- id: eth-p
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xeac557aaa26ccc221fd6b9c5a6cbd96b01383bdd'
  is: 0
  says: the asset proxy holds no ETH
  for:
  - evidence-3
- id: cosigner
  call: '0xb580d2eead23edf54facb7dc35d52b9148863f5c'
  fn: cosigner()(address)
  is: '0x9FCc8653dBfbe26d7541027EdBD8aA4A286639b8'
  says: the cosigner contract this wallet names
  for:
  - notes
- id: proxy-code
  bytecode: '0xeac557aaa26ccc221fd6b9c5a6cbd96b01383bdd'
  has: 73c89327da549c6eb96c59764b13013467d17c7c79
  says: the asset proxy delegate-calls its own constant code at 0xc89327da
  for:
  - notes
- id: cosigner-code
  code: '0x9fcc8653dbfbe26d7541027edbd8aa4a286639b8'
  is: contract
  says: the cosigner is a contract
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b580d2ee, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Proxy 0xb580d2ee is an 86-byte delegatecall proxy to the constant code 0x837e8549. That code acts
    as a user wallet that owns the asset proxy 0xeac557aa. forwardOnBehalf recovers an ECDSA signature over (destination,
    value, data, wallet, nonce) and requires the result to equal the stored contractOwner 0xa35558fc. The owner
    has no code and nonce 0. The recovery passes all gas but 25,710 to the precompile, so no fixed gas amount. Simulations
    at block 26438999 show: a signature by the stored key reaches the asset proxy; a zero recovery does not; the
    owner''s own direct forward call reaches it with no signature. Secure mode is off, so no cosigner approval is
    needed. The wallet and the asset proxy hold no ETH. Moved from PQ-17 (rotate) to PQ-19 (signed-shortcut-lost),
    INFORMATIONAL, liveness: only the relayed signed path is lost. Same design as the filed card proxy-b57c84aa.
    The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: The brief's recovery checks, signed-call simulations and owner/secure-mode reads establish a live signed shortcut with surviving direct calls under PQ-19; no duplicate is filed."
  claims: "3c08fee0853143c80ea9997312933625beffddb9a74189fe6646df623bafb0d4"
related: []
---

## What happens

This wallet controls an asset proxy. Its owner sends the proxy's calls directly or signs a call that anyone relays. If the owner's account takes real code, its signed calls are refused; direct calls stay open and an EIP-7702 delegation keeps signing.

## Evidence

- [The code](https://etherscan.io/address/0x837e85498f90f9320273d2a328b5ab402b24eed6#code) requires a relayed call's recovered signer to be the stored owner; a direct forward needs the owner as caller.
- The [owner](https://etherscan.io/address/0xa35558fcbcd039d000f3d8169b0d71f191d9f9dd) has no code and has never sent a transaction; secure mode is off, so no cosigner approval is needed.
- The wallet and its [asset proxy](https://etherscan.io/address/0xeac557aaa26ccc221fd6b9c5a6cbd96b01383bdd) hold no ETH.

## Reviewer notes

### Mechanism

The address is an 86-byte proxy that delegate-calls the constant code at 0x837e8549. Two routines recover a signer by calling the precompile with all gas but 25,710. forwardOnBehalf hashes (destination, value, data, wallet, nonce), requires a non-zero recovery, a nonce above lastNonce and the recovered address equal to contractOwner (slot 2, low 20 bytes), stores the nonce and calls this.forward. forward admits the owner or the wallet itself as caller and, with secure mode off (alwaysRequireCosignature false), calls forward on the asset proxy 0xeac557aa, whose contractOwner is this wallet. Simulations at the block, with the asset proxy's code replaced by a revert so that reaching it shows: with slot 2 set to a test key, forwardOnBehalf signed by that key and sent by any account reaches the proxy; the same signature against the real owner does not; a signature that recovers zero does not; forward sent by the owner reaches it and forward from another account does not. Under EIP-8151 a recovery of zero takes the 'Invalid signature' branch and the wallet does not act. The owner 0xa35558fc has no code and nonce 0; lastNonce is 1.

### Checks

- Header facts: this address alone, at block 26,438,999; 3,772 addresses run this code.
- Ruled out: a gas amount fixed in the code: both recoveries forward all gas but 25,710 (ecrec), so EIP-8151's higher price breaks nothing by itself; the dossier lists no replay of this code.
- Ruled out: an ERC-1271 path for an owner with code: the signed routine compares the recovered address with the stored owner only (signed-other); the direct forward checks the caller instead (direct-owner).
- Ruled out: the row's earlier reading (the cosigner as the stored signer to rotate): the recovered address is compared with the owner (signed-sim, signed-other), not with the cosigner contract 0x9fcc8653 (cosigner, cosigner-code).
- Ruled out: the cosigner contract 0x9fcc8653dbfbe26d7541027edbd8aa4a286639b8 and the asset proxy's code 0xc89327da (proxy-code) are other addresses and not this card.
- Ruled out: a closed path: the owner is set and has no code, and secure mode is off, so forward from the owner needs nothing else (owner, owner-code, secure, direct-owner).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
