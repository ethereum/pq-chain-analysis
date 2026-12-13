---
id: ed1tokenv1-2fe43e97-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose the standard ERC-2612 permit
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves to real code loses it; approve, and the bytes permit if its code answers
  ERC-1271, stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2fe43e976f8b0ece699d7a41c4e1b5c8faac3280'
  name: ED1TokenV1
  code: verified
  code_url: https://etherscan.io/address/0x40f98660239e7396c12e36fa482ad814c983a849#code
  proxy_of: '0x40f98660239e7396c12e36fa482ad814c983a849'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9f3418903c9e7b52f49f547208b8bf6466ef5713'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Send permit(v,r,s) through the token's ERC-1271 check; meanwhile holders with real code use approve or the
  bytes-signature permit.
evidence_level: source
checks:
- id: oz-recover
  source: '0x40f98660239e7396c12e36fa482ad814c983a849'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the standard permit recovers the signer with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: oz-match
  source: '0x40f98660239e7396c12e36fa482ad814c983a849'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 65
  - 69
  has: if (signer != owner) {
  says: the recovered signer must be the owner before _approve runs
  for:
  - evidence-1
  - justification
  - what
- id: vrs-ecdsa
  call: '0x2fe43e976f8b0ece699d7a41c4e1b5c8faac3280'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xda9ba2ba9416e363d14753f4d34771c522d5f12f'
  - '0x1111111111111111111111111111111111111111'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: '0xf645eedf'
  says: the running permit(v, r, s) reverts with OpenZeppelin's ECDSAInvalidSignature, so it is the inherited ECDSA-only
    version
  for:
  - evidence-1
  - what
- id: bperm-call
  call: '0x2fe43e976f8b0ece699d7a41c4e1b5c8faac3280'
  data: '0x9fd5a6cf000000000000000000000000da9ba2ba9416e363d14753f4d34771c522d5f12f00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: the same signature through the bytes permit reverts with the token's own InvalidSignature, a different path
  for:
  - evidence-1
  - what
- id: sel-vrs
  selector: '0x40f98660239e7396c12e36fa482ad814c983a849'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation dispatches the standard permit selector
  for:
  - evidence-1
- id: bperm-src
  source: '0x40f98660239e7396c12e36fa482ad814c983a849'
  file: ED1TokenV1.sol
  lines:
  - 613
  - 619
  has: if (!_isValidSignature(owner, _hashTypedDataV4(structHash), signature)) revert InvalidSignature();
  says: the token's own permit takes a bytes signature and checks it with _isValidSignature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: isvalid-1271
  source: '0x40f98660239e7396c12e36fa482ad814c983a849'
  file: ED1TokenV1.sol
  lines:
  - 631
  - 637
  has: signer.staticcall(abi.encodeCall(IERC1271.isValidSignature, (digest, signature)));
  says: an account with code is asked through ERC-1271; only an account without code is recovered with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: auth-route
  source: '0x40f98660239e7396c12e36fa482ad814c983a849'
  file: ED1TokenV1.sol
  lines:
  - 660
  - 661
  has: bytes memory signature = abi.encodePacked(r, s, v);
  says: the token's ERC-3009 (v, r, s) overloads already pack the signature and use the ERC-1271-aware path
  for:
  - action
- id: approve-src
  source: '0x40f98660239e7396c12e36fa482ad814c983a849'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 146
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by direct call, with no signature
  for:
  - justification
  - what
- id: approve-call
  call: '0x2fe43e976f8b0ece699d7a41c4e1b5c8faac3280'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0xee0d0a7469f09180af178ebb7fbab8985707b49d'
  is: 'true'
  says: a holder can approve by direct call
  for:
  - action
  - justification
  - what
- id: approve-pause
  source: '0x40f98660239e7396c12e36fa482ad814c983a849'
  file: ED1TokenV1.sol
  lines:
  - 494
  - 501
  has: whenNotPaused
  says: approvals, permit included, are blocked only while paused and for blacklisted owners or spenders
  for:
  - evidence-3
  - what
- id: paused
  call: '0x2fe43e976f8b0ece699d7a41c4e1b5c8faac3280'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - evidence-3
  - what
- id: market
  call: '0x2fe43e976f8b0ece699d7a41c4e1b5c8faac3280'
  fn: marketOpen()(bool)
  is: 'false'
  says: the public market is not open
  for:
  - evidence-3
- id: market-gate
  source: '0x40f98660239e7396c12e36fa482ad814c983a849'
  file: ED1TokenV1.sol
  lines:
  - 485
  - 488
  has: ) revert MarketNotOpen();
  says: the market flag gates balance moves in _update, not approvals
  for:
  - evidence-3
- id: pa-owner
  call: '0x9f3418903c9e7b52f49f547208b8bf6466ef5713'
  fn: owner()(address)
  is: '0x9A11810132fFA4AcEff4c314Bd3c2A980c11EF66'
  says: the ProxyAdmin that can upgrade the token has an owner
  for:
  - action
- id: supply
  call: '0x2fe43e976f8b0ece699d7a41c4e1b5c8faac3280'
  fn: totalSupply()(uint256)
  is: '500000000000000'
  says: 500,000,000 tokens (6 decimals) are in circulation
  for:
  - notes
- id: safe-bal
  call: '0x2fe43e976f8b0ece699d7a41c4e1b5c8faac3280'
  fn: balanceOf(address)(uint256)
  args:
  - '0xee0d0a7469f09180af178ebb7fbab8985707b49d'
  is: '272016522232348'
  says: the owner Safe holds about 272 million of them, the rest is held by others
  for:
  - notes
- id: owner
  call: '0x2fe43e976f8b0ece699d7a41c4e1b5c8faac3280'
  fn: owner()(address)
  is: '0xee0d0a7469F09180AF178eBb7fbaB8985707b49D'
  says: the token's owner is 0xee0d0a7469f09180af178ebb7fbab8985707b49d
  for:
  - notes
- id: safe-ver
  call: '0xee0d0a7469f09180af178ebb7fbab8985707b49d'
  fn: VERSION()(string)
  is: 1.3.0
  says: the token's owner is a Safe
  for:
  - notes
- id: name
  call: '0x2fe43e976f8b0ece699d7a41c4e1b5c8faac3280'
  fn: name()(string)
  is: E/D1 Euro
  says: the token's name is E/D1 Euro
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2fe43e97, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: ''mixed'' (users'' and the operator''s) is not backed; 222.8M of 500M sits in an unidentified
    contract 0xc6961c94..., so whose should be left empty or backed by a read of who holds the rest (the card was
    edited after this answer)'
- who: reader-59, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: ED1''s inherited permit(v,r,s) is ECDSA only; approve and the token''s bytes
    permit (ERC-1271 for accounts with code) stay open. Live: not paused; the closed market limits transfers only.
    LOW to INFORMATIONAL. Refuter''s objection resolved: whose is left empty with a question, since 222.8M of the
    supply sits in an unidentified contract; the card is now a candidate.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: inherited OZ permit(v,r,s) ECDSA only; approve and bytes permit (1271) open; step 6: live, paused() false, market flag gates transfers only"
  claims: "8f4226300945d30125eddf39897fda8df7407c58db1c97dbb082131ce7bd14a2"
related: []
---

## What happens

E/D1 Euro's standard permit(v, r, s) approves a spender only when ECDSA recovers the holder. It is live: the token is not paused. A holder whose account takes real code fails it; an EIP-7702 delegation keeps working. Approve, and the bytes permit that asks ERC-1271, stay open.

## Evidence

- [permit](https://etherscan.io/address/0x40f98660239e7396c12e36fa482ad814c983a849#code), inherited from OpenZeppelin, recovers the signer with ECDSA and requires it to be the owner; the token does not override it.
- [The bytes permit](https://etherscan.io/address/0x40f98660239e7396c12e36fa482ad814c983a849#code) and the token's signature check ask an account with code through ERC-1271 first.
- [Token](https://etherscan.io/address/0x2fe43e976f8b0ece699d7a41c4e1b5c8faac3280#readProxyContract): paused() is false, so permits run; marketOpen() is false, which limits transfers, not approvals.

## Reviewer notes

### Mechanism

permit(owner,spender,value,deadline,v,r,s) (0xd505accf) is OpenZeppelin's ERC20PermitUpgradeable.permit (lines 47-70): deadline, the owner's nonce, ECDSA.recover of the EIP-712 digest (line 64), a revert unless it is the owner, then _approve. ED1TokenV1 adds only a bytes permit (lines 613-620) through _isValidSignature (626-638): an account with code is asked by ERC-1271, one without code by ECDSA. Its ERC-3009 (v, r, s) overloads use that path (line 660); the standard permit does not. Under EIP-8151 ecrecover returns nothing for an account with real code, so ECDSA.recover reverts and that holder loses permit(v, r, s); approve (ERC20Upgradeable line 143) and the bytes permit with an ERC-1271 answer still set the allowance. Guards: deadline and nonce per call and owner; _approve (494-503) is whenNotPaused and refuses blacklisted owners or spenders. Pause is off; the pauser 0xda9ba2ba9416e363d14753f4d34771c522d5f12f (no code, nonce 0) can pause and unpause. The blacklister is the owner Safe. marketOpen is false (owner-settable by setMarketOpen and openMarketForever) and gates only balance moves in _update, so spending an allowance needs a launch operator on one side until it opens. The ProxyAdmin, owned by 0x9a11810132ffa4aceff4c314bd3c2a980c11ef66, can upgrade the token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the bytes permit asks ERC-1271, but the standard permit(v, r, s) does not: with the same bad signature it reverts ECDSAInvalidSignature (OpenZeppelin's recover), while the bytes permit reverts the token's own InvalidSignature.
- Ruled out: path-closed: paused() is false and pendingOwner is unset; nothing closes the permit; the closed market limits transfers only (_update lines 485-488).
- Ruled out: breaks-by-itself: ECDSA.recover forwards all gas to the precompile; nothing fails with nobody migrating. No replays or scan leads exist for this row.
- Ruled out: attester path (mintWithOperation) asks the attester through ERC-1271 once it has code; that row was removed and is not this card.
- Ruled out: copies: the dossier lists none.

### Questions

- Who holds the 222.8M ED1 (of 500M) at contract 0xc6961c94, and so whose tokens the permit covers besides the owner Safe's 272M?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
