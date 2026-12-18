---
id: superminterv2-00000000-rotate-signer-before-migrating
format: 2
title: A platform's mint signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop if the platform's key moves to real code; the platform can replace its signer itself.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000000000001a36777f9930aaeff623771b13e70'
  name: SuperMinterV2
  code: verified
  code_url: https://etherscan.io/address/0x000000000001a36777f9930aaeff623771b13e70#code
  copies: 1
value:
  usd: 3
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a set platform signer with setPlatformSigner, or make its new code answer ERC-1271, before that
  account takes real code.
evidence_level: source
checks:
- id: mode
  source: '0x000000000001a36777f9930aaeff623771b13e70'
  file: contracts/modules/SuperMinterV2.sol
  line: 332
  has: else if (mode == VERIFY_SIGNATURE) _verifyAndClaimSignature(d, p);
  says: mintTo checks a signature for a mint in signature mode
  for:
  - what
- id: lookup-mint
  source: '0x000000000001a36777f9930aaeff623771b13e70'
  file: contracts/modules/SuperMinterV2.sol
  lines:
  - 1087
  - 1088
  has: address signer = platformSigner[d.platform];
  says: a signed mint is checked against the signer stored for the mint's platform
  for:
  - evidence-1
  - justification
  - what
- id: lookup-airdrop
  source: '0x000000000001a36777f9930aaeff623771b13e70'
  file: contracts/modules/SuperMinterV2.sol
  line: 1102
  has: address signer = platformSigner[d.platform];
  says: a platform airdrop is checked against the same stored signer
  for:
  - what
- id: ecdsa
  source: '0x000000000001a36777f9930aaeff623771b13e70'
  file: lib/solady/src/utils/SignatureCheckerLib.sol
  lines:
  - 136
  - 166
  has: 1, // Address of `ecrecover`.
  says: the library first recovers the signer with ecrecover and accepts a match
  for:
  - justification
  - what
- id: erc1271
  source: '0x000000000001a36777f9930aaeff623771b13e70'
  file: lib/solady/src/utils/SignatureCheckerLib.sol
  lines:
  - 176
  - 177
  has: let f := shl(224, 0x1626ba7e)
  says: only after no ECDSA match does it call ERC-1271 isValidSignature on the signer
  for:
  - action
  - justification
  - what
- id: setter
  source: '0x000000000001a36777f9930aaeff623771b13e70'
  file: contracts/modules/SuperMinterV2.sol
  lines:
  - 639
  - 642
  has: platformSigner[sender] = signer;
  says: setPlatformSigner has no access check and sets the signer of the caller's own platform
  for:
  - action
  - evidence-1
  - justification
  - what
- id: unset
  call: '0x000000000001a36777f9930aaeff623771b13e70'
  fn: platformSigner(address)(address)
  args:
  - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
  is: '0x0000000000000000000000000000000000000000'
  says: the platform's signer is unset at the block
  for:
  - what
- id: platform-self
  call: '0x000000000001a36777f9930aaeff623771b13e70'
  fn: platformFeeAddress(address)(address)
  args:
  - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
  is: '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
  says: the platform set its own fee address here, so it has called this contract
  for:
  - what
- id: safe-fees
  call: '0x000000000001a36777f9930aaeff623771b13e70'
  fn: platformFeesAccrued(address)(uint256)
  args:
  - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
  is: 0
  says: no fees are accrued for the Safe as platform at the block
  for:
  - notes
- id: fee-setter
  source: '0x000000000001a36777f9930aaeff623771b13e70'
  file: contracts/modules/SuperMinterV2.sol
  line: 603
  has: platformFeeAddress[sender] = recipient;
  says: a platform's fee address is written only by that platform's own call
  for:
  - what
- id: safe-threshold
  call: '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
  fn: getThreshold()(uint256)
  is: 5
  says: the platform is a Safe that needs 5 signatures
  for:
  - what
- id: safe-owners
  call: '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
  fn: getOwners()(address[])
  is:
  - '0x0d0b67af7b40ca2aeef4e46124cac221821b29ac'
  - '0xbc620738c8c82e6b48f29f07eec5d6c6064212e7'
  - '0xe23499cfe08c88d432ad9598c48cc9d700bd03f9'
  - '0xa66cdda1817c85ed3d232a5affd17673e933d8a7'
  - '0x99c3281562bdcdc8987d07dabdddb2e964015b53'
  - '0xbc54acf506fa6739a6c6ca3bbcaa0c4279c52543'
  - '0x7a55aae410ff412f39b023e9b5e2e5dbc9a58f68'
  says: the Safe has 7 owners
  for:
  - what
- id: safe-nonce
  call: '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
  fn: nonce()(uint256)
  is: 8
  says: the Safe has executed 8 transactions
  for:
  - what
- id: create
  source: '0x000000000001a36777f9930aaeff623771b13e70'
  file: contracts/modules/SuperMinterV2.sol
  line: 299
  has: d.platform = c.platform;
  says: an edition owner or admin creating a mint names any platform
  for:
  - notes
- id: create-mode
  source: '0x000000000001a36777f9930aaeff623771b13e70'
  file: contracts/modules/SuperMinterV2.sol
  line: 256
  has: '} else if (mode == VERIFY_SIGNATURE) {'
  says: a new mint may use signature mode
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000000, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: no read shows any mint names the Safe; it only set fee config and its accrued fees are
    0 while 0.001887 ETH of others'' fees sit here, so ''the platform its mints name'' and ''the path is dormant''
    are unbacked; say instead that the Safe that configured fees here has no signer and that any platform with a
    signer must replace it before migrating, or establish which platforms the mints name. (the card was edited after
    this answer)'
- who: reader-50, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SuperMinterV2 (verified): signature-mode mints check a platform''s ECDSA signer (Solady SignatureCheckerLib:
    ECDSA first, ERC-1271 on mismatch); each address sets its own platform signer with setPlatformSigner (lines
    639-642), so a platform with a signer must replace it before its account takes code. The fee-setting Safe has
    no signer and 0 accrued fees at the block. PQ-17, INFORMATIONAL (re-rated from LOW), confirmed. The author''s
    removal was overturned (path reopenable, AGENTS.md rule 7); the unbacked claim that mints name that Safe was
    dropped from text and notes.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed mints and airdrops check platformSigner[d.platform] (lines 1087, 1102) via Solady ECDSA-first then ERC-1271; setPlatformSigner (639-642) lets each platform rotate; node reads match"
  claims: "fc50c9ce79d1c8e31a3d12b51298d7a46f88fe270cd588b21c489b9aa968cd25"
related: []
---

## What happens

This minter's signed mints and platform airdrops accept a signature from the signer the mint's platform stored, checked with ECDSA first and ERC-1271 only on a mismatch. The fee-setting Safe has no signer; each platform sets its own. A signer must rotate, or answer ERC-1271, before taking real code.

## Evidence

- [Mint check](https://etherscan.io/address/0x000000000001a36777f9930aaeff623771b13e70#code) reads the platform's stored signer; setPlatformSigner lets any caller set its own platform's signer.

## Reviewer notes

### Mechanism

mintTo calls _verifyAndClaimSignature for a mint in signature mode (line 332); it and _verifyAndClaimPlatfromAidropSignature (line 1102) read platformSigner[d.platform] (line 1087) and call Solady SignatureCheckerLib.isValidSignatureNowCalldata, which recovers with ecrecover first (lines 136-171) and calls ERC-1271 isValidSignature on the signer only when the recovered address does not match (line 176). A signer whose account takes real code no longer recovers under EIP-8151, so its signatures count only if its new code answers ERC-1271. setPlatformSigner (lines 639-642) has no access check: it stores the signer for the caller as platform. createEditionMint, open to the edition's owner or admin (line 246), accepts signature mode (line 256) and stores any platform (line 299). The platform that set its fee address here, 0x00005ff8b061293b72e0f49c7ebc066d19e162ad, is a Safe 1.3.0 with threshold 5 of 7 owners and nonce 8; platformFeeAddress returns itself (line 603), its platformFeesAccrued is 0, and its signer is the zero address at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: removal because the key is unset: the platform Safe is live and can set a signer with setPlatformSigner at any time, and any address can act as a platform for a new mint, so the path is dormant, not closed.
- Ruled out: removal because of the ERC-1271 fallback: this Solady version tries ECDSA first and asks ERC-1271 only on a mismatch, so a signer whose new code does not answer ERC-1271 loses the path.
- Ruled out: an unused implementation: the address is not a proxy and its own storage holds the platform's configuration (platformFeeAddress).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
