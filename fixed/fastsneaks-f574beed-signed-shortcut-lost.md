---
id: fastsneaks-f574beed-signed-shortcut-lost
format: 2
title: FastSneaks holders whose accounts take real code lose relayed signed calls
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the relayed path; its direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf574beedeb2ed75beecb3ae5efd069682fd19097'
  name: FastSneaks
  code: verified
  code_url: https://etherscan.io/address/0xf574beedeb2ed75beecb3ae5efd069682fd19097#code
  copies: 1
  admin: '0xf55d864462c03cea2230bfb58254d51ee0c3b544'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that once their accounts take real code, relayed signed calls stop and they must call approve
  or transfer directly.
evidence_level: source
checks:
- id: name
  source: '0xf574beedeb2ed75beecb3ae5efd069682fd19097'
  file: contracts/FastSneaks.sol
  line: 16
  has: contract FastSneaks is FastSneaksNFT{
  says: the contract at this address is FastSneaks, an ERC-721 built on FastSneaksNFT
  for:
  - what
- id: ecdsa
  source: '0xf574beedeb2ed75beecb3ae5efd069682fd19097'
  file: contracts/common/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: ecrecover(
  says: verify requires a nonzero signer and compares it with the ECDSA recovery of the meta-transaction hash
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-call
  source: '0xf574beedeb2ed75beecb3ae5efd069682fd19097'
  file: contracts/common/NativeMetaTransaction.sol
  line: 47
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: executeMetaTransaction runs only when the named user's signature verifies
  for:
  - evidence-1
- id: relay
  source: '0xf574beedeb2ed75beecb3ae5efd069682fd19097'
  file: contracts/common/NativeMetaTransaction.sol
  line: 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: the signed call is run against the contract itself with the signer's address appended
  for:
  - evidence-2
  - what
- id: entry
  source: '0xf574beedeb2ed75beecb3ae5efd069682fd19097'
  file: contracts/common/NativeMetaTransaction.sol
  line: 39
  has: ) public payable returns (bytes memory) {
  says: executeMetaTransaction carries no pause or other modifier
  for:
  - what
- id: msgsender
  source: '0xf574beedeb2ed75beecb3ae5efd069682fd19097'
  file: contracts/common/ContextMixin.sol
  line: 10
  has: if (msg.sender == address(this)) {
  says: when the contract calls itself, the appended signer address is taken as the sender
  for:
  - evidence-2
  - what
- id: tradable
  source: '0xf574beedeb2ed75beecb3ae5efd069682fd19097'
  file: contracts/common/ERC721Tradable.sol
  line: 70
  has: return ContextMixin.msgSender();
  says: _msgSender returns the relayed signer
  for:
  - evidence-2
- id: approve
  source: '0xf574beedeb2ed75beecb3ae5efd069682fd19097'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 137
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll acts for _msgSender, the signer when relayed and the holder when called directly
  for:
  - action
  - evidence-2
  - what
- id: transfer
  source: '0xf574beedeb2ed75beecb3ae5efd069682fd19097'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 152
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom authorises _msgSender, so the holder can transfer by a direct call or by signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: burn
  source: '0xf574beedeb2ed75beecb3ae5efd069682fd19097'
  file: '@openzeppelin/contracts/token/ERC721/extensions/ERC721Burnable.sol'
  line: 23
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: burn authorises _msgSender the same way
  for:
  - evidence-2
  - what
- id: pause-guard
  source: '0xf574beedeb2ed75beecb3ae5efd069682fd19097'
  file: '@openzeppelin/contracts/token/ERC721/extensions/ERC721Pausable.sol'
  line: 38
  has: 'require(!paused(), "ERC721Pausable: token transfer while paused");'
  says: transfers and burns stop while the contract is paused
  for:
  - evidence-3
  - what
- id: filter-guard
  source: '0xf574beedeb2ed75beecb3ae5efd069682fd19097'
  file: operator-filter-registry/src/OperatorFilterer.sol
  lines:
  - 50
  - 51
  has: _checkFilterOperator(msg.sender);
  says: a transfer whose caller is not the token owner asks the filter registry about the caller, which for a relayed
    call is the contract itself
  for:
  - evidence-3
  - what
- id: paused
  call: '0xf574beedeb2ed75beecb3ae5efd069682fd19097'
  fn: paused()(bool)
  args: []
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-3
  - what
- id: filter
  call: '0x000000000000aaeb6d7670e522a718067333cd4e'
  fn: isOperatorAllowed(address,address)(bool)
  args:
  - '0xf574beedeb2ed75beecb3ae5efd069682fd19097'
  - '0xf574beedeb2ed75beecb3ae5efd069682fd19097'
  is: true
  says: the filter registry lets this contract act as the operator of its own relayed transfers
  for:
  - evidence-3
  - what
- id: no1271
  bytecode: '0xf574beedeb2ed75beecb3ae5efd069682fd19097'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: selector
  selector: '0xf574beedeb2ed75beecb3ae5efd069682fd19097'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the deployed code has the relayed-call entry
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f574beed, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): FastSneaks holders whose accounts take
    real code lose relayed signed calls. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify compares ecrecover with the named user only (NativeMetaTransaction.sol:96-104), no 1626ba7e; _msgSender-based approve/transferFrom/burn stay direct; paused false, filter allows"
  claims: "89cd5ea50e953c08cebbadfbf75da1e6da4f34e338df226622865026905323e6"
related: []
---

## What happens

This NFT contract runs a call for a user who signed it with ECDSA, so a relayer can approve, move or burn that user's tokens. The signed path is open at the block. A holder whose account takes real code loses it; an EIP-7702 delegation keeps working, and direct calls still work.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xf574beedeb2ed75beecb3ae5efd069682fd19097#code) runs a call only if ecrecover returns the named user; there is no ERC-1271 path.
- [approve, transferFrom and burn](https://etherscan.io/address/0xf574beedeb2ed75beecb3ae5efd069682fd19097#code) treat the signer as the caller; the holder can call them directly.
- [paused()](https://etherscan.io/address/0xf574beedeb2ed75beecb3ae5efd069682fd19097#readContract) is false at the block, and the transfer filter allows relayed calls.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 33-67) requires the named userAddress to equal ecrecover of an EIP-712 hash of its nonce and call data (verify, 89-105), bumps the nonce and calls the contract itself with the user's address appended. ContextMixin.msgSender (10-18) returns that address when the caller is the contract, and _msgSender uses it, so approve, setApprovalForAll, transferFrom, safeTransferFrom, burn and the owner's onlyOwner functions act for the signer. The entry has no pause or other guard; approvals check only the approved operator against the filter registry, as direct calls do; relayed transfers hit the filter for the contract itself (from differs from msg.sender) and the pause in _beforeTokenTransfer. Pause and unpause are operator-only; updateOperator is onlyOwner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify compares ecrecover only (NativeMetaTransaction.sol 96-104), and the code holds no 1626ba7e.
- Ruled out: PQ-17: the recovered address is compared with the user named in the call, not a stored key, and every relayed act has a direct twin.
- Ruled out: an implementation or proxy: the address runs its own constructor-initialized code (EIP712 domain set in the ERC721Tradable constructor); the dossier lists no copies or dependents.
- Ruled out: operator functions (mints, withdraw, pause) check msg.sender, not _msgSender, so the relayed path does not reach them for an operator.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
