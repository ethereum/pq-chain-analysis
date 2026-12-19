---
id: lady-82529c2f-signed-shortcut-lost
format: 2
title: Lady Cryptidz holders with real code lose relayed signed calls
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed signed path stops for holders whose accounts take real code; direct calls keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82529c2ff24cb4632992b5a9f8abfd015a17ef7e'
  name: Lady
  code: verified
  code_url: https://etherscan.io/address/0x82529c2ff24cb4632992b5a9f8abfd015a17ef7e#code
  copies: 2
  family: 4ea336c223881ec8e3b35b7caa68e1cd
  upgradeable: 'no'
  admin: '0x5a8d31ece8c6c844352d0aac00e74eaec82d2f2d'
value:
  usd: 379
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call the token directly instead of signing relayed calls.
evidence_level: source
checks:
- id: meta-recover
  source: '0x82529c2ff24cb4632992b5a9f8abfd015a17ef7e'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 99
  has: ecrecover(
  says: verify() requires the named user to equal the address ECDSA recovers, with no other branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-call
  source: '0x82529c2ff24cb4632992b5a9f8abfd015a17ef7e'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check, the contract calls itself with the signed call data and the user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: msgsender
  source: '0x82529c2ff24cb4632992b5a9f8abfd015a17ef7e'
  file: contracts/ERC721Tradable.sol
  lines:
  - 49
  - 56
  has: return ContextMixin.msgSender();
  says: the acting account is the appended user for relayed calls and the caller otherwise
  for:
  - action
  - evidence-2
  - what
- id: direct-transfer
  source: '0x82529c2ff24cb4632992b5a9f8abfd015a17ef7e'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom checks the acting account, which is the caller on a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x82529c2ff24cb4632992b5a9f8abfd015a17ef7e'
  is: '210000000000000000'
  says: the contract holds 0.21 ETH
  for:
  - whose
- id: withdraw
  source: '0x82529c2ff24cb4632992b5a9f8abfd015a17ef7e'
  file: contracts/Lady.sol
  lines:
  - 67
  - 71
  has: _withdraw(daoAddress, balance);
  says: the ETH held is sale proceeds that the owner withdraws to the project's address
  for:
  - whose
- id: sale
  call: '0x82529c2ff24cb4632992b5a9f8abfd015a17ef7e'
  fn: saleIsActive()(bool)
  is: 'true'
  says: the sale is active at the block
  for:
  - notes
- id: owner-eoa
  code: '0x5a8d31ece8c6c844352d0aac00e74eaec82d2f2d'
  is: empty
  says: the owner is an account without code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-82529c2f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Lady Cryptidz NFT: executeMetaTransaction accepts a relayed call only when ECDSA recovers the
    user, no ERC-1271; transfers and approvals stay direct. PQ-19, INFORMATIONAL (re-rated from LOW); the 0.21 ETH
    is the operator''s sale proceeds. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify() (NativeMetaTransaction.sol:96-99) only compares ecrecover with the user, while transferFrom (ERC721.sol:158) uses _msgSender, which is the caller on a direct call"
  claims: "524012ba231497957747d24367482c14625c687cf19a9b7b0b20285775a4f931"
related: []
---

## What happens

This NFT contract runs any of its functions for a user who signs a relayed call with ECDSA. A holder whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working. The same transfers and approvals stay open by a direct call.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x82529c2ff24cb4632992b5a9f8abfd015a17ef7e#code) accepts a call only if ECDSA recovers the named user, then runs it as that user.
- [transferFrom](https://etherscan.io/address/0x82529c2ff24cb4632992b5a9f8abfd015a17ef7e#code) checks the caller itself, so a holder can still call it directly.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds a MetaTransaction from the user's nonce, the named userAddress and the call data, and requires verify() (lines 89-105), which compares userAddress with the ecrecover of the EIP-712 hash. It then calls the contract itself with the user's address appended. _msgSender (ERC721Tradable.sol, lines 49-56) uses ContextMixin.msgSender, which reads the appended address when msg.sender is the contract and otherwise returns msg.sender. ERC721 transferFrom, approve and setApprovalForAll, and the owner's onlyOwner functions, all use _msgSender, so each relayed act is also open to the account's own direct call. The sale is active at the block (saleIsActive true; 3 public and 1 reserved token minted). The 0.21 ETH held is sale proceeds that withdraw() sends to daoAddress on the owner's call.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for signers with code: verify() has none (lines 89-105), so the signed path is lost, not kept.
- Ruled out: a lock: every relayed function is reachable by the holder's direct call through _msgSender, and the owner is an account without code (code empty, nonce 4), so withdraw and the other owner functions stay callable directly.
- Ruled out: a rated finding: nothing breaks with nobody migrating; ecrecover is called through Solidity with all gas, and the dossier lists no replays.
- Ruled out: the other address running this code is not described here; this card is this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
