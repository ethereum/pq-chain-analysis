---
id: tjtcheetahs-4044c910-signed-shortcut-lost
format: 2
title: TJTCheetahs holders with real code lose relayed signed NFT actions
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move to real code lose the relayed path; they keep calling the NFT directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4044c910abf8e19b90418275e787cce902abce3d'
  name: TJTCheetahs
  code: verified
  code_url: https://etherscan.io/address/0x4044c910abf8e19b90418275e787cce902abce3d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x208596c47d3f2b2b0f0dd05ba0cc6bc0585199ca'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders to call the NFT contract directly, not through signed relayed calls, once their accounts take
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x4044c910abf8e19b90418275e787cce902abce3d'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 100
  has: signer ==
  says: verify accepts a signature only when ecrecover returns the named user
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x4044c910abf8e19b90418275e787cce902abce3d'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 47
  - 64
  has: address(this).call(
  says: after the check, the signed call runs on the contract with the user's address appended
  for:
  - evidence-1
  - what
- id: nopause
  source: '0x4044c910abf8e19b90418275e787cce902abce3d'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 34
  - 40
  has: public payable returns (bytes memory)
  says: executeMetaTransaction carries no pause modifier
  for:
  - what
- id: direct-sender
  source: '0x4044c910abf8e19b90418275e787cce902abce3d'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 7
  - 18
  has: sender = payable(msg.sender);
  says: a direct caller is taken as msg.sender, with no signature
  for:
  - action
  - evidence-2
  - justification
- id: direct-transfer
  source: '0x4044c910abf8e19b90418275e787cce902abce3d'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom lets the owner or an approved caller move a token directly
  for:
  - action
  - justification
- id: direct-approve
  source: '0x4044c910abf8e19b90418275e787cce902abce3d'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 137
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll acts for the direct caller
  for:
  - action
  - evidence-2
- id: supply
  call: '0x4044c910abf8e19b90418275e787cce902abce3d'
  fn: totalSupply()(uint256)
  is: '699'
  says: 699 NFTs exist at the block
  for:
  - whose
- id: holder-bal
  call: '0x4044c910abf8e19b90418275e787cce902abce3d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xab042462343f62eb2fde18037576def73501a027'
  is: '3'
  says: a user account holds three of the NFTs
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4044c910abf8e19b90418275e787cce902abce3d'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
- id: last-tx
  tx: '0x37f845e2e7b9dcd197cb3fcbabac836b4a94a04761f80e3d3c2e66a6e90dc395'
  to: '0x4044c910abf8e19b90418275e787cce902abce3d'
  ok: true
  says: a holder called the contract directly (setApprovalForAll) at block 26,179,417, the last call in the 90 days
    to the block
  for:
  - evidence-2
  - what
- id: last-log
  logs: '0x4044c910abf8e19b90418275e787cce902abce3d'
  topic: '0x17307eab39ab6107e8899845ad3d59bd9653f200f220920489ca2b5937696c31'
  from: 26179417
  to: 26179417
  count: 1
  says: that transaction emitted ApprovalForAll from the holder
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4044c910, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit or relayed call with no ERC-1271 path, direct approve
    or call open; the refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "208dcf39b27e2108b39cd4cba58a900995412a498eb288b9b3b23e53a657d95a"
related: []
---

## What happens

This NFT collection relays any call a holder signs with ECDSA, such as a transfer, and runs it as that holder. A holder whose account takes real code fails that check; an EIP-7702 delegation keeps working. The relayed path has no pause and stays open; the latest use read is a direct approval.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x4044c910abf8e19b90418275e787cce902abce3d#code) runs a call only if ecrecover returns the named user.
- A holder's [direct approval](https://etherscan.io/tx/0x37f845e2e7b9dcd197cb3fcbabac836b4a94a04761f80e3d3c2e66a6e90dc395) uses no signature check.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 34-68) builds the EIP-712 hash of (nonce, userAddress, functionSignature), requires verify() to return true, bumps the nonce, then calls address(this) with functionSignature plus userAddress appended. verify (lines 90-106) requires signer != 0 and signer == ecrecover(...); no ERC-1271 branch. _msgSender (ERC721Tradable line 65) uses ContextMixin.msgSender, which takes the appended address only when msg.sender is the contract itself, otherwise msg.sender (ContentMixin line 18). So transferFrom, safeTransferFrom, approve and setApprovalForAll work by a direct call from the holder. Under EIP-8151 ecrecover returns nothing for an account with real code, verify fails and the relayed call reverts; the direct calls are unchanged.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify (lines 90-106) compares only with ecrecover.
- Ruled out: a pause on the relayed path: executeMetaTransaction has no whenNotPaused modifier; paused() is false at the block anyway.
- Ruled out: the sale: currentSaleMode is 4, so buy reverts and the sale is closed; that path takes no signature and is not part of this card.
- Ruled out: holdings: the contract holds 0 ETH at the block; owner withdrawTo pays by transfer to the owner, an EOA with nonce 173, not a signature path.
- Ruled out: a gas fault: the call to ecrecover in verify forwards all gas (compiler-generated staticcall), so nothing fails with nobody migrating; no replays are listed.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
