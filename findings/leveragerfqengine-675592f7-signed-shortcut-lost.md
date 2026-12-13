---
id: leveragerfqengine-675592f7-signed-shortcut-lost
format: 2
title: Signed leverage orders stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a user moves to real code without ERC-1271; pre-signing the order on chain still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x675592f7b53bdebc6ccd025451c5fbf312fc5a33'
  name: LeverageRfqEngine
  code: verified
  code_url: https://etherscan.io/address/0x3e5fdee96f88475adddf3dafc5e276092a57045c#code
  proxy_of: '0x3e5fdee96f88475adddf3dafc5e276092a57045c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1118e1c057211306a40a4d7006c040dbfe1370cb'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell users to pre-sign orders with broadcastOrder, or to give their new account code ERC-1271, before moving
  to real code.
evidence_level: source
checks:
- id: proxy-code
  code: '0x675592f7b53bdebc6ccd025451c5fbf312fc5a33'
  is: contract
  bytes: 76
  says: this address is a 76-byte proxy contract, not the engine's own code
  for:
  - notes
- id: proxy-impl
  storage: '0x675592f7b53bdebc6ccd025451c5fbf312fc5a33'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x3e5fdee96f88475adddf3dafc5e276092a57045c'
  says: the EIP-1967 implementation slot holds the engine whose source this card cites
  for:
  - notes
- id: pm
  call: '0x675592f7b53bdebc6ccd025451c5fbf312fc5a33'
  fn: pm()(address)
  is: '0xedcBD8A87AaB3aF4D638d9499aE8D4f82a0BD2D0'
  says: the proxy was initialised with this PositionsManager, so it is a deployed engine
  for:
  - notes
- id: admin
  call: '0x675592f7b53bdebc6ccd025451c5fbf312fc5a33'
  fn: admin()(address)
  is: '0x1118e1c057211306a40a4d7006c040dbfe1370cb'
  says: the account that may upgrade the proxy is 0x1118e1c057211306a40a4d7006c040dbfe1370cb
  for:
  - admin
- id: engine
  call: '0xedcbd8a87aab3af4d638d9499ae8d4f82a0bd2d0'
  fn: engines(address)(bool)
  args:
  - '0x675592f7b53bdebc6ccd025451c5fbf312fc5a33'
  is: true
  says: the PositionsManager lists this proxy as an engine
  for:
  - evidence-3
- id: meta
  call: '0x675592f7b53bdebc6ccd025451c5fbf312fc5a33'
  fn: metaActions()(address)
  is: '0x07491b041F3c25F773e0d5AA75c0C15021C3eA91'
  says: the engine's meta-permits are checked by MetaActions at this separate address
  for:
  - notes
- id: session
  call: '0x675592f7b53bdebc6ccd025451c5fbf312fc5a33'
  fn: sessionManager()(address)
  is: '0x57B506Cab40AAA88c56e49F4bB26EbD8b84468fA'
  says: the session paths are checked by SessionManager at this separate address
  for:
  - notes
- id: fill
  source: '0x3e5fdee96f88475adddf3dafc5e276092a57045c'
  file: contracts/engines/LeverageRfqEngine.sol
  line: 676
  has: if (!_isValidSig(order.user, digest, sig)) revert LeverageBadSignature();
  says: every signed fill requires _isValidSig to approve the order's user
  for:
  - what
  - whose
- id: presig-read
  source: '0x3e5fdee96f88475adddf3dafc5e276092a57045c'
  file: contracts/engines/LeverageRfqEngine.sol
  line: 2593
  has: if (preSignature[_preSignatureKey(signer, digest)]) return true;
  says: an order the user pre-signed on chain is accepted before any signature is read
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x3e5fdee96f88475adddf3dafc5e276092a57045c'
  file: contracts/engines/LeverageRfqEngine.sol
  lines:
  - 2598
  - 2599
  has: (address recovered, ECDSA.RecoverError err,) = ECDSA.tryRecover(digest, sig); if (err == ECDSA.RecoverError.NoError
    && recovered == signer) return true;
  says: ECDSA is tried next and accepted when it recovers the order's user
  for:
  - evidence-1
  - what
- id: code-branch
  source: '0x3e5fdee96f88475adddf3dafc5e276092a57045c'
  file: contracts/engines/LeverageRfqEngine.sol
  line: 2602
  has: if (signer.code.length == 0) return false;
  says: after ECDSA fails, a signer without code is refused and a signer with code goes on to ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x3e5fdee96f88475adddf3dafc5e276092a57045c'
  file: contracts/engines/LeverageRfqEngine.sol
  lines:
  - 2603
  - 2604
  has: signer.staticcall(abi.encodeCall(IERC1271.isValidSignature, (digest, sig)));
  says: only then is the user's account asked through ERC-1271, with the digest and the signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: magic
  source: '0x3e5fdee96f88475adddf3dafc5e276092a57045c'
  file: contracts/engines/LeverageRfqEngine.sol
  line: 2610
  has: return (res == MAGICVALUE);
  says: the order fails unless the account answers the ERC-1271 magic value
  for:
  - notes
- id: tryrecover-zero
  source: '0x3e5fdee96f88475adddf3dafc5e276092a57045c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 151
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0)); }
  says: an empty recovery gives an error from tryRecover rather than a revert
  for:
  - what
- id: presign-set
  source: '0x3e5fdee96f88475adddf3dafc5e276092a57045c'
  file: contracts/engines/LeverageRfqEngine.sol
  lines:
  - 355
  - 357
  has: function setPreSignature(bytes32 digest, bool signed) external { _setPreSignature(msg.sender, digest, signed);
    }
  says: any account pre-signs a digest for itself by a direct call, with no signature
  for:
  - evidence-2
  - what
- id: broadcast
  source: '0x3e5fdee96f88475adddf3dafc5e276092a57045c'
  file: contracts/engines/LeverageRfqEngine.sol
  lines:
  - 360
  - 363
  has: if (order.user != msg.sender) revert LeverageOrderUserMismatch(); digest = _computeDigest(_orderStructHash(order));
    _setPreSignature(msg.sender, digest, true);
  says: broadcastOrder pre-signs the caller's own order by a direct call
  for:
  - action
  - evidence-2
  - justification
- id: filler
  source: '0x3e5fdee96f88475adddf3dafc5e276092a57045c'
  file: contracts/engines/LeverageRfqEngine.sol
  line: 2458
  has: _requirePermissionedFiller();
  says: only a permissioned filler may fill an order
  for:
  - notes
- id: pm-user
  source: '0x3e5fdee96f88475adddf3dafc5e276092a57045c'
  file: contracts/engines/LeverageRfqEngine.sol
  lines:
  - 1134
  - 1135
  has: pm.borrowFlashAndDepositFor( user,
  says: an open fill borrows and deposits in the PositionsManager for the order's user
  for:
  - evidence-3
  - whose
- id: pm-user-close
  source: '0x3e5fdee96f88475adddf3dafc5e276092a57045c'
  file: contracts/engines/LeverageRfqEngine.sol
  lines:
  - 1657
  - 1658
  has: pm.withdrawFlashAndRepayFor( user,
  says: a close fill withdraws and repays in the PositionsManager for the order's user
  for:
  - evidence-3
  - whose
- id: upgrade
  source: '0x3e5fdee96f88475adddf3dafc5e276092a57045c'
  file: contracts/engines/LeverageRfqEngine.sol
  line: 302
  has: function _authorizeUpgrade(address) internal override onlyAdmin {}
  says: an upgrade passes only the admin's check
  for:
  - notes
- id: admin-only
  source: '0x3e5fdee96f88475adddf3dafc5e276092a57045c'
  file: contracts/engines/LeverageRfqEngine.sol
  line: 310
  has: if (msg.sender != admin) revert IPositionsManager.ftPositionManagerOnlyOwner();
  says: the stored admin is the only caller that passes the upgrade check
  for:
  - notes
- id: cancel
  source: '0x3e5fdee96f88475adddf3dafc5e276092a57045c'
  file: contracts/engines/LeverageRfqEngine.sol
  lines:
  - 383
  - 387
  has: function cancelOrder(LeveragedOrder calldata order) external { if (order.user != msg.sender) revert LeverageBadCancelAuth();
  says: the order's user can cancel its own order on chain, without migrating
  for:
  - notes
- id: delegation
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns the recovered address only for empty code or an EIP-7702 delegation indicator
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-675592f7, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LeverageRfqEngine, an ERC-1967 proxy at 0x675592f7 of 0x3e5fdee9 with verified source: _isValidSig
    at lines 2593-2610 takes a pre-signature first, then ECDSA at 2598-2599, and asks ERC-1271 only after ECDSA
    fails and only when the signer has code, so a user whose account takes real code without ERC-1271 loses signed
    orders while pre-signing (setPreSignature and broadcastOrder) stays open. The admin fact is read through the
    proxy (admin() 0x1118e1c0, a 3-of-5 Safe whose _authorizeUpgrade is onlyAdmin), not the implementation''s own
    admin() 0x92c3eb. Use is not established: the PositionsManager answers engines(proxy) true and pm, admin and
    modules are set, but no call history was read and the dossier has no use leads, which the card says. The refuter
    agreed. INFORMATIONAL, liveness.'
- who: "reader-62"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _isValidSig tries a pre-signature, then ECDSA, and asks ERC-1271 only after ECDSA fails and only for a code signer, so a code account without ERC-1271 loses signed orders while pre-signing stays open."
  claims: "e710758c6b31132b431deeeef9aabd4b434f78169af369ad489a5439ca52e6b2"
related: []
---

## What happens

The engine fills a user's leverage order on a pre-signature set on chain, else on the user's ECDSA signature, else on an ERC-1271 answer after ECDSA fails. A user whose account takes real code without ERC-1271 loses signed orders; pre-signing stays open, and an EIP-7702 delegation keeps working.

## Evidence

- [_isValidSig](https://etherscan.io/address/0x3e5fdee96f88475adddf3dafc5e276092a57045c#code) accepts a pre-signed order, then the user's ECDSA signature, and asks ERC-1271 only after ECDSA fails.
- [setPreSignature and broadcastOrder](https://etherscan.io/address/0x3e5fdee96f88475adddf3dafc5e276092a57045c#code) let a user approve its own order by a direct call, with no signature.
- [This proxy](https://etherscan.io/address/0x675592f7b53bdebc6ccd025451c5fbf312fc5a33) is an engine the PositionsManager lists, and its fills open and close positions for the order's user.

## Reviewer notes

### Mechanism

Each of this engine's signed fills (openLeverage, openLeverageFlash, closeLeverage, closeLeverageFlash, swapCollateral, swapCollateralFlash) calls _verifyAndFill, which requires _isValidSig(order.user, digest, sig) (LeverageRfqEngine.sol line 676). _isValidSig (lines 2584-2611) returns true for preSignature[keccak256(abi.encodePacked(owner, digest))], then tries ECDSA.tryRecover(digest, sig) and returns true when it recovers the order's user; only after that does it require a signer with code to answer isValidSignature(digest, sig) with 0x1626ba7e (lines 2602-2610). Under EIP-8151 the precompile returns nothing for an account with real code, so tryRecover gives RecoverError.InvalidSignature (ECDSA.sol lines 148-151) instead of reverting: a user whose new code answers ERC-1271 still passes, one whose code does not fails. setPreSignature (lines 355-357) and broadcastOrder (lines 360-365) set the pre-signature from msg.sender with no signature, so the same order stays open to the account by a direct call; only a permissioned filler may fill it (line 2458). The position is the order user's: _openLeverage passes order.user to pm.borrowFlashAndDepositFor (lines 1122, 1134). The proxy is upgradeable: _authorizeUpgrade (lines 302-311) passes only the admin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not affected because a signer with code is asked through ERC-1271: ECDSA is tried first (line 2598) and ERC-1271 only after it fails (lines 2602-2610), so an account whose new code does not answer ERC-1271 loses the signed path.
- Ruled out: Not a break with nobody migrating: no gas amount is fixed for the recovery (OpenZeppelin tryRecover forwards all gas), the dossier lists no replay, and an order a filler holds can be cancelled by its user with cancelOrder (lines 383-387) without migrating.
- Ruled out: Not the meta-permit or session paths: approveEngineWithSig is checked by MetaActions 0x07491b041F3c25F773e0d5AA75c0C15021C3eA91 and the session calls by SessionManager 0x57B506Cab40AAA88c56e49F4bB26EbD8b84468fA, separate contracts this engine calls, each a row of its own.
- Ruled out: Not the batch matches: matchLeverageBatch and matchOpenCloseBatch delegatecall batchModule 0x92eBc2dac39D216b08F4ECb6b678AB86A0C05451 (lines 802-812), a separate contract not read here.
- Ruled out: Not implementation code never used alone: this address is a 76-byte ERC-1967 proxy with its own storage, initialised at the block, and the PositionsManager lists it as an engine; the implementation 0x3e5fdee96f88475adddf3dafc5e276092a57045c is a row of its own, removed because its initializers are disabled.
- Ruled out: State at the block: configured and registered; whether it has filled an order is not established here.
- Ruled out: No copy of this code is listed for this row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
