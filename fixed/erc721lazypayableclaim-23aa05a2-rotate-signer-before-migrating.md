---
id: erc721lazypayableclaim-23aa05a2-rotate-signer-before-migrating
format: 2
title: Signature-minted claims stop if a claim's signing key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a claim's signing key takes real code; the creator's admin can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x23aa05a271debffaa3d75739af5581f744b326e4'
  name: ERC721LazyPayableClaim
  code: verified
  code_url: https://etherscan.io/address/0x23aa05a271debffaa3d75739af5581f744b326e4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7ef0d682280193fb1fb8dc6174f8a0c5bc4f02b0'
value:
  usd: 4119
  whose: operator
  basis: held
activity:
  txs_90d: 1108
impact: liveness
action: Set a new signingAddress with updateClaim, as the creator contract's admin, before a claim's signing key
  takes real code.
evidence_level: source
checks:
- id: rec
  source: '0x23aa05a271debffaa3d75739af5581f744b326e4'
  file: contracts/lazyclaim/LazyPayableClaim.sol
  line: 230
  has: address signer = message.recover(signature);
  says: the signature is recovered with OpenZeppelin ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x23aa05a271debffaa3d75739af5581f744b326e4'
  file: contracts/lazyclaim/LazyPayableClaim.sol
  line: 231
  has: if (message != expectedMessage || signer != signingAddress) revert InvalidSignature();
  says: the recovered address must equal the claim's signingAddress
  for:
  - evidence-1
  - what
- id: mintrev
  source: '0x23aa05a271debffaa3d75739af5581f744b326e4'
  file: contracts/lazyclaim/ERC721LazyPayableClaim.sol
  line: 229
  has: if (claim.signingAddress != address(0)) revert MustUseSignatureMinting();
  says: mint refuses a claim that has a signingAddress
  for:
  - what
- id: mbrev
  call: '0x23aa05a271debffaa3d75739af5581f744b326e4'
  data: '0x26c858a4000000000000000000000000d83e172ddd862a47fa09333b34b6ffd1ed61c95300000000000000000000000000000000000000000000000000000000ce3468f0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x2fc35322'
  says: mintBatch on the example claim reverts with MustUseSignatureMinting
  for:
  - what
- id: claim
  call: '0x23aa05a271debffaa3d75739af5581f744b326e4'
  data: '0x0f79ab39000000000000000000000000d83e172ddd862a47fa09333b34b6ffd1ed61c95300000000000000000000000000000000000000000000000000000000ce3468f0'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000f52322698080000000000000000000000000005e0c9043942734f432de41fae563b9691bfccb400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000137a2b2f7ae949bf7b0853ff7578e3eb99f9588e000000000000000000000000000000000000000000000000000000000000002b7a5168677574385a712d334d505f49304577473046325078436c36387070457657734457536e4c5f6c4359000000000000000000000000000000000000000000'
  says: the example claim stores signingAddress 0x137a2b2f...588e, the key recovered in the real mint
  for:
  - evidence-2
  - what
- id: skcode
  code: '0x137a2b2f7ae949bf7b0853ff7578e3eb99f9588e'
  is: empty
  says: the example signing key's account has no code
  for:
  - evidence-2
- id: upd
  source: '0x23aa05a271debffaa3d75739af5581f744b326e4'
  file: contracts/lazyclaim/ERC721LazyPayableClaim.sol
  lines:
  - 100
  - 131
  has: 'signingAddress: claimParameters.signingAddress'
  says: updateClaim, for a creator admin, rewrites the claim's signingAddress
  for:
  - action
  - justification
  - what
- id: updok
  call: '0x23aa05a271debffaa3d75739af5581f744b326e4'
  data: '0x2ff38106000000000000000000000000d83e172ddd862a47fa09333b34b6ffd1ed61c95300000000000000000000000000000000000000000000000000000000ce3468f000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000f52322698080000000000000000000000000005e0c9043942734f432de41fae563b9691bfccb400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000002b7a5168677574385a712d334d505f49304577473046325078436c36387070457657734457536e4c5f6c4359000000000000000000000000000000000000000000'
  from: '0x5e0c9043942734f432de41fae563b9691bfccb40'
  is: 0x
  says: the creator's owner can set a new signing key on the example claim
  for:
  - action
  - justification
  - what
- id: updno
  call: '0x23aa05a271debffaa3d75739af5581f744b326e4'
  data: '0x2ff38106000000000000000000000000d83e172ddd862a47fa09333b34b6ffd1ed61c95300000000000000000000000000000000000000000000000000000000ce3468f000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000f52322698080000000000000000000000000005e0c9043942734f432de41fae563b9691bfccb400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000002b7a5168677574385a712d334d505f49304577473046325078436c36387070457657734457536e4c5f6c4359000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: Wallet is not an administrator for contract
  says: a caller that is not a creator admin is refused
  for:
  - action
  - justification
- id: rtx
  tx: '0x5f7551d3c95681dbd8a43548474913dbbda0bd4ae3aabbd64fcca893dac2070f'
  to: '0x23aa05a271debffaa3d75739af5581f744b326e4'
  ok: true
  says: a real mintSignature sent to this contract succeeded
  for:
  - evidence-2
- id: wd
  call: '0x23aa05a271debffaa3d75739af5581f744b326e4'
  data: '0xf3fef3a30000000000000000000000007ef0d682280193fb1fb8dc6174f8a0c5bc4f02b00000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x7ef0d682280193fb1fb8dc6174f8a0c5bc4f02b0'
  is: 0x
  says: the extension's owner withdraws ETH without any signature
  for:
  - notes
- id: me-fee
  source: '0x23aa05a271debffaa3d75739af5581f744b326e4'
  file: contracts/lazyclaim/LazyPayableClaim.sol
  line: 111
  has: 'payableCost += merkle ? MINT_FEE_MERKLE : MINT_FEE;'
  says: the collector also pays Manifold's mint fee, which stays in the contract
  for:
  - whose
- id: me-fwd
  source: '0x23aa05a271debffaa3d75739af5581f744b326e4'
  file: contracts/lazyclaim/LazyPayableClaim.sol
  lines:
  - 120
  - 123
  has: '(bool sent, ) = recipient.call{value: cost}("");'
  says: the claim's ETH cost is forwarded to paymentReceiver in the same call
  for:
  - whose
- id: me-wdsrc
  source: '0x23aa05a271debffaa3d75739af5581f744b326e4'
  file: contracts/lazyclaim/LazyPayableClaim.sol
  line: 84
  has: function withdraw(address payable receiver, uint256 amount) external override adminRequired {
  says: only the extension's admins withdraw the held ETH
  for:
  - whose
- id: me-owner
  call: '0x23aa05a271debffaa3d75739af5581f744b326e4'
  fn: owner()(address)
  is: '0x7ef0d682280193fb1fb8dc6174f8a0c5bc4f02b0'
  says: the extension owner is the Safe 0x7ef0...02b0
  for:
  - whose
- id: me-wd
  call: '0x23aa05a271debffaa3d75739af5581f744b326e4'
  data: '0xf3fef3a30000000000000000000000007ef0d682280193fb1fb8dc6174f8a0c5bc4f02b00000000000000000000000000000000000000000000000001fae228155430000'
  from: '0x7ef0d682280193fb1fb8dc6174f8a0c5bc4f02b0'
  is: 0x
  says: the owner withdraws the whole 2.2828 ETH without a signature
  for:
  - whose
- id: me-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x23aa05a271debffaa3d75739af5581f744b326e4'
  is: '2282800000000000000'
  says: this address holds 2.2828 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-23aa05a2, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the card says ''whose funds not established''; set value.whose to operator (the operator''s
    own): ETH claim costs are forwarded to paymentReceiver at mint (LazyPayableClaim.sol 120-123), only Manifold''s
    mint fee (line 111) stays, and only the extension admin (Safe 0x7ef0d682...02b0, owner()) withdraws it with
    withdraw (line 84, adminRequired); back it with the source lines and the withdraw call from 0x7ef0...02b0 (the
    card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Manifold ERC721LazyPayableClaim: a claim with a signingAddress mints only by mintSignature (OZ
    ECDSA, no ERC-1271); collectors pay, so not the automation ruling; the creator admin can rotate the key with
    updateClaim; signed mints in regular use. 2.2828 ETH held is Manifold''s mint fees, withdrawable by the owner
    Safe (operator). LOW -> INFORMATIONAL PQ-17, liveness. Refuter objected only to whose; the reader set it with
    the refuter''s checks and resubmitted ACCEPTED.'
related: []
---

## What happens

Collectors mint a claim that has a signingAddress through mintSignature, which needs an ECDSA signature from that stored key; mint, mintBatch and mintProxy revert. If the key's account takes real code, those mints revert until a creator admin sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [_checkSignatureAndUpdate](https://etherscan.io/address/0x23aa05a271debffaa3d75739af5581f744b326e4#code) recovers the signature with ECDSA and reverts unless it equals the claim's signingAddress.
- [A real signature mint](https://etherscan.io/tx/0x5f7551d3c95681dbd8a43548474913dbbda0bd4ae3aabbd64fcca893dac2070f) passed for a claim whose stored signing key is an account without code.

## Reviewer notes

### Mechanism

mintSignature (ERC721LazyPayableClaim.sol 299-318) adds mintCount to total, checks totalMax, then _validateMintSignature (LazyPayableClaim.sol 193-198) requires a nonzero signingAddress and the claim's dates, and _checkSignatureAndUpdate (225-234) requires the message to equal the hash of creator, instance, nonce, mintFor, expiration and count, and message.recover(signature) (OpenZeppelin ECDSA, ecrecover only) to equal the claim's stored signingAddress, else InvalidSignature. mint, mintBatch and mintProxy revert with MustUseSignatureMinting when a claim has a signingAddress (lines 229, 258, 280). The key is per claim: initializeClaim and updateClaim (55-133) write signingAddress, gated by creatorAdminRequired (isAdmin of the creator contract, which includes its owner). Example: creator 0xd83e172ddd862a47fa09333b34b6ffd1ed61c953 (THEM Puzzles), instance 0xce3468f0, signing key 0x137a2b2f7ae949bf7b0853ff7578e3eb99f9588e (no code, nonce 0), a 1-of-1 claim already sold out at the block; its creator owner 0x5e0c9043942734f432de41fae563b9691bfccb40 (an EIP-7702 delegated account) can rewrite the key (eth_call passes), a stranger is refused. The dossier's trace window shows six signed mints in two weeks up to block 26,436,817, each recovering a different per-claim key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 route for a signing key with code: _checkSignatureAndUpdate uses ECDSA recover only (LazyPayableClaim.sol line 230).
- Ruled out: A direct path for the same mint: mint, mintBatch and mintProxy revert with MustUseSignatureMinting on a claim that has a signingAddress (eth_call of mintBatch on the example claim returns 0x2fc35322).
- Ruled out: Locked funds: the 2.28 ETH of fees leave through withdraw, which the extension's owner 0x7ef0d682280193fb1fb8dc6174f8a0c5bc4f02b0 calls without a signature (eth_call of 1 ETH passes).
- Ruled out: A tight sender gas limit: the three window signature mints used 145,002 to 199,114 gas under limits 185,927 to 252,327, at least 40,000 above, far over the 3,100 extra a recovery may cost; the family lists no replays.
- Ruled out: A creator admin's airdrop mints claim tokens without a signature; it serves the admin, not collectors' purchases.
- Ruled out: Same code and pattern as the filed ERC1155LazyPayableClaim card 0x26bbea78; this ERC721 extension is a separate address with its own claims and use (1,108 transactions in 90 days).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
