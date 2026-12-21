---
id: nycstreetz-86be68ae-signed-shortcut-lost
format: 2
title: NYC Streetz users whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only relayed calls stop for a user that moves to real code; the same functions still take direct
  calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x86be68ae61cfe032179da203e110c6430d899ce2'
  name: NYCStreetz
  code: verified
  code_url: https://etherscan.io/address/0x86be68ae61cfe032179da203e110c6430d899ce2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd687d25bf72302b10f902e34adc218dee276bb9a'
value:
  usd: 90
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders and the owner to call functions directly, not by relayed signatures, once their accounts take
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x86be68ae61cfe032179da203e110c6430d899ce2'
  file: NYCStreetz.sol
  lines:
  - 1695
  - 1697
  has: ecrecover(
  says: verify accepts the signature only when ecrecover returns the named user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: open
  source: '0x86be68ae61cfe032179da203e110c6430d899ce2'
  file: NYCStreetz.sol
  line: 1637
  has: ) public payable returns (bytes memory) {
  says: executeMetaTransaction is public with no modifier, flag or pause
  for:
  - what
- id: relay
  source: '0x86be68ae61cfe032179da203e110c6430d899ce2'
  file: NYCStreetz.sol
  line: 1660
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check, the contract calls itself with the user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x86be68ae61cfe032179da203e110c6430d899ce2'
  file: NYCStreetz.sol
  line: 1810
  has: return ContextMixin.msgSender();
  says: _msgSender reads the appended user on a self-call
  for:
  - what
- id: direct
  source: '0x86be68ae61cfe032179da203e110c6430d899ce2'
  file: NYCStreetz.sol
  line: 1046
  has: _isApprovedOrOwner(_msgSender(), tokenId),
  says: transferFrom accepts a direct call from the owner or an approved operator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x86be68ae61cfe032179da203e110c6430d899ce2'
  file: NYCStreetz.sol
  lines:
  - 1768
  - 1769
  has: payable(owner()).transfer(address(this).balance);
  says: only the owner can withdraw the ETH, and it goes to the owner
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x86be68ae61cfe032179da203e110c6430d899ce2'
  is: '50000000000000000'
  says: the contract holds 0.05 ETH
  for:
  - whose
- id: no1271
  bytecode: '0x86be68ae61cfe032179da203e110c6430d899ce2'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: no1271b
  bytecode: '0x86be68ae61cfe032179da203e110c6430d899ce2'
  has: 0b135d3f
  absent: true
  says: the code has no shifted ERC-1271 selector either
  for:
  - what
- id: supply
  call: '0x86be68ae61cfe032179da203e110c6430d899ce2'
  fn: totalSupply()(uint256)
  args: []
  is: '4'
  says: 4 tokens exist
  for:
  - notes
- id: own-nft
  call: '0x86be68ae61cfe032179da203e110c6430d899ce2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x86be68ae61cfe032179da203e110c6430d899ce2'
  is: '0'
  says: the contract holds none of its own tokens
  for:
  - notes
- id: owner
  call: '0x86be68ae61cfe032179da203e110c6430d899ce2'
  fn: owner()(address)
  args: []
  is: '0xD687D25Bf72302b10F902e34adC218DEE276Bb9A'
  says: the owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0xd687d25bf72302b10f902e34adc218dee276bb9a'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: no-proxy
  storage: '0x86be68ae61cfe032179da203e110c6430d899ce2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-86be68ae, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NYCStreetz 0x86be68ae: executeMetaTransaction relays any function for a user once ECDSA recovers
    that user''s signature (no ERC-1271, no pause; guards are the signature and a per-user nonce), so the path is
    live. INFORMATIONAL PQ-19: every relayed act also takes a direct call (functions use _msgSender, the real sender
    on a direct call). Holds 0.05 ETH from its sale, withdrawable only by the owner (whose operator); 4 of 50 tokens
    exist. Refuter agreed; no corrections.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (NYCStreetz.sol:1631-1665) is unguarded and verify needs ecrecover to equal the user (1695-1697); transferFrom keeps a direct call (1046); no 1271"
  claims: "4b209aab8d4ee2f9bb981c6f077bad4f47d582b596288ff871e860ee8e7fd438"
related: []
---

## What happens

This NFT contract runs its functions for a relayer when ECDSA recovers the named user from the signed call; no flag or pause guards this path, so it is live. A user whose account takes real code loses it; an EIP-7702 delegation keeps working, and direct calls still work.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x86be68ae61cfe032179da203e110c6430d899ce2#code) requires that ECDSA recovers the named user, then calls the contract on that user's behalf.
- [transferFrom](https://etherscan.io/address/0x86be68ae61cfe032179da203e110c6430d899ce2#code) accepts a direct call from the token's owner or an approved operator, with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1631-1665) is public with no modifier; it builds the typed hash of (nonce, from, functionSignature), requires in verify (lines 1687-1704) that the user is not zero and that ecrecover returns it, increments the nonce, then calls address(this) with the function data and the user appended (line 1660). ContextMixin.msgSender (lines 750-765) reads that appended address when the caller is the contract itself, and NYCStreetz overrides _msgSender with it (line 1810), so transferFrom, safeTransferFrom, approve, setApprovalForAll and the onlyOwner functions run for the signer. Each also takes a direct call. buy reads msg.sender and needs ETH, which the self-call does not forward. At the block 4 of 50 tokens exist, the contract holds 0.05 ETH of sale proceeds that withdraw (owner only) sends to the owner, and the owner is an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with real code: the runtime code has neither 0x1626ba7e nor 0x0b135d3f, and verify compares only the ecrecover result.
- Ruled out: a proxy or a copy: the EIP-1967 implementation slot is empty and the dossier lists no copies.
- Ruled out: a failure with nobody migrating: ecrecover gets all gas (no fixed amount), and the dossier lists no replay.
- Ruled out: withdraw sends ETH with a 2,300-gas transfer to owner(); an owner that moves to real code refusing such a transfer can first move ownership with transferOwnership (line 821). This is not a signature effect and is not folded in here.
- Ruled out: NFTs held in escrow: balanceOf(this) is 0; Etherscan lists no ERC-20, ERC-721 or ERC-1155 transfers to the address up to the block (a lead, not stated on the card).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
