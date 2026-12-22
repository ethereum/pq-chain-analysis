---
id: reservax-15526af8-fixed-signer
format: 2
title: ReservaX pre-sale buyers are refused if its signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The pre-sale trusts one key that no function replaces; the sale is closed and the owner can open
  one without signatures.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  name: ReservaX
  code: verified
  code_url: https://etherscan.io/address/0x15526af86721e8265139e4f3d759c343ac1d53ce#code
  copies: 1
  upgradeable: 'no'
  admin: '0xca9a636963ba3a2928dd93110bad5fce1f652a3b'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before the signer account takes real code, plan any new sale as a public sale, which needs no signature,
  with raised caps.
evidence_level: source
checks:
- id: signer-set
  source: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  file: ReservaX.sol
  lines:
  - 1308
  - 1315
  has: signerRole = _signerRole;
  says: the constructor sets the signer; no other line of the contract assigns it
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  file: ReservaX.sol
  lines:
  - 1324
  - 1327
  has: require(isValidAccessMessage(msg.sender, _v, _r, _s)
  says: the pre-sale gate reverts unless the signature for the caller is valid
  for:
  - evidence-2
  - what
- id: early
  source: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  file: ReservaX.sol
  lines:
  - 1330
  - 1337
  has: external payable whenNotPaused onlyValidAccess(_v, _r, _s) {
  says: earlyPurchase runs behind the signature gate, inside the pre-sale window
  for:
  - what
- id: hash
  source: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  file: ReservaX.sol
  line: 1396
  has: bytes32 hash = keccak256(abi.encodePacked(this, _add));
  says: the signed message names this contract and the buyer
  for:
  - evidence-2
  - what
- id: compare
  source: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  file: ReservaX.sol
  line: 1397
  has: return signerRole ==  ecrecover(
  says: the recovered address must equal signerRole
  for:
  - action
  - evidence-1
  - justification
  - what
- id: origin
  source: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  file: ReservaX.sol
  line: 1350
  has: require(msg.sender == tx.origin
  says: the buyer sends the purchase from its own account
  for:
  - evidence-2
  - what
- id: mint
  source: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  file: ReservaX.sol
  lines:
  - 1352
  - 1355
  has: _mint(msg.sender, index, amount, "");
  says: a purchase takes ETH and mints the token to the caller
  for:
  - what
- id: public
  source: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  file: ReservaX.sol
  lines:
  - 1340
  - 1346
  has: function publicPurchase( uint256 amount, uint256 index) external payable whenNotPaused {
  says: publicPurchase takes no signature and uses the same purchase step
  for:
  - action
  - justification
  - what
- id: windows
  source: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  file: ReservaX.sol
  lines:
  - 1359
  - 1365
  has: preSaleWindowCloses = _preSaleWindowCloses;
  says: the owner can set new windows for both sales
  for:
  - action
  - evidence-3
  - justification
  - what
- id: maxsupply
  source: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  file: ReservaX.sol
  lines:
  - 1376
  - 1378
  has: maxSupplyEach = _maxSupplyEach;
  says: the owner can raise the supply caps
  for:
  - notes
- id: withdraw
  source: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  file: ReservaX.sol
  lines:
  - 1423
  - 1428
  has: function withdraw() external onlyOwner nonReentrant {
  says: the owner withdraws the sale's ETH
  for:
  - whose
- id: withdraw-to
  source: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  file: ReservaX.sol
  lines:
  - 1446
  - 1456
  has: 'addresses[0].call{value: amount1}'
  says: the withdrawal pays the addresses the team configured
  for:
  - whose
- id: signer
  call: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  fn: signerRole()(address)
  is: '0xa65aae78edef916d4102ba7b5672068c0d35fbff'
  says: the signer key's account
  for:
  - what
- id: signer-code
  code: '0xa65aae78edef916d4102ba7b5672068c0d35fbff'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  fn: owner()(address)
  is: '0xca9a636963ba3a2928dd93110bad5fce1f652a3b'
  says: the contract has an owner at the block
  for:
  - what
- id: owner-code
  code: '0xca9a636963ba3a2928dd93110bad5fce1f652a3b'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: reopen
  call: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  fn: setWindows(uint256,uint256,uint256,uint256)()
  args:
  - 1
  - 4000000000
  - 1
  - 4000000000
  from: '0xca9a636963ba3a2928dd93110bad5fce1f652a3b'
  is: 0x
  says: a simulated call from the owner to set new windows succeeds
  for:
  - what
- id: not-paused
  call: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - notes
- id: pre-closes
  call: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  fn: preSaleWindowCloses()(uint256)
  is: '1651358231'
  says: the pre-sale window ended on 2022-04-30
  for:
  - evidence-3
  - justification
  - what
- id: pub-closes
  call: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  fn: publicWindowCloses()(uint256)
  is: '1648676146'
  says: the public window ended on 2022-03-30
  for:
  - evidence-3
  - justification
  - what
- id: closed
  call: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  fn: publicPurchase(uint256,uint256)()
  args:
  - 1
  - 0
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: Janela de compra para public sale esta fechada.
  says: a public purchase is refused at the block because the window is closed
  for:
  - evidence-3
- id: supply
  call: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  fn: totalSupply(uint256)(uint256)
  args:
  - 0
  is: '83'
  says: 83 of token 0 exist
  for:
  - what
- id: cap
  call: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  fn: maxSupplyEach(uint256)(uint8)
  args:
  - 0
  is: '83'
  says: the cap of token 0 is 83
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  is: '1'
  says: the contract holds 1 wei
  for:
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; a delegation still recovers; only the account's
    own code can vouch
  for:
  - action
  - what
- id: raisex
  call: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  fn: setMaxSupply(uint8[])()
  args:
  - - 255
    - 255
  is: 0x
  from: '0xca9a636963ba3a2928dd93110bad5fce1f652a3b'
  says: the owner can raise the caps
  for:
  - action
  - what
- id: capx
  source: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  file: ReservaX.sol
  lines:
  - 1349
  - 1356
  has: require(totalSupply(index) + amount <= maxSupplyEach[index]
  says: both sale paths refuse a purchase above the cap of the token
  for:
  - action
  - what
- id: setcapx
  source: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  file: ReservaX.sol
  lines:
  - 1376
  - 1378
  has: maxSupplyEach = _maxSupplyEach;
  says: the caps are changed by another owner function
  for:
  - what
- id: cap1x
  call: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  fn: maxSupplyEach(uint256)(uint8)
  args:
  - 1
  is: '83'
  says: the cap of token 1 is 83
  for:
  - what
- id: sup1x
  call: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  fn: totalSupply(uint256)(uint256)
  args:
  - 1
  is: '83'
  says: the supply of token 1 is 83
  for:
  - what
- id: cap2x
  call: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  fn: maxSupplyEach(uint256)(uint8)
  args:
  - 2
  is: '83'
  says: the cap of token 2 is 83
  for:
  - what
- id: sup2x
  call: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  fn: totalSupply(uint256)(uint256)
  args:
  - 2
  is: '83'
  says: the supply of token 2 is 83
  for:
  - what
- id: cap3x
  call: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  fn: maxSupplyEach(uint256)(uint8)
  args:
  - 3
  is: '83'
  says: the cap of token 3 is 83
  for:
  - what
- id: sup3x
  call: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  fn: totalSupply(uint256)(uint256)
  args:
  - 3
  is: '83'
  says: the supply of token 3 is 83
  for:
  - what
- id: cap4x
  call: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  fn: maxSupplyEach(uint256)(uint8)
  args:
  - 4
  is: '83'
  says: the cap of token 4 is 83
  for:
  - what
- id: sup4x
  call: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  fn: totalSupply(uint256)(uint256)
  args:
  - 4
  is: '83'
  says: the supply of token 4 is 83
  for:
  - what
- id: cap5x
  call: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  fn: maxSupplyEach(uint256)(uint8)
  args:
  - 5
  is: '83'
  says: the cap of token 5 is 83
  for:
  - what
- id: sup5x
  call: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  fn: totalSupply(uint256)(uint256)
  args:
  - 5
  is: '83'
  says: the supply of token 5 is 83
  for:
  - what
- id: cap6x
  call: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  fn: maxSupplyEach(uint256)(uint8)
  args:
  - 6
  is: '0'
  says: the cap of token 6 is 0
  for:
  - what
- id: cap7x
  call: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  fn: maxSupplyEach(uint256)(uint8)
  args:
  - 7
  is: '0'
  says: the cap of token 7 is 0
  for:
  - what
- id: cap8x
  call: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  fn: maxSupplyEach(uint256)(uint8)
  args:
  - 8
  is: '0'
  says: the cap of token 8 is 0
  for:
  - what
- id: cap9x
  call: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  fn: maxSupplyEach(uint256)(uint8)
  args:
  - 9
  is: '0'
  says: the cap of token 9 is 0
  for:
  - what
- id: cap10x
  call: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  fn: maxSupplyEach(uint256)(uint8)
  args:
  - 10
  is: '0'
  says: the cap of token 10 is 0
  for:
  - what
- id: cap11x
  call: '0x15526af86721e8265139e4f3d759c343ac1d53ce'
  fn: maxSupplyEach(uint256)(uint8)
  args:
  - 11
  is: '0'
  says: the cap of token 11 is 0
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-15526af8, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: setting new windows alone reopens nothing: tokens 0 to 5 are at their cap (83 of 83 each)
    and tokens 6 to 11 have a cap of 0. The card should say that all released tokens are sold and that a new sale
    needs the owner to raise the caps as well as set the window. Severity, pattern and unfixed hold. (the card was
    edited after this answer)'
- who: reader-190, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: ReservaX: the pre-sale needs a signature of one key set at deployment, and buyers submit it.
    PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). Dormant: both sales ended in
    2022 and sold out; the owner can raise the caps and reopen. Refuter disagreed on one sentence; corrected.'
- who: "reader-190"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: ReservaX: the pre-sale needs a signature of one key set at deployment, and buyers submit it. PQ-17 INFORMATIONAL, liveness, unfixed third-party ("
  claims: "3362d7b1cfe5fef4ddca503c8b231a3940f2c96191958561a6f014b9bd9b40f5"
related: []
---

## What happens

ReservaX sells NFTs; its pre-sale needs a signature from one key set at deployment. If that account takes real code, pre-sale buyers are refused and cannot make it vouch. Both sales ended in 2022, sold out. The owner can raise the caps and reopen; the public sale needs no signature.

## Evidence

- The [verified source](https://etherscan.io/address/0x15526af86721e8265139e4f3d759c343ac1d53ce#code) compares the recovered address with a signer that the constructor sets.
- A pre-sale signature names the buyer, and [the buyer sends the purchase](https://etherscan.io/address/0x15526af86721e8265139e4f3d759c343ac1d53ce#code) from its own account.
- The [sale windows](https://etherscan.io/address/0x15526af86721e8265139e4f3d759c343ac1d53ce#readContract) ended in March and April 2022; the owner can set new ones.

## Reviewer notes

### Mechanism

earlyPurchase (lines 1330-1337) runs whenNotPaused and onlyValidAccess, which calls isValidAccessMessage(msg.sender, v, r, s) (1324-1327). That function hashes this contract's address and the buyer, adds the personal-message prefix, calls ecrecover and compares the result with signerRole (1395-1398). signerRole is written once, in the constructor (1313); no setter exists and the contract is not a proxy. When the comparison is false the modifier reverts. When it passes and the pre-sale window is open, _purchase (1349-1356) takes the ETH and mints to msg.sender, which must be tx.origin. Under EIP-8151 ecrecover returns nothing for a signer with real code, so earlyPurchase reverts for each buyer; an EIP-7702 delegation keeps recovering. Not covered by the amended text: the buyer has to send the call and is not the signer, so it cannot make the signer vouch. State at the block: not paused, but both windows are past (pre-sale 1651358231, public 1648676146), so the signed path is dormant. Token 0 stands at 83 of a cap of 83, so more of it would also need setMaxSupply. The owner, an account without code, can call setWindows and setMaxSupply. publicPurchase (1340-1346) uses the same _purchase and prices with no signature. New windows alone sell nothing: tokens 0 to 5 are at their cap of 83 and tokens 6 to 11 have a cap of 0, so the owner must also call setMaxSupply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a function that replaces the key: signerRole is assigned only in the constructor (line 1313), and the owner functions (lines 1359-1421) write other variables.
- Ruled out: an upgrade: the scaffold found no proxy slot, no DELEGATECALL and no upgrade function.
- Ruled out: the signer sending the purchase for a buyer: the signature covers msg.sender (lines 1325 and 1396), the token goes to msg.sender (line 1355), and msg.sender must be tx.origin (line 1350).
- Ruled out: a path closed for good: setWindows and setMaxSupply are owner functions, and a simulated setWindows from the owner succeeds at the block.
- Ruled out: an unset signer or one that already has code: signerRole is a nonzero address without code at the block.
- Ruled out: a fixed gas amount: line 1397 calls ecrecover through Solidity, which forwards the remaining gas.
- Ruled out: an ERC-1271 path for a signer with real code: isValidAccessMessage has none (lines 1395-1398).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
