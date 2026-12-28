---
id: gigaspacelandv2-3eec6cd0-signer-upgrade-only
format: 2
title: GigaSpace land mints stop if the sale signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the land mint and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3eec6cd0654e847171207b4b352320ea6c583360'
  name: GigaSpaceLandV2
  code: verified
  code_url: https://etherscan.io/address/0x9c7404d6a7f1d91e7a6e3651bd6466b204fe114a#code
  proxy_of: '0x9c7404d6a7f1d91e7a6e3651bd6466b204fe114a'
  copies: 2
  family: 7d3ab4131ad9ca5b1d118979732ffc89
  upgradeable: 'yes'
  admin: '0xb266e115f2988369712f874fbeab0495c912c4b8'
value:
  usd: 542
  whose: operator
  basis: held
activity:
  txs_90d: 4
impact: liveness
unfixed: third-party
action: Before the mint signer's account takes real code, upgrade through the ProxyAdmin to code that can replace
  that key, then replace it.
evidence_level: source
checks:
- id: impl
  storage: '0x3eec6cd0654e847171207b4b352320ea6c583360'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x9c7404d6a7f1d91e7a6e3651bd6466b204fe114a'
  says: the proxy runs GigaSpaceLandV2 0x9c74…114a
  for:
  - notes
- id: admin
  storage: '0x3eec6cd0654e847171207b4b352320ea6c583360'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0xb266e115f2988369712f874fbeab0495c912c4b8'
  says: the proxy's admin is the ProxyAdmin 0xb266…c4b8
  for:
  - evidence-2
- id: upgrade-to
  source: '0x3eec6cd0654e847171207b4b352320ea6c583360'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  line: 91
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy's admin can replace the implementation
  for:
  - action
  - justification
  - what
- id: pa-upgrade
  selector: '0xb266e115f2988369712f874fbeab0495c912c4b8'
  fn: upgrade(address,address)
  says: the ProxyAdmin has an upgrade function
  for:
  - action
  - justification
- id: pa-owner
  call: '0xb266e115f2988369712f874fbeab0495c912c4b8'
  fn: owner()(address)
  is: '0xD53f61917ED99CB327a8CC20bC9E2b46bc60B620'
  says: the ProxyAdmin's owner is 0xd53f…b620
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0xd53f61917ed99cb327a8cc20bc9e2b46bc60b620'
  is: empty
  says: the ProxyAdmin's owner has no code
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0xd53f61917ed99cb327a8cc20bc9e2b46bc60b620'
  min: 335
  says: the ProxyAdmin's owner has sent transactions, so it is live
  for:
  - action
- id: recover
  source: '0x9c7404d6a7f1d91e7a6e3651bd6466b204fe114a'
  file: contracts/lib/Signing.sol
  line: 37
  has: address signer = ecrecover(hashMessage(message), v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x9c7404d6a7f1d91e7a6e3651bd6466b204fe114a'
  file: contracts/GigaSpaceLandV2.sol
  line: 383
  has: require(userFrom == Signing.recoverAddress(message, signature), "Invalid signature provided");
  says: the call reverts unless the recovered address is the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x9c7404d6a7f1d91e7a6e3651bd6466b204fe114a'
  file: contracts/GigaSpaceLandV2.sol
  line: 174
  has: require(_processSignature(_adminSigner, msg.sender, size, x, y, signature), "Not an authorized address");
  says: mintLand checks a signature by the stored admin signer; mintLandERC20 does the same at line 222
  for:
  - evidence-1
  - what
- id: init
  source: '0x9c7404d6a7f1d91e7a6e3651bd6466b204fe114a'
  file: contracts/GigaSpaceLandV2.sol
  line: 80
  has: _adminSigner = adminSigner;
  says: initialize is the only writer of the admin signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0x3eec6cd0654e847171207b4b352320ea6c583360'
  slot: '0x195'
  is: '0xe8fa47e65d37a34984d541e37e969316d059a7bd'
  says: the stored admin signer is 0xe8fa…a7bd
  for:
  - evidence-2
- id: signer-code
  code: '0xe8fa47e65d37a34984d541e37e969316d059a7bd'
  is: empty
  says: the signer key has no code
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0xe8fa47e65d37a34984d541e37e969316d059a7bd'
  is: 0
  says: the signer key has never sent a transaction, so it is presumed live
  for:
  - evidence-2
- id: phase
  call: '0x3eec6cd0654e847171207b4b352320ea6c583360'
  fn: _phase()(uint8)
  is: '1'
  says: the sale phase is PrivateSale, so privateMint is open
  for:
  - what
- id: paused
  call: '0x3eec6cd0654e847171207b4b352320ea6c583360'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
- id: withdraw
  source: '0x9c7404d6a7f1d91e7a6e3651bd6466b204fe114a'
  file: contracts/GigaSpaceLandV2.sol
  lines:
  - 500
  - 501
  has: '(bool success, ) = msg.sender.call{value: address(this).balance}("");'
  says: a DEFAULT_ADMIN_ROLE holder withdraws the whole ETH balance with a full-gas call
  for:
  - whose
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3eec6cd0654e847171207b4b352320ea6c583360'
  is: '300150000000000000'
  says: the contract holds 0.30015 ETH
  for:
  - whose
- id: adminrole
  call: '0x3eec6cd0654e847171207b4b352320ea6c583360'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xd53f61917ed99cb327a8cc20bc9e2b46bc60b620'
  is: 'true'
  says: 0xd53f…b620 holds DEFAULT_ADMIN_ROLE, which withdraws the balance
  for:
  - whose
- id: "who-sends"
  source: "0x9c7404d6a7f1d91e7a6e3651bd6466b204fe114a"
  file: "contracts/GigaSpaceLandV2.sol"
  line: 174
  has: "require(_processSignature(_adminSigner, msg.sender, size, x, y, signature), \"Not an authorized address\");"
  says: "mintLand acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3eec6cd0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: GigaSpaceLandV2 (a proxy): every land mint needs an ECDSA signature by one admin-signer key that
    only initialize sets (it has run; no setter, no ERC-1271), so a signer that takes real code stops mints until
    the ProxyAdmin''s owner, a live account without code, upgrades to code that replaces the key. Moved from rotate-signer-before-migrating
    to signer-upgrade-only (PQ-17), INFORMATIONAL, re-rated from the old LOW. The refuter agreed with the card and
    the move. The family''s other address is this proxy''s implementation, not a copy in use.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All four mints require ecrecover to equal _adminSigner (GigaSpaceLandV2.sol:174,222,383); only initialize writes it (line 80); slot 0x195, phase, ProxyAdmin owner confirmed on node"
  claims: "2dff408cf362b3ee4928a7323614abb0b458657caa6929f93ec5e7181d915a09"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Land mints are a refused act; the balance leaves by an unsigned admin withdraw; the signer is written only by initialize and only an upgrade by a live admin replaces it; all 20 checks pass."
  claims: "0d29fc2c2131369e055bc3dc58309d8d8a3c0f0a9479f22ad3ae90a8b51c58d2"
related: []
---

## What happens

GigaSpace sells land parcels only against a signature from one signer key set at setup; its private sale is open and not paused. If that key's account takes real code, every mint reverts until an upgrade replaces it. Buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [mintLand](https://etherscan.io/address/0x9c7404d6a7f1d91e7a6e3651bd6466b204fe114a#code) requires the ecrecover signer to be the admin signer, written only by initialize.
- The [signer key](https://etherscan.io/address/0xe8fa47e65d37a34984d541e37e969316d059a7bd) has no code; the proxy's ProxyAdmin is owned by an account without code.

## Reviewer notes

### Mechanism

The address is a TransparentUpgradeableProxy whose implementation slot holds GigaSpaceLandV2 0x9c74…114a and whose admin slot holds a ProxyAdmin 0xb266…c4b8, owned by 0xd53f…b620 (no code, 335 transactions). privateMint, publicMint, privateMintERC20 and publicMintERC20 call mintLand or mintLandERC20, which call _processSignature(_adminSigner, msg.sender, size, x, y, signature): it recovers the eth-signed hash with ecrecover (Signing.sol line 37) and requires the result to equal _adminSigner (line 383), else the mint reverts. _adminSigner (storage slot 405) is 0xe8fa…a7bd, no code, nonce 0; it is written only by initialize (line 80), which runs once. No setter exists, so only an upgrade by the ProxyAdmin's owner can replace it. At the block the phase is PrivateSale (1) and the contract is not paused. The contract holds 0.30015 ETH of sale proceeds, which only DEFAULT_ADMIN_ROLE withdraws through withdrawBal with a full-gas call; 0xd53f…b620 holds that role. Amended text: buyers need the key's signature and lose the land mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: Signing.recoverAddress and getSigner have none (Signing.sol lines 43-61 and 27-41).
- Ruled out: a setter for the signer (the old note named grantRole and revokeRole): those manage roles; _adminSigner is written only at line 80 in initialize.
- Ruled out: a direct mint without a signature: all four sale functions require the signature; degroupLand (QUAD_ADMIN_ROLE) only splits a parcel already owned.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas.
- Ruled out: locked funds: withdrawBal sends the balance with a full-gas call to a DEFAULT_ADMIN_ROLE holder and needs no signature.
- Ruled out: the signer key gating another act: it is read only by the two mint paths (lines 174 and 222).
- Ruled out: other copies: the code family has 2 addresses, the other being the implementation 0x9c74…114a itself; no other proxy is listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
