---
id: boichillclub-47b0f414-signed-shortcut-lost
format: 2
title: BoiChillClub NFT holders with real code lose the signed permit approval
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code, and that holder can still approve by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47b0f414d5298cfff5e043767d6715e2a5d92cc6'
  name: BoiChillClub
  code: verified
  code_url: https://etherscan.io/address/0x47b0f414d5298cfff5e043767d6715e2a5d92cc6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf389dfed23ed62f281ea6d033c4c9af91ef07872'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to approve with a direct approve call instead of a signed permit.
evidence_level: source
checks:
- id: permit
  source: '0x47b0f414d5298cfff5e043767d6715e2a5d92cc6'
  file: BoiChillClub.sol
  line: 1998
  has: function permit(address spender_, uint256 tokenId_, uint256 deadline_, bytes memory signature_) external
    override {
  says: permit is public and approves a spender from a signature
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x47b0f414d5298cfff5e043767d6715e2a5d92cc6'
  file: BoiChillClub.sol
  line: 2003
  has: (address recoveredAddress, ) = ECDSA.tryRecover(digest, signature_);
  says: the permit signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-check
  source: '0x47b0f414d5298cfff5e043767d6715e2a5d92cc6'
  file: BoiChillClub.sol
  lines:
  - 2004
  - 2006
  has: _isApprovedOrOwner(recoveredAddress, tokenId_)
  says: the recovered address must own or be approved for the token, then the approval is set
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x47b0f414d5298cfff5e043767d6715e2a5d92cc6'
  file: BoiChillClub.sol
  lines:
  - 981
  - 982
  has: _approve(msg.sender, account, id);
  says: approve sets the approval on a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-auth
  source: '0x47b0f414d5298cfff5e043767d6715e2a5d92cc6'
  file: BoiChillClub.sol
  lines:
  - 1426
  - 1436
  has: sstore(add(1, ownershipSlot), account)
  says: a direct approve from the owner or an approved operator sets the token's approval
  for:
  - action
  - evidence-2
  - what
- id: minted
  call: '0x47b0f414d5298cfff5e043767d6715e2a5d92cc6'
  fn: totalMinted()(uint256)
  is: 1
  says: one token is minted at the block
  for:
  - what
- id: owner-1
  call: '0x47b0f414d5298cfff5e043767d6715e2a5d92cc6'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xf389DFed23ed62F281ea6d033c4C9AF91EF07872'
  says: token 1 is held by the contract's owner
  for:
  - what
- id: price
  call: '0x47b0f414d5298cfff5e043767d6715e2a5d92cc6'
  fn: paymentAmount(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 50000000000000000
  says: the sale price in ETH is 0.05 per token, so buy is open
  for:
  - what
- id: cap
  source: '0x47b0f414d5298cfff5e043767d6715e2a5d92cc6'
  file: BoiChillClub.sol
  line: 2210
  has: uint256 public constant MAX_SUPLLY = 1000;
  says: at most 1,000 tokens can be minted
  for:
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x47b0f414d5298cfff5e043767d6715e2a5d92cc6'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: buy-pay
  source: '0x47b0f414d5298cfff5e043767d6715e2a5d92cc6'
  file: BoiChillClub.sol
  lines:
  - 2296
  - 2297
  has: SafeTransferLib.safeTransferETH(_recipient, total);
  says: buy forwards the price, not msg.value, to the sale recipient
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-47b0f414, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: BoiChillClub: only signature check is the ERC-721 permit recovering the token owner; holders keep
    approve. Moved to signed-shortcut-lost (PQ-19), INFORMATIONAL. Refuter agreed; card check asked to back the
    balance note, now backed by an ETH balance check.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: permit recovers via ECDSA.tryRecover only (BoiChillClub.sol:2003-2006, no ERC-1271) while approve (:981, _approve :1407-1436) stays direct, so PQ-19 fits; no other finding is filed for this address."
  claims: "cb3522ae85319768804653437b72b1fb59f447e1a37b55ac4b5ec2ad9afb2cc3"
related: []
---

## What happens

This NFT lets a token's owner or operator approve a spender by ECDSA-signed permit, or directly with approve. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation and approve still work. One of 1,000 tokens is minted, held by the owner; the sale is open.

## Evidence

- [permit](https://etherscan.io/address/0x47b0f414d5298cfff5e043767d6715e2a5d92cc6#code) recovers the signature with ECDSA and approves only if the signer owns or may manage the token.
- [approve](https://etherscan.io/address/0x47b0f414d5298cfff5e043767d6715e2a5d92cc6#code) gives the same approval on a direct call from the owner or its operator, with no signature.

## Reviewer notes

### Mechanism

permit (ERC721Permit, lines 1998-2006) builds an EIP-712 digest over spender, token id, the token's nonce and a deadline, recovers it with ECDSA.tryRecover (ecrecover at line 685, all gas forwarded), and requires the recovered address to be non-zero and the token's owner or approved (_isApprovedOrOwner); it then sets the token's approval. approve (line 981) sets the same approval when the owner or an approved operator calls it directly (_approve, lines 1407-1436); setApprovalForAll (line 999) also stays direct. Under EIP-8151 a holder whose account has real code recovers to nothing, so permit refuses it, while approve still works. The contract stores no signer key: the recovered address is compared with the token's owner. At the block one token is minted (token 1, held by the contract's owner), the sale is open at 0.05 ETH, and buy sends the price to the sale recipient (line 2297), keeping any excess ETH sent; the contract's ETH balance at the block is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's old root issue (a stored key to rotate before migrating): the code stores no signer; permit compares the recovered address with the token's owner, and the same approval is open by a direct approve call (line 981).
- Ruled out: an ERC-1271 path for a holder with real code: permit uses ECDSA.tryRecover only (lines 2003-2004).
- Ruled out: a gas amount fixed in the code: ecrecover is the Solidity builtin (line 685), which forwards all gas.
- Ruled out: a signature another party holds and acts on later: a permit takes effect at once and the holder can revoke the approval directly, so nothing is rechecked later.
- Ruled out: closed for good: the sale is open (price 0.05 ETH, 999 tokens left) and token 1 exists, so permit is reachable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
