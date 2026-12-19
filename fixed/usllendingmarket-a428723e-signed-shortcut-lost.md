---
id: usllendingmarket-a428723e-signed-shortcut-lost
format: 2
title: Lending market's signed authorization stops for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a user that moves its account to real code loses the signed form; setAuthorization stays open
  to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa428723ee8ffd87088c36121d72100b43f11fb6a'
  name: USLLendingMarket
  project: fira-labs
  code: verified
  code_url: https://etherscan.io/address/0xa428723ee8ffd87088c36121d72100b43f11fb6a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x60ec50e11423c7b87b7a25256b2f62269fb166fd'
value:
  usd: 20924845
  whose: users
  basis: held
activity:
  txs_90d: 2464
impact: liveness
action: Tell users whose accounts take real code to call setAuthorization directly; the signed form stops for them,
  a 7702 delegation keeps it.
evidence_level: source
checks:
- id: sig-recover
  source: '0xa428723ee8ffd87088c36121d72100b43f11fb6a'
  file: src/lending_market/LendingMarket.sol
  line: 558
  has: address signatory = ecrecover(digest, signature.v, signature.r, signature.s);
  says: the signed authorization is recovered with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-match
  source: '0xa428723ee8ffd87088c36121d72100b43f11fb6a'
  file: src/lending_market/LendingMarket.sol
  line: 560
  has: require(signatory != address(0) && authorization.authorizer == signatory, ErrorsLib.INVALID_SIGNATURE);
  says: the recovered address must be non-zero and equal the authorizer named in the message
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-set
  source: '0xa428723ee8ffd87088c36121d72100b43f11fb6a'
  file: src/lending_market/LendingMarket.sol
  line: 564
  has: isAuthorized[authorization.authorizer][authorization.authorized] = authorization.isAuthorized;
  says: a valid signature sets the authorizer's authorization for the authorized address
  for:
  - what
- id: direct
  source: '0xa428723ee8ffd87088c36121d72100b43f11fb6a'
  file: src/lending_market/LendingMarket.sol
  lines:
  - 541
  - 544
  has: isAuthorized[msg.sender][authorized] = newIsAuthorized;
  says: setAuthorization sets the caller's own authorization with no signature and no modifier
  for:
  - action
  - evidence-1
  - justification
  - what
- id: auth-use
  source: '0xa428723ee8ffd87088c36121d72100b43f11fb6a'
  file: src/lending_market/LendingMarket.sol
  lines:
  - 572
  - 573
  has: return msg.sender == onBehalf || isAuthorized[onBehalf][msg.sender];
  says: an authorized address may act on the authorizer's positions
  for:
  - what
- id: sel-direct
  selector: '0xa428723ee8ffd87088c36121d72100b43f11fb6a'
  fn: setAuthorization(address,bool)
  says: setAuthorization is in the deployed code
  for:
  - notes
- id: sel-sig
  selector: '0xa428723ee8ffd87088c36121d72100b43f11fb6a'
  fn: setAuthorizationWithSig((address,address,bool,uint256,uint256),(uint8,bytes32,bytes32))
  says: setAuthorizationWithSig is in the deployed code
  for:
  - notes
- id: no-1271
  bytecode: '0xa428723ee8ffd87088c36121d72100b43f11fb6a'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xa428723ee8ffd87088c36121d72100b43f11fb6a'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: usd0-held
  call: '0x73a15fed60bf67631dc6cd7bc5b6e8da8190acf5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa428723ee8ffd87088c36121d72100b43f11fb6a'
  is: '20942706836922391474386030'
  says: the market holds 20,942,706 USD0 at the block
  for:
  - whose
- id: market-state
  call: '0xa428723ee8ffd87088c36121d72100b43f11fb6a'
  fn: market(bytes32)(uint128,uint128,uint128,uint128,uint128,uint128)
  args:
  - '0xa597b5a36f6cc0ede718ba58b2e23f5c747da810bf8e299022d88123ab03340e'
  is:
  - '445867712788845771902845660'
  - '445498104508689888757101138971462'
  - '424925005951923380428459694'
  - '424541210817768344167478367940492'
  - '1794934751'
  - '0'
  says: 'the USD0 / USD0++ market: 445.87M USD0 supplied, 424.93M borrowed; the difference is the USD0 held'
  for:
  - whose
- id: vault-shares
  call: '0xa428723ee8ffd87088c36121d72100b43f11fb6a'
  fn: position(bytes32,address)(uint256,uint128,uint128)
  args:
  - '0xa597b5a36f6cc0ede718ba58b2e23f5c747da810bf8e299022d88123ab03340e'
  - '0xfe7c47895edb12a990b311df33b90cfea1d44c24'
  is:
  - '445498104508689888757101138971462'
  - '0'
  - '0'
  says: the bUSD0 Zero Rate Vault holds every supply share of that market
  for:
  - whose
- id: vault-asset
  call: '0xfe7c47895edb12a990b311df33b90cfea1d44c24'
  fn: asset()(address)
  is: '0x73a15fed60bf67631dc6cd7bc5b6e8da8190acf5'
  says: the supplying vault is an ERC-4626 vault of USD0
  for:
  - whose
- id: vault-open
  call: '0xfe7c47895edb12a990b311df33b90cfea1d44c24'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  is: '340282366920492595282650599492712946489'
  says: the vault accepts deposits from any address
  for:
  - whose
- id: usd0pp-held
  call: '0x35d8949372d46b7a3d5a56006ae77b215fc69bc0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa428723ee8ffd87088c36121d72100b43f11fb6a'
  is: '484153168995307454512994691'
  says: the market holds 484,153,168 USD0++ of collateral at the block
  for:
  - whose
- id: sig-tx
  tx: '0xd65a487c43ad01a0df8bae73a748dd276150bb22c7fa1a6bbab133beea947834'
  to: '0x6566194141eefa99af43bb5aa71460ca2dc90245'
  ok: true
  says: a bundler multicall from the authorizer itself that calls setAuthorizationWithSig succeeds
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a428723e, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USLLendingMarket (verified, Morpho-style, Fira Labs per its @author): setAuthorizationWithSig
    (line 558) requires ecrecover == authorizer with no ERC-1271 route; setAuthorization (lines 541-547) writes
    the same isAuthorized entry from the caller with no signature and no code check. Re-rated LOW -> INFORMATIONAL
    PQ-19 migration notice: an authorizer with real code loses only the signed shortcut. Holds 20.94M USD0 (unborrowed
    supply of the USD0/USD0++ market, all supply shares held by the open-deposit bUSD0 Zero Rate Vault) and borrowers''
    USD0++ collateral: users. Action: authorizers with real code call setAuthorization directly. Refuter agreed
    with no objection; reader read the sheet.'
related: []
---

## What happens

This lending market lets a user authorize another address to manage its positions, by an ECDSA-signed message or by calling setAuthorization. A user whose account takes real code loses the signed form; the direct call still works, and an EIP-7702 delegation keeps the signature working.

## Evidence

- [setAuthorizationWithSig](https://etherscan.io/address/0xa428723ee8ffd87088c36121d72100b43f11fb6a#code) requires the recovered signer to be the authorizer; setAuthorization needs no signature.

## Reviewer notes

### Mechanism

setAuthorizationWithSig (LendingMarket.sol lines 550-569) checks the deadline and the authorizer's nonce, hashes the EIP-712 Authorization struct, recovers the signer with the ecrecover precompile (line 558) and requires it to be non-zero and equal to the authorizer (line 560), then sets isAuthorized[authorizer][authorized] (line 564). _isSenderAuthorized (lines 572-574) lets an authorized address withdraw, borrow and withdraw collateral for the authorizer. Under EIP-8151 the recovery returns nothing for an authorizer whose account has real code, so the signed form reverts for it; a 7702 delegation still recovers. setAuthorization (lines 541-547) sets isAuthorized[msg.sender][authorized] with no signature, so the same act stays open by a direct call. At the block the address holds 20,942,706 USD0: the unborrowed part of the USD0 / USD0++ market, whose supply shares are all held by the bUSD0 Zero Rate Vault (U0R), an ERC-4626 vault of USD0 open to deposits; it also holds 484,153,168 USD0++ of borrowers' collateral, which the value does not price. Real use: the signed form is called inside a bundler multicall where the recovered authorizer is the transaction's sender.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an authorizer with code: setAuthorizationWithSig calls only ecrecover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas; the scan found no constant gas, and the replayed transaction 0xd65a487c... succeeds under EIP-8151.
- Ruled out: a pause or owner gate on either function: neither setAuthorization nor setAuthorizationWithSig has a modifier (lines 541, 550).
- Ruled out: a proxy or upgrade: the tool reads no proxy and the address is not upgradeable; one copy of this code exists.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
