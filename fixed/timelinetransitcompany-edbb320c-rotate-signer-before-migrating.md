---
id: timelinetransitcompany-edbb320c-rotate-signer-before-migrating
format: 2
title: Mint signer key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the key's account takes real code; the owner can then set a new key. The sale is closed.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xedbb320ce1410081274c6b331a415c99139c50cf'
  name: TimelineTransitCompany
  code: verified
  code_url: https://etherscan.io/address/0xedbb320ce1410081274c6b331a415c99139c50cf#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc44ed96ec391bcc5c96c3e9ac8c3e00bfe4552be'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the system key with setSystemAddress, from the owner account, before moving that key's account to
  real code.
evidence_level: source
checks:
- id: recover
  source: '0xedbb320ce1410081274c6b331a415c99139c50cf'
  file: contracts/TTC.sol
  line: 231
  has: return signedHash.recover(signature) == systemAddress;
  says: the signature is recovered with ECDSA and compared with systemAddress; there is no other path
  for:
  - evidence-1
  - what
- id: publicmint
  source: '0xedbb320ce1410081274c6b331a415c99139c50cf'
  file: contracts/TTC.sol
  line: 169
  has: require(isValidSignature(keccak256(abi.encodePacked(msg.sender, _amount, _nonce)), _signature), "Invalid
    signature");
  says: the public mint requires the signature
  for:
  - what
- id: setter
  source: '0xedbb320ce1410081274c6b331a415c99139c50cf'
  file: contracts/TTC.sol
  line: 260
  has: function setSystemAddress(address _systemAddress) external onlyOwner {
  says: the owner can replace the system key
  for:
  - action
  - evidence-2
  - justification
- id: setstate
  source: '0xedbb320ce1410081274c6b331a415c99139c50cf'
  file: contracts/TTC.sol
  line: 288
  has: function setMintState(uint256 status) external onlyOwner {
  says: the owner can change the mint state
  for:
  - what
- id: withdraw
  source: '0xedbb320ce1410081274c6b331a415c99139c50cf'
  file: contracts/TTC.sol
  line: 316
  has: function withdrawFunds() external onlyOwner {
  says: the sale's ETH goes to a withdraw address the owner sets
  for:
  - notes
- id: owner
  call: '0xedbb320ce1410081274c6b331a415c99139c50cf'
  fn: owner()(address)
  is: '0xC44eD96Ec391bcc5C96c3E9AC8C3E00BFE4552Be'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sysaddr
  call: '0xedbb320ce1410081274c6b331a415c99139c50cf'
  fn: systemAddress()(address)
  is: '0xd795cFb1FCEAEbE096255E652e19265C7895EfeE'
  says: the system key is set
  for:
  - evidence-1
  - what
- id: syscode
  code: '0xd795cfb1fceaebe096255e652e19265c7895efee'
  is: empty
  says: the system key's account has no code at the block
  for:
  - what
- id: mintstate
  call: '0xedbb320ce1410081274c6b331a415c99139c50cf'
  fn: _mintState()(uint8)
  is: '0'
  says: the mint state is CLOSED (0) at the block
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-edbb320c, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Mint signer key must be replaced before its account takes real code. The public mint needs a signature
    from a server key stored in the contract, today an ordinary account. If that account takes real code, its signatures
    stop counting and the mint reverts; an EIP-7702 delegation keeps working. The sale is closed now; the owner
    can reopen it. Replace the system key with setSystemAddress, from the owner account, before moving that key''s
    account to INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule):
    whose set to null (no check shows whose money it is).'
related: []
---

## What happens

The public mint needs a signature from a server key stored in the contract, today an ordinary account. If that account takes real code, its signatures stop counting and the mint reverts; an EIP-7702 delegation keeps working. The sale is closed now; the owner can reopen it.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xedbb320ce1410081274c6b331a415c99139c50cf#code) recovers the signer with ECDSA and compares it with systemAddress.
- [setSystemAddress](https://etherscan.io/address/0xedbb320ce1410081274c6b331a415c99139c50cf#code) lets the owner replace that key.

## Reviewer notes

### Mechanism

publicMint (lines 161-174) requires the mint state OPEN and a signature over sender, amount and nonce. isValidSignature (228-232) requires systemAddress to be set, then recovers the signer with OpenZeppelin ECDSA.recover and compares it with systemAddress. ECDSA.recover reverts when ecrecover returns nothing, which is what EIP-8151 makes it do for an account with real code. setSystemAddress (260-262, onlyOwner) replaces the key; the owner is an ordinary account at the block. The mint state is CLOSED, so no signature is checked now; setMintState (288-291, onlyOwner) reopens it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature has none (lines 228-232).
- Ruled out: a fixed gas amount: the only recovery is the library's ecrecover, with no gas argument.
- Ruled out: other ways to mint: presaleMint needs no signature but only in the PRESALE state, and promoMint and teamMint are owner-only; none of them is the signed path.
- Ruled out: the key is not unset: systemAddress is set at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
