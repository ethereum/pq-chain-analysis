---
id: chainlinkneowizerc721-c5990790-signed-shortcut-lost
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
  address: '0xc5990790f28aec6c5bda469cf7052b996c36ba7f'
  name: ChainLinkNeowizERC721
  code: verified
  code_url: https://etherscan.io/address/0xc5990790f28aec6c5bda469cf7052b996c36ba7f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9884e465c3cd41575d6a8c06676b37b189e3dcd3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 200
impact: liveness
action: Tell holders their permit stops working once their account takes real code, unless it answers ERC-1271;
  approve still works.
evidence_level: source
checks:
- id: permit-fn
  selector: '0xc5990790f28aec6c5bda469cf7052b996c36ba7f'
  fn: permit(address,uint256,uint256,bytes)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xc5990790f28aec6c5bda469cf7052b996c36ba7f'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: permit-body
  source: '0xc5990790f28aec6c5bda469cf7052b996c36ba7f'
  file: contracts/erc721-permits/ERC721WithPermit.sol
  line: 83
  has: function permit(address spender, uint256 tokenId, uint256 deadline, bytes memory signature) public
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0xc5990790f28aec6c5bda469cf7052b996c36ba7f'
  file: contracts/erc721-permits/ERC721WithPermit.sol
  line: 94
  has: ECDSA.tryRecover(digest, signature)
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc5990790f28aec6c5bda469cf7052b996c36ba7f'
  file: contracts/erc721-permits/ERC721WithPermit.sol
  line: 98
  has: _isApprovedOrOwner(recoveredAddress, tokenId)
  says: the recovered address must be the token owner or an approved account
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0xc5990790f28aec6c5bda469cf7052b996c36ba7f'
  file: contracts/erc721-permits/ERC721WithPermit.sol
  line: 100
  has: SignatureChecker.isValidSignatureNow(ownerOf(tokenId), digest, signature)
  says: if the recovered address does not match, the owner's account is asked through the signature checker
  for:
  - action
  - evidence-1
  - what
- id: staticcall
  source: '0xc5990790f28aec6c5bda469cf7052b996c36ba7f'
  file: contracts/libs/@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol
  line: 35
  has: signer.staticcall(
  says: the checker asks the owner's account for isValidSignature
  for:
  - what
- id: approve-body
  source: '0xc5990790f28aec6c5bda469cf7052b996c36ba7f'
  file: contracts/libs/@openzeppelin/contracts/token/ERC721/ERC721.sol
  line: 117
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve is a direct call of the owner or an approved operator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0xc5990790f28aec6c5bda469cf7052b996c36ba7f'
  fn: name()(string)
  is: Early Retired Cats Club
  says: the collection's name is Early Retired Cats Club
  for:
  - what
- id: supply
  call: '0xc5990790f28aec6c5bda469cf7052b996c36ba7f'
  fn: totalSupply()(uint256)
  is: '1930'
  says: 1,930 tokens exist at this address
  for:
  - what
- id: forwarder
  call: '0xc5990790f28aec6c5bda469cf7052b996c36ba7f'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: true
  says: the trusted forwarder is the zero address
  for:
  - notes
- id: payment
  call: '0xc5990790f28aec6c5bda469cf7052b996c36ba7f'
  fn: payment()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: mints are paid in ETH, not a permit token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c5990790, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Early Retired Cats Club NFT (verified): the only signature check is NFT permit (OZ 4.7.1 SignatureChecker:
    ECDSA first, ERC-1271 for the owner); direct approve and transferFrom stay open; operator and forwarder are
    compared only with the caller. Moved from rotate-signer-before-migrating to signed-shortcut-lost (PQ-19), INFORMATIONAL,
    confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.tryRecover (ERC721WithPermit.sol:94), falls back to ERC-1271 on ownerOf only (line 100); approve stays direct for owner/operator (ERC721.sol:117); all node checks ok"
  claims: "089fbc9752a01bfc4c0ff933a799459a46cb2a5d1f821339373d677f8d14f4a1"
related: []
---

## What happens

Early Retired Cats Club lets a token's owner or operator sign a permit that approves a spender; a direct approve works too. Once an account takes real code, its signature stops recovering: an owner's account must then answer ERC-1271; an operator's is refused. A 7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc5990790f28aec6c5bda469cf7052b996c36ba7f#code) recovers the signer with ECDSA and accepts the owner or an approved operator; else it asks the owner's account.
- [approve](https://etherscan.io/address/0xc5990790f28aec6c5bda469cf7052b996c36ba7f#code) lets the owner or an approved operator approve a spender directly, with no signature.

## Reviewer notes

### Mechanism

permit (ERC721WithPermit.sol, line 83) builds the EIP-712 digest and recovers the signer with ECDSA.tryRecover (line 94). It passes if the recovered address is the token owner, an operator approved for all, or the token's approved address (line 98, through _isApprovedOrOwner, ERC721.sol lines 232-235). Otherwise it calls SignatureChecker.isValidSignatureNow on ownerOf(tokenId) (line 100): OpenZeppelin 4.7.1's checker recovers again with ECDSA (SignatureChecker.sol, line 30), then makes a staticcall to isValidSignature on the owner (line 35). Under EIP-8151 an account with real code recovers to no address, so an owner that moves to real code passes only if its new code answers isValidSignature for that digest; an operator's or approved address's signature is never asked of that account, so it is refused. approve (ERC721.sol, lines 112-122) lets the owner or an operator for all approve with no signature. The recovery is the Solidity ecrecover builtin with all gas forwarded; no fixed gas amount is involved.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old root issue (a stored signer that must be rotated): the operator and the trusted forwarder are access-control addresses compared with the caller, never with a recovered signature; the only recovery in the contract's own source is permit (ERC721WithPermit.sol, lines 94 and 100). The trusted forwarder is the zero address at the block (isTrustedForwarder(0x0) returns true).
- Ruled out: an ERC-1271 path that voids the notice: permit asks the owner's account through ERC-1271 after ECDSA fails, so an owner whose new code answers it keeps the signed way; an operator or approved address is never asked.
- Ruled out: publicMintWithPermit and privateMintWithPermit: they call permit on the payment token, whose own code checks that signature; payment() is the zero address (mint paid in ETH) at the block, so that permit has no token here.
- Ruled out: a single-token approved address can sign a permit today but cannot call approve directly (ERC721.sol, line 117); it can still use transferFrom. Not stated on the card.
- Ruled out: an unused address: totalSupply() is 1,930 at the block, and the dossier lists 200 calls in the 90 days to the block.
- Ruled out: a rated issue on the same contract: no gas amount is fixed in the code, and nothing here checks a signature another party already holds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
