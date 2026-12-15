---
id: minterc721-cbcfdd52-signed-shortcut-lost
format: 2
title: AngryDogs holders whose accounts take real code lose signed relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder or the owner moves to real code; the same acts stay open by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcbcfdd52d158186110b383a7b0e6f913a7299c9b'
  name: MintERC721
  code: verified
  code_url: https://etherscan.io/address/0xcbcfdd52d158186110b383a7b0e6f913a7299c9b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xedf533762d520b8a6dc81076f87bcda4666d2d61'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to transfer and approve by direct calls once their accounts take real code; signed relayed
  calls stop.
evidence_level: source
checks:
- id: name
  call: '0xcbcfdd52d158186110b383a7b0e6f913a7299c9b'
  fn: name()(string)
  is: AngryDogs
  says: the collection's name
  for:
  - what
- id: selector
  selector: '0xcbcfdd52d158186110b383a7b0e6f913a7299c9b'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the relayed-call entry is in the runtime code
  for:
  - what
- id: recover
  source: '0xcbcfdd52d158186110b383a7b0e6f913a7299c9b'
  file: NativeMetaTransaction.sol
  lines:
  - 97
  - 99
  has: ecrecover(
  says: verify() requires the user named in the call to equal the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: selfcall
  source: '0xcbcfdd52d158186110b383a7b0e6f913a7299c9b'
  file: NativeMetaTransaction.sol
  line: 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check, the contract calls itself with the signer's address appended
  for:
  - evidence-1
  - justification
  - what
- id: mixin
  source: '0xcbcfdd52d158186110b383a7b0e6f913a7299c9b'
  file: ContextMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: a call from the contract itself is attributed to the appended address
  for:
  - what
- id: override
  source: '0xcbcfdd52d158186110b383a7b0e6f913a7299c9b'
  file: ERC721Tradable.sol
  line: 143
  has: return ContextMixin.msgSender();
  says: the token uses that sender for _msgSender
  for:
  - what
- id: direct-sender
  source: '0xcbcfdd52d158186110b383a7b0e6f913a7299c9b'
  file: ContextMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: any other call is attributed to its direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-transfer
  source: '0xcbcfdd52d158186110b383a7b0e6f913a7299c9b'
  file: ERC721.sol
  line: 161
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom acts for _msgSender, the direct caller on a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve
  source: '0xcbcfdd52d158186110b383a7b0e6f913a7299c9b'
  file: ERC721.sol
  line: 141
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll acts for _msgSender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xcbcfdd52d158186110b383a7b0e6f913a7299c9b'
  file: Ownable.sol
  line: 42
  has: require(owner() == _msgSender()
  says: owner-only functions also accept the owner through the relay, and directly
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0xcbcfdd52d158186110b383a7b0e6f913a7299c9b'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: domain
  call: '0xcbcfdd52d158186110b383a7b0e6f913a7299c9b'
  fn: getDomainSeperator()(bytes32)
  is: '0x31e68fb39a173ae3c85182ed5b141b6cf3c7892df97cafd3e59809f67282b46b'
  says: the EIP-712 domain is set, so signatures verify here
  for:
  - what
- id: supply
  call: '0xcbcfdd52d158186110b383a7b0e6f913a7299c9b'
  fn: totalSupply()(uint256)
  is: '36'
  says: 36 tokens exist at the block
  for:
  - what
- id: owner
  call: '0xcbcfdd52d158186110b383a7b0e6f913a7299c9b'
  fn: owner()(address)
  is: '0xedF533762d520B8A6dC81076f87bCDA4666d2D61'
  says: the contract's owner
  for:
  - notes
- id: owner-eoa
  code: '0xedf533762d520b8a6dc81076f87bcda4666d2d61'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0xedf533762d520b8a6dc81076f87bcda4666d2d61'
  is: 5
  says: the owner has sent 5 transactions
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
- who: r-cbcfdd52, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-122, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice, INFORMATIONAL (study had LOW): MintERC721 (AngryDogs, 36 tokens), executeMetaTransaction
    ECDSA-only, every relayed act has a direct twin; owner live, not upgradeable. Refuter agrees.'
- who: "reader-122"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: executeMetaTransaction (NativeMetaTransaction.sol:97-99) needs ecrecover == userAddress; no ERC-1271 selector; ContextMixin:22 gives the direct caller for transferFrom/setApprovalForAll. This is PQ-19."
  claims: "b028d40796345e1bfa2c13aae49804abdada835e20f2e13ba691664eb5316f06"
related: []
---

## What happens

AngryDogs is an ERC-721 collection whose holders, and its owner, can act through a relayed call signed with ECDSA. An account that takes real code loses that call; direct calls keep working, and an EIP-7702 delegation still signs. 36 tokens exist.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xcbcfdd52d158186110b383a7b0e6f913a7299c9b#code) runs a call for the address that ecrecover returns from the signature, and has no ERC-1271 path.
- [transferFrom and setApprovalForAll](https://etherscan.io/address/0xcbcfdd52d158186110b383a7b0e6f913a7299c9b#code) act for the direct caller when the call does not come from the contract itself.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 33-67) requires verify(userAddress, ...) (89-105: signer != 0 and signer == ecrecover of the EIP-712 hash under the stored domain separator), bumps nonces[userAddress], then calls the contract itself with functionSignature ++ userAddress (61-63). ERC721Tradable overrides _msgSender with ContextMixin.msgSender (line 143), which returns the appended address when msg.sender is the contract (ContextMixin line 11) and msg.sender otherwise (line 22). So approve, setApprovalForAll, transferFrom, safeTransferFrom and the onlyOwner functions (Ownable line 42: mintTo, UpdatePrice, UpdateWallet, updateURL, transferOwnership) act for the signer in a relayed call and for the direct caller otherwise. mintNFT uses msg.sender directly (lines 73, 78), so the relay adds nothing for it. The owner 0xedf53376 is an account without code that has sent 5 transactions; the contract is not upgradeable. totalSupply is 36 at the block, next token id 37.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the runtime code holds no 1626ba7e selector; verify compares only with ecrecover.
- Ruled out: a gas problem: the recovery is a plain ecrecover with all gas forwarded.
- Ruled out: a stored operator key: the recovered address is compared only with the userAddress argument, never with a stored signer.
- Ruled out: an unused address: 36 tokens exist and the domain separator is set.
- Ruled out: a lost owner function: every onlyOwner function stays callable directly by the owner account; the relay is only a second path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
