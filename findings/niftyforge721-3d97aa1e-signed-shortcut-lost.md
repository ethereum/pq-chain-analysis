---
id: niftyforge721-3d97aa1e-signed-shortcut-lost
format: 2
title: NFT permit signatures stop counting once the signing account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, by moving its account to real code; the direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d97aa1e3bfa047c4da5d6bf76f257337f361860'
  name: NiftyForge721
  code: verified
  code_url: https://etherscan.io/address/0x3ee29caefc678ddc68eedfaa1d7406c1b075eae1#code
  proxy_of: '0x3ee29caefc678ddc68eedfaa1d7406c1b075eae1'
  copies: 5
  family: 3ad52a394c96fcbeacbfdb7c4a09eb07
  upgradeable: 'no'
  admin: '0x7c2fd19ae183407230f929794ce4d50ce6569b0c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders their permit stops working once their account takes real code, unless it answers ERC-1271;
  approve still works.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x3ee29caefc678ddc68eedfaa1d7406c1b075eae1'
  fn: permit(address,uint256,uint256,bytes)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x3ee29caefc678ddc68eedfaa1d7406c1b075eae1'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: permit-body
  source: '0x3ee29caefc678ddc68eedfaa1d7406c1b075eae1'
  file: contracts/NFT/ERC721/ERC721WithPermit.sol
  line: 102
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x3ee29caefc678ddc68eedfaa1d7406c1b075eae1'
  file: contracts/NFT/ERC721/ERC721WithPermit.sol
  line: 120
  has: ECDSAUpgradeable.tryRecover(
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3ee29caefc678ddc68eedfaa1d7406c1b075eae1'
  file: contracts/NFT/ERC721/ERC721WithPermit.sol
  lines:
  - 128
  - 129
  has: isApprovedForAll(owner_, recoveredAddress)
  says: the recovered address must be the token owner or an operator the owner approved for all
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x3ee29caefc678ddc68eedfaa1d7406c1b075eae1'
  file: contracts/NFT/ERC721/ERC721WithPermit.sol
  line: 132
  has: SignatureCheckerUpgradeable.isValidSignatureNow(
  says: if the recovered address does not match, the owner's account is asked through the signature checker
  for:
  - action
  - evidence-1
  - what
- id: staticcall
  source: '0x3ee29caefc678ddc68eedfaa1d7406c1b075eae1'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/SignatureCheckerUpgradeable.sol'
  line: 30
  has: signer.staticcall(
  says: the checker asks the owner's account for isValidSignature
  for:
  - what
- id: approve-body
  source: '0x3ee29caefc678ddc68eedfaa1d7406c1b075eae1'
  file: '@openzeppelin/contracts-upgradeable/token/ERC721/ERC721Upgradeable.sol'
  line: 123
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve is a direct call of the owner or an approved operator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x3d97aa1e3bfa047c4da5d6bf76f257337f361860'
  fn: totalSupply()(uint256)
  is: '8'
  says: 8 tokens are minted at this address
  for:
  - what
- id: token1
  call: '0x3d97aa1e3bfa047c4da5d6bf76f257337f361860'
  fn: ownerOf(uint256)(address)
  args:
  - '1'
  is: '0x1f39a19fde9a5b2bf632a147e21715928deba714'
  says: token 1 belongs to an account other than the collection owner
  for:
  - notes
- id: owner
  call: '0x3d97aa1e3bfa047c4da5d6bf76f257337f361860'
  fn: owner()(address)
  is: '0x7c2fd19ae183407230f929794ce4d50ce6569b0c'
  says: the collection owner is another account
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
- who: r-3d97aa1e, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: NFT permit signatures stop counting once the signing account takes real code. NFTBattles lets a
    token''s owner or approved operator sign a permit that approves a spender; a direct approve works too. Once
    an account takes real code, its signature stops recovering: an owner''s account must then answer ERC-1271, and
    an operator''s permit is refused. A 7702 delegation keeps working. Tell holders their permit stops working once
    their account takes real code, unless it answers ERC-1271; INFORMATIONAL PQ-19 (confirmed), moved from the old
    entry. Refuter agree. Reader (overnight rule): whose set to null (no check shows whose money it is).'
related: []
---

## What happens

NFTBattles lets a token's owner or approved operator sign a permit that approves a spender; a direct approve works too. Once an account takes real code, its signature stops recovering: an owner's account must then answer ERC-1271, and an operator's permit is refused. A 7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x3ee29caefc678ddc68eedfaa1d7406c1b075eae1#code) recovers the signer with ECDSA and accepts the owner or an approved operator; else it asks the owner's account.
- [approve](https://etherscan.io/address/0x3ee29caefc678ddc68eedfaa1d7406c1b075eae1#code) lets the owner or an approved operator approve a spender directly, with no signature.

## Reviewer notes

### Mechanism

permit (ERC721WithPermit.sol, line 102) builds the digest and recovers the signer with ECDSA (line 120). It passes if the recovered address is the token owner or an operator the owner approved for all (lines 128-129). Otherwise it calls SignatureChecker on the owner's account (lines 131-136): the library recovers again, then makes a staticcall to isValidSignature on the owner (SignatureCheckerUpgradeable.sol, lines 25-33). Under EIP-8151 an account with real code recovers to no address, so an EOA owner that moves to real code passes only if its new code answers isValidSignature for that digest; an operator's signature is never asked of the operator, so it is refused. approve (ERC721Upgradeable.sol, lines 118-125) lets the owner or an operator act with no signature. safeTransferFromWithPermit (ERC721Full.sol, line 211) calls permit, so it has the same limit. No fixed gas amount is involved: the recovery is the Solidity ecrecover builtin.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path that makes the notice void: permit asks the owner's account through ERC-1271 after ECDSA fails, so an owner whose new code answers it keeps the signed way; an operator's account is never asked and a plain EOA-to-code move loses the signature (lines 131-136).
- Ruled out: another signed function: tryRecover, ecrecover and isValidSignatureNow appear in the contract source only in permit (ERC721WithPermit.sol); safeTransferFromWithPermit (ERC721Full.sol, line 220) only calls permit.
- Ruled out: a rated issue on the same contract: no gas amount is fixed in the code, and nothing here checks a signature another party already holds.
- Ruled out: another copy: 4 other addresses run the same code; this card covers this address only, whose state was read here (8 tokens minted, owned by accounts other than the collection owner).
- Ruled out: the activity figure: the dossier's use data shows no call in the 90 days to the block while the study's row lists 2 transactions; the card's claim does not depend on it, since permit stays callable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
