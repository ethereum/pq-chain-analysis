---
id: chipfactory-0de1576a-signed-shortcut-lost
format: 2
title: CNK World NFT holders whose accounts take real code lose relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed signed path is lost; holders keep direct approve and transfer, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0de1576a3e2312f7470a8432711decb84544aa18'
  name: ChipFactory
  code: verified
  code_url: https://etherscan.io/address/0x0de1576a3e2312f7470a8432711decb84544aa18#code
  copies: 1
  upgradeable: 'no'
  admin: '0x50b42577434e532eed6b55ca82fd9985bb3e2759'
value:
  usd: 289
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve and transfer chips by direct calls once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0de1576a3e2312f7470a8432711decb84544aa18'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 98
  - 99
  has: ecrecover(
  says: verify() requires the named user to equal the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x0de1576a3e2312f7470a8432711decb84544aa18'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 61
  has: address(this).call(
  says: after the signature check the contract calls itself with the user's call data and address appended
  for:
  - evidence-1
  - what
- id: sender
  source: '0x0de1576a3e2312f7470a8432711decb84544aa18'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: in a relayed call the sender is read from the appended address
  for:
  - what
- id: msgsender
  source: '0x0de1576a3e2312f7470a8432711decb84544aa18'
  file: contracts/ERC721Tradable.sol
  line: 97
  has: return ContextMixin.msgSender();
  says: the token's _msgSender() is the relayed user
  for:
  - what
- id: direct
  source: '0x0de1576a3e2312f7470a8432711decb84544aa18'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the holder or an approved account as the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x0de1576a3e2312f7470a8432711decb84544aa18'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 116
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve accepts the holder's direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x0de1576a3e2312f7470a8432711decb84544aa18'
  file: contracts/chipfactory.sol
  lines:
  - 154
  - 157
  has: wallet.transfer(address(this).balance);
  says: the ETH the contract holds is mint fees that the owner withdraws
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0de1576a3e2312f7470a8432711decb84544aa18'
  is: '160000000000000000'
  says: the contract holds 0.16 ETH
  for:
  - whose
- id: supply
  call: '0x0de1576a3e2312f7470a8432711decb84544aa18'
  fn: totalSupply()(uint256)
  is: '225'
  says: 225 chips exist
  for:
  - notes
- id: owner
  call: '0x0de1576a3e2312f7470a8432711decb84544aa18'
  fn: owner()(address)
  is: '0x50b42577434e532eed6b55ca82fd9985bb3e2759'
  says: the owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0x50b42577434e532eed6b55ca82fd9985bb3e2759'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: no-1271
  selector: '0x0de1576a3e2312f7470a8432711decb84544aa18'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0de1576a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CNK World''s ChipFactory: relayed approvals and transfers accept only an ECDSA signature from
    the holder; direct approve and transferFrom stay open: INFORMATIONAL under PQ-19 (was LOW); whose operator (mint
    fees). Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction needs ecrecover to return the user (NativeMetaTransaction.sol:98-99); ERC721.sol:116,158 still accept the holder's direct approve and transferFrom; no 1271"
  claims: "d23633013bc383ec2374a117e10b6e43a6b3e081b10089c41384873cfe11c009"
related: []
---

## What happens

This NFT contract lets a holder approve or transfer chips by a relayed call, signed with ECDSA by the holder named in it. A holder whose account takes real code loses that relayed path; direct calls still work, and an EIP-7702 delegation keeps signing.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x0de1576a3e2312f7470a8432711decb84544aa18#code) runs a call for the named user only if ECDSA recovers that user from the signature.
- [transferFrom and approve](https://etherscan.io/address/0x0de1576a3e2312f7470a8432711decb84544aa18#code) also accept the holder's own direct call.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) requires verify(): the address ecrecover returns from the EIP-712 hash of (nonce, from, functionSignature) must equal userAddress (lines 89-104). It then calls itself with the user's address appended (line 61). _msgSender() is overridden (ERC721Tradable.sol line 97) to ContextMixin.msgSender(), which reads the appended address when msg.sender is the contract itself (ContentMixin.sol line 11). OpenZeppelin's approve, setApprovalForAll, transferFrom and safeTransferFrom use _msgSender(), so a holder can act through a relayer; the same functions accept the holder's direct call. At block 26,438,999 totalSupply() is 225 and the contract holds 0.16 ETH of mint fees, which transferBalanceToOwner sends to the owner, an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: the code has no isValidSignature selector, and verify() compares only the recovered address.
- Ruled out: a failure with nobody migrating: ecrecover is Solidity's built-in call that forwards all gas, no gas constant; the dossier lists no replays.
- Ruled out: minting or merging by relayed call: createChip, createChipFromWhitelist and mergeChips use msg.sender directly (chipfactory.sol lines 73-151), which is the contract itself in a relayed call, so the signed path never minted or merged for a user.
- Ruled out: owner functions: onlyOwner uses _msgSender(), so the owner could also act by relayed call, but keeps its direct call; transferBalanceToOwner pays the owner with a 2,300-gas transfer, a separate matter if the owner account ever takes real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
