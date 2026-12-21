---
id: cuddleecrew-90efb5f0-signed-shortcut-lost
format: 2
title: Cuddlee Crew holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the relayed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x90efb5f0dae691ac3b19fcd229b3843414046142'
  name: CuddleeCrew
  code: verified
  code_url: https://etherscan.io/address/0x90efb5f0dae691ac3b19fcd229b3843414046142#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0ccb67ba26e7d67d60c550cde8aa832901f5044a'
value:
  usd: 294
  whose: operator
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders that relayed calls stop once their account takes real code; direct transfers and approvals
  keep working.
evidence_level: source
checks:
- id: exec-fn
  source: '0x90efb5f0dae691ac3b19fcd229b3843414046142'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 33
  has: function executeMetaTransaction(
  says: the relayed-call entry point is defined here
  for:
  - evidence-1
  - what
- id: verify-eq
  source: '0x90efb5f0dae691ac3b19fcd229b3843414046142'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 99
  has: signer ==
  says: verify requires the recovered address to equal the named user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x90efb5f0dae691ac3b19fcd229b3843414046142'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 99
  has: ecrecover(
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: relay-call
  source: '0x90efb5f0dae691ac3b19fcd229b3843414046142'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relayed call runs on the contract itself with the user's address appended
  for:
  - what
- id: msgsender
  source: '0x90efb5f0dae691ac3b19fcd229b3843414046142'
  file: contracts/ERC721Tradable.sol
  line: 94
  has: return ContextMixin.msgSender();
  says: _msgSender returns the appended user for a relayed call
  for:
  - what
- id: transfer-direct
  source: '0x90efb5f0dae691ac3b19fcd229b3843414046142'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the holder's own call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  source: '0x90efb5f0dae691ac3b19fcd229b3843414046142'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 117
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve accepts the holder's own call
  for:
  - action
  - evidence-2
- id: transfer-sel
  selector: '0x90efb5f0dae691ac3b19fcd229b3843414046142'
  fn: transferFrom(address,address,uint256)
  says: the code has transferFrom
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x90efb5f0dae691ac3b19fcd229b3843414046142'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x90efb5f0dae691ac3b19fcd229b3843414046142'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: symbol
  call: '0x90efb5f0dae691ac3b19fcd229b3843414046142'
  fn: symbol()(string)
  is: CC
  says: the NFT's symbol is CC
  for:
  - what
- id: withdraw-all
  source: '0x90efb5f0dae691ac3b19fcd229b3843414046142'
  file: contracts/CuddleeCrew.sol
  lines:
  - 91
  - 92
  has: require(payable(msg.sender).send(address(this).balance));
  says: the owner alone withdraws the ETH the contract holds
  for:
  - whose
- id: owner
  call: '0x90efb5f0dae691ac3b19fcd229b3843414046142'
  fn: owner()(address)
  is: '0x0ccb67ba26e7d67d60c550cde8aa832901f5044a'
  says: the owner at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-90efb5f0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CuddleeCrew''s relayed executeMetaTransaction accepts only an ECDSA signature from the named
    user; transfers and approvals stay open by direct call: INFORMATIONAL under PQ-19 (was LOW); whose operator.
    Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction's verify requires ecrecover to equal userAddress (NativeMetaTransaction.sol:96-99), no 1271 selector; transferFrom/approve take direct _msgSender (ERC721.sol:117,156)"
  claims: "9203d65bcff2a3d5adc26d52160bd7b88410d7d2e7bd12d2f4a0a4f85925e2c5"
related: []
---

## What happens

The Cuddlee Crew NFT lets a holder transfer or approve by a direct call, or through a relayer with an ECDSA signature that must recover to the holder. A holder whose account takes real code loses the relayed way; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x90efb5f0dae691ac3b19fcd229b3843414046142#code) requires the ECDSA-recovered address to equal the named user; the code never asks the user's account.
- [transferFrom and approve](https://etherscan.io/address/0x90efb5f0dae691ac3b19fcd229b3843414046142#code) also accept the holder's own direct call, without a signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, line 33) builds a MetaTransaction from the stored nonce of userAddress and calls verify, which requires the address recovered by ecrecover over the EIP-712 digest to equal userAddress (lines 98-99). It then calls the contract itself with userAddress appended (lines 61-62); ContextMixin.msgSender (ContentMixin.sol, line 11) reads that appended address when the caller is the contract, and ERC721Tradable._msgSender returns it (line 94). The ERC721 functions approve, setApprovalForAll and transferFrom check _msgSender (ERC721.sol, lines 117, 137, 156), so a direct call from the holder does the same act. Under EIP-8151 ecrecover returns nothing for an account with real code, so the equality fails and the relayed call reverts; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and verify has no code branch.
- Ruled out: a lost act: every act a relayed call can do through _msgSender (transfer, approve, setApprovalForAll) is open to the holder's direct call; mint uses msg.sender, so a relayed mint would mint to the contract itself, not to the user.
- Ruled out: a rated issue: ecrecover is called through Solidity with all gas, and no other signature is checked later; the signer can always act directly.
- Ruled out: the contract's ETH (0.163 ETH) is not reached by the signed path; withdrawAll sends it to the owner, which at the block is an account without code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
