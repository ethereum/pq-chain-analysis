---
id: cybereve-429c83bd-rotate-signer-before-migrating
format: 2
title: CyberEve mint signers need new keys before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures from a signer whose account has real code stop counting; the owner can replace both keys
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x429c83bdd265673b624c449b4f8545bdf50789aa'
  name: CyberEve
  code: verified
  code_url: https://etherscan.io/address/0x429c83bdd265673b624c449b4f8545bdf50789aa#code
  copies: 1
  upgradeable: 'no'
  admin: '0x333f34c83a9f93628afeed7851c7f76bc8a74fa8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have the owner replace both signer keys with setSignerAddress and setPassSignerAddress before either signer's
  account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x429c83bdd265673b624c449b4f8545bdf50789aa'
  file: contracts/cyber-eve.sol
  line: 182
  has: return _signer == hash.recover(signature);
  says: the signature counts when the ECDSA-recovered address equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: presale
  source: '0x429c83bdd265673b624c449b4f8545bdf50789aa'
  file: contracts/cyber-eve.sol
  line: 72
  has: require(addressSignerValid(_hash, _signature, signerAddress), "unverified_mint");
  says: the presale mint asks the stored signer key
  for:
  - evidence-1
  - what
- id: free
  source: '0x429c83bdd265673b624c449b4f8545bdf50789aa'
  file: contracts/cyber-eve.sol
  line: 94
  has: require(addressSignerValid(_hash, _signature, passSignerAddress), "unverified_mint");
  says: the free mint asks the stored pass signer key
  for:
  - evidence-1
  - what
- id: set-signer
  source: '0x429c83bdd265673b624c449b4f8545bdf50789aa'
  file: contracts/cyber-eve.sol
  lines:
  - 156
  - 158
  has: function setSignerAddress(address _address) public onlyOwner {
  says: the owner replaces the signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-pass
  source: '0x429c83bdd265673b624c449b4f8545bdf50789aa'
  file: contracts/cyber-eve.sol
  lines:
  - 161
  - 163
  has: function setPassSignerAddress(address _address) public onlyOwner {
  says: the owner replaces the pass signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paid-mint
  source: '0x429c83bdd265673b624c449b4f8545bdf50789aa'
  file: contracts/cyber-eve.sol
  lines:
  - 55
  - 60
  has: function mint(uint256 _amount) public payable {
  says: mint takes payment and no signature, while the sale is active
  for:
  - what
- id: withdraw
  source: '0x429c83bdd265673b624c449b4f8545bdf50789aa'
  file: contracts/cyber-eve.sol
  lines:
  - 166
  - 168
  has: payable(msg.sender).transfer(address(this).balance);
  says: the owner withdraws the sale proceeds to itself
  for:
  - notes
- id: owner
  call: '0x429c83bdd265673b624c449b4f8545bdf50789aa'
  fn: owner()(address)
  is: '0x333f34c83a9f93628afeed7851c7f76bc8a74fa8'
  says: the owner that calls the setters and withdraws
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x333f34c83a9f93628afeed7851c7f76bc8a74fa8'
  is: empty
  says: the owner is an account with no code, so it can send the setter calls
  for:
  - evidence-2
  - justification
- id: sale-open
  call: '0x429c83bdd265673b624c449b4f8545bdf50789aa'
  fn: saleActive()(bool)
  is: true
  says: the sale is active at the block
  for:
  - what
- id: signer-slot
  storage: '0x429c83bdd265673b624c449b4f8545bdf50789aa'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000c'
  is: '0x000000000000000000000000e904d85b6b92f0556c0ac05baf094dcd51a889ca'
  says: the stored signer key is 0xe904..89ca
  for:
  - evidence-3
- id: pass-slot
  storage: '0x429c83bdd265673b624c449b4f8545bdf50789aa'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000d'
  is: '0x000000000000000000000001fe42841957cd2a0a474246799dd84ab5101e7b76'
  says: the stored pass signer key is 0xfe42..7b76; the byte above it is the sale flag
  for:
  - evidence-3
- id: signer-code
  code: '0xe904d85b6b92f0556c0ac05baf094dcd51a889ca'
  is: empty
  says: the signer account has no code
  for:
  - evidence-3
- id: pass-code
  code: '0xfe42841957cd2a0a474246799dd84ab5101e7b76'
  is: empty
  says: the pass signer account has no code
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-429c83bd, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: 'agree: what-1 minor: mintPresale is closed at the block (presaleActive false, saleActive true); only mintFree
    is live, though the owner can reopen presale (the card was edited after this answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CyberEve mint signers need new keys before their accounts take real code. CyberEve mints NFTs free
    or in presale when a stored signer key signs the buyer''s request. A signer whose account takes real code stops
    counting; an EIP-7702 delegation keeps working. The owner can replace both keys, and the open sale takes paid
    mints without a signature. Have the owner replace both signer keys with setSignerAddress and setPassSignerAddress
    before either signer''s INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight
    rule): whose set to null (no check shows whose money it is).'
related: []
---

## What happens

CyberEve mints NFTs free or in presale when a stored signer key signs the buyer's request. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner can replace both keys, and the open sale takes paid mints without a signature.

## Evidence

- [addressSignerValid](https://etherscan.io/address/0x429c83bdd265673b624c449b4f8545bdf50789aa#code) accepts a signature if ECDSA recovers the stored signer address.
- [setSignerAddress and setPassSignerAddress](https://etherscan.io/address/0x429c83bdd265673b624c449b4f8545bdf50789aa#code) let the owner replace the keys; the owner has no code at the block.
- Both [signer](https://etherscan.io/address/0xe904d85b6b92f0556c0ac05baf094dcd51a889ca) accounts are stored in the contract and have no code at the block.

## Reviewer notes

### Mechanism

mintPresale (lines 69-88) and mintFree (lines 91-106) call addressSignerValid (lines 181-183), which compares signerAddress or passSignerAddress with the ECDSA-recovered address of the hash; there is no ERC-1271 path. Both keys are stored in slots 12 and 13 and replaced by onlyOwner setters (lines 156-163). At the block both signers and the owner are accounts with no code. mintPresale needs saleActive false and presaleActive true, so it is closed while the sale is open; mintFree needs either flag, so it is open. mint (line 55) takes ETH with no signature while saleActive.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: addressSignerValid (lines 181-183) has none.
- Ruled out: a closed path: saleActive is true at the block, so mintFree is open, and the owner can switch the sale and presale flags.
- Ruled out: a direct path: mint (line 55) gives paid minting with no signature, but not the free pass mint or the presale allocation.
- Ruled out: an effect under EIP-8151 with nobody migrating: the contract sets no gas amount for the recovery.
- Ruled out: the holder of the signer keys: nothing in the source or on chain shows who holds them, so the action asks the owner, who can replace them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
