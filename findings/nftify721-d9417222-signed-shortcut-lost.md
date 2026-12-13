---
id: nftify721-d9417222-signed-shortcut-lost
format: 2
title: NFT holders whose accounts take real code lose signed approvals
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval stops for holders with real code; the direct approval still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd941722277be82ab0e5ec9f786ece6c65884500e'
  name: NFTify721
  code: verified
  code_url: https://etherscan.io/address/0xd941722277be82ab0e5ec9f786ece6c65884500e#code
  copies: 77
  family: 9851383ea9defb8ea38491383ca1d029
  upgradeable: 'no'
  admin: '0xdfed452e3d8893f68f93b7745b8c2f7748464281'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve operators with setApprovalForAll from the holder's own account once it takes real code.
evidence_level: source
checks:
- id: permit-ok
  call: '0xd941722277be82ab0e5ec9f786ece6c65884500e'
  from: '0x0000000000000000000000000000000000000123'
  data: '0x48613c280000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001b1700cd36554361d332216400a20dd077128a2f98154e59c4a277fc3449b722576c742555570e3cf5f8d46e8052b0d79fd5d5e753ea6c9eb9b3e5111724888ae9'
  is: 0x
  says: a permit signed by the holder's own key for its own address is accepted
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xd941722277be82ab0e5ec9f786ece6c65884500e'
  from: '0x0000000000000000000000000000000000000123'
  data: '0x48613c280000000000000000000000000000000000000000000000000000000000000456000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001b1700cd36554361d332216400a20dd077128a2f98154e59c4a277fc3449b722576c742555570e3cf5f8d46e8052b0d79fd5d5e753ea6c9eb9b3e5111724888ae9'
  reverts_with: 'ERC721WithPermit: invalid permit signature'
  says: the recovered signer must equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: revert-str
  bytecode: '0xd941722277be82ab0e5ec9f786ece6c65884500e'
  has: 455243373231576974685065726d69743a20696e76616c6964207065726d6974
  says: the code holds the permit's invalid-signature revert text
  for:
  - evidence-1
- id: direct-ok
  call: '0xd941722277be82ab0e5ec9f786ece6c65884500e'
  from: '0x0000000000000000000000000000000000000456'
  data: '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: setApprovalForAll by a direct call succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0xd941722277be82ab0e5ec9f786ece6c65884500e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer with code through ERC-1271
  for:
  - justification
  - what
- id: supply
  call: '0xd941722277be82ab0e5ec9f786ece6c65884500e'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists at the block
  for:
  - what
- id: mint-guard
  bytecode: '0xd941722277be82ab0e5ec9f786ece6c65884500e'
  has: 4e46546966793732313a206f6e6c79206f776e6572206f7220636f6e74726f6c
  says: minting is limited to the owner or the controller
  for:
  - what
- id: owner
  call: '0xd941722277be82ab0e5ec9f786ece6c65884500e'
  fn: owner()(address)
  is: '0xdfed452e3d8893f68f93b7745b8c2f7748464281'
  says: the owner that can mint
  for:
  - what
- id: src-name
  source: '0xd941722277be82ab0e5ec9f786ece6c65884500e'
  file: NFTify721.sol
  line: 1870
  has: contract NFTify721 is
  says: the verified source names the contract NFTify721
  for:
  - name
- id: src-permit
  source: '0xd941722277be82ab0e5ec9f786ece6c65884500e'
  file: NFTify721.sol
  lines:
  - 1471
  - 1476
  has: recoveredAddress == owner
  says: permit recovers the signer with ECDSA.tryRecover and requires it to equal the owner, with no ERC-1271 branch
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d9417222, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: the header says ''Code: verified'' but the dossier reads this address as unverified with
    no source; it should say bytecode and link the bytecode page (the card was edited after this answer)'
- who: reader-83, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFTify721: permit (ERC721Permit, NFTify721.sol 1456-1481) uses ECDSA.tryRecover and requires
    the owner, with no ERC-1271 branch (SignatureChecker is declared but never called); setApprovalForAll works
    directly. Re-rated LOW to INFORMATIONAL PQ-19; stays a candidate on its open activity question. Refuter objected
    that the header says verified while the dossier read no source; rejected: verify_card finds the source verified
    on Sourcify or Blockscout at review time, so the header stands. Corrections: added the name NFTify721 with a
    source check (the tool reads it, the card had it empty), a source check of permit''s lines, evidence level source,
    and the notes no longer call the code unverified.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks and header facts hold, including the name now backed by the verified source line and permit's tryRecover lines; the permit simulations agree; no ERC-1271 branch. Candidate with open activity and holdings questions; INFORMATIONAL PQ-19 fits."
  claims: "542bce7a187fd9ad592c74daedc376b9aa36937effb274c3b017523f7bd94b90"
related: []
---

## What happens

This NFT contract lets a holder approve an operator for all its tokens by an ECDSA permit or by a direct call. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps working. No token is minted at the block; the owner or controller can mint.

## Evidence

- [permit](https://etherscan.io/address/0xd941722277be82ab0e5ec9f786ece6c65884500e#code) accepts a holder's signature and rejects another signer's with "invalid permit signature".
- [setApprovalForAll](https://etherscan.io/address/0xd941722277be82ab0e5ec9f786ece6c65884500e#code) gives the same approval by a direct call without a signature.

## Reviewer notes

### Mechanism

Verified source (NFTify721.sol); permit is ERC721Permit lines 1456-1481, which uses ECDSA.tryRecover only (SignatureChecker is declared in the file but never called). permit(owner,spender,deadline,v,r,s) (selector 0x48613c28) checks the deadline, builds an EIP-712 digest with typehash Permit(address owner,address spender,uint256 nonce,uint256 deadline) and the owner's nonce, recovers the signer through the precompile with all remaining gas, requires it to equal the owner argument, increments the nonce and calls the same internal approval-for-all routine (0x1fa4) that setApprovalForAll uses. A permit signed by key 1 for its own address passes in an eth_call; the same signature with another owner reverts. setApprovalForAll by a direct call passes. totalSupply is 0 at the block; mint is gated by owner or controller.

### Checks

- Header facts: this address alone, at block 26,438,999; 77 addresses run this code.
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards GAS (all remaining gas).
- Ruled out: a signature held by another party and checked later: the permit only sets an approval the holder can also set or revoke directly.
- Ruled out: upgradeability: the address is not a proxy; 76 other addresses run this code and are not judged here.

### Questions

- The row lists 9 transactions in 90 days to 2026-10-23 while the dossier's use read lists none; which is right was not settled, so the card states no activity.
- Tokens other than priced ones were not listed (no transfer table available); the card makes no claim about holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
