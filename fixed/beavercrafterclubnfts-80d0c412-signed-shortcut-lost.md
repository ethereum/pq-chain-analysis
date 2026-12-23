---
id: beavercrafterclubnfts-80d0c412-signed-shortcut-lost
format: 2
title: BeaverCrafterClub NFT holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only relayed calls stop for a holder whose account takes real code; direct transfers and approvals
  keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80d0c412a2d8e5c73f1fdea88926ebb97bfef525'
  name: BeaverCrafterClubNFTs
  code: verified
  code_url: https://etherscan.io/address/0x80d0c412a2d8e5c73f1fdea88926ebb97bfef525#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6c75fcfca4abeae121f15e809bafa930c84d6604'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to send transfers and approvals directly once their accounts take real code; relayed calls
  then fail.
evidence_level: source
checks:
- id: ecdsa
  source: '0x80d0c412a2d8e5c73f1fdea88926ebb97bfef525'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 72
  has: return signer == ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS);
  says: the named user must equal the address ecrecover returns; no other scheme is tried
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x80d0c412a2d8e5c73f1fdea88926ebb97bfef525'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 39
  - 47
  has: address(this).call(abi.encodePacked(functionSignature, userAddress))
  says: after the signature check the contract calls itself with the user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x80d0c412a2d8e5c73f1fdea88926ebb97bfef525'
  file: contracts/ERC721Tradable.sol
  lines:
  - 59
  - 61
  has: return ContextMixin.msgSender();
  says: the contract treats the appended address as the caller of the relayed function
  for:
  - what
- id: transfer
  source: '0x80d0c412a2d8e5c73f1fdea88926ebb97bfef525'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom acts for the direct caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approveall
  source: '0x80d0c412a2d8e5c73f1fdea88926ebb97bfef525'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 138
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll acts for the direct caller without a signature
  for:
  - action
  - evidence-2
  - what
- id: supply
  call: '0x80d0c412a2d8e5c73f1fdea88926ebb97bfef525'
  fn: totalSupply()(uint256)
  is: '553'
  says: 553 tokens exist at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x80d0c412a2d8e5c73f1fdea88926ebb97bfef525'
  is: '1000000000000000'
  says: the contract holds 0.001 ETH
  for:
  - whose
- id: recovereth
  source: '0x80d0c412a2d8e5c73f1fdea88926ebb97bfef525'
  file: contracts/BCCNFTs.sol
  line: 183
  has: function recoverETH(address payable to, uint256 amountToRecover) external onlyOwner
  says: only the owner can take the ETH it holds
  for:
  - whose
- id: owner
  call: '0x80d0c412a2d8e5c73f1fdea88926ebb97bfef525'
  fn: owner()(address)
  is: '0x6c75fcfca4abeae121f15e809bafa930c84d6604'
  says: the owner is set to a live account
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-80d0c412, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BeaverCrafterClub NFTs: executeMetaTransaction runs a call for the user named in it when ecrecover
    returns that user, with no ERC-1271 path; transfers and approvals by a direct call stay open. A migration notice
    (PQ-19, INFORMATIONAL, was LOW). Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: verify() only ecrecovers the named user (NativeMetaTransaction.sol:72), no ERC-1271 branch; transferFrom and setApprovalForAll act for the direct caller; node confirms 553 tokens and live owner"
  claims: "8abe19f4617d138592de69e05296923f0b78a73279cf90bac12413d7457e26a9"
related: []
---

## What happens

This NFT contract runs any of its functions for a user on a relayer's call when the user signs it with ECDSA. A holder whose account takes real code can no longer sign; an EIP-7702 delegation keeps working, and direct calls still do. 553 of its tokens exist at the block.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x80d0c412a2d8e5c73f1fdea88926ebb97bfef525#code) requires the user named in the call to equal the address ecrecover returns.
- [transferFrom and setApprovalForAll](https://etherscan.io/address/0x80d0c412a2d8e5c73f1fdea88926ebb97bfef525#code) act for the direct caller with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 26-51) builds a MetaTransaction with the user's nonce, requires verify(), which compares the named user with ecrecover of the EIP-712 hash (line 72), then calls this contract with the user's address appended. ContextMixin.msgSender (lines 6-18) reads that appended address when the caller is the contract itself, and ERC721Tradable._msgSender uses it, so every function (transfers, approvals, mints, owner functions) can be relayed. The same functions take a direct call: ERC721 transferFrom (line 158) and setApprovalForAll (lines 135-139) use the direct caller. There is no ERC-1271 branch. The owner is an EOA with 52 transactions at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: verify() has only ecrecover (line 72).
- Ruled out: a lock: every relayed function is also callable directly, so nothing is locked.
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover in Solidity, which forwards all gas.
- Ruled out: a closed path: the relay has no pause or switch; it is open at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
