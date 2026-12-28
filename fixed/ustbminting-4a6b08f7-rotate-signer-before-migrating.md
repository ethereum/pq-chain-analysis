---
id: ustbminting-4a6b08f7-rotate-signer-before-migrating
format: 2
title: UStb minting delegates whose accounts take real code stop counting
status: confirmed
severity: INFORMATIONAL
justification: Only a delegate's ECDSA signature is lost; a benefactor signs by ERC-1271 or names a new delegate
  by a direct call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a6b08f7d49a507778af6fb7eebae4ce108c981e'
  name: UStbMinting
  code: verified
  code_url: https://etherscan.io/address/0x4a6b08f7d49a507778af6fb7eebae4ce108c981e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x228c15a6a1dc1639b6f3741a52b1a11b1c4f643c'
value:
  usd: 39
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have benefactors sign by ERC-1271, and replace any delegate whose account is about to take real code, before
  it does.
evidence_level: source
checks:
- id: recover
  source: '0x4a6b08f7d49a507778af6fb7eebae4ce108c981e'
  file: contracts/ustb/UStbMinting.sol
  line: 453
  has: address signer = ECDSA.recover(taker_order_hash, signature.signature_bytes);
  says: the EIP-712 branch recovers the order signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x4a6b08f7d49a507778af6fb7eebae4ce108c981e'
  file: contracts/ustb/UStbMinting.sol
  line: 454
  has: signer == order.benefactor || delegatedSigner[signer][order.benefactor] == DelegatedSignerStatus.ACCEPTED
  says: the recovered signer must be the benefactor or a delegate it confirmed
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x4a6b08f7d49a507778af6fb7eebae4ce108c981e'
  file: contracts/ustb/UStbMinting.sol
  lines:
  - 458
  - 463
  has: IERC1271(order.benefactor).isValidSignature(taker_order_hash, signature.signature_bytes)
  says: the ERC-1271 type asks the benefactor's own code
  for:
  - action
  - justification
  - what
- id: whitelist
  source: '0x4a6b08f7d49a507778af6fb7eebae4ce108c981e'
  file: contracts/ustb/UStbMinting.sol
  line: 467
  has: if (!_whitelistedBenefactors.contains(order.benefactor)) {
  says: the benefactor must be whitelisted
  for:
  - what
- id: setdeleg
  source: '0x4a6b08f7d49a507778af6fb7eebae4ce108c981e'
  file: contracts/ustb/UStbMinting.sol
  lines:
  - 298
  - 301
  has: delegatedSigner[_delegateTo][msg.sender] = DelegatedSignerStatus.PENDING;
  says: a benefactor names a delegate by a direct call
  for:
  - action
  - justification
  - what
- id: confirm
  source: '0x4a6b08f7d49a507778af6fb7eebae4ce108c981e'
  file: contracts/ustb/UStbMinting.sol
  lines:
  - 304
  - 310
  has: delegatedSigner[msg.sender][_delegatedBy] = DelegatedSignerStatus.ACCEPTED;
  says: the named delegate confirms
  for:
  - action
  - what
- id: remove
  source: '0x4a6b08f7d49a507778af6fb7eebae4ce108c981e'
  file: contracts/ustb/UStbMinting.sol
  lines:
  - 313
  - 316
  has: delegatedSigner[_removedSigner][msg.sender] = DelegatedSignerStatus.REJECTED;
  says: a benefactor removes its delegate by a direct call
  for:
  - action
  - justification
  - what
- id: mintrole
  source: '0x4a6b08f7d49a507778af6fb7eebae4ce108c981e'
  file: contracts/ustb/UStbMinting.sol
  lines:
  - 216
  - 225
  has: verifyOrder(order, signature);
  says: mint, open to the minter role, checks the order signature
  for:
  - what
- id: redeemrole
  source: '0x4a6b08f7d49a507778af6fb7eebae4ce108c981e'
  file: contracts/ustb/UStbMinting.sol
  lines:
  - 251
  - 260
  has: verifyOrder(order, signature);
  says: redeem, open to the redeemer role, checks the order signature
  for:
  - what
- id: ustbminter
  call: '0x05d749f010e1abe73a23e026b5f370de798d3c73'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x5e60f7acd354195c64e1c2c1e3ac5d68aea74bb6f1bf6b3a464c08e4b2fce804'
  - '0x4a6b08f7d49a507778af6fb7eebae4ce108c981e'
  is: true
  says: the UStb token grants this contract its MINTER_CONTRACT role at the block
  for:
  - evidence-2
  - what
- id: benef
  call: '0x4a6b08f7d49a507778af6fb7eebae4ce108c981e'
  fn: isWhitelistedBenefactor(address)(bool)
  args:
  - '0x3aa3fd1b762cac519d405297ce630bed30430b00'
  is: true
  says: an account recovered in 2024 orders is a whitelisted benefactor at the block
  for:
  - evidence-2
- id: benefcode
  code: '0x3aa3fd1b762cac519d405297ce630bed30430b00'
  is: empty
  says: that benefactor is a plain account with no code
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4a6b08f7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UStbMinting (a second copy of the code, with its own state): orders are signed by a whitelisted
    benefactor or a delegate it confirmed, recovered with ECDSA; a benefactor with real code signs by ERC-1271 and
    can name another delegate by a direct call. A migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL.
    The refuter agreed with the first card; a model check then rejected it as not affected, because it said any
    signer would stop counting while a benefactor keeps signing by ERC-1271. The reader rewrote the title, What
    happens, justification and action so that only a delegate''s ECDSA signature is lost, as in the filed card for
    the sibling copy 0x7f6aef2d (the card was edited after the refuter''s answer). The dossier names no other copy.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: UStbMinting.sol:453-454 recovers the signer by ECDSA and accepts only the benefactor or a confirmed delegate; ERC-1271 (458-463) is covered and setDelegatedSigner (298-301) replaces a delegate."
  claims: "06028e67acb296151ab0014496695108b65ebba649a60de05816438080a8e2d1"
related: []
---

## What happens

UStb Minting fills orders signed by a whitelisted benefactor or a delegate it confirmed. It recovers the signer with ECDSA: a delegate whose account takes real code (not a 7702 delegation) is refused. A benefactor with real code signs by ERC-1271, and names another delegate by a direct call.

## Evidence

- [verifyOrder](https://etherscan.io/address/0x4a6b08f7d49a507778af6fb7eebae4ce108c981e#code) recovers the order signer with ECDSA and accepts the benefactor or a delegate it confirmed.
- [The UStb token](https://etherscan.io/address/0x05d749f010e1abe73a23e026b5f370de798d3c73) still lets this contract mint; a whitelisted benefactor that signed orders here is a plain account.

## Reviewer notes

### Mechanism

mint (lines 216-244, onlyRole(MINTER_ROLE)) and redeem (lines 251-276, onlyRole(REDEEMER_ROLE)) call verifyOrder (lines 445-484). For signature type EIP712 it recovers the EIP-712 order hash with OpenZeppelin ECDSA.recover (line 453) and requires the recovered address to be order.benefactor or a delegate with status ACCEPTED in delegatedSigner[signer][benefactor] (line 454). For type EIP1271 it asks order.benefactor's code through isValidSignature (lines 458-463). The benefactor must be whitelisted (lines 467-469; the admin adds and removes). A benefactor names a delegate by a direct call (setDelegatedSigner, lines 298-301), the delegate confirms (lines 304-310), and the benefactor removes it (lines 313-316). Under EIP-8151 a signer with real code recovers nothing, so the EIP712 branch rejects it; a benefactor whose new code answers isValidSignature still signs by EIP1271. At the block: the UStb token grants this contract MINTER_CONTRACT; global limits are 1e26 per block; USDC is an active asset; four benefactors recovered in 2024 orders are whitelisted EOAs; 0x80d6...535f and 0x19bc...3d45 hold MINTER_ROLE; the admin is a 1-of-4 Safe.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the benefactor: it exists (lines 458-463), so the notice concerns ECDSA signers: benefactors that sign that way and their delegates.
- Ruled out: a direct path without the signature: mint and redeem both call verifyOrder, and only the minter and redeemer roles submit orders (lines 216-276).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA uses the ecrecover builtin, which forwards all gas (ECDSA.sol line 139).
- Ruled out: a signature relied on earlier: the order is checked in the same call that uses it.
- Ruled out: a 2,300-gas exit: redeem pays native ETH with a call that forwards all gas (line 564).
- Ruled out: the role keys (minter, redeemer, gatekeeper, collateral manager, admin) are checked through msg.sender, not signatures.
- Ruled out: which delegates are confirmed and who holds the redeemer role: only event logs show that, so the card claims neither.
- Ruled out: a team name: the verified source does not name its team, so the project is left empty; no copies of this code are known.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: setDelegatedSigner is self-scoped, each caller only writes its own delegatedSigner[_][msg.sender] entry; no authorization bypass. Holds.
