---
id: toy-eb708842-signed-shortcut-lost
format: 2
title: Toys by 0xTechno holders whose accounts take real code lose relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path stops for a holder who moves to real code; direct transfers and approvals keep
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb7088423d7f8c1448ef074fc372bc67efa4de44'
  name: Toy
  code: verified
  code_url: https://etherscan.io/address/0xeb7088423d7f8c1448ef074fc372bc67efa4de44#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8a09928a0623155f0554f42427e27b8ee88411fb'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 76
impact: liveness
action: Tell holders to transfer and approve by direct call, not by relayed signature, once their accounts take
  real code.
evidence_level: source
checks:
- id: name
  call: '0xeb7088423d7f8c1448ef074fc372bc67efa4de44'
  fn: name()(string)
  is: Toys by 0xTechno
  says: the token is called Toys by 0xTechno
  for:
  - what
- id: ecdsa
  source: '0xeb7088423d7f8c1448ef074fc372bc67efa4de44'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 104
  has: "signer ==\n            ecrecover("
  says: verify accepts the signature only if ECDSA recovers the named user; there is no other branch
  for:
  - evidence-1
  - justification
  - what
- id: relay-open
  source: '0xeb7088423d7f8c1448ef074fc372bc67efa4de44'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 33
  - 39
  has: ) public payable returns (bytes memory) {
  says: executeMetaTransaction is public with no modifier, flag or pause
  for:
  - what
- id: relay-call
  source: '0xeb7088423d7f8c1448ef074fc372bc67efa4de44'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relayed call runs on the contract itself with the signer's address appended
  for:
  - what
- id: msgsender
  source: '0xeb7088423d7f8c1448ef074fc372bc67efa4de44'
  file: contracts/ERC721Tradable.sol
  lines:
  - 48
  - 55
  has: return ContextMixin.msgSender();
  says: the token treats the appended signer as the caller
  for:
  - what
- id: direct-transfer
  source: '0xeb7088423d7f8c1448ef074fc372bc67efa4de44'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: 'require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: transfer caller is not owner nor approved");'
  says: transferFrom moves a token for its holder or an approved operator calling directly
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: direct-approve
  source: '0xeb7088423d7f8c1448ef074fc372bc67efa4de44'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 138
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll takes a direct call from the holder
  for:
  - action
  - justification
- id: holder-100
  call: '0xeb7088423d7f8c1448ef074fc372bc67efa4de44'
  fn: ownerOf(uint256)(address)
  args:
  - 100
  is: '0xb3C3b3038bD2231B7b61A510102b459e694690A4'
  says: token 100 belongs to a holder other than the contract's owner
  for:
  - whose
- id: holder-300
  call: '0xeb7088423d7f8c1448ef074fc372bc67efa4de44'
  fn: ownerOf(uint256)(address)
  args:
  - 300
  is: '0x722C75d087913FAB1880AF96826B1E1b222722Fe'
  says: token 300 belongs to another holder
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xeb7088423d7f8c1448ef074fc372bc67efa4de44'
  is: 0
  says: the contract holds no ETH; what the relayed path moves is holders' tokens
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eb708842, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Toy (''Toys by 0xTechno'' NFT): executeMetaTransaction accepts only an ECDSA recovery of the named
    user, with no ERC-1271 path and no pause; transferFrom and setApprovalForAll still work directly. Confirmed
    INFORMATIONAL PQ-19, live. whose users: tokens 100 and 300 belong to two holders, neither the owner; 0 ETH.
    The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (NativeMetaTransaction.sol:97-104) needs signer == ecrecover with no other branch; relay is public, unguarded (live); transferFrom/setApprovalForAll stay open by direct call"
  claims: "e40eebbc9354cb8a7ed3b0faa97597d663da696ee78889083a71929c81f714f7"
related: []
---

## What happens

This NFT collection lets a relayer transfer or approve tokens for a holder who signs with ECDSA; the relayed path has no pause and is open. A holder whose account takes real code loses it but still transfers by direct call; an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0xeb7088423d7f8c1448ef074fc372bc67efa4de44#code) accepts a relayed call only if ECDSA recovers the named user; it never asks an account with code.
- [transferFrom](https://etherscan.io/address/0xeb7088423d7f8c1448ef074fc372bc67efa4de44#code) lets the holder or an approved operator move a token by direct call, with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) has no modifier. It calls verify (lines 89-105), which requires the named userAddress to equal ecrecover of the EIP-712 hash of (nonce, from, functionSignature), bumps the nonce, and calls the contract itself with the user's address appended. ContextMixin.msgSender reads that appended address when msg.sender is the contract, and ERC721Tradable._msgSender uses it, so OpenZeppelin ERC721 transferFrom, safeTransferFrom, approve and setApprovalForAll (and onlyOwner functions) act for the signer. The same functions take a direct call from the holder. Under EIP-8151 ecrecover returns nothing for a signer with real code, so the equality fails and the relayed call reverts; the direct call is unchanged.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch: verify (lines 89-105) compares only with ecrecover.
- Ruled out: a fixed gas amount: the recovery is a plain Solidity ecrecover, which forwards all gas.
- Ruled out: minting by signature: mintPublic and mintWhitelist use msg.sender, both sales are off and the public supply is at its cap (566 of 566); no signed mint exists.
- Ruled out: a rated issue: the relayer submits the signature once, at once; nobody holds it to check later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
