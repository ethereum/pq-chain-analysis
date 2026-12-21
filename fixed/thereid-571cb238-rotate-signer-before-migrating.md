---
id: thereid-571cb238-rotate-signer-before-migrating
format: 2
title: Presale mint signer must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The recovered address is compared with a stored signer that setPresaleSignerAddress replaces.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x571cb238896b53c5abdf92e9848aeae7ca1a2ad7'
  name: TheReid
  code: verified
  code_url: https://etherscan.io/address/0x571cb238896b53c5abdf92e9848aeae7ca1a2ad7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6bedc9adc4266f708f63f2ac7aba39abbda4f9d0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x571cb238896b53c5abdf92e9848aeae7ca1a2ad7'
  file: TheReid.sol
  says: the contract declaration
  line: 15
  has: contract TheReid is
  for:
  - name
- id: verify-fn
  source: '0x571cb238896b53c5abdf92e9848aeae7ca1a2ad7'
  file: TheReid.sol
  says: 'the internal signer verification function: it recovers and compares the address with the stored signer'
  lines:
  - 521
  - 528
  has: presaleSignerAddress ==
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x571cb238896b53c5abdf92e9848aeae7ca1a2ad7'
  file: TheReid.sol
  says: the recovery is the library's recover on the signature
  lines:
  - 521
  - 528
  has: recover(_signature)
  for:
  - justification
  - what
- id: presale-hdr
  source: '0x571cb238896b53c5abdf92e9848aeae7ca1a2ad7'
  file: TheReid.sol
  says: the signed entry's header
  line: 533
  has: function presaleMint(
  for:
  - what
- id: presale-body
  source: '0x571cb238896b53c5abdf92e9848aeae7ca1a2ad7'
  file: TheReid.sol
  says: the whole presaleMint requires the verification function to return true
  lines:
  - 533
  - 596
  has: verifySignerAddress(_messageHash, _signature)
  for:
  - evidence-1
  - what
- id: flag-req
  source: '0x571cb238896b53c5abdf92e9848aeae7ca1a2ad7'
  file: TheReid.sol
  says: presaleMint requires the presale flag of the token id
  line: 540
  has: require(tokenPresaleSaleActive[_tokenId], "PRESALE_IS_NOT_ACTIVE");
  for:
  - what
- id: setter-hdr
  source: '0x571cb238896b53c5abdf92e9848aeae7ca1a2ad7'
  file: TheReid.sol
  says: the setter's header names the presale signer
  line: 407
  has: function setPresaleSignerAddress(
  for:
  - justification
  - what
- id: setter-guard
  source: '0x571cb238896b53c5abdf92e9848aeae7ca1a2ad7'
  file: TheReid.sol
  says: the setter carries the onlyOwner modifier
  lines:
  - 407
  - 410
  has: onlyOwner
  for:
  - what
- id: setter-write
  source: '0x571cb238896b53c5abdf92e9848aeae7ca1a2ad7'
  file: TheReid.sol
  says: the setter assigns the stored signer
  line: 412
  has: presaleSignerAddress = _presaleSignerAddress;
  for:
  - justification
- id: flag-setter
  source: '0x571cb238896b53c5abdf92e9848aeae7ca1a2ad7'
  file: TheReid.sol
  says: the presale flag setter carries the onlyOwner modifier
  lines:
  - 418
  - 420
  has: onlyOwner
  for:
  - notes
- id: owner-guard
  source: '0x571cb238896b53c5abdf92e9848aeae7ca1a2ad7'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  says: onlyOwner requires the caller to equal owner()
  line: 51
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  for:
  - what
- id: signer-slot
  storage: '0x571cb238896b53c5abdf92e9848aeae7ca1a2ad7'
  slot: '0x9'
  is: '0x000000000000000000000000bb61c196b5b347fa3f50326d70b34ca6fb655634'
  says: the storage slot holds this address, the presale signer's initial value in the source
  for:
  - what
- id: signer-code
  code: '0xbb61c196b5b347fa3f50326d70b34ca6fb655634'
  is: empty
  says: the stored signer has no code
  for:
  - what
- id: signer-nonce
  nonce: '0xbb61c196b5b347fa3f50326d70b34ca6fb655634'
  is: 0
  says: the stored signer has sent no transaction
  for:
  - what
- id: owner
  call: '0x571cb238896b53c5abdf92e9848aeae7ca1a2ad7'
  fn: owner()(address)
  is: '0x6bEdc9aDC4266F708F63f2ac7AbA39aBbDA4f9D0'
  says: the owner at the block
  for:
  - what
- id: no-1271
  bytecode: '0x571cb238896b53c5abdf92e9848aeae7ca1a2ad7'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: flag1
  call: '0x571cb238896b53c5abdf92e9848aeae7ca1a2ad7'
  fn: tokenPresaleSaleActive(uint256)(bool)
  args:
  - '1'
  is: false
  says: the presale flag of token id 1 reads false
  for:
  - what
- id: flag2
  call: '0x571cb238896b53c5abdf92e9848aeae7ca1a2ad7'
  fn: tokenPresaleSaleActive(uint256)(bool)
  args:
  - '2'
  is: false
  says: the presale flag of token id 2 reads false
  for:
  - what
- id: flag3
  call: '0x571cb238896b53c5abdf92e9848aeae7ca1a2ad7'
  fn: tokenPresaleSaleActive(uint256)(bool)
  args:
  - '3'
  is: false
  says: the presale flag of token id 3 reads false
  for:
  - what
- id: flag4
  call: '0x571cb238896b53c5abdf92e9848aeae7ca1a2ad7'
  fn: tokenPresaleSaleActive(uint256)(bool)
  args:
  - '4'
  is: false
  says: the presale flag of token id 4 reads false
  for:
  - what
- id: flag5
  call: '0x571cb238896b53c5abdf92e9848aeae7ca1a2ad7'
  fn: tokenPresaleSaleActive(uint256)(bool)
  args:
  - '5'
  is: false
  says: the presale flag of token id 5 reads false
  for:
  - what
- id: signer-decl
  source: '0x571cb238896b53c5abdf92e9848aeae7ca1a2ad7'
  file: TheReid.sol
  lines:
  - 29
  - 30
  has: "address private presaleSignerAddress =\n        0xbB61C196b5b347fa3f50326d70b34cA6fB655634;"
  says: the stored presale signer is declared with this initial value
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x571cb238, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The recovered address is compared with a stored signer that setPresaleSignerAddress
    replaces. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: lines 521-528 and 533-596 show the stored-signer comparison, the setter is onlyOwner, slot 9 holds the no-code signer, flags 1-5 read false."
  claims: "6c169bda8db2dc0935dd9f2c1f072cce009bbd9e05b3f3c1394f8d5de3bde568"
related: []
---

## What happens

presaleMint compares the address recovered from a signature with a stored signer. The signer declared in the source has no code and has sent no transaction. The presale flag reads false for token ids 1 to 5. setPresaleSignerAddress carries onlyOwner.

## Evidence

- [presaleMint](https://etherscan.io/address/0x571cb238896b53c5abdf92e9848aeae7ca1a2ad7#code) requires the stored signer to equal the recovered address.

## Reviewer notes

### Mechanism

presale-body: presaleMint requires verify-fn to return true; verify-fn and recover show the stored signer compared with the recovered address. setter-hdr, setter-guard, setter-write show the setter assigns the stored signer under onlyOwner; owner reads the owner. signer-slot, signer-code and signer-nonce read the current signer. flag-req and flag1 to flag5 read the presale flag.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no-1271 reads the runtime code for the ERC-1271 selector: absent. recover shows the library recover call in verify-fn.

### Questions

- The presale flag of token ids above 5, the presale times, the supply limits and the per-address limits of presaleMint were not read, so whether the path can run is open.
- Whether the owner account can call setPresaleSignerAddress is not read beyond the guard lines.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
