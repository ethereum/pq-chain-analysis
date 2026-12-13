---
id: bl00ptoken-680177eb-signed-shortcut-lost
format: 2
title: BL00P holders whose accounts take real code lose permit and signed transfers
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed ways, only by moving its account to real code; direct approve and
  transfer still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x680177ebb4a09c21780212207681ca6778525bf3'
  name: BL00PToken
  code: verified
  code_url: https://etherscan.io/address/0x680177ebb4a09c21780212207681ca6778525bf3#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 64
impact: liveness
action: Tell holders that permit and signed transfers stop once their account takes real code; a direct approve
  or transfer keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x680177ebb4a09c21780212207681ca6778525bf3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x680177ebb4a09c21780212207681ca6778525bf3'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - what
- id: transfer-fn
  selector: '0x680177ebb4a09c21780212207681ca6778525bf3'
  fn: transfer(address,uint256)
  says: the code has a direct transfer function
  for:
  - what
- id: permit-recover
  source: '0x680177ebb4a09c21780212207681ca6778525bf3'
  file: files/Bl00p.sol
  line: 223
  has: address recovered = ecrecover(digest, v, r, s);
  says: permit recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0x680177ebb4a09c21780212207681ca6778525bf3'
  file: files/Bl00p.sol
  line: 224
  has: require(recovered != address(0) && recovered == owner, "invalid signature");
  says: the recovered address must be the holder, and a zero recovery is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x680177ebb4a09c21780212207681ca6778525bf3'
  file: files/Bl00p.sol
  line: 144
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance, with no signature
  for:
  - action
  - justification
  - what
- id: transfer-direct
  source: '0x680177ebb4a09c21780212207681ca6778525bf3'
  file: files/Bl00p.sol
  line: 139
  has: _transfer(msg.sender, to, value);
  says: transfer moves the caller's own tokens, with no signature
  for:
  - action
  - justification
  - what
- id: eip3009-recover
  source: '0x680177ebb4a09c21780212207681ca6778525bf3'
  file: files/Bl00p.sol
  lines:
  - 253
  - 254
  has: address recovered = ecrecover(digest, v, r, s); require(recovered == from, "invalid signature");
  says: the signed transfer recovers the sender and requires the result to match
  for:
  - evidence-2
  - justification
  - what
- id: cancel-recover
  source: '0x680177ebb4a09c21780212207681ca6778525bf3'
  file: files/Bl00p.sol
  lines:
  - 296
  - 297
  has: address recovered = ecrecover(digest, v, r, s); require(recovered == authorizer, "invalid signature");
  says: cancelAuthorization recovers the authorizer and requires the result to match
  for:
  - notes
- id: window
  source: '0x680177ebb4a09c21780212207681ca6778525bf3'
  file: files/Bl00p.sol
  lines:
  - 245
  - 246
  has: require(block.timestamp > validAfter, "authorization not yet valid"); require(block.timestamp < validBefore,
    "authorization expired");
  says: the only window on a signed transfer is the one in the signature
  for:
  - notes
- id: no-1271
  bytecode: '0x680177ebb4a09c21780212207681ca6778525bf3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x680177ebb4a09c21780212207681ca6778525bf3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-2
  - what
- id: no-pause
  selector: '0x680177ebb4a09c21780212207681ca6778525bf3'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - evidence-3
  - what
- id: no-paused
  selector: '0x680177ebb4a09c21780212207681ca6778525bf3'
  fn: paused()
  absent: true
  says: the code has no paused flag
  for:
  - what
- id: no-owner
  selector: '0x680177ebb4a09c21780212207681ca6778525bf3'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - evidence-3
  - what
- id: no-upgrade
  selector: '0x680177ebb4a09c21780212207681ca6778525bf3'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - evidence-3
  - what
- id: not-proxy
  storage: '0x680177ebb4a09c21780212207681ca6778525bf3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x680177ebb4a09c21780212207681ca6778525bf3'
  fn: symbol()(string)
  is: BL00P
  says: the token at this address answers with the symbol BL00P
  for:
  - evidence-3
- id: supply
  call: '0x680177ebb4a09c21780212207681ca6778525bf3'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: 'the token is in use: total supply is 1,000,000,000 BL00P'
  for:
  - evidence-3
  - what
  - whose
- id: holds-none
  call: '0x680177ebb4a09c21780212207681ca6778525bf3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x680177ebb4a09c21780212207681ca6778525bf3'
  is: 0
  says: the contract holds none of its own token, so the supply sits with holders
  for:
  - evidence-3
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-680177eb, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BL00P (BL00PToken) 0x680177eb, verified source read at the block: a live, ownerless ERC-20 whose
    permit and EIP-3009 signed transfers (transferWithAuthorization, receiveWithAuthorization, cancelAuthorization)
    recover the signer with ECDSA and ask nothing else, while direct approve and transfer keep working; neither
    ERC-1271 selector is in the runtime code, and there is no pause, owner, upgrade or setter that could close or
    reopen the signed paths. PQ-19 migration notice, INFORMATIONAL rather than the study''s LOW: a holder whose
    account takes real code loses the signed routes and keeps the direct ones, and nothing is locked. The refuter
    executed all four signed functions with fresh-key signatures at the block and agreed with no objection. Card
    checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and the ERC-3009 signed transfers recover with ecrecover and no ERC-1271 path exists, all four execute at the block, and direct approve and transfer keep working."
  claims: "e9a38895617d2f942a35dbc2d2208e5800733a6a6e6141e2a79422755ee7a25d"
related: []
---

## What happens

BL00P lets a holder approve or transfer tokens with an ECDSA signature, not a transaction. A holder whose account takes real code loses those signed paths; an EIP-7702 delegation keeps working. Both signed paths are live, and direct approve and transfer still work, so nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0x680177ebb4a09c21780212207681ca6778525bf3#code) recovers the signer with ecrecover and requires it to equal the holder; the code never asks the holder's account.
- [transferWithAuthorization](https://etherscan.io/address/0x680177ebb4a09c21780212207681ca6778525bf3#code) recovers the sender the same way for a signed transfer.
- [BL00P](https://etherscan.io/address/0x680177ebb4a09c21780212207681ca6778525bf3#code) is live: 1,000,000,000 BL00P sit with holders, and it has no owner, pause or upgrade function.

## Reviewer notes

### Mechanism

permit (files/Bl00p.sol, lines 216-226) hashes the EIP-2612 struct with the holder's current nonce and recovers the signer with ecrecover at line 223; line 224 requires the result to equal owner, so an account with real code, for which the precompile returns nothing, is refused. transferWithAuthorization (lines 234-259) and receiveWithAuthorization (lines 264-290) do the same for EIP-3009, requiring the recovered address to equal from (lines 253-254 and 284-285), and cancelAuthorization (lines 292-300) requires it to equal the authorizer (lines 296-297). No function tests the signer's code or calls isValidSignature, and neither isValidSignature selector is in the runtime code. The direct paths are transfer (line 138) and approve (line 143), which act on msg.sender. The only limits on a signed call are the signature's own deadline or validAfter/validBefore window and an unused nonce (lines 245-247); the contract has no pause, owner or upgrade function and the EIP-1967 implementation slot is empty, so the signed paths are live at block 26,438,999.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the runtime code, and permit (lines 216-226) has no such branch.
- Ruled out: a signed path left out: transferWithAuthorization, receiveWithAuthorization and cancelAuthorization are read too, and each compares the recovery with the signer named in the call.
- Ruled out: a dormant or closed signed path: the token has supply at the block, no pause or owner function exists, and the EIP-1967 implementation slot is empty, so no function and no key can close or reopen the paths.
- Ruled out: a direct alternative for the signed act: transfer (line 138) and approve (line 143) do the same from a plain call, which is why this is a notice and nothing is locked.
- Ruled out: an unused address: total supply at this address is 1e27 base units and the contract holds none of its own token.
- Ruled out: a replay to cite: the dossier holds no replay for this code family, so the card rests on source and state reads.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
