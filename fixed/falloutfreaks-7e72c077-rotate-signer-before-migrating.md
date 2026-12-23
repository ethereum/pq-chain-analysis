---
id: falloutfreaks-7e72c077-rotate-signer-before-migrating
format: 2
title: Fallout Freaks mint signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the mint signer moves to real code; the owner, an admin or a moderator can replace
  it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e72c07706bfb258ce6a5b893457f7d4bb15f44b'
  name: FalloutFreaks
  code: verified
  code_url: https://etherscan.io/address/0x7e72c07706bfb258ce6a5b893457f7d4bb15f44b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8e5f332a0662c8c06bdd1eed105ba1c4800d4c2f'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 49
impact: liveness
action: Replace the mint signer with setSignerAddress before moving that signer's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x7e72c07706bfb258ce6a5b893457f7d4bb15f44b'
  file: contracts/FalloutFreaks.sol
  line: 35
  has: contract FalloutFreaks is
  says: the verified contract is FalloutFreaks
  for:
  - name
- id: recover
  source: '0x7e72c07706bfb258ce6a5b893457f7d4bb15f44b'
  file: '@massless.io/smart-contract-library/contracts/signature/Signature.sol'
  lines:
  - 34
  - 37
  has: if (signatureAddress != _signer) revert SignatureFailed(signatureAddress, _signer);
  says: the signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: crystalmint
  source: '0x7e72c07706bfb258ce6a5b893457f7d4bb15f44b'
  file: contracts/FalloutFreaks.sol
  lines:
  - 285
  - 308
  has: _jfcContract.burn(_msgSender(), crystalTokenId_, 1);
  says: crystalMutationMint needs the signed hash, mints one token to the caller and burns the caller's crystal
  for:
  - what
  - whose
- id: signer
  call: '0x7e72c07706bfb258ce6a5b893457f7d4bb15f44b'
  fn: signerAddress()(address)
  is: '0xd497c27C285E9D32cA316E8D9B4CCd735dEe4C15'
  says: the stored mint signer at the block
  for:
  - what
- id: signercode
  code: '0xd497c27c285e9d32ca316e8d9b4ccd735dee4c15'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: setter
  source: '0x7e72c07706bfb258ce6a5b893457f7d4bb15f44b'
  file: contracts/FalloutFreaks.sol
  lines:
  - 540
  - 545
  has: _setSignerAddress(signerAddress_);
  says: setSignerAddress replaces the signer under onlyAdminOrModerator
  for:
  - action
  - evidence-2
  - justification
- id: modguard
  source: '0x7e72c07706bfb258ce6a5b893457f7d4bb15f44b'
  file: '@massless.io/smart-contract-library/contracts/utils/AdminPermissionable.sol'
  lines:
  - 21
  - 27
  has: hasRole(MODERATOR_ROLE, _msgSender())))
  says: onlyAdminOrModerator admits the owner, admin role holders and moderator role holders
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x7e72c07706bfb258ce6a5b893457f7d4bb15f44b'
  fn: owner()(address)
  is: '0x8e5F332a0662C8c06BDD1Eed105Ba1C4800d4c2f'
  says: the owner at the block
  for:
  - action
  - evidence-2
- id: ownernonce
  nonce: '0x8e5f332a0662c8c06bdd1eed105ba1c4800d4c2f'
  min: 1484
  says: the owner is a live account that has sent transactions
  for:
  - action
- id: ownercode
  code: '0x8e5f332a0662c8c06bdd1eed105ba1c4800d4c2f'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: state
  call: '0x7e72c07706bfb258ce6a5b893457f7d4bb15f44b'
  fn: getSaleState()(uint8)
  is: '2'
  says: the sale is PAUSED at the block
  for:
  - what
- id: type
  call: '0x7e72c07706bfb258ce6a5b893457f7d4bb15f44b'
  fn: getSaleType()(string)
  is: CrystalMutationMint
  says: the paused sale is the crystal mutation mint
  for:
  - what
- id: unpause
  source: '0x7e72c07706bfb258ce6a5b893457f7d4bb15f44b'
  file: contracts/FalloutFreaks.sol
  lines:
  - 455
  - 457
  has: function unpauseMint() external onlyAdminOrModerator {
  says: the owner, an admin or a moderator can resume a paused sale
  for:
  - what
- id: supply
  call: '0x7e72c07706bfb258ce6a5b893457f7d4bb15f44b'
  fn: totalSupply()(uint256)
  is: '5835'
  says: 5,835 tokens exist, above MAX_MINT, so maxMintLimit underflows for the random mints
  for:
  - notes
- id: no1271
  selector: '0x7e72c07706bfb258ce6a5b893457f7d4bb15f44b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 entry
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7e72c077, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FalloutFreaks: mints need one stored ECDSA signer, replaceable by setSignerAddress (owner, admin,
    moderator). Mutation mint dormant (paused); random mints closed (checked underflow on the cap). PQ-17 INFORMATIONAL.
    Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: FalloutFreaks: mints need one stored ECDSA signer; owner/admin/moderator can setSignerAddress. Mutation mint dormant (paused, unpauseMint), random mints closed (0.8.4 checked underflow). Checks back each part. PQ-17 INFORMATIONAL."
  claims: "2d6a2c80192c096131bf7a8eb600f971f22cd8414adb77712216f748599e7b15"
- who: "skylenet:T-01a26367-058b-7167-81c3-51dffd5c23e5, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mints recover by ECDSA to the stored signer (recover) replaceable by owner, admin or moderator (setter, modguard); the sale is paused but reopenable (state, unpause) by a live owner (ownernonce)"
  claims: "2d6a2c80192c096131bf7a8eb600f971f22cd8414adb77712216f748599e7b15"
related: []
---

## What happens

Fallout Freaks mints an NFT for a holder who burns a crystal, only with a mint signature from one stored ECDSA key. That mint is paused; the owner, an admin or a moderator can resume it. If the signer's account takes real code, mints stop; an EIP-7702 delegation keeps working.

## Evidence

- [onlySignedTx](https://etherscan.io/address/0x7e72c07706bfb258ce6a5b893457f7d4bb15f44b#code) recovers the signature with ECDSA and reverts unless it matches the stored signer.
- [setSignerAddress](https://etherscan.io/address/0x7e72c07706bfb258ce6a5b893457f7d4bb15f44b#code) lets the owner, an admin or a moderator replace the signer.

## Reviewer notes

### Mechanism

allowListRandomMint, publicRandomMint and crystalMutationMint use the onlySignedTx modifier (Signature.sol lines 28-41): it recovers the eth-signed hash with OpenZeppelin ECDSA and reverts with SignatureFailed unless the result equals _signer, a stored address (0xd497...4c15 at the block, an account with no code and nonce 0). setSignerAddress (FalloutFreaks.sol 540-545) replaces _signer under onlyAdminOrModerator (AdminPermissionable.sol 21-27): the owner, DEFAULT_ADMIN_ROLE or MODERATOR_ROLE. At the block the sale state is 2 (PAUSED) with type CrystalMutationMint; unpauseMint (onlyAdminOrModerator) sets it back to ACTIVE (SaleState.sol 71-75). The two random mints go through maxMintLimit, which computes MAX_MINT (5000) minus remaining reserves minus total minted; total supply is 5835, so that subtraction underflows and those paths revert for good. crystalMutationMint has no such cap: it needs the signer's signature, a genesis token owned or staked, and a crystal it burns, then mints one token to the caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: onlySignedTx compares only the recovered address (Signature.sol 34-37), and the runtime code has no isValidSignature selector 0x1626ba7e.
- Ruled out: the path being closed for good: the sale is PAUSED, not FINISHED, so unpauseMint can reopen crystalMutationMint; the owner is an account with no code that has sent 1,484 transactions.
- Ruled out: allowListRandomMint and publicRandomMint: maxMintLimit underflows because 5,835 tokens exist against a cap of 5,000, so they revert regardless of the signer.
- Ruled out: a direct mint without the signature for holders: reservedRandomMint is admin-only and its 100 reserved tokens are all minted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
