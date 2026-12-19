---
id: gardenpointissue1-feffc0e5-rotate-signer-before-migrating
format: 2
title: GardenPoint's private sale stops if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the signer's account takes real code, and the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfeffc0e5c9575576c1922978102afa2d803dc93f'
  name: GardenPointIssue1
  code: verified
  code_url: https://etherscan.io/address/0xfeffc0e5c9575576c1922978102afa2d803dc93f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x83739a8ec78f74ed2f1e6256fea391db01f1566f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 103
impact: liveness
action: Replace the private-sale signer with setSigner before that signer's account takes real code, and before
  the sale is reopened.
evidence_level: source
checks:
- id: signer-compare
  source: '0xfeffc0e5c9575576c1922978102afa2d803dc93f'
  file: contracts/project/kometh/gardenpoint/GardenPointIssue1.sol
  lines:
  - 162
  - 172
  has: signer ==
  says: privateSaleMint requires the recovered voucher signer to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: delegate-compare
  source: '0xfeffc0e5c9575576c1922978102afa2d803dc93f'
  file: contracts/project/kometh/gardenpoint/GardenPointIssue1.sol
  lines:
  - 213
  - 223
  has: signer ==
  says: delegateMint checks the same stored signer for a mint to another recipient
  for:
  - what
- id: recover
  source: '0xfeffc0e5c9575576c1922978102afa2d803dc93f'
  file: contracts/project/kometh/gardenpoint/GardenPointIssue1.sol
  line: 292
  has: return ECDSA.recover(digest, _sign);
  says: the voucher is recovered with ECDSA only
  for:
  - evidence-1
  - what
- id: zero-revert
  source: '0xfeffc0e5c9575576c1922978102afa2d803dc93f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 171
  has: if (signer == address(0))
  says: a recovery that yields no address is turned into an error
  for:
  - justification
  - what
- id: throw
  source: '0xfeffc0e5c9575576c1922978102afa2d803dc93f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: that error reverts the mint
  for:
  - what
- id: setsigner
  source: '0xfeffc0e5c9575576c1922978102afa2d803dc93f'
  file: contracts/project/kometh/gardenpoint/GardenPointIssue1.sol
  lines:
  - 327
  - 329
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner replaces the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setstage
  source: '0xfeffc0e5c9575576c1922978102afa2d803dc93f'
  file: contracts/project/kometh/gardenpoint/GardenPointIssue1.sol
  lines:
  - 320
  - 322
  has: function setStage(Stage _stage) external onlyOwner {
  says: the owner sets any stage, including the private ones
  for:
  - evidence-2
  - what
- id: onlyowner
  source: '0xfeffc0e5c9575576c1922978102afa2d803dc93f'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 42
  - 45
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner compares the caller with owner()
  for:
  - what
- id: owner
  call: '0xfeffc0e5c9575576c1922978102afa2d803dc93f'
  fn: owner()(address)
  is: '0x83739a8ec78f74ed2f1e6256fea391db01f1566f'
  says: the owner at the block
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x83739a8ec78f74ed2f1e6256fea391db01f1566f'
  is: empty
  says: the owner is an account, not a contract
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0x83739a8ec78f74ed2f1e6256fea391db01f1566f'
  min: 1
  says: the owner key has sent transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfeffc0e5c9575576c1922978102afa2d803dc93f'
  fn: signer()(address)
  is: '0xf4c363b4acfb4526f236b5b8c5168e080a3128d1'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0xf4c363b4acfb4526f236b5b8c5168e080a3128d1'
  is: empty
  says: the signer account has no real code, so its signatures recover today
  for:
  - evidence-3
  - what
- id: no-1271
  selector: '0xfeffc0e5c9575576c1922978102afa2d803dc93f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 check for a signer with real code
  for:
  - evidence-3
- id: stage
  call: '0xfeffc0e5c9575576c1922978102afa2d803dc93f'
  fn: stage()(uint8)
  is: 4
  says: the sale stage at the block is 4
  for:
  - action
  - evidence-2
  - what
- id: stage-enum
  source: '0xfeffc0e5c9575576c1922978102afa2d803dc93f'
  file: contracts/project/kometh/IKomethAppImplementation.sol
  lines:
  - 8
  - 14
  has: Ended
  says: Ended is the fifth stage, value 4
  for:
  - evidence-2
  - what
- id: stage-guard
  source: '0xfeffc0e5c9575576c1922978102afa2d803dc93f'
  file: contracts/project/kometh/gardenpoint/GardenPointIssue1.sol
  line: 160
  has: require(stage == Stage.Private || stage == Stage.Mint, "STAGE_NMATCH");
  says: signed mints need the Private or Mint stage
  for:
  - what
- id: mint-reverts
  call: '0xfeffc0e5c9575576c1922978102afa2d803dc93f'
  fn: privateSaleMint(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bytes)
  args:
  - 10000000000000000
  - 1
  - 1
  - 1
  - 9999999999
  - 0
  - 0
  - 0x
  reverts_with: STAGE_NMATCH
  says: at the block the private-sale mint reverts on the stage check
  for:
  - evidence-2
  - what
- id: nonce-guard
  source: '0xfeffc0e5c9575576c1922978102afa2d803dc93f'
  file: contracts/project/kometh/gardenpoint/GardenPointIssue1.sol
  lines:
  - 176
  - 190
  has: userNonce[msg.sender]++;
  says: the sender's nonce is checked, then incremented with the mint as the last state changes
  for:
  - notes
- id: sale-price
  call: '0xfeffc0e5c9575576c1922978102afa2d803dc93f'
  fn: privateSales(uint256)(uint256,uint256,uint256,uint256,uint256)
  args:
  - 0
  is:
  - 10000000000000000
  - 0
  - 0
  - 0
  - 0
  says: the stored private sale has a price of 1e16 wei and zero limits; the limits used come from the voucher
  for:
  - notes
- id: mintto-guard
  source: '0xfeffc0e5c9575576c1922978102afa2d803dc93f'
  file: contracts/project/kometh/gardenpoint/GardenPointIssue1.sol
  lines:
  - 138
  - 145
  has: external onlyAuthorizedAddress
  says: mintTo is open only to the owner and the addresses it authorizes
  for:
  - notes
- id: public-limits
  call: '0xfeffc0e5c9575576c1922978102afa2d803dc93f'
  fn: publicSale()(uint256,uint256,uint256,uint256)
  is:
  - 10000000000000000
  - 0
  - 0
  - 0
  says: the public sale's stored transaction and wallet limits are 0, so it mints nothing
  for:
  - notes
- id: supply
  call: '0xfeffc0e5c9575576c1922978102afa2d803dc93f'
  fn: totalSupply()(uint256)
  is: 16410
  says: 16,410 tokens are minted
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-feffc0e5, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GardenPointIssue1''s private and delegate mints check an ECDSA signature against one stored signer,
    which setSigner (onlyOwner, owner a live EOA with nonce 268) replaces, so the key holder rotates before its
    account takes real code. Re-rated LOW to INFORMATIONAL (migration notice, PQ-17). Dormant, not closed: stage
    4 (Ended) makes the mint revert STAGE_NMATCH, but setStage is onlyOwner and can reopen it; the signed voucher
    supplies the limits. Refuter agreed; no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setSigner (327-329) writes the slot privateSaleMint reads, owner a live EOA (nonce 268); stage 4 Ended and setStage onlyOwner, so dormant; no 1271 in the code"
  claims: "09c6d8a4a8eb9cfd2cee1d442d74ed9729c1ad9ad510af821982ea4c11fe6b30"
related: []
---

## What happens

Buyers on this NFT's private list mint only when the recovered voucher signer equals its stored key. If that key's account takes real code, mints revert until setSigner replaces it; an EIP-7702 delegation works. The sale is dormant: its stage is Ended, so mints revert; the owner can set it back.

## Evidence

- The [verified source](https://etherscan.io/address/0xfeffc0e5c9575576c1922978102afa2d803dc93f#code) compares the recovered voucher signer with the stored signer; the owner replaces it with setSigner.
- The [stage](https://etherscan.io/address/0xfeffc0e5c9575576c1922978102afa2d803dc93f) is 4 (Ended) now: privateSaleMint reverts with STAGE_NMATCH, and the owner can call setStage to reopen it.
- The [contract](https://etherscan.io/address/0xfeffc0e5c9575576c1922978102afa2d803dc93f#code) has no ERC-1271 check for a signer with real code, and the signer account has none today.

## Reviewer notes

### Mechanism

privateSaleMint (lines 150-198) and delegateMint (lines 200-249) first require stage Private or Mint (line 160), then require signer == _verifyPrivateSale(...) (lines 162-172, 213-223), which hashes an EIP-712 PrivateSale message and returns ECDSA.recover(digest, sig) (line 292). OpenZeppelin turns a zero recovery into revert("ECDSA: invalid signature") (ECDSA.sol lines 169-171, 27); no branch asks a signer with code through ERC-1271. signer is storage (line 34), set in the constructor (line 78) and by setSigner (lines 327-329, onlyOwner). After the signature the path checks the sender's nonce (line 176), the signed deadline (177), tx limit (178), wallet limit (180) and the stored price (184), then increments userNonce and PrivateSaleMinter and mints (lines 188-190). None of these closes the path for good: a fresh buyer's nonce is 0, the deadline and limits come from the voucher the signer signs, and the price is set by the owner (setPrivateSale, lines 295-300). At block 26,438,999 stage() is 4 (Ended), so both mints revert on line 160; the owner, an EOA with nonce 268, can call setStage (lines 320-322) to reopen them. The signer 0xf4c363b4acfb4526f236b5b8c5168e080a3128d1 has no code and nonce 0 (never sent a transaction; presumed live). 16,410 tokens are minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with real code: _verifyPrivateSale only returns ECDSA.recover (lines 270-293), and isValidSignature(bytes32,bytes) is absent from the runtime code.
- Ruled out: the path closed for good: the stage is Ended at the block, but setStage is onlyOwner and the owner is an EOA with nonce 268, so the private stages can be reopened.
- Ruled out: something failing with nobody migrating: the recovery forwards all gas (Solidity's ecrecover), the scan records no fixed gas amount, and the dossier lists no replay of this contract.
- Ruled out: a direct path on the same terms for buyers: mintTo (lines 138-145) is for the owner or an authorized address only, and publicSaleMint is a separate sale whose stored txLimit and walletLimit are 0.
- Ruled out: the key unset or already a contract: signer() is 0xf4c363b4acfb4526f236b5b8c5168e080a3128d1, an account with no code at the block.
- Ruled out: a proxy or a copy: this address runs its own code, the tool read no proxy and no delegation, and its code family has one address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
