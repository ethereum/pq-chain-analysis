---
id: acrocalpysestaking-cab0aee2-rotate-signer-before-migrating
format: 2
title: NFT staking refuses its signer once that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: New stakes stop only if the signer's account takes real code; the owner can set another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcab0aee29be3b2e9556003e9d4a77e0e1ea07702'
  name: AcrocalpyseStaking
  code: verified
  code_url: https://etherscan.io/address/0xcab0aee29be3b2e9556003e9d4a77e0e1ea07702#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3fa9751387901323d58547cc6079388081a495e4'
value:
  usd: 27
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before the signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xcab0aee29be3b2e9556003e9d4a77e0e1ea07702'
  file: contracts/AcrocalpyseStaking.sol
  line: 92
  has: require(ECDSA.recover(hash, signature) == signerAddress, "Invalid Access");
  says: stake recovers the signature with ECDSA and requires the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: lib
  source: '0xcab0aee29be3b2e9556003e9d4a77e0e1ea07702'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 2
  has: OpenZeppelin Contracts (last updated v4.5.0)
  says: the recovery library is OpenZeppelin ECDSA 4.5.0, which has no ERC-1271 path
  for:
  - notes
- id: signer
  call: '0xcab0aee29be3b2e9556003e9d4a77e0e1ea07702'
  fn: signerAddress()(address)
  is: '0xa8e29a2566a9f7c485955b3267352663e6db854f'
  says: the stored signer key
  for:
  - action
  - what
- id: signercode
  code: '0xa8e29a2566a9f7c485955b3267352663e6db854f'
  is: empty
  says: the signer's account has no code today, so it can still sign
  for:
  - notes
- id: rotate
  source: '0xcab0aee29be3b2e9556003e9d4a77e0e1ea07702'
  file: contracts/AcrocalpyseStaking.sol
  lines:
  - 320
  - 324
  has: function setSignerAddress(address newSignerAddress) external onlyOwner
  says: the owner replaces the signer key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xcab0aee29be3b2e9556003e9d4a77e0e1ea07702'
  fn: owner()(address)
  is: '0x3fa9751387901323d58547cc6079388081a495e4'
  says: the owner who can replace the signer and move the staking window
  for:
  - action
  - justification
  - what
- id: ownereoa
  code: '0x3fa9751387901323d58547cc6079388081a495e4'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: ownernonce
  nonce: '0x3fa9751387901323d58547cc6079388081a495e4'
  is: 12
  says: the owner has sent 12 transactions
  for:
  - notes
- id: claim
  source: '0xcab0aee29be3b2e9556003e9d4a77e0e1ea07702'
  file: contracts/AcrocalpyseStaking.sol
  lines:
  - 144
  - 154
  has: function claimAndUnstake(uint256[] memory tokenIds) external payable whenNotPaused callerIsUser
  says: claim and claimAndUnstake take no signature
  for:
  - what
- id: until
  call: '0xcab0aee29be3b2e9556003e9d4a77e0e1ea07702'
  fn: allowRewardsEarningsUntil()(uint256)
  is: 1727748000
  says: new stakes are allowed until 2024-10-01
  for:
  - evidence-2
  - what
- id: expiry
  source: '0xcab0aee29be3b2e9556003e9d4a77e0e1ea07702'
  file: contracts/AcrocalpyseStaking.sol
  line: 86
  has: require(block.timestamp < allowRewardsEarningsUntil, "Staking period expired");
  says: stake reverts after the window
  for:
  - evidence-2
  - what
- id: reopen
  source: '0xcab0aee29be3b2e9556003e9d4a77e0e1ea07702'
  file: contracts/AcrocalpyseStaking.sol
  line: 363
  has: function setAllowRewardsEarningUntil(uint256 newAllowRewardsEarningsUntil) external onlyOwner
  says: the owner can move the staking window
  for:
  - evidence-2
  - what
- id: paused
  call: '0xcab0aee29be3b2e9556003e9d4a77e0e1ea07702'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: nfts
  call: '0xd73acd7f5099fdd910215dbff029185f21ffbcf0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcab0aee29be3b2e9556003e9d4a77e0e1ea07702'
  is: 1278
  says: the contract holds 1,278 staked Acrocalypse NFTs of users
  for:
  - whose
- id: withdraw
  source: '0xcab0aee29be3b2e9556003e9d4a77e0e1ea07702'
  file: contracts/AcrocalpyseStaking.sol
  line: 386
  has: function withdraw(uint256 percentWithdrawl) external onlyOwner
  says: the ETH it holds is the owner's to withdraw
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cab0aee2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: the signer cannot rotate its own key (setSignerAddress is onlyOwner and the owner is another
    account); it should say the owner must replace the staking signer key before that account moves to real code
    (the card was edited after this answer)'
- who: reader-45, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AcrocalypseStaking: stake recovers with OpenZeppelin ECDSA 4.5.0 against one stored signer, no
    ERC-1271; claim and unstake need no signature; the owner, a plain account, replaces the signer with setSignerAddress
    and can reopen staking (closed 2024-10-01). LOW to INFORMATIONAL migration notice (PQ-17). Correction on the
    refuter''s objection: the title said the signer rotates its own key, but only the owner can; the title now says
    staking refuses its signer once that account takes real code.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stake recovers with OZ ECDSA 4.5.0 against the stored signer (ecdsa, signer); owner resets it (rotate); claim and unstake need no signature (claim); reopenable (reopen)"
  claims: "2ae344ae8938e87577468825f14f06f3f2d8fc666e7484245bba765335b1b2a3"
related: []
---

## What happens

Staking Acrocalypse NFTs here needs a signature from one stored signer key; claiming and unstaking need none. If the signer's account takes real code, new stakes fail until the owner sets another key; an EIP-7702 delegation keeps working. Staking closed on 2024-10-01; the owner can reopen it.

## Evidence

- [stake](https://etherscan.io/address/0xcab0aee29be3b2e9556003e9d4a77e0e1ea07702#code) recovers the signature with ECDSA and requires it to equal the stored signer; the owner replaces it with setSignerAddress.
- [The contract](https://etherscan.io/address/0xcab0aee29be3b2e9556003e9d4a77e0e1ea07702#readContract) allows new stakes until timestamp 1727748000 (2024-10-01); the owner can move that date.

## Reviewer notes

### Mechanism

stake (lines 79-142) checks the staking window (line 86), hashes the caller, pool, token ids and reward rates, and requires ECDSA.recover of the signature to equal signerAddress (line 92), using OpenZeppelin ECDSA 4.5.0, which is ECDSA only, with no ERC-1271 path. claim, claimAndUnstake (lines 144-154) and the owner's unstakeAdmin need no signature, so the 1,278 staked NFTs can leave without the signer. setSignerAddress (lines 320-324, onlyOwner) replaces the signer; the owner is an account without code that has sent 12 transactions. allowRewardsEarningsUntil is 1727748000 at the block, so stake reverts today; setAllowRewardsEarningUntil (line 363, onlyOwner) can reopen it. The contract is not paused. The signer account has no code and nonce 0; it signed off chain, and the public table shows it recovered 2,886 times up to block 17,452,348.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-first path: stake calls OpenZeppelin ECDSA 4.5.0 recover only (line 92), no SignatureChecker.
- Ruled out: a direct call by the signer that stakes for a user: none exists, so this is a stored-key notice, not a signed shortcut beside a direct call.
- Ruled out: a path closed for good: the window expired, but the owner, an account without code with 12 transactions, can move it with setAllowRewardsEarningUntil.
- Ruled out: something failing with nobody migrating: recover forwards all gas through Solidity's ecrecover, no fixed gas, and the dossier lists no replays.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
