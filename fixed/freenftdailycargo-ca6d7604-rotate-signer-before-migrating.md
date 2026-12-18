---
id: freenftdailycargo-ca6d7604-rotate-signer-before-migrating
format: 2
title: Daily Cargo mints stop if its signer key moves to real code unrotated
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca6d7604ae55ba1ba864c26692a91979f25cdb96'
  name: FreeNFTDailyCargo
  code: verified
  code_url: https://etherscan.io/address/0x27427a8f21a499b766a51a4b6efa547d943fe6fd#code
  proxy_of: '0x27427a8f21a499b766a51a4b6efa547d943fe6fd'
  copies: 1
  upgradeable: 'yes'
  admin: '0x40543d76fb35c60ff578b648d723e14ccab8b390'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setSignerAddress before the current signer account moves to real code.
evidence_level: source
checks:
- id: require
  source: '0x27427a8f21a499b766a51a4b6efa547d943fe6fd'
  file: contracts/DailyCargo.sol
  line: 135
  has: require(_verifyDailyCargo(_signature, addressStreak, lastMintedTimestamp), "invalid signature.");
  says: getDailyCargo requires a valid signature before minting or extending a streak
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x27427a8f21a499b766a51a4b6efa547d943fe6fd'
  file: contracts/DailyCargo.sol
  line: 214
  has: .recover(signature) == signerAddress
  says: the signature is recovered with ECDSA and compared with the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x27427a8f21a499b766a51a4b6efa547d943fe6fd'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 153
  - 154
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns no address is an invalid signature, so recover reverts
  for:
  - what
- id: setter
  source: '0x27427a8f21a499b766a51a4b6efa547d943fe6fd'
  file: contracts/DailyCargo.sol
  lines:
  - 467
  - 469
  has: function setSignerAddress(address _signerAddress) public onlyOwner {
  says: the owner can replace the signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xca6d7604ae55ba1ba864c26692a91979f25cdb96'
  fn: owner()(address)
  is: '0x40543d76fb35c60ff578b648d723e14ccab8b390'
  says: the owner that can set the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x40543d76fb35c60ff578b648d723e14ccab8b390'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs 2 signatures
  for:
  - evidence-2
- id: safeowners
  call: '0x40543d76fb35c60ff578b648d723e14ccab8b390'
  fn: getOwners()(address[])
  is:
  - '0x786401ea633bcc82b40abf0e821eeffdb0dbf309'
  - '0xc58be29e4dd270967d5edca91c451e8aff7a8656'
  - '0xe5b265fd6a08c98580c07f2537051775c943061f'
  says: the Safe has three owners
  for:
  - evidence-2
- id: signer
  storage: '0xca6d7604ae55ba1ba864c26692a91979f25cdb96'
  slot: '0x10a'
  is: '0x0000000000000000000000009d707ad1ac3cf90348474f843d6a270d2068cbd6'
  says: signerAddress (slot 266) is set to 0x9d70...cbd6
  for:
  - action
  - what
- id: signercode
  code: '0x9d707ad1ac3cf90348474f843d6a270d2068cbd6'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: index
  storage: '0xca6d7604ae55ba1ba864c26692a91979f25cdb96'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000003dc0'
  says: the next token id is 15808, so 15807 is the latest minted
  for:
  - what
- id: last
  storage: '0xca6d7604ae55ba1ba864c26692a91979f25cdb96'
  slot: '0x48ceeaac88bc9e5f6cc37b988d1c38609d86925f9bcf797578354d317348c401'
  is: '0x000000020000000063a8aa571f14759baf68a6744947c2d6f9099789fb893067'
  says: token 15807's ownership record carries start timestamp 0x63a8aa57, 2022-12-25
  for:
  - what
- id: purpose
  source: '0x27427a8f21a499b766a51a4b6efa547d943fe6fd'
  file: contracts/DailyCargo.sol
  lines:
  - 201
  - 202
  has: freenft.xyz to stop bots from minting.
  says: the signature shows a mint comes from the team's site, freenft.xyz
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ca6d7604, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: dormancy: the card should state that no new cargo has been minted since 2022-12-25 and no claim
    was made in the 48+ hours to the block, so the notice applies only if the team restarts the game (the card was
    edited after this answer)'
- who: reader-65, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Daily Cargo: claims need the stored signer''s ECDSA signature; the owner Safe replaces it. PQ-17
    migration notice, INFORMATIONAL (was LOW): breaks only if the key holder moves its account to real code; the
    key can be replaced first. Correction from the refuter: the card now states no cargo has been minted since December
    2022. Check accepted.'
- who: "reader-65"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getDailyCargo requires the stored signer by ECDSA, setSignerAddress is owner-only, and the card states no cargo was minted since December 2022"
  claims: "baaa8cd6fd68f33acbb07d258150f9fa82a8098aa2e39da3a4a6798dc36a329c"
related: []
---

## What happens

Daily Cargo mints a free NFT or extends a daily streak only with an ECDSA signature from a stored signer key. If that account takes real code, every claim reverts until the owner sets a new signer; a 7702 delegation still works. No cargo has been minted since December 2022.

## Evidence

- [getDailyCargo](https://etherscan.io/address/0x27427a8f21a499b766a51a4b6efa547d943fe6fd#code) requires that the signature recovers to the stored signerAddress.
- The [owner](https://etherscan.io/address/0x40543d76fb35c60ff578b648d723e14ccab8b390), a 2-of-3 Safe, can replace the signer with setSignerAddress.

## Reviewer notes

### Mechanism

The proxy delegates to FreeNFTDailyCargo. getDailyCargo (DailyCargo.sol line 124) requires _verifyDailyCargo (line 135): the hash of (this, msg.sender, streak, lastClaimed) as an eth-signed message is recovered with OpenZeppelin ECDSA and compared with signerAddress (line 214). OZ tryRecover returns InvalidSignature for address(0) (lines 153-154) and recover then reverts, so under EIP-8151 a signer account with real code makes every claim revert. setSignerAddress (lines 467-469, onlyOwner) replaces the key; the owner at the block is a Safe 1.3.0 proxy with threshold 2 of 3 owners. The owner can also upgrade the implementation (_authorizeUpgrade onlyOwner, line 40). The comment at lines 201-202 says the signature shows the mint comes from freenft.xyz, so the key is the team's own. Storage slot 266 holds signerAddress 0x9d70...cbd6, which has no code and nonce 0. _currentIndex is 15808, and token 15807, the latest minted, has start timestamp 0x63a8aa57 (2022-12-25).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or other path for a signer with code: _verifyDailyCargo only compares the ECDSA recovery with signerAddress (line 214).
- Ruled out: a direct path without signature: getDailyCargo is the only function that mints or extends a streak, and it always requires the signature (line 135).
- Ruled out: a key that is unset or already a contract: slot 266 holds 0x9d70...cbd6, an account with no code at the block.
- Ruled out: a rated issue that breaks with nobody migrating: the code uses the OpenZeppelin ECDSA library with no fixed gas amount; the dossier lists no replays or copies.
- Ruled out: dormancy: the latest new cargo was minted on 2022-12-25; streak extensions emit Transfer events without new tokens, so later use is not established without logs, and the card claims none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
