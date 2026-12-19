---
id: sudden-8ef6f424-signed-shortcut-lost
format: 2
title: Sudden's relayed calls stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: A user loses only the relayed call, and only by moving the account to real code; direct calls need
  no signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ef6f424689e5b61a4404b141611f683b3df12a5'
  name: Sudden
  code: verified
  code_url: https://etherscan.io/address/0x8ef6f424689e5b61a4404b141611f683b3df12a5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc0b37b898feceba79cb4615bd288c4d83da52d9e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users whose accounts will take real code to call the collection directly; the relay stops accepting
  their signatures.
evidence_level: source
checks:
- id: relay-selector
  selector: '0x8ef6f424689e5b61a4404b141611f683b3df12a5'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the code holds the relayed-call entry point
  for:
  - evidence-1
  - what
- id: entry-verify
  source: '0x8ef6f424689e5b61a4404b141611f683b3df12a5'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 41
  - 44
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: every relayed call first requires the signature check for the user the call names
  for:
  - evidence-1
  - what
- id: recover
  source: '0x8ef6f424689e5b61a4404b141611f683b3df12a5'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 91
  - 99
  has: signer == ecrecover(
  says: the check recovers the signer with ECDSA and requires it to equal the user the call names
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-exec
  source: '0x8ef6f424689e5b61a4404b141611f683b3df12a5'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 56
  - 58
  has: abi.encodePacked(functionSignature, userAddress)
  says: on a match the relay calls the contract itself with the named function and the user's address appended,
    forwarding no ETH
  for:
  - evidence-2
  - what
- id: relay-open
  source: '0x8ef6f424689e5b61a4404b141611f683b3df12a5'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 28
  - 34
  has: public payable returns (bytes memory)
  says: executeMetaTransaction is public and payable with no gating modifier, so the signed path is open
  for:
  - notes
- id: relay-valid
  call: '0x8ef6f424689e5b61a4404b141611f683b3df12a5'
  data: '0x0c53c51c000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000000000a0cd5be56fb73e2202a1b72021f8047c117375bd30c223af6e405cf15baacd591470e8de03ba24b2f1df346b5f7679df8bfe5df22b8cce3f07f2f2a934882418fc000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000024a0712d68000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  reverts_with: Function call not successful
  says: a relayed mint with a valid signature passes the signature check and fails at the inner call
  for:
  - what
- id: relay-bad
  call: '0x8ef6f424689e5b61a4404b141611f683b3df12a5'
  data: '0x0c53c51c000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000000000a0dd5be56fb73e2202a1b72021f8047c117375bd30c223af6e405cf15baacd591470e8de03ba24b2f1df346b5f7679df8bfe5df22b8cce3f07f2f2a934882418fc000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000024a0712d68000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  reverts_with: Signer and signature do not match
  says: a relayed call with a corrupted signature is refused by the signature check
  for:
  - what
- id: erc721
  source: '0x8ef6f424689e5b61a4404b141611f683b3df12a5'
  file: contracts/Sudden.sol
  line: 13
  has: contract Sudden is DefaultOperatorFilterer, Context, ERC721Tradeable
  says: Sudden is an ERC-721 collection contract
  for:
  - what
- id: mint-msgsender
  source: '0x8ef6f424689e5b61a4404b141611f683b3df12a5'
  file: contracts/Sudden.sol
  lines:
  - 27
  - 33
  has: _safeMintTo(_msgSender(), amount);
  says: mint is public and payable and mints to the calling account from _msgSender with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: msgsender-context
  source: '0x8ef6f424689e5b61a4404b141611f683b3df12a5'
  file: '@openzeppelin/contracts/utils/Context.sol'
  lines:
  - 17
  - 19
  has: return msg.sender;
  says: the collection's _msgSender returns the transaction's caller, which the relay's inner call sets to the contract
    itself
  for:
  - action
  - evidence-2
  - what
- id: contentmixin
  source: '0x8ef6f424689e5b61a4404b141611f683b3df12a5'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 6
  - 25
  has: function msgSender()
  says: ContextMixin defines the relay-aware msgSender that reads the address appended to the call
  for:
  - notes
- id: approve-direct
  source: '0x8ef6f424689e5b61a4404b141611f683b3df12a5'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  lines:
  - 136
  - 138
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll acts for the calling account with no signature
  for:
  - what
- id: transfer-direct
  source: '0x8ef6f424689e5b61a4404b141611f683b3df12a5'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  lines:
  - 150
  - 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom checks the caller against the token's owner and approvals, with no signature
  for:
  - notes
- id: sale-off
  call: '0x8ef6f424689e5b61a4404b141611f683b3df12a5'
  fn: isSaleActive()(bool)
  is: false
  says: the sale flag is off at the block
  for:
  - evidence-3
  - what
- id: supply-zero
  call: '0x8ef6f424689e5b61a4404b141611f683b3df12a5'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens of the collection exist at the block
  for:
  - evidence-3
  - what
- id: mint-closed
  call: '0x8ef6f424689e5b61a4404b141611f683b3df12a5'
  fn: mint(uint256)
  args:
  - 1
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  reverts_with: Public mint not started
  says: a direct mint reverts because the public mint stage is not set at the block
  for:
  - what
- id: wl-closed
  call: '0x8ef6f424689e5b61a4404b141611f683b3df12a5'
  fn: whitelistMint(uint256,bytes32[])
  args:
  - 1
  - []
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  reverts_with: Whitelist mint not started
  says: a direct whitelist mint reverts because the whitelist stage is not set at the block
  for:
  - what
- id: owner-open
  source: '0x8ef6f424689e5b61a4404b141611f683b3df12a5'
  file: contracts/Sudden.sol
  lines:
  - 108
  - 114
  has: function setMintStage(uint256 stage) public virtual onlyOwner
  says: the owner can set the mint stage and open or close the sale (onlyOwner)
  for:
  - what
- id: owner-call
  call: '0x8ef6f424689e5b61a4404b141611f683b3df12a5'
  fn: owner()(address)
  is: '0xc0b37b898FeCEba79Cb4615bd288c4d83Da52D9e'
  says: the stored owner is 0xc0b37b898feceba79cb4615bd288c4d83da52d9e at the block
  for:
  - evidence-3
  - what
- id: owner-eoa
  code: '0xc0b37b898feceba79cb4615bd288c4d83da52d9e'
  is: empty
  says: the stored owner is an externally owned account at the block
  for:
  - evidence-3
  - what
- id: owner-live
  nonce: '0xc0b37b898feceba79cb4615bd288c4d83da52d9e'
  min: 1
  says: the owner account has sent transactions (nonce 31 at the block)
  for:
  - what
- id: no-1271
  selector: '0x8ef6f424689e5b61a4404b141611f683b3df12a5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  selector: '0x8ef6f424689e5b61a4404b141611f683b3df12a5'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: code-size
  code: '0x8ef6f424689e5b61a4404b141611f683b3df12a5'
  is: contract
  bytes: 12798
  says: the address holds the 12,798-byte verified contract at the block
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
- who: r-8ef6f424, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-154, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Sudden: executeMetaTransaction recovers the signer with ECDSA and requires it to equal the named
    user (NativeMetaTransaction.sol 41-44, 91-99), while direct calls use Context._msgSender and need no signature;
    no ERC-1271 selector. The sale is off and totalSupply is 0 at the block; the owner is an EOA that can set the
    mint stage. Re-rated LOW to INFORMATIONAL (PQ-19): only the relayed path stops when an account takes real code;
    direct calls remain. Refuter agreed; no corrections.'
- who: "reader-154"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, DeepSeek: Sudden's executeMetaTransaction recovers the signer with ECDSA and compares it to the named user; direct calls use Context._msgSender and need no signature; no ERC-1271 selector is present and the sale is dormant with supply zero."
  claims: "70bb675961d9b56e149859922cef2119bff436f83b3f86f34a98003cf01564aa"
related: []
---

## What happens

Sudden is an NFT collection; its relay accepts a call only when ECDSA recovers the named user. The relay runs as the contract itself; an account with real code loses it, an EIP-7702 delegation works, and direct calls need no signature. The sale is off, no tokens exist; the owner can open it.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x8ef6f424689e5b61a4404b141611f683b3df12a5#code) recovers the signer with ECDSA and requires it to equal the user the call names.
- [mint](https://etherscan.io/address/0x8ef6f424689e5b61a4404b141611f683b3df12a5#code) is public and mints to the calling account with no signature; the relayed call runs with the contract as its caller.
- [The collection](https://etherscan.io/address/0x8ef6f424689e5b61a4404b141611f683b3df12a5#readContract) has no tokens and its sale is off at the block; the owner is an account with no code.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 28-62) builds the EIP-712 message from nonces[userAddress], userAddress and keccak256(functionSignature) (lines 64-78), requires verify(userAddress, metaTx, sigR, sigS, sigV) (lines 41-44), bumps the nonce (line 47) and calls address(this) with abi.encodePacked(functionSignature, userAddress) (lines 56-58), forwarding no ETH. verify (lines 84-100) requires signer != address(0) and signer == ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS). Sudden's mint and whitelistMint read _msgSender() (Sudden.sol lines 31-32, 38-39), which is OpenZeppelin Context._msgSender returning msg.sender (Context.sol lines 17-19); ContextMixin.msgSender(), which would read the appended user address, is never called, so the relayed frame's caller is the contract itself. The inner call carries no ETH, so a relayed public mint fails the price check, and transfers or approvals act as the contract, which owns no tokens. Under EIP-8151 ecrecover returns nothing for an account with real code, so verify fails first; an EIP-7702 delegation still recovers. At the block isSaleActive() is false, mint and whitelistMint revert 'Public mint not started' and 'Whitelist mint not started', totalSupply() is 0, and the owner is an EOA with nonce 31 that can call setPublicSale and setMintStage (onlyOwner).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: no isValidSignature selector (0x1626ba7e or 0x20c13b0b) is in the runtime code, and the verified source's one ecrecover is the relay's verify.
- Ruled out: a signature checked later after another party relied on it: executeMetaTransaction verifies and uses the signature in the same call.
- Ruled out: the path closed for good: executeMetaTransaction has no pause or owner guard, mint and whitelistMint are public, and the sale flag and mint stage are owner-set (setPublicSale, setMintStage); the owner is an externally owned account with nonce 31 at the block, so it can restart the sale.
- Ruled out: a rated issue beside the notice: ecrecover is Solidity's, given all forwarded gas with no fixed amount; the study's tables hold no replay or recovery for this address, so nothing here fails under the change with nobody migrating.
- Ruled out: an unused implementation or a copy: the address holds the 12,798-byte verified contract, the tool read no proxy slots, and the study's tables list no copies.
- Ruled out: value reachable through the relay today: it holds no tokens (totalSupply() 0), the inner call forwards no ETH, and owner-only functions require the stored owner; the tool reads 0.00 ETH and no priced tokens at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
