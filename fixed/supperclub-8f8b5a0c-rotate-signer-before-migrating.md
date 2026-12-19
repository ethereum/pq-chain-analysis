---
id: supperclub-8f8b5a0c-rotate-signer-before-migrating
format: 2
title: SupperClub allowlist signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: The mint trusts one stored signer key; if its account takes real code, the check fails until the
  owner replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f8b5a0cc3c0e7da7da4ecb2c8448bdb3fc6f5de'
  name: SupperClub
  code: verified
  code_url: https://etherscan.io/address/0xc66be449f55a8f532154c1f5ea10e70d4534fb82#code
  proxy_of: '0xc66be449f55a8f532154c1f5ea10e70d4534fb82'
  copies: 3
  family: 87b3502087529889c5044b1a6589c783
  upgradeable: 'yes'
  admin: '0x41b4afb13cfce3bfe4aec17014cb4a95be2597a0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: If the sale is reopened, set a fresh signer with setDesignatedSigner before the old signing account takes
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc66be449f55a8f532154c1f5ea10e70d4534fb82'
  file: contracts/utils/SupperClubWhitelist.sol
  lines:
  - 41
  - 44
  has: ECDSAUpgradeable.recover(digest, supper.signature);
  says: the voucher's signature is recovered with the ecrecover precompile and returned for comparison
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc66be449f55a8f532154c1f5ea10e70d4534fb82'
  file: contracts/SupperClubMint.sol
  lines:
  - 86
  - 87
  has: require(getSigner(_whitelist) == designatedSigner, "!Signer");
  says: whitelistMint mints only when the recovered signer equals the stored designatedSigner and the voucher names
    the caller
  for:
  - evidence-1
  - justification
  - what
- id: order
  source: '0xc66be449f55a8f532154c1f5ea10e70d4534fb82'
  file: contracts/SupperClubMint.sol
  lines:
  - 80
  - 86
  has: checkSupply(_amount) { require(getSigner
  says: the supply modifier runs before the signature require, so a sold-out sale reverts before reading any signature
  for:
  - what
- id: supplycheck
  source: '0xc66be449f55a8f532154c1f5ea10e70d4534fb82'
  file: contracts/SupperClubMint.sol
  lines:
  - 38
  - 42
  has: require(_amount + totalSupply() <= maxSupply - ownerCap, "Exceeding Max Supply");
  says: the supply check reverts unless the amount plus the minted total fits under the cap minus the owner reserve
  for:
  - what
- id: rotate
  source: '0xc66be449f55a8f532154c1f5ea10e70d4534fb82'
  file: contracts/SupperClubMint.sol
  lines:
  - 139
  - 142
  has: designatedSigner = _signer;
  says: setDesignatedSigner, onlyOwner, replaces the stored signer with any nonzero address
  for:
  - action
  - evidence-3
  - justification
  - what
- id: onlyowner
  source: '0xc66be449f55a8f532154c1f5ea10e70d4534fb82'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  lines:
  - 55
  - 57
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner functions run only for the address owner() returns
  for:
  - notes
- id: cap
  source: '0xc66be449f55a8f532154c1f5ea10e70d4534fb82'
  file: contracts/SupperClubMint.sol
  lines:
  - 144
  - 147
  has: function setMaxSupply(uint _supply) external onlyOwner {
  says: the owner can raise the supply cap; its require needs only a cap above the minted total
  for:
  - action
  - what
- id: windows
  source: '0xc66be449f55a8f532154c1f5ea10e70d4534fb82'
  file: contracts/SupperClubMint.sol
  lines:
  - 153
  - 176
  has: function setOGEndTime(uint _time) external onlyOwner {
  says: the owner can move both sales' window start and end times with the setOG and setWL setters between these
    lines
  for:
  - action
  - what
- id: signer
  call: '0x8f8b5a0cc3c0e7da7da4ecb2c8448bdb3fc6f5de'
  fn: designatedSigner()(address)
  is: '0xb9c470a28b7500a32f604b365155539153a0f57b'
  says: the stored signer at the block is 0xb9c470a28b7500a32f604b365155539153a0f57b
  for:
  - evidence-1
  - what
- id: signercode
  code: '0xb9c470a28b7500a32f604b365155539153a0f57b'
  is: empty
  says: the signer's account holds no code at the block, so its signatures recover today
  for:
  - what
- id: signernonce
  nonce: '0xb9c470a28b7500a32f604b365155539153a0f57b'
  is: 136
  says: the signer key has sent 136 transactions by the review block
  for:
  - notes
- id: signernonce-earlier
  nonce: '0xb9c470a28b7500a32f604b365155539153a0f57b'
  is: 136
  at: 26092519
  says: the signer key's transaction count is the same at block 26,092,519, so it sent nothing between that block
    and the review block
  for:
  - notes
- id: supply
  call: '0x8f8b5a0cc3c0e7da7da4ecb2c8448bdb3fc6f5de'
  fn: totalSupply()(uint256)
  is: 333
  says: 333 tokens are minted at the block
  for:
  - evidence-2
  - what
- id: maxsupply
  call: '0x8f8b5a0cc3c0e7da7da4ecb2c8448bdb3fc6f5de'
  fn: maxSupply()(uint256)
  is: 333
  says: the supply cap equals the minted total, so the supply check fails for any positive amount
  for:
  - evidence-2
  - what
- id: oglist
  call: '0x8f8b5a0cc3c0e7da7da4ecb2c8448bdb3fc6f5de'
  fn: ogList()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1660309200
  - 1660327200
  - 1
  - 31
  - 30
  says: the OG sale's window ended at timestamp 1660327200 (12 August 2022), with 30 of its 31 spots sold
  for:
  - evidence-2
  - what
- id: wllist
  call: '0x8f8b5a0cc3c0e7da7da4ecb2c8448bdb3fc6f5de'
  fn: wlList()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1660316400
  - 1660327200
  - 1
  - 313
  - 272
  says: the wider allowlist sale's window ended at the same 12 August 2022 time, with 272 of its 313 spots sold
  for:
  - evidence-2
  - what
- id: paused
  call: '0x8f8b5a0cc3c0e7da7da4ecb2c8448bdb3fc6f5de'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused at the block; the supply check, not the pause, stops the signed path
  for:
  - what
- id: owner
  call: '0x8f8b5a0cc3c0e7da7da4ecb2c8448bdb3fc6f5de'
  fn: owner()(address)
  is: '0xc289b502637a29d245bf26d7cff574d1d4494d48'
  says: the owner that can call the setters is 0xc289b502637a29d245bf26d7cff574d1d4494d48
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ownereoa
  code: '0xc289b502637a29d245bf26d7cff574d1d4494d48'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ownernonce
  nonce: '0xc289b502637a29d245bf26d7cff574d1d4494d48'
  min: 29
  says: the owner has sent 29 transactions, so its key is live
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ownerminted
  call: '0x8f8b5a0cc3c0e7da7da4ecb2c8448bdb3fc6f5de'
  fn: ownerMinted()(uint256)
  is: 31
  says: 'the owner allotment is used up: 31 tokens minted by the owner'
  for:
  - notes
- id: ownercap
  call: '0x8f8b5a0cc3c0e7da7da4ecb2c8448bdb3fc6f5de'
  fn: ownerCap()(uint256)
  is: 31
  says: the owner allotment's cap is 31, so ownerMint mints nothing more without a new cap
  for:
  - notes
- id: proxyadmin
  call: '0x41b4afb13cfce3bfe4aec17014cb4a95be2597a0'
  fn: owner()(address)
  is: '0xb9c470a28b7500a32f604b365155539153a0f57b'
  says: the signer address owns the proxy's admin contract, the account that can upgrade the implementation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8f8b5a0c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SupperClub allowlist mint (verified source through the in-use proxy; implementation 0xc66be449):
    whitelistMint recovers the allowlist proof with ECDSAUpgradeable.recover and requires it to equal the stored
    designatedSigner (line 86), replaceable only by the owner''s setDesignatedSigner (139-142); no ERC-1271 selector
    in either encoding. Re-rated LOW to INFORMATIONAL: PQ-17 migration notice, dormant but reopenable — the sale
    closed 12 August 2022 and is minted out (333 of 333, ownerCap 31 spent), so a mint reverts at the supply modifier
    before any signature is read, but the live owner EOA (nonce 29) can raise the cap and move the windows; whoever
    holds the signer key (0xb9c470a2, an operational EOA with 136 transactions that also owns the ProxyAdmin) must
    set a fresh signer before reopening if that account took real code; an EIP-7702 delegation keeps working. whose
    stays empty (0 ETH, free mint). The row stands for three same-code addresses (listed on the lane task); every
    state read here is this address''s own. Author and refuter agree (20 re-run checks); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at the block and cited source lines match; the sale is dormant, not closed (a live owner can reopen), no ERC-1271 twin, no duplicate filed."
  claims: "c905467ce3f74ee8480c78e19fd58c08c8f3b60b4c1ddf5a0c94e820632a0855"
related: []
---

## What happens

Allowlist mints need a signature that recovers to the stored signer. The sale closed in August 2022 and is minted out; a mint reverts before any signature is read. If reopened after the signer's account takes real code, mints fail until the owner sets another signer; a 7702 delegation still works.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xc66be449f55a8f532154c1f5ea10e70d4534fb82#code) mints only when the voucher's signature recovers to the stored designated signer.
- [totalSupply](https://etherscan.io/address/0x8f8b5a0cc3c0e7da7da4ecb2c8448bdb3fc6f5de#readContract) reads 333 against the 333 cap, and both sale windows ended on 12 August 2022.
- [setDesignatedSigner](https://etherscan.io/address/0xc66be449f55a8f532154c1f5ea10e70d4534fb82#code) lets the owner, an account without code, replace the stored signer.

## Reviewer notes

### Mechanism

whitelistMint (contracts/SupperClubMint.sol lines 80-118) runs the nonReentrant and whenNotPaused modifiers, then checkSupply (lines 38-42), which requires _amount > 0 and _amount + totalSupply() <= maxSupply - ownerCap. At block 26,438,999 totalSupply is 333 against a maxSupply of 333, so every call reverts there ("Exceeding Max Supply") before the signature is read. The body then requires getSigner(_whitelist) == designatedSigner (line 86) and _whitelist.userAddress == msg.sender (line 87). getSigner (contracts/utils/SupperClubWhitelist.sol lines 20-44) hashes an EIP-712 typed struct and recovers with ECDSAUpgradeable.recover, the ecrecover precompile; no ERC-1271 path exists. Under EIP-8151 a recovery of an account holding real code returns nothing, so the mint fails for a signer whose account takes real code; an EIP-7702 delegation still recovers. designatedSigner is set at initialize (line 54) and replaceable only by setDesignatedSigner (lines 139-142, onlyOwner); the owner 0xc289b502...d448, an account without code, has sent 29 transactions. The stored signer 0xb9c470a2...f57b holds no code and has sent 136 transactions, none in blocks 26,092,519-26,438,999; the same address owns the proxy's admin contract 0x41b4afb1...97a0, which can upgrade the implementation. The owner can reopen the sale: setMaxSupply (lines 144-147) needs only a cap above the 333 minted, and the window setters (lines 153-176) move both sales' start and end times. The contract is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 path for a signer with code: none. The mint only compares the recovered address with the stored signer (line 86); the verified source holds no isValidSignature call.
- Ruled out: The path closed for good: rejected. The sale is closed and minted out, but the owner can raise the cap (setMaxSupply) and move the windows (the setOG and setWL setters), so a live key can reopen the signed path.
- Ruled out: A direct way to the same act: ownerMint (lines 69-78) mints without a signature, but its allotment is used up (31 minted of the 31 cap), so it is not an open alternative for allowlist buyers.
- Ruled out: A second issue beside the notice: none found. The recovery is called with all gas forwarded (no fixed gas amount in the code), and the study lists no failing transaction or replay for this code.
- Ruled out: No recent use of the signed path: the family's traced window shows 0 calls and no replay exists; the study's table holds 304 recoveries, all from the August 2022 mint (blocks 15,327,127-15,327,726). The fault is read from the verified source alone.
- Ruled out: The row stands for three addresses with this code; their addresses are not in the dossier, and every read here is this address's own at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
