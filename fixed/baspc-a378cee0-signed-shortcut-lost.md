---
id: baspc-a378cee0-signed-shortcut-lost
format: 2
title: Signed approvals stop working for BASPC holders whose accounts have real code
status: confirmed
severity: INFORMATIONAL
justification: Signed approvals stop working once an account has real code; approve and setApprovalForAll still
  work, so nothing locks.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa378cee07b50e1fa8bcbb7164b07d5cb240015f5'
  name: BASPC
  code: verified
  code_url: https://etherscan.io/address/0xa378cee07b50e1fa8bcbb7164b07d5cb240015f5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve or setApprovalForAll directly before moving to real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0xa378cee07b50e1fa8bcbb7164b07d5cb240015f5'
  file: SolmateERC721.sol
  line: 264
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer of the approval with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xa378cee07b50e1fa8bcbb7164b07d5cb240015f5'
  file: SolmateERC721.sol
  lines:
  - 268
  - 272
  has: recoveredAddress == owner || isApprovedForAll[owner][recoveredAddress]
  says: permit requires the token owner or an address the owner approved for all
  for:
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0xa378cee07b50e1fa8bcbb7164b07d5cb240015f5'
  file: SolmateERC721.sol
  line: 275
  has: getApproved[tokenId] = spender;
  says: permit sets the spender as approved for the token
  for:
  - what
- id: permitall-ecdsa
  source: '0xa378cee07b50e1fa8bcbb7164b07d5cb240015f5'
  file: SolmateERC721.sol
  line: 309
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permitAll recovers the signer of the approval with ecrecover
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permitall-owner
  source: '0xa378cee07b50e1fa8bcbb7164b07d5cb240015f5'
  file: SolmateERC721.sol
  lines:
  - 311
  - 315
  has: (recoveredAddress != address(0) && recoveredAddress == owner) || isApprovedForAll[owner][recoveredAddress]
  says: permitAll requires the named owner or an address approved for all by that owner
  for:
  - evidence-2
  - justification
  - what
- id: permitall-set
  source: '0xa378cee07b50e1fa8bcbb7164b07d5cb240015f5'
  file: SolmateERC721.sol
  line: 318
  has: isApprovedForAll[owner][operator] = true;
  says: permitAll sets the operator as approved for all of the owner
  for:
  - evidence-2
  - what
- id: approve-source
  source: '0xa378cee07b50e1fa8bcbb7164b07d5cb240015f5'
  file: SolmateERC721.sol
  lines:
  - 137
  - 148
  has: function approve(address spender, uint256 tokenId) public virtual { address owner = ownerOf[tokenId]; require(
    msg.sender == owner || isApprovedForAll[owner][msg.sender], "NOT_APPROVED" ); getApproved[tokenId] = spender;
  says: approve lets the token owner set the approval directly, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setapproval-source
  source: '0xa378cee07b50e1fa8bcbb7164b07d5cb240015f5'
  file: SolmateERC721.sol
  lines:
  - 150
  - 154
  has: function setApprovalForAll(address operator, bool approved) public virtual { isApprovedForAll[msg.sender][operator]
    = approved;
  says: setApprovalForAll sets an operator for the caller directly, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: approve-direct
  call: '0xa378cee07b50e1fa8bcbb7164b07d5cb240015f5'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x11230b6ddFD9377Ab40f22c8e3d86F967cFB8A0c'
  is: 0x
  says: the current token owner can set an approval by direct call at the block
  for:
  - evidence-3
  - what
- id: approveall-direct
  call: '0xa378cee07b50e1fa8bcbb7164b07d5cb240015f5'
  data: '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x11230b6ddFD9377Ab40f22c8e3d86F967cFB8A0c'
  is: 0x
  says: the current token owner can approve an operator for all by direct call at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0xa378cee07b50e1fa8bcbb7164b07d5cb240015f5'
  fn: totalSupply()(uint256)
  is: 52
  says: the collection has 52 tokens minted at the block
  for:
  - notes
- id: holder
  call: '0xa378cee07b50e1fa8bcbb7164b07d5cb240015f5'
  fn: ownerOf(uint256)(address)
  args:
  - 0
  is: '0x11230b6ddFD9377Ab40f22c8e3d86F967cFB8A0c'
  says: token 0 is owned by a nonzero address at the block
  for:
  - notes
- id: no-proxy
  storage: '0xa378cee07b50e1fa8bcbb7164b07d5cb240015f5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: typehash
  call: '0xa378cee07b50e1fa8bcbb7164b07d5cb240015f5'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x49ecf333e5b8c95c40fdafc95c1ad136e8914a8fb55e9dc8bb01eaa83a2df9ad'
  says: the runtime permit type hash equals keccak of the source string
  for:
  - notes
- id: typehashall
  call: '0xa378cee07b50e1fa8bcbb7164b07d5cb240015f5'
  fn: PERMIT_ALL_TYPEHASH()(bytes32)
  is: '0xdaab21af31ece73a508939fedd476a5ee5129a5ed4bb091f3236ffb45394df62'
  says: the runtime permit-all type hash equals keccak of the source string
  for:
  - notes
- id: runtime-permit
  selector: '0xa378cee07b50e1fa8bcbb7164b07d5cb240015f5'
  fn: permit(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed runtime code exposes the permit function
  for:
  - notes
- id: runtime-permitall
  selector: '0xa378cee07b50e1fa8bcbb7164b07d5cb240015f5'
  fn: permitAll(address,address,uint256,uint8,bytes32,bytes32)
  says: the deployed runtime code exposes the permitAll function
  for:
  - notes
- id: runtime-approve
  selector: '0xa378cee07b50e1fa8bcbb7164b07d5cb240015f5'
  fn: approve(address,uint256)
  says: the deployed runtime code exposes the approve function
  for:
  - notes
- id: runtime-approveall
  selector: '0xa378cee07b50e1fa8bcbb7164b07d5cb240015f5'
  fn: setApprovalForAll(address,bool)
  says: the deployed runtime code exposes the setApprovalForAll function
  for:
  - notes
- id: no-erc1271
  bytecode: '0xa378cee07b50e1fa8bcbb7164b07d5cb240015f5'
  has: 1626ba7e
  absent: true
  says: the deployed code has no ERC-1271 signature-check selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-a378cee0, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This address runs BASPC, an ERC-721 collection with 52 tokens minted, whose permit and permitAll
    approve spenders by ECDSA signature: each recovers the signer with ecrecover and requires the owner or an approved
    operator, with no ERC-1271 selector in the runtime code. approve and setApprovalForAll set the same approvals
    by direct call, and owner calls to both succeed at the block. A holder whose account takes real code loses the
    signed approvals; an EIP-7702 delegation still recovers. Migration notice, PQ-19, INFORMATIONAL (the study''s
    LOW is replaced). The fix is a notice: use approve or setApprovalForAll directly once the account takes real
    code. The refuter agreed without objection.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and checks settle it: permit and permitAll recover with ecrecover and require the owner or operator with no ERC-1271 path; approve and setApprovalForAll succeed directly at the block."
  claims: "444fabf6d07f6b06fdeb0f547f07b9a73a81e969366cc40d46227a785b504f27"
related: []
---

## What happens

This NFT collection's permit and permitAll approve spenders by ECDSA signature. Each recovers the signer with ecrecover and requires the owner or an operator approved for all. Once an account has real code, the signed approvals fail; approve and setApprovalForAll still work directly.

## Evidence

- [permit](https://etherscan.io/address/0xa378cee07b50e1fa8bcbb7164b07d5cb240015f5#code) recovers the signer with ecrecover and requires the token owner or an approved operator.
- [permitAll](https://etherscan.io/address/0xa378cee07b50e1fa8bcbb7164b07d5cb240015f5#code) does the same for the owner named in the call and sets approval for all.
- [approve](https://etherscan.io/address/0xa378cee07b50e1fa8bcbb7164b07d5cb240015f5#code) and setApprovalForAll set the same approvals by direct call without a signature.

## Reviewer notes

### Mechanism

SolmateERC721.sol permit (lines 233-278) builds an EIP-712 digest from PERMIT_TYPEHASH, spender, tokenId, nonces[tokenId]++ and deadline, recovers the signer with ecrecover, requires the recovered address to be non-zero and either ownerOf[tokenId] or isApprovedForAll[owner][recoveredAddress], then sets getApproved[tokenId] = spender. permitAll (lines 280-321) does the same for a named owner, noncesForAll[owner]++, and sets isApprovedForAll[owner][operator] = true. Under EIP-8151 ecrecover returns nothing for an account with real code, so the recovered address is zero and both requirements fail; an EIP-7702 delegation still recovers. approve (lines 137-148) and setApprovalForAll (lines 150-154) set the same approvals directly from msg.sender without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The address is in use, not a retired or unused copy: totalSupply is 52 and ownerOf(0) is a nonzero address at the block (checks supply, holder).
- Ruled out: The signed path is not the only way to approve: approve and setApprovalForAll set the same approvals by direct call, and eth_call from the owner of token 0 succeeds at the block (checks approve-source, setapproval-source, approve-direct, approveall-direct).
- Ruled out: No ERC-1271 path exists: the verified source calls ecrecover in permit and permitAll only and the runtime code has no ERC-1271 selector (checks no-erc1271, permit-ecdsa, permitall-ecdsa).
- Ruled out: The runtime code matches the verified source: the deployed selectors are the source functions and the runtime type hashes equal keccak of the source strings (checks runtime-permit, runtime-permitall, runtime-approve, runtime-approveall, typehash, typehashall).
- Ruled out: This is not a proxy and cannot be upgraded: the EIP-1967 implementation slot is zero (check no-proxy).
- Ruled out: Nothing breaks with nobody migrating: the code forwards gas to ecrecover with no fixed cap, so this is a migration notice rather than a gas finding; the dossier has no replay of this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
