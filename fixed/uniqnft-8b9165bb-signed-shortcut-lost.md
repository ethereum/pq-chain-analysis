---
id: uniqnft-8b9165bb-signed-shortcut-lost
format: 2
title: UniqNFT relayed transfers stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses the relay; direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8b9165bb962fbd638e64653262adc3cb5bb2e27d'
  name: UniqNFT
  code: verified
  code_url: https://etherscan.io/address/0x8b9165bb962fbd638e64653262adc3cb5bb2e27d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd3bbdca6af805f54cda8547b54852392a4b31895'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that relayed transfers need an ECDSA key; a holder whose account takes real code calls the
  contract directly.
evidence_level: source
checks:
- id: entry
  source: '0x8b9165bb962fbd638e64653262adc3cb5bb2e27d'
  file: contracts/utils/common/meta-transactions/NativeMetaTransaction.sol
  line: 38
  has: ) public payable returns (bytes memory) {
  says: 'executeMetaTransaction carries no modifier: no pause, role or window gates it'
  for:
  - what
- id: named-user
  source: '0x8b9165bb962fbd638e64653262adc3cb5bb2e27d'
  file: contracts/utils/common/meta-transactions/NativeMetaTransaction.sol
  line: 46
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the signature must belong to the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: nonce
  source: '0x8b9165bb962fbd638e64653262adc3cb5bb2e27d'
  file: contracts/utils/common/meta-transactions/NativeMetaTransaction.sol
  line: 51
  has: nonces[userAddress]++;
  says: a per-user nonce is the only counter on the relayed path
  for:
  - what
- id: self-call
  source: '0x8b9165bb962fbd638e64653262adc3cb5bb2e27d'
  file: contracts/utils/common/meta-transactions/NativeMetaTransaction.sol
  line: 61
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relayed call runs on the contract itself with the user's address appended
  for:
  - evidence-1
  - what
- id: recover
  source: '0x8b9165bb962fbd638e64653262adc3cb5bb2e27d'
  file: contracts/utils/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 98
  has: ecrecover(
  says: the named user is compared with the address ecrecover returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mixin
  source: '0x8b9165bb962fbd638e64653262adc3cb5bb2e27d'
  file: contracts/utils/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: on a self-call the sender is taken from the appended address
  for:
  - what
- id: override
  source: '0x8b9165bb962fbd638e64653262adc3cb5bb2e27d'
  file: contracts/utils/ERC721/ERC721ClaimableV2.sol
  line: 72
  has: return ContextMixin.msgSender();
  says: _msgSender, which ERC721 and Ownable use, resolves to the relayed user
  for:
  - what
- id: transfer-direct
  source: '0x8b9165bb962fbd638e64653262adc3cb5bb2e27d'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom lets the holder or an approved account move a token by its own call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  source: '0x8b9165bb962fbd638e64653262adc3cb5bb2e27d'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 116
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender()),
  says: approve accepts the holder's own call
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x8b9165bb962fbd638e64653262adc3cb5bb2e27d'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector, so a signer with real code is never asked
  for:
  - what
- id: supply
  call: '0x8b9165bb962fbd638e64653262adc3cb5bb2e27d'
  fn: totalSupply()(uint256)
  args: []
  is: 35
  says: 35 tokens exist at the block, so holders have something to relay
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-8b9165bb, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): UniqNFT''s meta-transaction relay accepts
    a call only when ecrecover returns the user named in it; transfers and approvals stay open directly. Live: no
    modifier on the relay, with 35 tokens. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction has no modifier and checks only ecrecover == userAddress (NativeMetaTransaction.sol 38-104); ERC721 transferFrom/approve (158, 116) take direct calls; no 1271; supply 35"
  claims: "0036a1e572886e211214bfe1c370a63f13d44d07108e82d2eb84b96bcf3ac101"
related: []
---

## What happens

Holders transfer or approve these NFTs directly or by an ECDSA-signed meta-transaction that anyone can relay. A holder whose account takes real code loses the relay, not the direct call; an EIP-7702 delegation keeps working. The relay has no pause and is live: 35 tokens exist at the block.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x8b9165bb962fbd638e64653262adc3cb5bb2e27d#code) runs a call as the named user only if ecrecover returns that user.
- [transferFrom and approve](https://etherscan.io/address/0x8b9165bb962fbd638e64653262adc3cb5bb2e27d#code) also accept the holder's own direct call.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 32-66) builds the MetaTransaction from the caller-named userAddress, its nonce and the call data, requires verify() (88-104: signer != 0 and signer == ecrecover of the EIP-712 hash), bumps the nonce, then calls itself with userAddress appended. ContextMixin.msgSender (ContentMixin.sol 6-25) reads the appended address when msg.sender is the contract, and ERC721ClaimableV2 overrides _msgSender with it (line 71-73), so OpenZeppelin's ERC721 transferFrom, safeTransferFrom, approve, setApprovalForAll and Ownable's onlyOwner functions act for the signer. The same functions take a direct call from the holder. burn and the administrator functions of UniqNFT use msg.sender and are not reachable through the relay. The signature is checked when the relay runs, so a meta-transaction signed before a holder moves to real code also fails afterwards.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: verify() has only ecrecover (NativeMetaTransaction.sol 88-104) and no SignatureChecker is imported.
- Ruled out: a fixed or stored signer: the recovered address is compared with the user named in the call (line 46), so it is not a stored-key notice.
- Ruled out: PQ-16: every relayed act has a direct twin (transferFrom, approve, setApprovalForAll, onlyOwner functions by the owner's own call).
- Ruled out: an implementation used only through proxies: the contract is set up in its constructor (owner, administrator, domain separator), not by an initializer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
