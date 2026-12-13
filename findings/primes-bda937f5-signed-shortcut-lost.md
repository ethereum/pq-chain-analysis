---
id: primes-bda937f5-signed-shortcut-lost
format: 2
title: Primes holders whose accounts take real code lose relayed NFT transfers
status: confirmed
severity: INFORMATIONAL
justification: Only relayed calls stop for a holder that moves to real code; direct transfers and approvals keep
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbda937f5c5f4efb2261b6fcd25a71a1c350fdf20'
  name: Primes
  code: verified
  code_url: https://etherscan.io/address/0xbda937f5c5f4efb2261b6fcd25a71a1c350fdf20#code
  copies: 1
  admin: '0xadca2cccf35cbb27fd757f1c0329df767f8e38f0'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 21
impact: liveness
action: Tell holders to transfer and approve Primes by direct calls once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0xbda937f5c5f4efb2261b6fcd25a71a1c350fdf20'
  file: Primes.sol
  line: 1150
  has: signer == ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS);
  says: the relayed call counts only if ecrecover returns the named user
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xbda937f5c5f4efb2261b6fcd25a71a1c350fdf20'
  file: Primes.sol
  lines:
  - 1117
  - 1118
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check the contract calls itself with the user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0xbda937f5c5f4efb2261b6fcd25a71a1c350fdf20'
  file: Primes.sol
  line: 1161
  has: sender := and(mload(add(array, index)), 0xffffffffffffffffffffffffffffffffffffffff)
  says: when the contract calls itself, the actor is the appended user address
  for:
  - what
- id: override
  source: '0xbda937f5c5f4efb2261b6fcd25a71a1c350fdf20'
  file: Primes.sol
  line: 1208
  has: return ContextMixin.msgSender();
  says: _msgSender is the relayed user in a relayed call and the caller otherwise
  for:
  - action
  - evidence-2
  - what
- id: transfer
  source: '0xbda937f5c5f4efb2261b6fcd25a71a1c350fdf20'
  file: Primes.sol
  line: 680
  has: _isApprovedOrOwner(_msgSender(), tokenId),
  says: transferFrom checks the actor from _msgSender, so a direct call by the holder works
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: approve
  source: '0xbda937f5c5f4efb2261b6fcd25a71a1c350fdf20'
  file: Primes.sol
  line: 653
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll records the approval for the actor from _msgSender
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbda937f5c5f4efb2261b6fcd25a71a1c350fdf20'
  is: '0'
  says: the address holds no ETH at the block
  for:
  - notes
- id: self-nft
  call: '0xbda937f5c5f4efb2261b6fcd25a71a1c350fdf20'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbda937f5c5f4efb2261b6fcd25a71a1c350fdf20'
  is: '0'
  says: the contract holds none of its own tokens
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-bda937f5, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-19; Primes executeMetaTransaction is ECDSA only (line 1150); ERC721
    transfers and approvals stay open directly; live. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction ECDSA vs user (line 1150), ERC721 calls direct; relayed path live"
  claims: "785c7312eb029736c140d98503580f85da8e924734546f4cde9256f4b110f494"
related: []
---

## What happens

The Primes NFT runs a relayed call for a holder when the holder signs it with ECDSA, so a relayer can transfer or approve tokens for them. A holder whose account takes real code can no longer sign these calls; an EIP-7702 delegation keeps working, and direct calls stay open.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xbda937f5c5f4efb2261b6fcd25a71a1c350fdf20#code) requires ecrecover to return the named user, then calls the contract as that user.
- [transferFrom and setApprovalForAll](https://etherscan.io/address/0xbda937f5c5f4efb2261b6fcd25a71a1c350fdf20#code) take the caller as the actor, so the holder can also call them directly.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1096-1123) builds the EIP-712 hash of (nonce, userAddress, functionSignature), requires verify() (lines 1141-1151: userAddress nonzero and equal to ecrecover of that hash), increments the user's nonce, and calls address(this) with functionSignature followed by userAddress. ContextMixin.msgSender (lines 1155-1168) reads the appended address when msg.sender is the contract itself, and ERC721Tradable overrides _msgSender with it (line 1208). ERC721 approve, setApprovalForAll, transferFrom and safeTransferFrom (lines 626-712) and onlyOwner use _msgSender, so a relayed call acts for the user there. Primes' own functions (mint, breed, list, unlist) read msg.sender (lines 2363, 2386, 2406), so a relayed call does not act for the user in them. The path has no pause, phase or owner switch: its only guards are the nonzero user, the signature and the nonce, so it is live at the block. Under EIP-8151 ecrecover returns nothing for a user whose account has real code, verify() fails, and only the relayed path closes; the same functions stay open to the holder's own call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: verify() (lines 1141-1151) has none.
- Ruled out: a gas amount fixed in the code: ecrecover is called as the Solidity builtin with all remaining gas (line 1150), so the change breaks nothing with nobody migrating.
- Ruled out: a proxy or copies: the dossier lists no proxy, no copies and no dependents; this address runs the verified code itself and was called in 21 transactions in the 90 days to the block.
- Ruled out: funds held in escrow: the address holds 0 ETH at the block and 0 of its own tokens (balanceOf of itself is 0).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
