---
id: sott-eab1a312-rotate-signer-before-migrating
format: 2
title: Allowlist mint signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signed mint stops accepting a signer whose account takes real code; a Timeweaver can replace
  the signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeab1a3126113adfb452f7fb2e4f310ebe11373e2'
  name: SoTT
  code: verified
  code_url: https://etherscan.io/address/0xb85824d7c0d9bb4010c0219f43d13e1307f65061#code
  proxy_of: '0xb85824d7c0d9bb4010c0219f43d13e1307f65061'
  copies: 1
  upgradeable: 'yes'
  admin: '0x334e503aec46d57e1e2b3b4f754f387895f0197c'
value:
  usd: 54
  basis: held
activity: {}
impact: liveness
action: Call setAllowancesSigner with a new key before the current allowance signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xb85824d7c0d9bb4010c0219f43d13e1307f65061'
  file: '@0xdievardump/signed-allowances/contracts/SignedAllowance.sol'
  line: 86
  has: require(message.recover(signature) == signer, '!INVALID_SIGNATURE!');
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xb85824d7c0d9bb4010c0219f43d13e1307f65061'
  file: contracts/SoTT-ERC721.sol
  line: 107
  has: validateSignature(msg.sender, nonce, signature);
  says: the allowlist mint validates the signature of the minter
  for:
  - what
- id: setter
  source: '0xb85824d7c0d9bb4010c0219f43d13e1307f65061'
  file: contracts/SoTT-ERC721.sol
  line: 152
  has: function setAllowancesSigner(address newSigner) external onlyTimeweaver {
  says: a Timeweaver sets the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: role
  call: '0xeab1a3126113adfb452f7fb2e4f310ebe11373e2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xae2ee199721d995bd42fc26edd8a184c61b51a19bc4a75a962518c2078e4599a'
  - '0x334e503aec46d57e1e2b3b4f754f387895f0197c'
  is: true
  says: an address holds the Timeweaver role
  for:
  - action
  - justification
  - what
- id: signer
  call: '0xeab1a3126113adfb452f7fb2e4f310ebe11373e2'
  fn: allowancesSigner()(address)
  is: '0x9E74fDFB300DAce473C36F0da041f46E1E3c4C2d'
  says: the stored signer
  for:
  - what
- id: signercode
  code: '0x9e74fdfb300dace473c36f0da041f46e1e3c4c2d'
  is: empty
  says: the stored signer has no code
  for:
  - justification
  - what
- id: guard
  source: '0xb85824d7c0d9bb4010c0219f43d13e1307f65061'
  file: contracts/SoTT-ERC721.sol
  line: 100
  has: if (!quantumStorage.SaleOpen) {
  says: the mint reverts unless the sale is open
  for:
  - what
- id: salesetter
  source: '0xb85824d7c0d9bb4010c0219f43d13e1307f65061'
  file: contracts/SoTT-ERC721.sol
  line: 144
  has: function setSaleStatus(bool open) external onlyTimeweaver {
  says: a Timeweaver opens or closes the sale
  for:
  - what
- id: saleopen
  call: '0xeab1a3126113adfb452f7fb2e4f310ebe11373e2'
  fn: checkStorage()(bool,bool,uint64)
  is:
  - false
  - true
  - 10000000000000000
  says: the sale-open flag (second value) is true
  for:
  - what
- id: wl
  source: '0xb85824d7c0d9bb4010c0219f43d13e1307f65061'
  file: contracts/SoTT-ERC721.sol
  line: 106
  has: if (whitelisted) {
  says: the signed mint is the whitelisted branch
  for:
  - what
- id: paid
  source: '0xb85824d7c0d9bb4010c0219f43d13e1307f65061'
  file: contracts/SoTT-ERC721.sol
  line: 113
  has: if (msg.value < quantumStorage.timeCost) {
  says: the other branch is a paid mint
  for:
  - what
- id: hash
  source: '0xb85824d7c0d9bb4010c0219f43d13e1307f65061'
  file: '@0xdievardump/signed-allowances/contracts/SignedAllowance.sol'
  line: 34
  has: return keccak256(abi.encode(account, nonce, address(this)));
  says: the signed message covers the account, a nonce and this contract
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-eab1a312, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: 'agree: minor: card could say a paid mint (0.01 ETH) stays open, so only the free allowlist mint is affected
    (the card was edited after this answer)'
- who: reader-43, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL: the allowlist mint checks an ECDSA signer against a stored
    allowances signer a role holder can replace; the sale-open flag is read true; a paid public mint branch exists
    beside it.'
- who: "reader-43"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TimeTravelerMint (SoTT-ERC721.sol:106-107) validates the minter's ECDSA signature against allowancesSigner (SignedAllowance.sol:86); signer has no code, sale open, onlyTimeweaver setter (:152) and role hash match."
  claims: "8ec3d1293a41dbf0c09a7879d303dc6dbb9fe633f6dca34848ce491a39907284"
related: []
---

## What happens

The sale is open. The free allowlist branch of the mint takes a signature by the stored signer over the minter, a nonce and this contract; a paid public branch also exists. The stored signer has no code. A Timeweaver can replace it.

## Evidence

- [validateSignature](https://etherscan.io/address/0xb85824d7c0d9bb4010c0219f43d13e1307f65061#code) requires the ECDSA-recovered address to equal the stored signer.
- [setAllowancesSigner](https://etherscan.io/address/0xb85824d7c0d9bb4010c0219f43d13e1307f65061#code) replaces the stored signer; it is limited to Timeweavers.

## Reviewer notes

### Mechanism

guard, saleopen: the mint needs the sale open, and it is. wl, paid: the signed path is the whitelisted branch; a paid branch also exists. mint, hash, recover: the whitelisted branch checks the minter's signature over (account, nonce, this contract) against the stored signer. signer, signercode: the stored signer has no code. setter, role: a Timeweaver sets the signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: recover: validateSignature only recovers an ECDSA address; no ERC-1271 call is made (line 86).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
