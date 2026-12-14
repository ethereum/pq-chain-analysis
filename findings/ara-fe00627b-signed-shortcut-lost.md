---
id: ara-fe00627b-signed-shortcut-lost
format: 2
title: ARA NFT signers lose relayed calls if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the same acts stay open by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe00627b8e2319202ff4531eac8b6a6393e6a64c'
  name: ARA
  code: verified
  code_url: https://etherscan.io/address/0xfe00627b8e2319202ff4531eac8b6a6393e6a64c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x31bdbb9de82b5569cbf829cc0c66f644f74928ed'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call transfers, approvals and owner functions directly, not by relayed signature, once your account runs
  real code.
evidence_level: source
checks:
- id: recover
  source: '0xfe00627b8e2319202ff4531eac8b6a6393e6a64c'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 72
  has: return signer == ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS);
  says: verify recovers the signer with ecrecover and compares it with the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0xfe00627b8e2319202ff4531eac8b6a6393e6a64c'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 39
  has: require(verify(userAddress, metaTx, sigR, sigS, sigV), "Signer and signature do not match");
  says: executeMetaTransaction reverts unless the signature recovers to userAddress
  for:
  - evidence-2
  - what
- id: nonce
  source: '0xfe00627b8e2319202ff4531eac8b6a6393e6a64c'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 42
  has: nonces[userAddress] = nonces[userAddress].add(1);
  says: each relayed call raises the signer's nonce, the relay's only counter
  for:
  - evidence-2
- id: relaycall
  source: '0xfe00627b8e2319202ff4531eac8b6a6393e6a64c'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 47
  has: (bool success, bytes memory returnData) = address(this).call(abi.encodePacked(functionSignature, userAddress));
  says: the relay calls the contract itself with the signer's address appended
  for:
  - what
- id: msgsender
  source: '0xfe00627b8e2319202ff4531eac8b6a6393e6a64c'
  file: contracts/ERC721Tradable.sol
  line: 61
  has: return ContextMixin.msgSender();
  says: _msgSender is overridden to ContextMixin.msgSender
  for:
  - evidence-3
  - justification
  - what
- id: direct
  source: '0xfe00627b8e2319202ff4531eac8b6a6393e6a64c'
  file: contracts/common/meta-transactions/ContextMixin.sol
  lines:
  - 7
  - 15
  has: sender = payable(msg.sender);
  says: the appended address is used only for self-calls; any other call acts as msg.sender, the direct twin
  for:
  - action
  - evidence-3
  - justification
  - what
- id: transfer
  source: '0xfe00627b8e2319202ff4531eac8b6a6393e6a64c'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: 'require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: transfer caller is not owner nor approved");'
  says: transfers authorise _msgSender, so a holder transfers relayed or directly
  for:
  - action
  - evidence-3
- id: onlyowner
  source: '0xfe00627b8e2319202ff4531eac8b6a6393e6a64c'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 42
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: owner functions authorise _msgSender, so the owner acts relayed or directly
  for:
  - action
  - evidence-3
- id: supply
  call: '0xfe00627b8e2319202ff4531eac8b6a6393e6a64c'
  fn: totalSupply()(uint256)
  is: 322
  says: 322 tokens exist at this address, so it is in use
  for:
  - what
- id: domain
  call: '0xfe00627b8e2319202ff4531eac8b6a6393e6a64c'
  fn: getDomainSeperator()(bytes32)
  is: '0xe967f63bbab19b25acba26f2ed2ed75ac089758ac90a0da9383cdeb2e38b31ec'
  says: 'the signing domain is set for this address on mainnet, so relayed calls verify: the relay is live'
  for:
  - evidence-2
- id: no1271
  bytecode: '0xfe00627b8e2319202ff4531eac8b6a6393e6a64c'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - evidence-1
- id: no1271b
  bytecode: '0xfe00627b8e2319202ff4531eac8b6a6393e6a64c'
  has: 0b135d3f
  absent: true
  says: nor its shifted form
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fe00627b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): ARA NFT signers lose relayed calls if their
    accounts take real code. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (NativeMetaTransaction.sol:72) is ecrecover-only, the relay has no guard, and ContextMixin.sol:7-15 leaves transfers, approvals and onlyOwner open by direct call"
  claims: "c93e02461c059d3c8a18c7a0679d7d1441805384054722de71f0c591ed917a97"
related: []
---

## What happens

ARA is an NFT collection whose holders and owner can act through a relayed call signed with ECDSA, or by calling the same function directly. A signer whose account moves to real code loses the relayed path; direct calls and EIP-7702 delegations keep working.

## Evidence

- [verify](https://etherscan.io/address/0xfe00627b8e2319202ff4531eac8b6a6393e6a64c#code) recovers the signer with ecrecover and compares it with the address named in the call; no ERC-1271 path exists.
- [executeMetaTransaction](https://etherscan.io/address/0xfe00627b8e2319202ff4531eac8b6a6393e6a64c#code) has no pause or window: it checks the signature and a per-signer nonce, and is live.
- [_msgSender](https://etherscan.io/address/0xfe00627b8e2319202ff4531eac8b6a6393e6a64c#code) is the caller unless the contract calls itself, so transfers and owner functions stay open by direct call.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol lines 26-51) builds an EIP-712 digest of the user's nonce, address and calldata, and verify (lines 64-73) requires ecrecover to return the address named in the call. It then raises that user's nonce and calls the contract itself with the user's address appended. _msgSender (ERC721Tradable.sol lines 60-61, ContextMixin.sol lines 7-15) reads that address only for self-calls and is msg.sender otherwise, so ERC-721 approve and transfer (ERC721.sol line 158) and the owner functions (Ownable.sol line 42) run either relayed or by direct call. The relay has no pause, window or setter; the domain separator is set once in the constructor. 322 tokens exist at this address at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers with code: none in the source (one ecrecover, no isValidSignature) or in the runtime code (both selector forms absent).
- Ruled out: A pause, sale window or cap on the relay: executeMetaTransaction has none; only the per-signer nonce and the inner function's own checks apply.
- Ruled out: mint and mvpMint as signed acts: they use msg.sender and msg.value, and a relayed call carries no value, so they are not relayed acts.
- Ruled out: An outside initializer: Initializable has only an internal modifier, used once in the constructor.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
