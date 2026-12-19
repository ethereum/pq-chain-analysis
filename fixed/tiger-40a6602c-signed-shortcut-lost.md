---
id: tiger-40a6602c-signed-shortcut-lost
format: 2
title: Tiger NFT holders whose accounts take real code lose relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path stops for a holder with real code; direct transfers stay open and nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x40a6602cbf4a517e03f4b906232b892c5e55cd57'
  name: Tiger
  code: verified
  code_url: https://etherscan.io/address/0x40a6602cbf4a517e03f4b906232b892c5e55cd57#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe0eb38919fad2a979b8c946c1c8f032f689b288b'
value:
  usd: 289
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to transfer and approve by direct call; relayed meta-transactions
  stop for them.
evidence_level: source
checks:
- id: relay
  source: '0x40a6602cbf4a517e03f4b906232b892c5e55cd57'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 47
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires the signature to verify for the named user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x40a6602cbf4a517e03f4b906232b892c5e55cd57'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 99
  has: ecrecover(
  says: verify compares the named user with the ECDSA-recovered address
  for:
  - evidence-1
  - justification
  - what
- id: relaycall
  source: '0x40a6602cbf4a517e03f4b906232b892c5e55cd57'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relayed call runs on the contract itself with the user's address appended
  for:
  - what
- id: ctx
  source: '0x40a6602cbf4a517e03f4b906232b892c5e55cd57'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: msg.sender == address(this)
  says: the sender is the appended user only for a relayed self-call, otherwise msg.sender
  for:
  - evidence-2
  - what
- id: msgsender
  source: '0x40a6602cbf4a517e03f4b906232b892c5e55cd57'
  file: contracts/ERC721Tradable.sol
  line: 55
  has: return ContextMixin.msgSender();
  says: the token uses the meta-transaction sender as its _msgSender
  for:
  - evidence-2
- id: transfer
  source: '0x40a6602cbf4a517e03f4b906232b892c5e55cd57'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom checks _msgSender, so the owner may call it directly or through the relay
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x40a6602cbf4a517e03f4b906232b892c5e55cd57'
  file: contracts/Tiger.sol
  line: 167
  has: function withdraw() external onlyOwner
  says: the ETH the contract holds is sale proceeds that only the owner withdraws
  for:
  - whose
- id: sale
  call: '0x40a6602cbf4a517e03f4b906232b892c5e55cd57'
  fn: saleIsActive()(bool)
  is: true
  says: the public sale is active at the block
  for:
  - notes
- id: supply
  call: '0x40a6602cbf4a517e03f4b906232b892c5e55cd57'
  fn: totalSupply()(uint256)
  is: 148
  says: 148 tokens exist at the block
  for:
  - notes
- id: owner
  call: '0x40a6602cbf4a517e03f4b906232b892c5e55cd57'
  fn: owner()(address)
  is: '0xe0eb38919fad2a979b8c946c1c8f032f689b288b'
  says: the owner at the block
  for:
  - notes
- id: owner-code
  code: '0xe0eb38919fad2a979b8c946c1c8f032f689b288b'
  is: contract
  says: the owner is an account with code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-40a6602c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Tiger NFT''s relayed meta-transaction accepts only an ECDSA signature from the named user;
    approve, setApprovalForAll and transferFrom stay open by direct call: INFORMATIONAL under PQ-19 (was LOW); whose
    operator (sale proceeds). Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify() requires ecrecover == user (NativeMetaTransaction.sol:47,99) and _msgSender falls back to msg.sender (ContentMixin.sol:11), so direct transfers stay; node reads match"
  claims: "a165a2ab8a3ec3cf0b653ce430d6605570be6626d2a871d992d71a948f3a5bd4"
related: []
---

## What happens

Tiger, an NFT collection, lets a holder transfer or approve tokens through a relayer with an ECDSA-signed meta-transaction, or by calling the contract directly. A holder whose account takes real code loses the relayed path; a direct call and an EIP-7702 delegation keep working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x40a6602cbf4a517e03f4b906232b892c5e55cd57#code) runs a call for the named user only if ecrecover of the signature returns that user.
- [transferFrom](https://etherscan.io/address/0x40a6602cbf4a517e03f4b906232b892c5e55cd57#code) checks the caller, read from the relayed context or the direct caller, so an owner can also call it directly.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds a MetaTransaction from the user's nonce, address and calldata, requires verify() (lines 89-105: signer == ecrecover of the EIP-712 hash), bumps the nonce and calls the contract itself with the user's address appended. ERC721Tradable overrides _msgSender with ContextMixin.msgSender (line 55), which reads the appended address when msg.sender is the contract itself (ContentMixin.sol line 11) and msg.sender otherwise. OpenZeppelin ERC721 approve, setApprovalForAll, transferFrom and safeTransferFrom check _msgSender, so each is open both relayed and by direct call. Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so verify fails for that holder; a direct call still passes. Minting (mintPublic, mintWhitelist) uses msg.sender directly and is not reachable through the relay. At the block the sale is active, 148 tokens exist, and owner() is 0xe0eb38919fad2a979b8c946c1c8f032f689b288b, an account with code; the contract's ETH is sale proceeds that only the owner's withdraw sends to the dev and DAO addresses.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verify() compares only the ecrecover result (lines 98-99).
- Ruled out: a rated issue: the recovery call forwards all gas through the Solidity ecrecover builtin, no other party holds a signature that is checked later, and no replay is listed for this code.
- Ruled out: a lock: every relayed act (approve, setApprovalForAll, transferFrom, owner functions) is also reachable by a direct call, because _msgSender falls back to msg.sender.
- Ruled out: copies: the dossier lists none; this address is the only one running the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
