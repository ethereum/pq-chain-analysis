---
id: untld-5bda13d0-rotate-signer-before-migrating
format: 2
title: UNTLD owner must hand over ownership before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop if the owner account takes real code; the owner can first move ownership to a new
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5bda13d0f90c67c669735120e52054e285249e09'
  name: UNTLD
  code: verified
  code_url: https://etherscan.io/address/0x5bda13d0f90c67c669735120e52054e285249e09#code
  copies: 1
  upgradeable: 'no'
  admin: '0xda73e638c1caef2a8e52574f0c7f6e5543e98673'
value:
  usd: 469
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move ownership to a new key with transferOwnership before the owner account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x5bda13d0f90c67c669735120e52054e285249e09'
  file: contracts/UNTLD.sol
  lines:
  - 52
  - 53
  has: address actualSigner = ecrecover(messageHash, v, r, s);
  says: verify recovers the signer with ecrecover and requires it to equal the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: signer-owner
  source: '0x5bda13d0f90c67c669735120e52054e285249e09'
  file: contracts/UNTLD.sol
  line: 64
  has: require(verify(msg.sender, uri, owner(), v, r, s), "Not the right signature");
  says: mint expects the owner's signature over the buyer and the URI
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x5bda13d0f90c67c669735120e52054e285249e09'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 69
  - 72
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can install a new owner
  for:
  - action
  - justification
- id: owner
  call: '0x5bda13d0f90c67c669735120e52054e285249e09'
  fn: owner()(address)
  is: '0xda73e638c1caef2a8e52574f0c7f6e5543e98673'
  says: the owner at the block
  for:
  - action
- id: owner-eoa
  nonce: '0xda73e638c1caef2a8e52574f0c7f6e5543e98673'
  is: 48
  says: the owner is a key that has sent transactions
  for:
  - action
- id: enabled
  call: '0x5bda13d0f90c67c669735120e52054e285249e09'
  fn: isPublicMintEnabled()(bool)
  is: 'true'
  says: public minting is on at the block
  for:
  - what
- id: price
  call: '0x5bda13d0f90c67c669735120e52054e285249e09'
  fn: price()(uint256)
  is: '20000000000000000'
  says: a mint costs 0.02 ETH
  for:
  - what
- id: crossmint
  source: '0x5bda13d0f90c67c669735120e52054e285249e09'
  file: contracts/UNTLD.sol
  line: 71
  has: function crossmint(address _to, string memory uri) public payable isCrossMint isAvailable {
  says: a second mint path for the Crossmint address needs no signature
  for:
  - what
- id: crossmint-live
  call: '0x5bda13d0f90c67c669735120e52054e285249e09'
  fn: _crossmintAddress()(address)
  is: '0xdab1a1854214684ace522439684a145e62505233'
  says: the Crossmint address that may call crossmint
  for:
  - what
- id: crossmint-set
  source: '0x5bda13d0f90c67c669735120e52054e285249e09'
  file: contracts/UNTLD.sol
  line: 26
  has: _crossmintAddress = 0xdAb1a1854214684acE522439684a145E62505233;
  says: the constructor fixes the Crossmint address; no function writes it
  for:
  - what
- id: crossmint-eoa
  nonce: '0xdab1a1854214684ace522439684a145e62505233'
  is: 35289
  says: the Crossmint address is a key that has sent transactions
  for:
  - what
- id: withdraw
  source: '0x5bda13d0f90c67c669735120e52054e285249e09'
  file: contracts/UNTLD.sol
  lines:
  - 97
  - 99
  has: function withdraw() public onlyOwner {
  says: only the owner withdraws the mint revenue
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5bda13d0f90c67c669735120e52054e285249e09'
  is: '260000000000000000'
  says: the contract holds 0.26 ETH of mint revenue
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5bda13d0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UNTLD direct mint accepts only an ECDSA signature from owner(); the live owner can hand ownership
    over first; Crossmint''s fixed address mints without a signature. PQ-17, INFORMATIONAL (re-rated from LOW),
    liveness. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (UNTLD.sol:64) requires verify's ecrecover (line 52) to equal owner(), with no ERC-1271 branch; owner can rotate via transferOwnership; minting enabled at the block"
  claims: "2c61fc85792c75309bcfd1617d340f55a3e85ce7b0465b1959016c26296194a2"
related: []
---

## What happens

This NFT sells mints for 0.02 ETH; public minting is on. A buyer who mints directly needs an ECDSA signature by the owner over the buyer and token URI. If the owner account takes real code, these signatures fail; a fixed Crossmint address still mints without one.

## Evidence

- [mint](https://etherscan.io/address/0x5bda13d0f90c67c669735120e52054e285249e09#code) checks the signature against owner(), which verify recovers with ecrecover.

## Reviewer notes

### Mechanism

mint (UNTLD.sol lines 59-69) requires isPublicMintEnabled, msg.value == price, and verify(msg.sender, uri, owner(), v, r, s). verify (lines 48-55) hashes abi.encode(buyer, uri) with the eth_sign prefix, calls ecrecover and requires the result to equal owner(). Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so every signed mint reverts. The owner (an EOA with nonce 48 at the block) can call transferOwnership (Ownable lines 69-72) to install a new owner whose key then signs. crossmint (lines 71-77) lets the fixed _crossmintAddress (set in the constructor, no setter; an EOA with nonce 35,289) mint to any address without a signature. withdraw (lines 97-100) sends the balance to the owner with transfer (2,300 gas); an owner with real code can still call transferOwnership directly first, so the 0.26 ETH is not locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for an owner with code: verify has none (lines 48-55).
- Ruled out: a rated issue: the code gives ecrecover all gas, and no other party holds a signature that is checked later; the owner signs mint permissions only for future mints.
- Ruled out: a path closed for good: isPublicMintEnabled is true at the block and the owner is a live EOA.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
