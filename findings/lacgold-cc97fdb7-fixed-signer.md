---
id: lacgold-cc97fdb7-fixed-signer
format: 2
title: LACGold presale mint trusts one key set in its constructor
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, presale buyers lose the presale mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc97fdb74ba52351c893e301c9df207417721345'
  name: LACGold
  code: verified
  code_url: https://etherscan.io/address/0xcc97fdb74ba52351c893e301c9df207417721345#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaf47e0338adcfec8f9d3aac764cd1ddac112a712'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: "Keep the presale signer's account plain, or deploy a new sale with a replaceable signer, before any new presale opens."
evidence_level: source
checks:
- id: name
  source: '0xcc97fdb74ba52351c893e301c9df207417721345'
  file: contracts/LACGold.sol
  line: 10
  has: contract LACGold is ERC721Enumerable, Ownable {
  says: the contract's name is LACGold
  for:
  - name
- id: hdr
  source: '0xcc97fdb74ba52351c893e301c9df207417721345'
  file: contracts/LACGold.sol
  line: 78
  has: function presaleMint(
  says: presaleMint is a function of the contract
  for:
  - evidence-1
  - what
- id: use
  source: '0xcc97fdb74ba52351c893e301c9df207417721345'
  file: contracts/LACGold.sol
  line: 89
  has: require(_validMint(presaleSigner, digest, r, s, v), "Invalid mint signature");
  says: presaleMint requires the signature to match presaleSigner
  for:
  - evidence-1
  - justification
  - what
- id: recov
  source: '0xcc97fdb74ba52351c893e301c9df207417721345'
  file: contracts/LACGold.sol
  lines:
  - 175
  - 187
  has: address signer = ecrecover(digest, v, r, s);
  says: _validMint recovers the signer with ecrecover and compares it with the given address
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xcc97fdb74ba52351c893e301c9df207417721345'
  file: contracts/LACGold.sol
  line: 52
  has: presaleSigner = presaleSigner_;
  says: the constructor assigns presaleSigner
  for:
  - action
  - justification
  - what
  - action
- id: signer
  call: '0xcc97fdb74ba52351c893e301c9df207417721345'
  fn: presaleSigner()(address)
  is: '0x86d7e462cf786db3cd375f9a938265454ea5560f'
  says: the stored presale signer
  for:
  - what
- id: scode
  code: '0x86d7e462cf786db3cd375f9a938265454ea5560f'
  is: empty
  says: the presale signer address has no code
  for:
  - what
- id: snonce
  nonce: '0x86d7e462cf786db3cd375f9a938265454ea5560f'
  is: 0
  says: the presale signer address has sent no transaction
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block time
  for:
  - what
- id: launch
  call: '0xcc97fdb74ba52351c893e301c9df207417721345'
  fn: launchAt()(uint256)
  is: 1659985200
  says: launchAt reads 1659985200
  for:
  - what
- id: ended
  source: '0xcc97fdb74ba52351c893e301c9df207417721345'
  file: contracts/LACGold.sol
  line: 85
  has: require(block.timestamp < launchAt, "Presale has ended");
  says: presaleMint requires the block time to be before launchAt
  for:
  - what
- id: setl
  source: '0xcc97fdb74ba52351c893e301c9df207417721345'
  file: contracts/LACGold.sol
  line: 193
  has: function setLaunchAt(uint256 value) external onlyOwner {
  says: setLaunchAt carries the onlyOwner modifier
  for:
  - action
  - what
  - action
- id: minter
  source: '0xcc97fdb74ba52351c893e301c9df207417721345'
  file: contracts/LACGold.sol
  lines:
  - 201
  - 203
  has: minterAddress = _minterAddress;
  says: setMinter assigns minterAddress
  for:
  - notes
- id: "who-sends"
  source: "0xcc97fdb74ba52351c893e301c9df207417721345"
  file: "contracts/LACGold.sol"
  line: 87
  has: "bytes32 digest = keccak256(abi.encode(msg.sender));"
  says: "presaleMint acts for its sender: presale buyers send it with the signature"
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
- who: r-0xcc97fdb7, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The presale signature is checked with ecrecover against a stored key that
    the constructor sets.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: ecrecover compare in _validMint (lines 175-187), constructor assigns presaleSigner (line 52, the only assignment in source), signer has no code and nonce 0, block time 1794969479 is past launchAt 1659985200 which line 85 requires to be later, setLaunchAt is onlyOwner."
  claims: "6a856547bbc5a333967c781771195ac1d6a29e3cdee7914143b23d66d7ad9d56"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness; the action rests on the checks that show the signer fixed in code"
  claims: "90228e9f21425bd771d7b122d2aa7047122f81e61519422c43ee720151d2f0ff"
related: []
---

## What happens

The presale mint needs an ECDSA signature of presaleSigner, which the constructor sets and nothing changes. If its account takes real code, presale mints fail and buyers can't make it vouch; an EIP-7702 delegation still works. The presale's time has passed; the owner can set a new one.

## Evidence

- [presaleMint](https://etherscan.io/address/0xcc97fdb74ba52351c893e301c9df207417721345#code) compares the recovered address with presaleSigner.

## Reviewer notes

### Mechanism

hdr, use and recov: presaleMint passes presaleSigner to _validMint, which recovers with ecrecover and compares. ctor: the constructor assigns presaleSigner. signer, scode, snonce: the stored signer reads an address with no code and nonce 0. now, launch, ended, setl: block time against launchAt, and the owner-only setter of launchAt. Amended text: presale buyers need the key's signature and lose the presale mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The row's old text named setMinter as the signer's setter; it sets minterAddress, not presaleSigner (minter check).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: the action was empty; filled (#6011).
