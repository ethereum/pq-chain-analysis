---
id: dinodoodscontract-32d05ff2-signed-shortcut-lost
format: 2
title: Dino Doods relayed calls stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only relayed calls stop for a signer with real code; the same transfers and approvals stay open by
  direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x32d05ff2c94e961fcaafa38233be9b94493ec851'
  name: DinoDoodsContract
  code: verified
  code_url: https://etherscan.io/address/0x32d05ff2c94e961fcaafa38233be9b94493ec851#code
  copies: 1
  upgradeable: 'no'
  admin: '0x22796dd28d0c6728b8a978adbf1ad30e69b70179'
value:
  usd: 81
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to transfer and approve by direct call; an EIP-7702 delegation
  keeps relaying.
evidence_level: source
checks:
- id: recover
  source: '0x32d05ff2c94e961fcaafa38233be9b94493ec851'
  file: DinoDoodsContract.sol
  lines:
  - 471
  - 479
  has: ecrecover(
  says: verify() requires the ECDSA-recovered address to equal the named user
  for:
  - evidence-1
  - justification
  - what
- id: relay-fn
  source: '0x32d05ff2c94e961fcaafa38233be9b94493ec851'
  file: DinoDoodsContract.sol
  lines:
  - 407
  - 440
  has: function executeMetaTransaction(
  says: the relay function checks only the signature and the user's nonce; it has no pause, flag or window
  for:
  - what
- id: relay
  source: '0x32d05ff2c94e961fcaafa38233be9b94493ec851'
  file: DinoDoodsContract.sol
  lines:
  - 435
  - 436
  has: abi.encodePacked(functionSignature, userAddress)
  says: executeMetaTransaction calls this contract with the user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x32d05ff2c94e961fcaafa38233be9b94493ec851'
  file: DinoDoodsContract.sol
  line: 127
  has: if (msg.sender == address(this)) {
  says: a relayed call acts as the appended user; any other call acts as msg.sender
  for:
  - evidence-1
  - what
- id: direct-transfer
  source: '0x32d05ff2c94e961fcaafa38233be9b94493ec851'
  file: DinoDoodsContract.sol
  line: 1326
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom lets the holder or an approved caller transfer directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve
  source: '0x32d05ff2c94e961fcaafa38233be9b94493ec851'
  file: DinoDoodsContract.sol
  line: 1306
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll acts for the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x32d05ff2c94e961fcaafa38233be9b94493ec851'
  is: '45000000000000000'
  says: the contract holds 0.045 ETH
  for:
  - whose
- id: withdraw
  source: '0x32d05ff2c94e961fcaafa38233be9b94493ec851'
  file: DinoDoodsContract.sol
  lines:
  - 1759
  - 1767
  has: function withdrawAll() public onlyOwner {
  says: the owner or Rampp pays the contract's ETH out to the project's payees
  for:
  - whose
- id: minted
  call: '0x32d05ff2c94e961fcaafa38233be9b94493ec851'
  fn: currentTokenId()(uint256)
  is: '169'
  says: 169 tokens are minted
  for:
  - notes
- id: closed-mint
  call: '0x32d05ff2c94e961fcaafa38233be9b94493ec851'
  fn: mintingOpen()(bool)
  is: 'false'
  says: public minting is closed at the block
  for:
  - notes
- id: owner
  call: '0x32d05ff2c94e961fcaafa38233be9b94493ec851'
  fn: owner()(address)
  is: '0x22796dd28d0c6728b8a978adbf1ad30e69b70179'
  says: the owner is a live account
  for:
  - notes
- id: owner-code
  code: '0x22796dd28d0c6728b8a978adbf1ad30e69b70179'
  is: delegation
  says: the owner holds an EIP-7702 delegation, which still recovers under EIP-8151
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-32d05ff2, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed: INFORMATIONAL PQ-19; relayed call live, direct twins exist, ETH is operator''s.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (407-440) checks only ECDSA and nonce, no pause, so relay is live; verify() has no ERC-1271 (472); transferFrom/setApprovalForAll act for direct callers via _msgSender"
  claims: "72d9fbffe717f27e4d5db36c2eb96ac761dc1d831dcd2d9ff6dcdba14ea78fbe"
related: []
---

## What happens

This Dino Doods NFT contract runs any of its functions for a user whose ECDSA signature a relayer submits, with no pause or switch. That relay stops for a user whose account takes real code; the same calls stay open to the user directly.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x32d05ff2c94e961fcaafa38233be9b94493ec851#code) requires the ECDSA-recovered address to equal the user, then calls this contract as that user.
- [transferFrom and setApprovalForAll](https://etherscan.io/address/0x32d05ff2c94e961fcaafa38233be9b94493ec851#code) also act for the direct caller, without a signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 407-440) builds the user's MetaTransaction with its nonce, requires verify() to return true, where the ECDSA-recovered address must equal userAddress (line 472), then calls this contract with the user's address appended (lines 435-436). _msgSender (line 1848) reads that appended address when msg.sender is the contract itself (line 127). Every function that uses _msgSender (transfers, approvals, setApprovalForAll, and onlyOwner functions at line 619) is reachable by relay and also by direct call. The relay has no pause, flag or window; only the per-user nonce. At the block 169 tokens are minted, minting is closed (owner can reopen with openMinting), and the contract holds 0.045 ETH of mint proceeds that withdrawAll (owner) or withdrawAllRampp (Rampp) pays to the payees.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: verify() has none (line 472).
- Ruled out: a lock: every relayed function is public and uses _msgSender, which is msg.sender on a direct call (line 127).
- Ruled out: a rated issue: no fixed gas for the recovery (scanner found no gas constant), no replays in the dossier, and no signature held by another party is checked later.
- Ruled out: the owner 0x22796dd2... holds an EIP-7702 delegation at the block, which still recovers under EIP-8151; it can call withdrawAll directly.
- Ruled out: token holdings: Etherscan lists no ERC-20, ERC-721 or ERC-1155 transfers to the address up to the block (a lead, so the card claims nothing about tokens).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
