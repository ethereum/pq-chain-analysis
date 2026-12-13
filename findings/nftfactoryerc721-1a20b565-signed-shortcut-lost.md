---
id: nftfactoryerc721-1a20b565-signed-shortcut-lost
format: 2
title: SONNY NFT pauser loses signed pause once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed way to pause is lost, and only if the pauser moves to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a20b565a68c00a7463f53948d938107b7c76958'
  name: NFTFactoryERC721
  code: verified
  code_url: https://etherscan.io/address/0x1a20b565a68c00a7463f53948d938107b7c76958#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcbf248c18c3f163a7390b9ba187e0a8e9ec7fb28'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Have the pause-role holder call pause and unpause directly, not by signed relay, once its account takes
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1a20b565a68c00a7463f53948d938107b7c76958'
  file: NFTFactoryERC721.sol
  lines:
  - 460
  - 464
  has: ecrecover(
  says: verify compares the user named in the call with the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x1a20b565a68c00a7463f53948d938107b7c76958'
  file: NFTFactoryERC721.sol
  lines:
  - 410
  - 413
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: the relayed call runs only if the signature recovers to the named user
  for:
  - evidence-1
  - what
- id: relay
  source: '0x1a20b565a68c00a7463f53948d938107b7c76958'
  file: NFTFactoryERC721.sol
  lines:
  - 425
  - 426
  has: abi.encodePacked(functionSignature, userAddress)
  says: the contract calls itself with the signer's address appended
  for:
  - what
- id: mixin
  source: '0x1a20b565a68c00a7463f53948d938107b7c76958'
  file: NFTFactoryERC721.sol
  line: 485
  has: if (msg.sender == address(this)) {
  says: msgSender() returns the appended signer when the contract calls itself
  for:
  - evidence-2
  - what
- id: context
  source: '0x1a20b565a68c00a7463f53948d938107b7c76958'
  file: NFTFactoryERC721.sol
  line: 727
  has: return msg.sender;
  says: the _msgSender the other functions use returns msg.sender, the contract itself in a relayed call
  for:
  - notes
- id: pause
  source: '0x1a20b565a68c00a7463f53948d938107b7c76958'
  file: NFTFactoryERC721.sol
  lines:
  - 2525
  - 2527
  has: hasRole(PAUSER_ROLE, msgSender())
  says: pause requires the pause role of the relayed signer or the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unpause
  source: '0x1a20b565a68c00a7463f53948d938107b7c76958'
  file: NFTFactoryERC721.sol
  lines:
  - 2542
  - 2544
  has: hasRole(PAUSER_ROLE, msgSender())
  says: unpause requires the pause role of the relayed signer or the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pauser
  call: '0x1a20b565a68c00a7463f53948d938107b7c76958'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  - '0xcbf248c18c3f163a7390b9ba187e0a8e9ec7fb28'
  is: true
  says: the owner account holds PAUSER_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x1a20b565a68c00a7463f53948d938107b7c76958'
  fn: owner()(address)
  is: '0xcbf248c18c3f163a7390b9ba187e0a8e9ec7fb28'
  says: the owner is 0xcbf248c1
  for:
  - notes
- id: owner-eoa
  code: '0xcbf248c18c3f163a7390b9ba187e0a8e9ec7fb28'
  is: empty
  says: the pauser account has no code today, so its signatures still recover
  for:
  - action
- id: not-paused
  call: '0x1a20b565a68c00a7463f53948d938107b7c76958'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: meta-nonce
  call: '0x1a20b565a68c00a7463f53948d938107b7c76958'
  fn: getNonce(address)(uint256)
  args:
  - '0xcbf248c18c3f163a7390b9ba187e0a8e9ec7fb28'
  is: 0
  says: the owner account has never used the signed path
  for:
  - notes
- id: self-no-role
  call: '0x1a20b565a68c00a7463f53948d938107b7c76958'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  - '0x1a20b565a68c00a7463f53948d938107b7c76958'
  is: false
  says: the contract itself does not hold the pause role
  for:
  - notes
- id: no-1271
  bytecode: '0x1a20b565a68c00a7463f53948d938107b7c76958'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x1a20b565a68c00a7463f53948d938107b7c76958'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: minted-out
  call: '0x1a20b565a68c00a7463f53948d938107b7c76958'
  fn: current()(uint256)
  is: 10800
  says: all 10,800 tokens of the fixed cap are minted
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-1a20b565, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-19; NFTFactoryERC721 signed relay acts for its signer only in pause/unpause
    (pause role, held by the live owner), which stay open directly. Holders never had working relayed transfers.
    Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransactionWithExternalNonce ECDSA vs user; pause/unpause read relayed signer and pause role held by owner; direct calls open"
  claims: "b5606d0e5740decb9a7b07bab0c5e8024a20763dfc3035c91387055dac1d35a8"
related: []
---

## What happens

This NFT contract runs ECDSA-signed relayed calls as the signer only for pause and unpause, which need the pause role; the owner account holds it. If that account takes real code, its signed calls fail; direct calls still work, and an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransactionWithExternalNonce](https://etherscan.io/address/0x1a20b565a68c00a7463f53948d938107b7c76958#code) recovers the signer with ECDSA and requires it to equal the user named in the call.
- [pause and unpause](https://etherscan.io/address/0x1a20b565a68c00a7463f53948d938107b7c76958#code) read the relayed signer and require the pause role, which the owner account holds.

## Reviewer notes

### Mechanism

executeMetaTransactionWithExternalNonce (line 396) calls verify (lines 410-413), which requires ecrecover of the EIP-712 digest to equal userAddress (lines 460-463), checks and bumps the per-user nonce, then calls the contract itself with userAddress appended (lines 425-426). Only msgSender() of ContextMixin (line 485) reads the appended address, and only pause (line 2527) and unpause (line 2544) use it, each requiring PAUSER_ROLE. Every other function uses Context._msgSender, which returns msg.sender (line 727): in a relayed call that is the contract itself, which at the block holds no role, owns no token and is not the owner. So the signed path acts for its signer only in pause and unpause. At the block the contract is not paused, the owner account 0xcbf248c1 (an account with no code) holds PAUSER_ROLE, and its meta-transaction nonce is 0. Minting is over: current() equals the 10,800 cap fixed in code. Under EIP-8151 the recovery returns no address for a signer with real code, so a pauser that moves to real code cannot pause or unpause by signature; it can still call pause and unpause directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify has none (lines 453-468); the code holds no isValidSignature selector.
- Ruled out: a rated issue: no gas amount is given to the recovery, and nothing a third party acted on is re-checked later; the dossier lists no replays.
- Ruled out: holders losing a signed transfer or approval: those functions read msg.sender, which in a relayed call is the contract itself, so holders never had a working signed path for them.
- Ruled out: other pause-role holders: the role's admin is DEFAULT_ADMIN_ROLE, which the owner account does not hold; who else holds either role needs RoleGranted logs, so the card names only the owner account and claims no exclusivity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
