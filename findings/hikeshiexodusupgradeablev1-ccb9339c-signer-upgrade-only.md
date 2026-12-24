---
id: hikeshiexodusupgradeablev1-ccb9339c-signer-upgrade-only
format: 2
title: Hikeshi mints stop if the claim signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xccb9339c825198a905dc078f40fc1f8e7a1720c7'
  name: HikeshiExodusUpgradeableV1
  code: verified
  code_url: https://etherscan.io/address/0x0608fdd96736a648c9c77f3b98791b4c4281d0b7#code
  proxy_of: '0x0608fdd96736a648c9c77f3b98791b4c4281d0b7'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb0de947d1bc75ea84c739fef494976adc9a8e2f2'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 250
impact: liveness
unfixed: third-party
action: Upgrade to an implementation with a new claim signer before the current signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0608fdd96736a648c9c77f3b98791b4c4281d0b7'
  file: contracts/HikeshiExodusUpgradeableV1.sol
  line: 242
  has: if (ECDSA.recover(_hashTypedDataV4(structHash), signature) != _CLAIM_ADMIN_SIGNER) {
  says: the recovered address must equal the claim signer, else the mint reverts
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: mintsig
  source: '0x0608fdd96736a648c9c77f3b98791b4c4281d0b7'
  file: contracts/HikeshiExodusUpgradeableV1.sol
  lines:
  - 133
  - 141
  has: _validateSignature(structHash, deadline, signature);
  says: mint checks the claim signer's signature before minting to the caller's recipient
  for:
  - what
  - whose
- id: immutable
  source: '0x0608fdd96736a648c9c77f3b98791b4c4281d0b7'
  file: contracts/HikeshiExodusUpgradeableV1.sol
  line: 43
  has: address private immutable _CLAIM_ADMIN_SIGNER;
  says: the claim signer is an immutable in the implementation code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x0608fdd96736a648c9c77f3b98791b4c4281d0b7'
  file: contracts/HikeshiExodusUpgradeableV1.sol
  line: 75
  has: _CLAIM_ADMIN_SIGNER = claimAdminSigner_;
  says: the signer is written only in the implementation's constructor
  for:
  - evidence-1
- id: authorize
  source: '0x0608fdd96736a648c9c77f3b98791b4c4281d0b7'
  file: contracts/HikeshiExodusUpgradeableV1.sol
  line: 233
  has: function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}
  says: only the owner can authorise an upgrade
  for:
  - action
  - evidence-2
  - justification
  - what
- id: uups
  source: '0x0608fdd96736a648c9c77f3b98791b4c4281d0b7'
  file: '@openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol'
  lines:
  - 92
  - 93
  has: _authorizeUpgrade(newImplementation);
  says: upgradeToAndCall replaces the implementation after _authorizeUpgrade
  for:
  - action
  - evidence-2
- id: signer
  call: '0xccb9339c825198a905dc078f40fc1f8e7a1720c7'
  fn: claimAdminSigner()(address)
  is: '0x5b756e705da043e435090d7c5548fddd6b5710d1'
  says: the claim signer at the block
  for:
  - what
- id: signercode
  code: '0x5b756e705da043e435090d7c5548fddd6b5710d1'
  is: empty
  says: the claim signer has no code at the block, so it signs today
  for:
  - what
- id: owner
  call: '0xccb9339c825198a905dc078f40fc1f8e7a1720c7'
  fn: owner()(address)
  is: '0xb0de947d1bc75ea84c739fef494976adc9a8e2f2'
  says: the owner who can upgrade
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xb0de947d1bc75ea84c739fef494976adc9a8e2f2'
  min: 411
  says: the owner is an account that has sent transactions, so it is live
  for:
  - evidence-2
- id: impl
  storage: '0xccb9339c825198a905dc078f40fc1f8e7a1720c7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000608fdd96736a648c9c77f3b98791b4c4281d0b7'
  says: the proxy runs the verified implementation
  for:
  - evidence-2
- id: open
  call: '0xccb9339c825198a905dc078f40fc1f8e7a1720c7'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  reverts_with: '0x4d5e5fb3'
  says: token id 1 is not minted yet, so mints are still open
  for:
  - what
- id: who-sends
  source: '0x0608fdd96736a648c9c77f3b98791b4c4281d0b7'
  file: 'contracts/HikeshiExodusUpgradeableV1.sol'
  line: 138
  has: 'bytes32 structHash = keccak256(abi.encode(MINT_TYPEHASH, tokenId, _msgSender(), recipient, deadline));'
  says: 'the signed data names the caller, so the user sends the call'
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
- who: r-ccb9339c-s, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''breaks only if the claim signer moves to real code'' is false; the replay of
    a real mintMany under EIP-8151 alone reverts with the signer still an EOA; breaks-by-itself: an activation-day
    failure is uncovered; it looks like the sender''s tight gas limit (PQ-18, LOW), which a rated card should state
    once an eip8151_more_gas replay confirms it (the card was edited after this answer)'
- who: reader-11, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HikeshiExodusUpgradeableV1 proxy: mint and mintMany need an ECDSA signature from the claim signer
    0x5b75…10d1, an immutable in the implementation with no setter; only the owner (EIP-7702-delegated, nonce 411)
    can replace it by upgrading. Mints are still open. Migration notice PQ-17 INFORMATIONAL, re-rated from HIGH.
    The refuter objected that the justification said mints break only through the signer''s migration, but the gas-limit
    revert under EIP-8151 is a second way, covered by the sender-gas-limits card. The author reworded the justification
    and What happens and named that card in ruled_out, then resubmitted. Related link to hikeshiexodusupgradeablev1-ccb9339c-sender-gas-limits
    to be added at filing.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 12 checks pass: the verified source compares ECDSA recovery with an immutable claim signer and has no setter, only the owner can upgrade (UUPS), the signer has no code, and mints are still open. The justification no longer says the signer's migration is the only way mints break. The gas-limit issue is a separate PQ-18 card."
  claims: "bfb37bb183e3a1009e38ccc221c59396ac758525fa2b2b5e82a32bbef1aedd73"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; only an upgrade replaces the key; nothing already paid or owed waits on it"
  claims: "52a5f2210a52f68e9b4c87427e04c5d180e49974bd9cf30e908b2f928a53b19b"
related: [hikeshiexodusupgradeablev1-ccb9339c-sender-gas-limits]
---

## What happens

This contract records Hikeshi tokens; a mint needs an ECDSA signature from a claim signer fixed in the implementation code. Mints are still open at the block. If that signer's account takes real code, its signatures stop counting until the owner upgrades. Minters can't make the key vouch.

## Evidence

- The [verified source](https://etherscan.io/address/0x0608fdd96736a648c9c77f3b98791b4c4281d0b7#code) compares the recovered address with an immutable claim signer and has no setter for it.
- Only the [owner](https://etherscan.io/address/0xb0de947d1bc75ea84c739fef494976adc9a8e2f2) can upgrade the proxy, and so replace the signer.

## Reviewer notes

### Mechanism

mint and mintMany build an EIP-712 hash over the token ids, the caller, the recipient and a deadline, and call _validateSignature, which reverts unless ECDSA.recover of that hash equals _CLAIM_ADMIN_SIGNER (lines 237-245). _CLAIM_ADMIN_SIGNER is an immutable set in the implementation's constructor (lines 43, 69-75); no function in the contract writes it, so only a new implementation can change it. The proxy is UUPS: upgradeToAndCall calls _authorizeUpgrade, which is onlyOwner (line 233). At the block the owner is 0xb0de...e2f2, an EOA with an EIP-7702 delegation and nonce 411, so it can act. The claim signer 0x5b75...10d1 has no code and nonce 0; it signs off chain, and the study's trace shows it recovered in two mintMany calls in November 2026. Token ids 1 and 2 are still unminted, so the signed path is open. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _validateSignature only uses ECDSA.recover (lines 237-245).
- Ruled out: a direct path: mint and mintMany are the only functions that create records, and both need the signature; move only transfers records that exist.
- Ruled out: a setter or owner function for the signer: the contract has none; the signer is an immutable, so only an upgrade by the owner replaces it.
- Ruled out: a signature another party relies on later (rated): the signature is checked in the same call that mints, so it is not a later on-chain re-check.
- Ruled out: a closed path: the signer has no code and token ids 1 and 2 are unminted at the block.
- Ruled out: the real mintMany transaction 0x9f6f432f... also reverts under EIP-8151 alone, with the signer still without code, because of its sender's tight gas limit; that is a separate failure, filed as this address's sender-gas-limits card (hikeshiexodusupgradeablev1-ccb9339c-sender-gas-limits), not folded into this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
