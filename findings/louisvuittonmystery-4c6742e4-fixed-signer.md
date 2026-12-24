---
id: louisvuittonmystery-4c6742e4-fixed-signer
format: 2
title: Whitelist minting stops if the deployer's key account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c6742e4ea5fffff814f811047f77637b804f35f'
  name: LouisVuittonMystery
  code: verified
  code_url: https://etherscan.io/address/0x4c6742e4ea5fffff814f811047f77637b804f35f#code
  copies: 14
  family: 554106fc5c71f492d2309d1ba87705f3
  upgradeable: 'no'
  admin: '0xd31bc041afe189d85d713ceea8ec6472631485d7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code while whitelist mints are needed; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: recover
  source: '0x4c6742e4ea5fffff814f811047f77637b804f35f'
  file: LouisVuittonMystery.sol
  lines:
  - 683
  - 690
  has: require(_signerAddress == keccak256(
  says: whitelistMint requires the recovered address to equal the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x4c6742e4ea5fffff814f811047f77637b804f35f'
  file: LouisVuittonMystery.sol
  lines:
  - 632
  - 635
  has: _signerAddress = msg.sender;
  says: the constructor sets the signer to the deployer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: public
  source: '0x4c6742e4ea5fffff814f811047f77637b804f35f'
  file: LouisVuittonMystery.sol
  lines:
  - 676
  - 681
  has: function publicMint(uint numTokens) external payable {
  says: publicMint sells without a signature
  for:
  - what
- id: slot
  storage: '0x4c6742e4ea5fffff814f811047f77637b804f35f'
  slot: '0xd'
  is: '0x000000000000000000000000d31bc041afe189d85d713ceea8ec6472631485d7'
  says: the stored signer is the owner and deployer
  for:
  - justification
  - what
- id: supply
  call: '0x4c6742e4ea5fffff814f811047f77637b804f35f'
  fn: totalSupply()(uint256)
  is: '1'
  says: one token minted
  for:
  - what
- id: max
  call: '0x4c6742e4ea5fffff814f811047f77637b804f35f'
  fn: maxSupply()(uint256)
  is: '3333'
  says: max supply 3,333
  for:
  - what
- id: who-sends
  source: '0x4c6742e4ea5fffff814f811047f77637b804f35f'
  file: 'LouisVuittonMystery.sol'
  line: 688
  has: 'bytes32(uint256(uint160(msg.sender)))'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-4c6742e4, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: LouisVuittonMystery-style NFT (verified): whitelistMint compares the ECDSA-recovered address with
    a signer the constructor set to the deployer, a key account; no function replaces it and no ERC-1271 path exists,
    so this is a fixed signer, not a key to rotate. Moved to fixed-signer, INFORMATIONAL PQ-17 (was LOW); publicMint
    sells without a signature. The refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source checks show whitelistMint compares ECDSA recover with a signer set only in the constructor (slot 0xd = deployer, an EOA at the block), and publicMint needs no signature; breaks only if that holder takes real code, so INFORMATIONAL PQ-17 migration-notice with a sound action."
  claims: "ccabb6e5533a6a230865c843080a07b2b160b697ce52cf756916c9d3571c1ceb"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "fbd625e82df71f04944e0549fcf6c17f39ac668ab2280f5cf8eb498e716b0b3b"
related: []
---

## What happens

whitelistMint lets a buyer mint with a signature from a key set to the deployer at deployment. If that key's account takes real code, whitelist mints fail and buyers can't make it vouch; publicMint still sells at the set price. One token of 3,333 has been minted.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x4c6742e4ea5fffff814f811047f77637b804f35f#code) requires the ECDSA-recovered signer to equal a private signer address, set to the deployer in the constructor.

## Reviewer notes

### Mechanism

whitelistMint (lines 683-692) recovers an Ethereum-signed message over msg.sender with OpenZeppelin ECDSA and requires it to equal _signerAddress. _signerAddress (storage slot 13, holding 0xd31bc041afe189d85d713ceea8ec6472631485d7, also the owner) is written only in the constructor (line 634). The contract is not upgradeable, so only a new deployment changes the signer. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: an ERC-1271 path: whitelistMint calls only ECDSA recover.
- Ruled out: a setter for _signerAddress: the contract's functions (lines 637-706) write it nowhere; transferOwnership does not change it.
- Ruled out: fixed gas: the OpenZeppelin recover calls ecrecover with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
