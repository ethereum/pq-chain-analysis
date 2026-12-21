---
id: cryptohongkonglands-44e63635-rotate-signer-before-migrating
format: 2
title: Whitelist mint trusts a stored signer the owner can replace
status: confirmed
severity: INFORMATIONAL
justification: A signer whose account takes real code stops counting; the owner can replace the stored signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x44e63635d5b5af01da45e0a919b704a49c0e9d39'
  name: CryptoHongKongLands
  code: verified
  code_url: https://etherscan.io/address/0x44e63635d5b5af01da45e0a919b704a49c0e9d39#code
  copies: 2
  family: 36ff9172478f32d844bdf69780a5f418
  upgradeable: 'no'
  admin: '0xe728dfa0e7a9f0c9a99b645838e67e622a690554'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the stored signer with setSignerAddress before moving the signer's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x44e63635d5b5af01da45e0a919b704a49c0e9d39'
  file: CryptoHongKongLands.sol
  line: 1342
  has: contract CryptoHongKongLands is ERC721, Ownable {
  says: the contract is named CryptoHongKongLands
  for:
  - name
- id: mint-header
  source: '0x44e63635d5b5af01da45e0a919b704a49c0e9d39'
  file: CryptoHongKongLands.sol
  line: 1399
  has: function mintNFTWhitelist(uint256 amount, bytes32 signatureR, bytes32 signatureVS) public payable {
  says: the whitelist mint takes a compact signature
  for:
  - what
- id: mint-call
  source: '0x44e63635d5b5af01da45e0a919b704a49c0e9d39'
  file: CryptoHongKongLands.sol
  line: 1403
  has: _mintNFT(amount, signatureR, signatureVS);
  says: the whitelist mint calls the internal mint with the signature
  for:
  - what
- id: verify-call
  source: '0x44e63635d5b5af01da45e0a919b704a49c0e9d39'
  file: CryptoHongKongLands.sol
  line: 1424
  has: address signer = verifyHash(addressHash, signatureR, signatureVS);
  says: the internal mint takes the signer from verifyHash
  for:
  - evidence-1
  - what
- id: recover
  source: '0x44e63635d5b5af01da45e0a919b704a49c0e9d39'
  file: CryptoHongKongLands.sol
  line: 1414
  has: return ECDSA.recover(messageDigest, signatureR, signatureVS);
  says: verifyHash returns the ECDSA recovery of the signature
  for:
  - evidence-1
  - what
- id: compare
  source: '0x44e63635d5b5af01da45e0a919b704a49c0e9d39'
  file: CryptoHongKongLands.sol
  line: 1425
  has: require(signer == signerAddress, "Not whitelisted");
  says: the recovered signer must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x44e63635d5b5af01da45e0a919b704a49c0e9d39'
  file: CryptoHongKongLands.sol
  line: 1361
  has: function setSignerAddress(address signer) public onlyOwner {
  says: setSignerAddress is guarded by onlyOwner
  for:
  - action
  - evidence-2
  - justification
- id: setter-body
  source: '0x44e63635d5b5af01da45e0a919b704a49c0e9d39'
  file: CryptoHongKongLands.sol
  line: 1362
  has: signerAddress = signer;
  says: setSignerAddress assigns the stored signer
  for:
  - action
  - evidence-2
- id: enable
  source: '0x44e63635d5b5af01da45e0a919b704a49c0e9d39'
  file: CryptoHongKongLands.sol
  line: 1384
  has: function enableWhitelist() public onlyOwner {
  says: enableWhitelist is guarded by onlyOwner
  for:
  - what
- id: owner
  call: '0x44e63635d5b5af01da45e0a919b704a49c0e9d39'
  fn: owner()(address)
  is: '0xe728dfa0e7a9f0c9a99b645838e67e622a690554'
  says: the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x44e63635d5b5af01da45e0a919b704a49c0e9d39'
  fn: signerAddress()(address)
  is: '0xe728dfa0e7a9f0c9a99b645838e67e622a690554'
  says: the stored signer, the same account as the owner
  for:
  - what
- id: signer-code
  code: '0xe728dfa0e7a9f0c9a99b645838e67e622a690554'
  is: empty
  says: the stored signer's account holds no code
  for:
  - what
- id: signer-nonce
  nonce: '0xe728dfa0e7a9f0c9a99b645838e67e622a690554'
  is: 9
  says: the stored signer's account has sent 9 transactions
  for:
  - what
- id: flag
  call: '0x44e63635d5b5af01da45e0a919b704a49c0e9d39'
  fn: checkWhitelist()(bool)
  is: false
  says: the whitelist flag reads false
  for:
  - what
- id: flag-revert
  call: '0x44e63635d5b5af01da45e0a919b704a49c0e9d39'
  fn: mintNFTWhitelist(uint256,bytes32,bytes32)
  args:
  - 1
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Public mode
  says: a call to the whitelist mint reverts with the text Public mode
  for:
  - what
- id: no-1271
  bytecode: '0x44e63635d5b5af01da45e0a919b704a49c0e9d39'
  has: 1626ba7e
  absent: true
  says: the runtime code does not contain the bytes 1626ba7e
  for:
  - notes
- id: sale
  call: '0x44e63635d5b5af01da45e0a919b704a49c0e9d39'
  fn: saleActive()(bool)
  is: true
  says: the sale flag reads true
  for:
  - what
- id: sale-guard
  source: '0x44e63635d5b5af01da45e0a919b704a49c0e9d39'
  file: CryptoHongKongLands.sol
  lines:
  - 1417
  - 1437
  has: require(saleActive, "Sales are disabled");
  says: the internal mint requires the sale flag
  for:
  - what
- id: cap-guard
  source: '0x44e63635d5b5af01da45e0a919b704a49c0e9d39'
  file: CryptoHongKongLands.sol
  line: 1419
  has: require(_tokenIdCounter + amount <= MAX_LANDS, "MAX_LANDS limited");
  says: the internal mint requires the counter plus the amount to stay within MAX_LANDS
  for:
  - notes
- id: supply
  call: '0x44e63635d5b5af01da45e0a919b704a49c0e9d39'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - notes
- id: cap
  call: '0x44e63635d5b5af01da45e0a919b704a49c0e9d39'
  fn: MAX_LANDS()(uint256)
  is: 100000
  says: MAX_LANDS reads 100000
  for:
  - notes
- id: enable-body
  source: '0x44e63635d5b5af01da45e0a919b704a49c0e9d39'
  file: CryptoHongKongLands.sol
  line: 1385
  has: checkWhitelist = true;
  says: enableWhitelist assigns true to the whitelist flag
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
- who: r-0x44e63635, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A signer whose account takes real code stops counting; the owner can replace
    the stored signer first.; the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed by a passing check or source line; state is dormant (checkWhitelist false, Public mode revert, owner can enable) and the signer, its code and its replacement guard were read."
  claims: "873913bcf3ae1b19f2479c3caeec6e3136d9a86ba8b88d692a972e2690d0244b"
related: []
---

## What happens

The whitelist mint needs the recovered signer to equal the stored signer: the owner, an account with no code and 9 sent transactions. The whitelist flag reads false and the sale flag true; the owner can enable the whitelist. A signer whose account takes real code stops counting.

## Evidence

- [The source](https://etherscan.io/address/0x44e63635d5b5af01da45e0a919b704a49c0e9d39#code) recovers the signer with ECDSA.recover and compares it with signerAddress.
- [setSignerAddress](https://etherscan.io/address/0x44e63635d5b5af01da45e0a919b704a49c0e9d39#code) lets the owner replace the stored signer.

## Reviewer notes

### Mechanism

mint-header and mint-call show the whitelist mint passing its arguments on; verify-call and compare show the recovered signer required to equal signerAddress; recover shows the recovery is ECDSA.recover. setter, setter-body and owner show the owner-guarded replacement; signer, signer-code and signer-nonce show the stored signer's account; flag, flag-revert and enable show the whitelist flag and who can set it. sale and sale-guard show the sale flag value and its require in the internal mint; supply and cap show total supply and the cap read at the block, with cap-guard the require that compares them. enable-body shows enableWhitelist assigning true to the whitelist flag.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 branch: no-1271 shows the runtime code does not contain the bytes 1626ba7e.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
