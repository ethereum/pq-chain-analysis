---
id: routerseaport-b0a0ff30-rotate-signer-before-migrating
format: 2
title: Router stops if its signer account takes real code; rotate the key first
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until the signer's account takes real code; the signer can rotate the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0a0ff30c0bb43a887702494f035c1598678db3e'
  name: RouterSeaport
  code: verified
  code_url: https://etherscan.io/address/0xb0a0ff30c0bb43a887702494f035c1598678db3e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Rotate the signer key with rotateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: router-code
  code: '0xb0a0ff30c0bb43a887702494f035c1598678db3e'
  is: contract
  bytes: 3739
  says: the router is deployed contract code of 3,739 bytes
  for:
  - what
- id: signer-set
  call: '0xb0a0ff30c0bb43a887702494f035c1598678db3e'
  fn: signer()(address)
  is: '0x394b8dd0fa90ee451f2cae0863cf707d8f552d65'
  says: the stored signer is 0x394b...2d65
  for:
  - evidence-3
  - what
- id: signer-eoa
  code: '0x394b8dd0fa90ee451f2cae0863cf707d8f552d65'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-3
  - justification
  - what
- id: nonce-zero
  call: '0xb0a0ff30c0bb43a887702494f035c1598678db3e'
  fn: nonce()(uint256)
  is: 0
  says: 'no signed call has succeeded yet: nonce is 0'
  for:
  - what
- id: guard
  source: '0xb0a0ff30c0bb43a887702494f035c1598678db3e'
  file: src/router/AuthorizedBase.sol
  line: 25
  has: modifier authorized(bytes calldata sig)
  says: each signed function carries the authorized signature guard
  for:
  - action
  - evidence-1
  - evidence-2
  - what
- id: recover
  source: '0xb0a0ff30c0bb43a887702494f035c1598678db3e'
  file: src/router/AuthorizedBase.sol
  lines:
  - 44
  - 45
  has: address recovered = ecrecover(ethHash, v, r, s);
  says: the guard recovers with ecrecover and requires the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xb0a0ff30c0bb43a887702494f035c1598678db3e'
  file: src/router/AuthorizedBase.sol
  lines:
  - 57
  - 60
  has: function rotateSigner(address newSigner, bytes calldata sig) external authorized(sig)
  says: rotateSigner replaces the signer under the same signature guard
  for:
  - action
  - evidence-2
  - justification
  - what
- id: settreasury
  source: '0xb0a0ff30c0bb43a887702494f035c1598678db3e'
  file: src/router/RouterSeaport.sol
  line: 106
  has: function setTreasury(address newTreasury, bytes calldata sig) external authorized(sig)
  says: setTreasury also runs under the signature guard
  for:
  - what
- id: fulfill
  source: '0xb0a0ff30c0bb43a887702494f035c1598678db3e'
  file: src/router/RouterSeaport.sol
  lines:
  - 113
  - 116
  has: function fulfillListing(ISeaport.Order calldata order, bytes32 fulfillerConduitKey, bytes calldata sig)
  says: fulfillListing runs under the same signature guard
  for:
  - evidence-1
  - what
- id: sweep
  source: '0xb0a0ff30c0bb43a887702494f035c1598678db3e'
  file: src/router/RouterSeaport.sol
  line: 128
  has: IERC721(item.token).transferFrom(address(this), _treasury, item.identifierOrCriteria);
  says: the offered NFTs are sent from the router to the treasury
  for:
  - what
- id: init
  source: '0xb0a0ff30c0bb43a887702494f035c1598678db3e'
  file: src/router/RouterSeaport.sol
  line: 101
  has: _initSigner(signer_);
  says: the constructor sets the signer once
  for:
  - notes
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 rejects accounts with real code and keeps 7702 delegations
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0xb0a0ff30c0bb43a887702494f035c1598678db3e'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: no-owner
  selector: '0xb0a0ff30c0bb43a887702494f035c1598678db3e'
  fn: owner()
  absent: true
  says: the runtime code has no owner() function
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
- who: r-b0a0ff30, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): RouterSeaport''s signed functions require ecrecover
    to equal the stored signer, and rotateSigner installs a new signer under the same signature guard, so the signer
    can rotate its key before migrating. At block 26,438,999 the signer 0x394b... has no code (nonce 11) and the
    router nonce is 0; no ERC-1271, owner or upgrade path exists. A signer account taking real code stops recovering,
    a 7702 delegation keeps working. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: authorized guard recovers ecrecover against stored signer; rotateSigner is guarded by same signature so signer can rotate before migrating; signer code-less; no ERC-1271 or owner."
  claims: "5b9a93cbc45ead178a7072d3abe6941fa9ad9f643089ca05fd8c6a1c59fec767"
related: []
---

## What happens

The router executes Seaport orders and sweeps NFTs to its treasury on an ECDSA signature from its signer. The path is live: the signer is set, has no code; no signed call has run yet. Rotation needs that signature too, so if its account takes real code ecrecover returns nothing and the router stops.

## Evidence

- The [verified source](https://etherscan.io/address/0xb0a0ff30c0bb43a887702494f035c1598678db3e#code) recovers each signature with ecrecover and requires the recovered address to equal the stored signer.
- [rotateSigner](https://etherscan.io/address/0xb0a0ff30c0bb43a887702494f035c1598678db3e#code) installs a new signer but is guarded by the same signature check, so the current signer must sign the rotation.
- At block 26,438,999 the signer is [0x394b…2D65](https://etherscan.io/address/0x394b8Dd0fA90eE451f2caE0863cf707D8f552D65), an account with no code; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

AuthorizedBase.authorized (lines 25-50) builds a digest over address(this), nonce, chainid, msg.sig and keccak(msg.data minus the trailing 128 bytes), prefixes it with the Ethereum signed-message header, recovers it with ecrecover and reverts Unauthorized unless recovered is non-zero and equals the stored signer; it then increments nonce. RouterSeaport.fulfillListing and setTreasury carry authorized(sig), and AuthorizedBase.rotateSigner (lines 57-60) installs a new signer under the same guard. The constructor calls _initSigner(signer_) (RouterSeaport.sol line 101); the runtime code's ten selectors match the ten verified functions, with no owner, admin or upgrade entry. Under EIP-8151 ecrecover returns empty output when the signer's raw code is non-empty and not a 7702 delegation indicator, so the guard reverts and rotateSigner can no longer be called.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: the verified source calls no isValidSignature, and the ERC-1271 selector is absent from the runtime code.
- Ruled out: No unsigned way to move funds or change the signer: fulfillListing, setTreasury and rotateSigner all carry authorized(sig); the receiver hooks and receive move nothing.
- Ruled out: No owner, admin or upgrade function: the runtime code's ten selectors match the ten verified functions; the constructor sets the signer through _initSigner and rotateSigner is the only writer afterwards.
- Ruled out: The signer is an account with no code at the block and nonce() is 0, so the signed path is live but unused so far.
- Ruled out: No replay or transaction is cited: the dossier has no scan, use or copy leads for this address; the card rests on the verified source, the chain reads and the pinned EIP-8151 text.

### Questions

- Rating under the protocol-change table, after #6053: who loses if a signer migrates unprepared, and who can still change the signers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): its setter needs the current signer's own signature.
