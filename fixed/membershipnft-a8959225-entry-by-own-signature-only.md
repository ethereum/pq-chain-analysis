---
id: membershipnft-a8959225-entry-by-own-signature-only
format: 2
title: Allowlisted holders must mint before their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Allowlisted holders mint by their own signature; only a minter can mint for them directly.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa89592259802959361d18d2a25b91d9f231f618e'
  name: MembershipNFT
  code: verified
  code_url: https://etherscan.io/address/0xeec52cc9ce6888f84e768597957d543c58a6e417#code
  proxy_of: '0xeec52cc9ce6888f84e768597957d543c58a6e417'
  copies: 2
  family: f77b1d156356131ce7fd5102ce68a4d0
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell allowlisted holders to mint before moving their account to real code; a minter can mint for them with
  mintNFT.
evidence_level: source
checks:
- id: recover
  source: '0xeec52cc9ce6888f84e768597957d543c58a6e417'
  file: contracts/MembershipNFT.sol
  line: 204
  has: ECDSA.tryRecover(
  says: the signer of the campaign id is recovered with ECDSA and nothing else asks the signer's account
  for:
  - evidence-1
  - justification
  - what
- id: leaf
  source: '0xeec52cc9ce6888f84e768597957d543c58a6e417'
  file: contracts/MembershipNFT.sol
  line: 211
  has: keccak256(abi.encodePacked(_userId, campaignId))
  says: the recovered address becomes the allowlist leaf that must be in the Merkle tree and must not have minted
  for:
  - evidence-1
  - justification
  - what
- id: mintnft
  source: '0xeec52cc9ce6888f84e768597957d543c58a6e417'
  file: contracts/MembershipNFT.sol
  line: 132
  has: isOpenMint || hasRole(MINTER_ROLE, _msgSender())
  says: a direct mint needs the minter role unless open minting is on
  for:
  - action
  - evidence-2
  - justification
- id: open
  call: '0xa89592259802959361d18d2a25b91d9f231f618e'
  fn: isOpenMint()(bool)
  is: false
  says: open minting is off at the block
  for:
  - action
  - evidence-2
  - justification
- id: minter
  call: '0xa89592259802959361d18d2a25b91d9f231f618e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xE52772e599b3fa747Af9595266b527A31611cebd'
  is: true
  says: the creator holds the minter role at the block
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Allowlisted holders must mint before their account takes real code. Holders on a campaign allowlist
    mint this membership token by signing the campaign id; the contract recovers the signer and checks it against
    the allowlist. A holder whose account takes real code can no longer mint this way; an EIP-7702 delegation keeps
    working. Tell allowlisted holders to mint before moving their account to real code; a minter can mint for them
    with INFORMATIONAL PQ-21 (confirmed), moved from the old entry. Refuter unsure, objections kept as the reader''s
    notes, none a failing part: path-closed: could not check whether any campaign is open or expired at the block
    (no campaign id available); if all campaigns are expired the card should state the dormancy and that a minter
    can create a new one. Reader (overnight rule): whose set to null (no check shows whose money it is).'
related: []
---

## What happens

Holders on a campaign allowlist mint this membership token by signing the campaign id; the contract recovers the signer and checks it against the allowlist. A holder whose account takes real code can no longer mint this way; an EIP-7702 delegation keeps working.

## Evidence

- [_canUserMintCampaign](https://etherscan.io/address/0xeec52cc9ce6888f84e768597957d543c58a6e417#code) recovers the signer with ECDSA and checks the signer's allowlist entry.
- [mintNFT](https://etherscan.io/address/0xeec52cc9ce6888f84e768597957d543c58a6e417#code) needs the minter role, and open minting is off.

## Reviewer notes

### Mechanism

mintNFTCampaign (MembershipNFT.sol, lines 138-155) requires an active campaign, then _canUserMintCampaign (196-217) recovers the signer of the campaign id with ECDSA.tryRecover, hashes the recovered address with the campaign id into a leaf, and requires that the leaf has not minted and is in the campaign's Merkle tree. If the recovery fails the mint is refused. The recipient is a free argument. mintNFT (127-136) needs MINTER_ROLE or open mint, so the allowlisted holder has no direct call; a minter does.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: the mint path has no ERC-1271 call (lines 196-217).
- Ruled out: A direct path for the holder: mintNFT needs MINTER_ROLE or isOpenMint, which is false at the block; the creator holds the role at the block and can mint directly.
- Ruled out: Whether a campaign is open at the block is not established: campaigns are keyed by an id that createCampaign does not log and the two recent transactions that mention this address went to another account and show no event from it. The creator holds the minter role and can create one.
- Ruled out: A stored key: the row's old reading (a signer set replaced through grantRole) is wrong: roles gate minting and upgrades, they are not signers.
- Ruled out: A rated issue on the same contract: none seen from the signature path; the recovery is not given a gas amount (lines 204-207).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
