---
id: leveragerfqengine-8263a075-signed-shortcut-lost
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
  address: '0x8263a07504d93cb95e0a74f3627bb15faaf140e2'
  name: LeverageRfqEngine
  code: verified
  code_url: https://etherscan.io/address/0x8263a07504d93cb95e0a74f3627bb15faaf140e2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1118e1c057211306a40a4d7006c040dbfe1370cb'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 142
impact: liveness
action: Tell users to pre-sign orders with broadcastOrder, or to give their new code ERC-1271, before moving to
  real code.
evidence_level: source
checks:
- id: fill
  source: '0x8263a07504d93cb95e0a74f3627bb15faaf140e2'
  file: contracts/engines/LeverageRfqEngine.sol
  line: 363
  has: if (!_isValidSig(order.user, digest, sig)) revert LeverageBadSignature();
  says: a direct RFQ fill accepts the order only if _isValidSig approves the order's user
  for:
  - what
  - whose
- id: presig-read
  source: '0x8263a07504d93cb95e0a74f3627bb15faaf140e2'
  file: contracts/engines/LeverageRfqEngine.sol
  line: 1656
  has: if (preSignature[_preSignatureKey(signer, digest)]) return true;
  says: an order the user pre-signed on chain is accepted before any signature is looked at
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x8263a07504d93cb95e0a74f3627bb15faaf140e2'
  file: contracts/engines/LeverageRfqEngine.sol
  lines:
  - 1661
  - 1662
  has: if (err == ECDSA.RecoverError.NoError && recovered == signer) return true;
  says: ECDSA is tried next, with tryRecover, and accepted when it recovers the user
  for:
  - evidence-1
  - justification
  - what
- id: code-branch
  source: '0x8263a07504d93cb95e0a74f3627bb15faaf140e2'
  file: contracts/engines/LeverageRfqEngine.sol
  line: 1665
  has: if (signer.code.length == 0) return false;
  says: after a failed ECDSA check, a user without code is refused and a user with code goes on to ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x8263a07504d93cb95e0a74f3627bb15faaf140e2'
  file: contracts/engines/LeverageRfqEngine.sol
  lines:
  - 1666
  - 1667
  has: signer.staticcall(abi.encodeCall(IERC1271.isValidSignature, (digest, sig)));
  says: only then is the user's account asked through ERC-1271 with the digest and the signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: magic
  source: '0x8263a07504d93cb95e0a74f3627bb15faaf140e2'
  file: contracts/engines/LeverageRfqEngine.sol
  lines:
  - 1668
  - 1673
  has: return (res == MAGICVALUE);
  says: the order fails unless the account answers the ERC-1271 magic value
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tryrecover-zero
  source: '0x8263a07504d93cb95e0a74f3627bb15faaf140e2'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: an empty recovery gives an error from tryRecover, not a revert
  for:
  - what
- id: presign-set
  source: '0x8263a07504d93cb95e0a74f3627bb15faaf140e2'
  file: contracts/engines/LeverageRfqEngine.sol
  lines:
  - 253
  - 254
  has: _setPreSignature(msg.sender, digest, signed);
  says: any account pre-signs a digest for itself by a direct call, with no signature
  for:
  - evidence-2
  - justification
  - what
- id: broadcast
  source: '0x8263a07504d93cb95e0a74f3627bb15faaf140e2'
  file: contracts/engines/LeverageRfqEngine.sol
  lines:
  - 258
  - 261
  has: _setPreSignature(msg.sender, digest, true);
  says: broadcastOrder pre-signs the caller's own order by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: borrow-for
  source: '0x8263a07504d93cb95e0a74f3627bb15faaf140e2'
  file: contracts/engines/LeverageRfqEngine.sol
  lines:
  - 528
  - 529
  has: user,
  says: the fill borrows and deposits in the PositionsManager for the order's user, whose position it is
  for:
  - whose
- id: used-tx
  tx: '0x9e1313dea83605b7d2b537c530a1db081e8a6597e8a25a00eb6260c21f6c2246'
  to: '0x8e24cfc19c6c00c524353cb8816f5f1c2f33c201'
  ok: true
  says: the transaction succeeded
  for:
  - evidence-3
- id: used-log
  logs: '0x8263a07504d93cb95e0a74f3627bb15faaf140e2'
  topic: '0xf10165a5b14f33e30ae647cf5eb988c5ce7122a13fba12e6fb5b9586278c3d09'
  from: 26415672
  to: 26415672
  count: 1
  topics:
  - null
  - '0x000000000000000000000000448cc254819520bf086bcf01245982fab75c3f66'
  has: 6b8aedc31326f0b229017f88e2203a5b1bf834291a4f2886cdf78939b948a145
  says: the engine emitted OpenLeverageFilled in that block for user 0x448c...3f66 and order digest 0x6b8a...a145
  for:
  - evidence-3
- id: used-not-presigned
  call: '0x8263a07504d93cb95e0a74f3627bb15faaf140e2'
  fn: preSignature(bytes32)(bool)
  args:
  - '0xadc56dbfab93d0ef1d3ba3eacfb2bd9e20199e15539f563f6dd453f7cbf2a204'
  is: false
  at: 26415671
  says: that order was not pre-signed before the fill (key keccak of user and digest), so it passed by its signature
  for:
  - evidence-3
- id: used-user-eoa
  code: '0x448cc254819520bf086bcf01245982fab75c3f66'
  is: empty
  at: 26415672
  says: the order's user had no code, so its signature passed by ECDSA, not ERC-1271
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8263a075-3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LeverageRfqEngine: _isValidSig tries ECDSA before ERC-1271, so a user whose new code does not answer
    ERC-1271 loses signed orders and keeps setPreSignature/broadcastOrder; INFORMATIONAL PQ-19. The first author
    removed it (SignatureChecker-like fallback); the second refuter objected (LESSONS 2026-12-09, reader-27: the
    order of checks decides); a fresh author wrote the notice and its refuter agreed. Check accepted. MetaActions
    0x3633 added as its own row.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _isValidSig accepts a pre-signature, then ECDSA via tryRecover, and asks ERC-1271 only after ECDSA fails (LeverageRfqEngine.sol 1656-1673); setPreSignature and broadcastOrder pre-sign by direct call"
  claims: "b212b8fde8f86acd32a76439d25430b21cc4b1cb8755bc5cea829a06deb7cc7a"
related: []
---

## What happens

The engine fills a user's leverage order if the user pre-signed it on chain or signed it with ECDSA, else asks the account by ERC-1271. A user whose account takes real code without ERC-1271 loses signed orders; on-chain pre-signing stays, and an EIP-7702 delegation keeps working.

## Evidence

- [_isValidSig](https://etherscan.io/address/0x8263a07504d93cb95e0a74f3627bb15faaf140e2#code) accepts a pre-signed order, then the user's ECDSA signature, and asks ERC-1271 only after ECDSA fails.
- [setPreSignature and broadcastOrder](https://etherscan.io/address/0x8263a07504d93cb95e0a74f3627bb15faaf140e2#code) let a user approve its own order by a direct call, with no signature.
- [This fill](https://etherscan.io/tx/0x9e1313dea83605b7d2b537c530a1db081e8a6597e8a25a00eb6260c21f6c2246) opened a position on an order its user, an account without code, signed with ECDSA and never pre-signed.

## Reviewer notes

### Mechanism

Every direct fill (openLeverage, openLeverageFlash, closeLeverage, closeLeverageFlash and the swap fills, lines 520, 703, 908, 1090, 1262, 1444) calls _verifyAndFill, which requires _isValidSig(order.user, digest, sig) (line 363). _isValidSig (lines 1656-1673) first accepts preSignature[keccak(user, digest)], then ECDSA.tryRecover and a match with the user, and only after that, for a user with code, asks isValidSignature(digest, sig) and requires 0x1626ba7e. Under EIP-8151 the recovery of a user whose account has real code gives nothing; tryRecover returns an error rather than reverting, so a user whose new code answers ERC-1271 still passes and one whose code does not fails. setPreSignature (lines 253-254) and broadcastOrder (lines 258-261) set the pre-signature from msg.sender with no signature, so such a user still authorises the same order on chain; any filler then fills it. The contract is not upgradeable and holds nothing; positions are the users' own in the PositionsManager (borrowFlashAndDepositFor for order.user, line 528).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: not affected because of the ERC-1271 fallback: ECDSA is tried first (line 1661) and ERC-1271 is asked only after it fails (lines 1665-1673), so a user whose new code does not answer ERC-1271 loses the signed path.
- Ruled out: a rated issue: no gas amount is fixed for the recovery (OpenZeppelin tryRecover), the dossier lists no replay, and an order a filler holds can be withdrawn by its user with cancelOrder (lines 272-278) without migrating, so nothing here breaks with nobody migrating.
- Ruled out: meta-permits and session-delegate signatures: they are checked by separate contracts this engine calls (MetaActions 0x3633eb60d08756674472e2d34d6ffb5f4c1c29f2, MetaSessionActions 0x4f83ac5c8a79986d0916a8849730d9cef63a3497, SessionManager 0x880a371ce2c5dbb2eb47ec0023b358e8ae80071b, read from this engine at the block), not by this code; they need rows of their own.
- Ruled out: a proxy or unused implementation: the address runs its own code, has a set admin (a Safe, 0x1118e1c057211306a40a4d7006c040dbfe1370cb) and filled an ECDSA-signed order in the 90 days before the block; the dossier lists no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
