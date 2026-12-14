---
id: ethwalkersportstown-1d547bd7-rotate-signer-before-migrating
format: 2
title: Portstown whitelist key must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The whitelist key works until its account takes real code; the owner can replace it with setSignerAddress.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d547bd71869783903516f10242b3dba77a55ccc'
  name: ETHWalkersPortstown
  code: verified
  code_url: https://etherscan.io/address/0x1d547bd71869783903516f10242b3dba77a55ccc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf5616caba2d9f71c0fe46e6523470cc2f7506148'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Call setSignerAddress with a new key before the current whitelist key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1d547bd71869783903516f10242b3dba77a55ccc'
  file: contracts/ETHWalkersPortstown.sol
  line: 98
  has: address claimSigner = ECDSA.recover(digest, signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x1d547bd71869783903516f10242b3dba77a55ccc'
  file: contracts/ETHWalkersPortstown.sol
  line: 99
  has: require(claimSigner == whitelistSigner, "Invalid Message Signer.");
  says: the recovered address must equal the stored whitelist signer
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: setter
  source: '0x1d547bd71869783903516f10242b3dba77a55ccc'
  file: contracts/ETHWalkersPortstown.sol
  lines:
  - 54
  - 56
  has: function setSignerAddress(address signer) public onlyOwner {
  says: the owner can replace the whitelist signer
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: settimes
  source: '0x1d547bd71869783903516f10242b3dba77a55ccc'
  file: contracts/ETHWalkersPortstown.sol
  lines:
  - 47
  - 52
  has: function setSaleTimes(uint[] memory _newTimes) external onlyOwner {
  says: the owner can change the sale times
  for:
  - what
- id: signer
  call: '0x1d547bd71869783903516f10242b3dba77a55ccc'
  fn: whitelistSigner()(address)
  is: '0x2e1be603C693839CE29a6ff48de5cdD2Da017699'
  says: the stored whitelist signer
  for:
  - what
- id: owner
  call: '0x1d547bd71869783903516f10242b3dba77a55ccc'
  fn: owner()(address)
  is: '0xF5616cabA2D9F71c0Fe46e6523470CC2F7506148'
  says: the owner
  for:
  - action
  - justification
  - what
- id: signercode
  code: '0x2e1be603c693839ce29a6ff48de5cdd2da017699'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: endsale
  call: '0x1d547bd71869783903516f10242b3dba77a55ccc'
  fn: endSale()(uint256)
  is: '1655445600'
  says: the sale ended on 2022-06-17 (timestamp), long before the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1d547bd7, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Portstown whitelist key must rotate before its account takes real code. PQ-17 INFORMATIONAL (a
    migration notice), was LOW. Filed as confirmed. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines 98-99 recover via ECDSA and require whitelistSigner (no code at block); setSignerAddress is onlyOwner; endSale 1655445600 passed, setSaleTimes can reopen; no ERC-1271."
  claims: "ce91699f6d4f8b0ea1c10a0a9ad7710ea9e4914447718754e385dac329e061cb"
related: []
---

## What happens

The presale mint accepts a signature only if ECDSA recovers it to the stored whitelist signer, an account without code. If that account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The sale ended in June 2022; the owner can reopen it.

## Evidence

- [presaleMintETHWalkersPortstown](https://etherscan.io/address/0x1d547bd71869783903516f10242b3dba77a55ccc#code) recovers the signature and requires it to equal whitelistSigner.
- [setSignerAddress](https://etherscan.io/address/0x1d547bd71869783903516f10242b3dba77a55ccc#code) lets the owner replace the whitelist signer.

## Reviewer notes

### Mechanism

presaleMintETHWalkersPortstown (ETHWalkersPortstown.sol 83-103) hashes an EIP-712 entry for msg.sender, recovers it with ECDSA.recover and requires equality with whitelistSigner, then mints up to 4 per wallet. setSignerAddress (54-56) is onlyOwner. The owner and the signer are accounts without code at the block. The window (preSale..endSale) is owner-settable by setSaleTimes (47-52); at the block it is over. No ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the function has none (lines 98-99).
- Ruled out: publicMint and the season-one claim use no signature (lines 58-70, 105-113); the contract refuses callers with code (isContract), so those paths are unaffected by this change.
- Ruled out: holdings: not claimed; the card says nothing about what the contract holds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
