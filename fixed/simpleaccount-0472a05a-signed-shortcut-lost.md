---
id: simpleaccount-0472a05a-signed-shortcut-lost
format: 2
title: 'Smart wallet''s signed operations stop once its signing key takes real code'
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the holder can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0472a05a777825f045c00538536699c7b4a9e9b9'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0x552d410c9c4231841413f6061baacb5c8fbfb0de#code
  proxy_of: '0x552d410c9c4231841413f6061baacb5c8fbfb0de'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc4b9ef0814552578d8ca9ebc55cc7a1236112c89'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Tell owners to use direct execute calls once the owner''s account takes real code; signed operations stop then.'
evidence_level: source
checks:
- id: rec
  source: '0x552d410c9c4231841413f6061baacb5c8fbfb0de'
  file: contracts/samples/SimpleAccount.sol
  line: 104
  has: address signerAddress = hash.recover(userOp.signature);
  says: each signed operation's signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x552d410c9c4231841413f6061baacb5c8fbfb0de'
  file: contracts/samples/SimpleAccount.sol
  line: 105
  has: if (owner != signerAddress && getController() != signerAddress)
  says: the recovered address must equal the stored owner or the controller read from the configuration contract
  for:
  - evidence-1
  - what
- id: refuse
  source: '0x552d410c9c4231841413f6061baacb5c8fbfb0de'
  file: contracts/samples/SimpleAccount.sol
  line: 106
  has: return SIG_VALIDATION_FAILED;
  says: any other recovery refuses the operation
  for:
  - justification
  - what
- id: ep
  source: '0x552d410c9c4231841413f6061baacb5c8fbfb0de'
  file: contracts/core/BaseAccount.sol
  line: 44
  has: _requireFromEntryPoint();
  says: validateUserOp begins by requiring the call to come from the EntryPoint
  for:
  - action
  - justification
  - notes
  - what
- id: epgate
  source: '0x552d410c9c4231841413f6061baacb5c8fbfb0de'
  file: contracts/core/BaseAccount.sol
  line: 54
  has: 'require(msg.sender == address(entryPoint()), "account: not from EntryPoint");'
  says: that requirement is msg.sender being the entryPoint
  for:
  - justification
  - notes
  - what
- id: owner
  call: '0x0472a05a777825f045c00538536699c7b4a9e9b9'
  fn: owner()(address)
  is: '0xC4B9ef0814552578d8ca9eBc55CC7a1236112C89'
  says: the wallet's stored owner at the block
  for:
  - what
- id: ownerc
  code: '0xc4b9ef0814552578d8ca9ebc55cc7a1236112c89'
  is: empty
  says: the owner's account holds no code at the block
  for:
  - action
  - justification
  - what
- id: ctrl
  call: '0x0472a05a777825f045c00538536699c7b4a9e9b9'
  fn: getController()(address)
  is: '0x3b6f68B9B4577A3D3085ead6Fcdc2951719ad2e1'
  says: the controller address the configuration names at the block
  for:
  - what
- id: ctrlc
  code: '0x3b6f68b9b4577a3d3085ead6fcdc2951719ad2e1'
  is: empty
  says: the controller's account holds no code at the block
  for:
  - notes
- id: aacfg
  source: '0x552d410c9c4231841413f6061baacb5c8fbfb0de'
  file: contracts/samples/SimpleAccount.sol
  line: 91
  has: aaconfig = 0x5327443cF04e6E8c3B86BDBbfaE16fcB965b7564;
  says: initialization fixes the configuration contract's address
  for:
  - what
- id: init
  source: '0x552d410c9c4231841413f6061baacb5c8fbfb0de'
  file: contracts/samples/SimpleAccount.sol
  line: 90
  has: owner = anOwner;
  says: initialization writes the stored owner
  for:
  - notes
- id: getctrl
  source: '0x552d410c9c4231841413f6061baacb5c8fbfb0de'
  file: contracts/samples/SimpleAccount.sol
  line: 151
  has: return IAAConfig(aaconfig).controller();
  says: the controller is read from the configuration contract at each validation
  for:
  - what
- id: upg
  source: '0x552d410c9c4231841413f6061baacb5c8fbfb0de'
  file: contracts/samples/SimpleAccount.sol
  lines:
  - 56
  - 59
  has: require(msg.sender == getController() || msg.sender == owner || msg.sender == address(this), "only owner");
  says: the owner, the controller, or the wallet itself passes this gate
  for:
  - notes
- id: upga
  source: '0x552d410c9c4231841413f6061baacb5c8fbfb0de'
  file: contracts/samples/SimpleAccount.sol
  lines:
  - 142
  - 145
  has: _onlyOwner();
  says: an implementation upgrade requires that gate
  for:
  - notes
- id: exec
  source: '0x552d410c9c4231841413f6061baacb5c8fbfb0de'
  file: contracts/samples/SimpleAccount.sol
  lines:
  - 96
  - 98
  has: 'require(msg.sender == address(entryPoint()) || msg.sender == owner, "account: not Owner or EntryPoint");'
  says: execute is open to the EntryPoint or to the owner directly, without a signature
  for:
  - action
  - justification
  - notes
  - what
- id: nonce
  call: '0x0472a05a777825f045c00538536699c7b4a9e9b9'
  fn: getNonce()(uint256)
  is: 1
  says: one signed operation has been executed through the EntryPoint
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0472a05a777825f045c00538536699c7b4a9e9b9'
  is: 0
  says: the account holds no ETH
  for:
  - evidence-2
- id: dep
  call: '0x0472a05a777825f045c00538536699c7b4a9e9b9'
  fn: getDeposit()(uint256)
  is: 0
  says: the account has no deposit in the EntryPoint
  for:
  - evidence-2
- id: epaddr
  call: '0x0472a05a777825f045c00538536699c7b4a9e9b9'
  fn: entryPoint()(address)
  is: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  says: signed operations reach the wallet through this EntryPoint contract
  for:
  - notes
  - what
  - justification

- id: setctrl
  call: '0x5327443cf04e6e8c3b86bdbbfae16fcb965b7564'
  data: '0x92eefe9b000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x70d3060a5c03ef7d419f77a7a0e81eabbd0f1312'
  is: 0x
  says: the configuration contract's owner passes its controller setter in a dry run
  for:
  - notes
- id: setctrlother
  call: '0x5327443cf04e6e8c3b86bdbbfae16fcb965b7564'
  data: '0x92eefe9b000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000099999'
  reverts_with: '0x7bfa4b9f'
  says: the same call from another address reverts with the setter's admin error
  for:
  - notes
- id: aacowner
  call: '0x5327443cf04e6e8c3b86bdbbfae16fcb965b7564'
  fn: owner()(address)
  is: '0x70d3060A5c03eF7d419F77A7a0E81EaBbD0f1312'
  says: the configuration contract's owner
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800
    gas, plus 3,100 cold or 200 warm
  for:
  - notes
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: 0x
  says: EntryPoint v0.6 handleOps accepts a coded caller (Multicall3), so an owner can send its own operation
  for:
  - what
  - justification
  - action
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0472a05a, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-17 is wrong; the code opens execute and executeBatch to the stored owner with no
    signature beside the signed UserOp path (SimpleAccount.sol lines 96-98; a dry-run from the owner succeeds),
    so patterns.md''s choosing rules make this a signed shortcut beside a direct call, PQ-19; the card''s own action
    says ''act by calling the wallet directly''; unfixed: no-vouch does not hold under the lead''s 2026-12-20 ruling
    on sorting batch D (#3673): the holder bundling its own operation counts as th (the card was edited after this
    answer)'
- who: reader-176, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: An ERC-4337 SimpleAccount proxy, verified source at the block and nearly unused (one signed operation
    ever, no ETH, no entry-point deposit): validateUserOp accepts the stored owner''s signature or a controller
    named live by a configuration contract, and the owner''s direct execute calls need no signature. The census''s
    rotation lead corrected: the 2023 recovery is the controller the config contract names, accepted by design;
    no function rewrites the owner. The census read the row as rotate-signer-before-migrating, not covered; the
    author filed PQ-17 no-vouch, and the refuter''s objections corrected both labels: the owner''s direct execute
    makes the signed operation a shortcut beside a direct path (signed-shortcut-lost, PQ-19), and per the 2026-12-20
    ruling on the sorting batch the holder can arrange the vouch (a helper sender calls the signing wallet first),
    so the card carries no unfixed reason and waits for the lead''s sweep to move it to fixed/. The refuter''s 18
    checks included dry-runs of the direct execute and the entry point flow.'
- who: "reader-176"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The recovery-against-owner-or-controller lines, the direct-execute dry runs and the entry-point checks settle the corrected PQ-19 covered card."
  claims: "61ec813038ac22fb1799ba9d022a024256dd4c67ffab2a99e0d89456d0b224bd"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp only accepts the EntryPoint, so the signer's code cannot run before the check; execute stays open to the owner by a direct call"
  claims: "5b9810127af0c21d5a6a48b9c9495669b80aa3743784a4299c01a9ee91f25733"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner signs the operation and can send EntryPoint v0.6 handleOps itself, so its wallet runs first and vouches for the signature; the owner is its sender."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the holder can bundle its own operation, so its wallet vouches first.; checks re-ran on the node at the block"
  claims: "2db6fe9f4381df406955674cd469c3b3da9df89eac0ac97f98647414a079a3fd"

related: []
---

## What happens

The wallet accepts a signed operation when ECDSA recovers its stored owner or a controller that a config contract names. The holder can bundle its own operation on EntryPoint v0.6, so its wallet vouches. The owner can still call execute directly.

## Evidence

- [SimpleAccount](https://etherscan.io/address/0x552d410c9c4231841413f6061baacb5c8fbfb0de#code) recovers each signature and accepts it from the stored owner or the configured controller.
- [The wallet](https://etherscan.io/address/0x0472a05a777825f045c00538536699c7b4a9e9b9#code) holds no ETH, has no EntryPoint deposit, and has executed one signed operation.

## Reviewer notes

### Mechanism

An ERC-1967 proxy of the verified SimpleAccount 0x552d410c9c4231841413f6061baacb5c8fbfb0de. validateUserOp (BaseAccount.sol lines 42-50) requires msg.sender to be the entryPoint (lines 44 and 54), then recovers the signature with OpenZeppelin ECDSA (line 104; the precompile gets all remaining gas, ECDSA.sol line 139) and accepts it only when the recovered address equals the stored owner (line 90) or the controller read at each validation from the configuration contract (lines 91, 151). Any other recovery returns SIG_VALIDATION_FAILED (line 106). No function rewrites owner: replacing that key needs an implementation upgrade, gated at lines 56-59 to the owner, the controller, or the wallet itself. execute is open to the EntryPoint or to the owner directly (lines 96-98), so the owner's own calls need no signature. The configuration contract has an owner (aacowner) and a controller setter... The holder can send EntryPoint v0.6 handleOps itself (check handleops-open), so its coded wallet runs first and vouches for the signature: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 route for a signing key with code: the validation only compares the recovered address with the two accepted values (lines 104-106), and the implementation's source has no isValidSignature.
- Ruled out: an empty recovery matching an accepted value: both accepted values are set at the block (owner, ctrl), so a recovery that returns nothing matches neither and is refused (line 106).
- Ruled out: the same act by a direct call: execute needs no signature from the owner (line 97), so a migrated owner keeps moving the funds; the controller has no direct execute.
- Ruled out: a rotation function for the owner key: initialization is the only writer of owner (lines 85-93); replacing it needs an upgrade (lines 56-59, 142-145).
- Ruled out: a fresh controller for the configuration contract: its setter passes for its owner and reverts for another address with its admin error (setctrl, setctrlother).
- Ruled out: a fixed gas amount on the recovery: OpenZeppelin's recover gives the precompile all remaining gas (ECDSA.sol line 139); no replay is listed for this code.
- Ruled out: nothing fails with nobody migrating: both accepted keys are accounts without code at the block (ownerc, ctrlc) and the signed path is live (nonce).


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: unfixed no-vouch: the check runs in ERC-4337 validation (#4903).
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
