---
id: mutantwolfpack-828011c7-rotate-signer-before-migrating
format: 2
title: Free mints stop if the mint signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x828011c75c71d2149d4625b3ae9d57e9441a9825'
  name: MutantWolfPack
  code: verified
  code_url: https://etherscan.io/address/0x828011c75c71d2149d4625b3ae9d57e9441a9825#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0eac05884ea59a40de7944e296a6a01f4739fd87'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 24
impact: liveness
action: Set a new signer with setSigner before the current signer's account moves to real code, if free mints are
  to go on.
evidence_level: source
checks:
- id: ecrecover
  source: '0x828011c75c71d2149d4625b3ae9d57e9441a9825'
  file: MutantWolfPack.sol
  line: 2813
  has: return ecrecover(message, v, r, s);
  says: recoverSigner recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp-free
  source: '0x828011c75c71d2149d4625b3ae9d57e9441a9825'
  file: MutantWolfPack.sol
  line: 2649
  has: ))), _signature)== signer, "You have not access for minting");
  says: freeMint requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: cmp-mixed
  source: '0x828011c75c71d2149d4625b3ae9d57e9441a9825'
  file: MutantWolfPack.sol
  line: 2593
  has: ))), _signature)== signer, "You have not access for minting");
  says: publicWithFreeMint requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - what
- id: mint-to-caller
  source: '0x828011c75c71d2149d4625b3ae9d57e9441a9825'
  file: MutantWolfPack.sol
  line: 2667
  has: _mintNFT(msg.sender, _amount);
  says: freeMint mints the tokens to the caller
  for:
  - what
  - whose
- id: freemint-guard
  source: '0x828011c75c71d2149d4625b3ae9d57e9441a9825'
  file: MutantWolfPack.sol
  line: 2653
  has: require(isFreemint == true, "Free mint is not active");
  says: freeMint runs only while isFreemint is set
  for:
  - what
- id: toggle
  source: '0x828011c75c71d2149d4625b3ae9d57e9441a9825'
  file: MutantWolfPack.sol
  line: 2439
  has: function setFreeMintActive() external onlyOwner{
  says: the owner toggles free minting on and off
  for:
  - what
- id: setsigner
  source: '0x828011c75c71d2149d4625b3ae9d57e9441a9825'
  file: MutantWolfPack.sol
  lines:
  - 2349
  - 2351
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x828011c75c71d2149d4625b3ae9d57e9441a9825'
  fn: signer()(address)
  is: '0x8d51be960dd304ca0be6c5b112ff3a99b18b9cdc'
  says: the signer key the free mints trust at the block
  for:
  - justification
  - what
- id: signer-code
  code: '0x8d51be960dd304ca0be6c5b112ff3a99b18b9cdc'
  is: empty
  says: the signer's account has no code at the block, so its signatures still count today
  for:
  - justification
  - what
- id: owner
  call: '0x828011c75c71d2149d4625b3ae9d57e9441a9825'
  fn: owner()(address)
  is: '0x0eac05884ea59a40de7944e296a6a01f4739fd87'
  says: the owner who can set a new signer and switch free minting on
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x0eac05884ea59a40de7944e296a6a01f4739fd87'
  min: 1
  says: the owner account has sent transactions, so it is presumed live
  for:
  - action
  - evidence-2
  - justification
  - what
- id: freeqty
  call: '0x828011c75c71d2149d4625b3ae9d57e9441a9825'
  fn: freemint_qty()(uint256)
  is: 0
  says: no free mints are left in the allocation at the block
  for:
  - what
- id: perwallet
  call: '0x828011c75c71d2149d4625b3ae9d57e9441a9825'
  fn: freeMintPerWallet()(uint256)
  is: 4
  says: each wallet may take up to 4 free mints
  for:
  - notes
- id: isfree
  call: '0x828011c75c71d2149d4625b3ae9d57e9441a9825'
  fn: isFreemint()(bool)
  is: false
  says: free minting is switched off at the block
  for:
  - evidence-2
  - what
- id: setqty
  source: '0x828011c75c71d2149d4625b3ae9d57e9441a9825'
  file: MutantWolfPack.sol
  line: 2419
  has: function setFreeMintQTY(uint256 _qty) external onlyOwner{
  says: the owner can reset the free allocation
  for:
  - what
- id: qty-guard
  source: '0x828011c75c71d2149d4625b3ae9d57e9441a9825'
  file: MutantWolfPack.sol
  line: 2655
  has: require(_amount <= freemint_qty, "Freemint Supply Not Enough For Minting");
  says: freeMint needs free allocation left
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-828011c7, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MutantWolfPack free mints trust one stored signer that the owner (a live key, nonce 42) can replace
    with setSigner; PQ-17 INFORMATIONAL. The path is dormant: free minting is off and its allocation is used up,
    and the owner can reopen both. Off state backed by isFreemint() rather than a raw slot. Refuter agreed; card
    check accepted.'
- who: "reader-75"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines 2593/2649/2813 show both free-mint paths require ecrecover == signer; node reads show signer EOA, owner live (nonce 42), isFreemint false, freemint_qty 0; setSigner onlyOwner"
  claims: "b6a18cf139d3c414b2c21617457d2631540d0d2ade6fcffc42448a4a91640d1d"
related: []
---

## What happens

This NFT collection gives free mints to callers with an ECDSA signature from its stored signer key. Free minting is off and its allocation used up; the owner can reopen both. If the signer's account takes real code, its signatures fail until the owner sets a new one; a 7702 delegation still works.

## Evidence

- [freeMint and publicWithFreeMint](https://etherscan.io/address/0x828011c75c71d2149d4625b3ae9d57e9441a9825#code) recover the signature with ecrecover and require it to equal the stored signer.
- [setSigner](https://etherscan.io/address/0x828011c75c71d2149d4625b3ae9d57e9441a9825#code) lets the owner, an account with sent transactions, replace the signer; free minting is off.

## Reviewer notes

### Mechanism

freeMint (lines 2635-2673) and publicWithFreeMint (lines 2577-2629) hash the caller, the amounts, the caller's free mints so far and a type byte, add the eth_sign prefix, recover the signer with ecrecover (recoverSigner, line 2813) and require it to equal the stored signer (lines 2593, 2649). freeMint then requires isFreemint, the remaining free allocation freemint_qty and the per-wallet cap freeMintPerWallet; publicWithFreeMint also requires isPublicSale, maxMintsPerTransaction, the price and the supply cap (totalSupply + reserved_qty + freemint_qty + amount <= max_supply). setSigner (line 2349, onlyOwner) replaces the signer; setFreeMintActive toggles isFreemint; setFreeMintQTY, setFreeMintLimit, setMaxSupply and setReservedQTY reset the caps, all onlyOwner. No function asks a signer through ERC-1271.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the source has no isValidSignature call; recoverSigner calls ecrecover only (lines 2791-2815).
- Ruled out: a direct twin of the signed free mint: publicSaleMint (line 2551) is a paid mint on other terms, and reservedMint (line 2679) is the owner's own mint from the reserve, so neither is the same act for the same party; the pattern is a stored signer, not a signed shortcut.
- Ruled out: an implementation used only through proxies: the address is the collection itself (no proxy, holds its own token state), with calls in the 90 days to the block.
- Ruled out: a fixed gas amount for the recovery: recoverSigner uses Solidity's ecrecover, which forwards all available gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
