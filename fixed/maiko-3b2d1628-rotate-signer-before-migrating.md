---
id: maiko-3b2d1628-rotate-signer-before-migrating
format: 2
title: Maiko whitelist mint stops if its signing account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signing account takes real code, and the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b2d16288440b9571d1a42f6d4718742cd6bf7fd'
  name: Maiko
  code: verified
  code_url: https://etherscan.io/address/0x3b2d16288440b9571d1a42f6d4718742cd6bf7fd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1132db08b02d0ac9109d82c1ba8b4da3a8d2abfe'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Set a new signing key with setWhitelistSigningAddress before moving the owner's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3b2d16288440b9571d1a42f6d4718742cd6bf7fd'
  file: contracts/Maiko.sol
  line: 49
  has: address recoveredAddress = digest.recover(_signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x3b2d16288440b9571d1a42f6d4718742cd6bf7fd'
  file: contracts/Maiko.sol
  line: 50
  has: require(recoveredAddress == whitelistSigningKey, "Invalid Signature");
  says: the recovered address must equal the stored key, with no other branch
  for:
  - evidence-1
  - justification
  - what
- id: mintsig
  source: '0x3b2d16288440b9571d1a42f6d4718742cd6bf7fd'
  file: contracts/Maiko.sol
  line: 54
  has: nonReentrant checkClaim(_signature, _maxAmount)
  says: mint runs the signature check before anything else
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3b2d16288440b9571d1a42f6d4718742cd6bf7fd'
  file: contracts/Maiko.sol
  lines:
  - 84
  - 86
  has: function setWhitelistSigningAddress(address _newSigningKey) external onlyOwner
  says: the owner replaces the stored key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x3b2d16288440b9571d1a42f6d4718742cd6bf7fd'
  fn: owner()(address)
  is: '0x1132dB08b02D0Ac9109D82C1BA8b4Da3A8D2abFe'
  says: the owner is 0x1132db08...
  for:
  - action
  - evidence-2
  - what
- id: keyslot
  storage: '0x3b2d16288440b9571d1a42f6d4718742cd6bf7fd'
  slot: '0xc'
  is: '0x0000000000000000000000001132db08b02d0ac9109d82c1ba8b4da3a8d2abfe'
  says: slot 12, the slot of whitelistSigningKey, holds the owner's address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sepslot
  storage: '0x3b2d16288440b9571d1a42f6d4718742cd6bf7fd'
  slot: '0xd'
  is: '0xa56a1cc57940c84ec9ff71e9c968526decf8e5686e3aa858519af8ff85deb6b1'
  says: slot 13 holds DOMAIN_SEPARATOR, the variable declared right after the key, which fixes slot 12 as the key
  for:
  - evidence-2
  - what
- id: ownercode
  code: '0x1132db08b02d0ac9109d82c1ba8b4da3a8d2abfe'
  is: empty
  says: the owner has no code, a plain account
  for:
  - what
- id: mintopen
  call: '0x3b2d16288440b9571d1a42f6d4718742cd6bf7fd'
  fn: mintable()(bool)
  is: 'true'
  says: minting is open at the block
  for:
  - evidence-1
  - what
- id: supply
  call: '0x3b2d16288440b9571d1a42f6d4718742cd6bf7fd'
  fn: totalSupply()(uint256)
  is: '4814'
  says: 4,814 tokens exist
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3b2d16288440b9571d1a42f6d4718742cd6bf7fd'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-3b2d1628, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Maiko whitelist mint stops if its signing account moves to real code. Maiko''s whitelist mint accepts
    a call only if its signature comes from the stored signing key. That key is the owner''s own account, a plain
    account today. If it takes real code, signed mints are refused until the owner sets a new key; an EIP-7702 delegation
    keeps working. Set a new signing key with setWhitelistSigningAddress before moving the owner''s account to real
    code. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule): whose
    set to null (no check shows whose money it is).'
related: []
---

## What happens

Maiko's whitelist mint accepts a call only if its signature comes from the stored signing key. That key is the owner's own account, a plain account today. If it takes real code, signed mints are refused until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x3b2d16288440b9571d1a42f6d4718742cd6bf7fd#code) recovers the signature and requires it to equal the stored key; minting is open.
- [setWhitelistSigningAddress](https://etherscan.io/address/0x3b2d16288440b9571d1a42f6d4718742cd6bf7fd#code) lets the owner replace the key; the stored key is the owner's own address.

## Reviewer notes

### Mechanism

The checkClaim modifier (Maiko.sol, lines 41-52) hashes an EIP-712 style digest of msg.sender and the allowed amount, recovers the signer with OpenZeppelin ECDSA.recover and requires it to equal whitelistSigningKey; mint (line 54) carries the modifier. setWhitelistSigningAddress (lines 84-86, onlyOwner) overwrites the key. At the block, the private whitelistSigningKey sits in storage slot 12 (the slot between baseURI, slot 11, and DOMAIN_SEPARATOR, slot 13), and it equals owner(), a plain account with a live nonce. Under EIP-8151 ecrecover returns nothing for that address once it holds real code, so every signature it made is refused until the owner calls the setter. The owner's own calls are direct and carry no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: checkClaim has none, it uses ECDSA.recover only (lines 49-50).
- Ruled out: a signature-free path for users: mint always needs the signature; only the owner's airdrop (line 66) skips it, and that is the operator's own call.
- Ruled out: a proxy or other copies: not a proxy, upgradeable no, the dossier lists no copies.
- Ruled out: value at stake: the contract holds no ETH (4,814 NFTs exist, the holders' own); mint is not payable.
- Ruled out: a replay or a gas fault: none cited; the dossier lists no replays, no recoveries in the 90 days (its two calls there use other selectors, not read as transactions).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
