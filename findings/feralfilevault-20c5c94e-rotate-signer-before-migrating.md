---
id: feralfilevault-20c5c94e-rotate-signer-before-migrating
format: 2
title: Feralfile vault signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed sale payments stop counting if the signer's account takes real code; the owner can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20c5c94eee7f2690075bddfd6bd493b8136a83e7'
  name: FeralfileVault
  code: verified
  code_url: https://etherscan.io/address/0x20c5c94eee7f2690075bddfd6bd493b8136a83e7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x69e3140199dfdca149c0a2f51b88df1cd50ef7e1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner call setSigner with a new key before the current signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x20c5c94eee7f2690075bddfd6bd493b8136a83e7'
  file: contracts/ECDSASigner.sol
  line: 27
  has: address reqSigner = ECDSA.recover(
  says: the signature is recovered with ECDSA only, no ERC-1271 call
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x20c5c94eee7f2690075bddfd6bd493b8136a83e7'
  file: contracts/ECDSASigner.sol
  line: 33
  has: return reqSigner == _signer;
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x20c5c94eee7f2690075bddfd6bd493b8136a83e7'
  file: contracts/FeralfileVault.sol
  lines:
  - 40
  - 45
  has: isValidSignature(message, r_, s_, v_)
  says: payForSale requires the signature to be valid before it pays the caller
  for:
  - evidence-2
  - what
- id: setsigner
  source: '0x20c5c94eee7f2690075bddfd6bd493b8136a83e7'
  file: contracts/ECDSASigner.sol
  line: 38
  has: function setSigner(address signer_) external onlyOwner
  says: the owner replaces the signer with setSigner
  for:
  - action
  - justification
  - what
- id: deployed
  selector: '0x20c5c94eee7f2690075bddfd6bd493b8136a83e7'
  fn: setSigner(address)
  says: the deployed code has the setSigner function of the verified source
  for:
  - notes
- id: signer
  call: '0x20c5c94eee7f2690075bddfd6bd493b8136a83e7'
  fn: signer()(address)
  is: '0x3d813cc03b1908c72d83d63cc51bc5651a41e095'
  says: the stored signer
  for:
  - action
- id: signer-eoa
  code: '0x3d813cc03b1908c72d83d63cc51bc5651a41e095'
  is: empty
  says: the signer's account has no code now
  for:
  - what
- id: owner
  call: '0x20c5c94eee7f2690075bddfd6bd493b8136a83e7'
  fn: owner()(address)
  is: '0x69e3140199dfdca149c0a2f51b88df1cd50ef7e1'
  says: the owner, a nonzero address that can call setSigner
  for:
  - action
  - justification
  - what
- id: owner-eoa
  nonce: '0x69e3140199dfdca149c0a2f51b88df1cd50ef7e1'
  min: 1
  says: the owner is an account that has sent transactions
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x20c5c94eee7f2690075bddfd6bd493b8136a83e7'
  is: 0
  says: the vault holds no ETH at the block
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
- who: r-20c5c94e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rated INFORMATIONAL: breaks only if the signer moves its account to code, and the owner can replace
    it with setSigner; refuter agreed.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: payForSale (FeralfileVault.sol:40-45) needs an ECDSA-only signer match (ECDSASigner.sol:27-33); owner EOA can call setSigner (line 38); signer has no code, vault 0 ETH"
  claims: "4e418b2eadf1a10efd665f0d7352d8c54739c1d315b6c821a431a1936db2f1f3"
related: []
---

## What happens

The vault pays a sale's price to its caller when the stored signer signs the sale with ECDSA; it holds no ETH at this block. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner can replace the signer with setSigner.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x20c5c94eee7f2690075bddfd6bd493b8136a83e7#code) recovers the signer with ECDSA and compares it with the stored signer.
- [payForSale](https://etherscan.io/address/0x20c5c94eee7f2690075bddfd6bd493b8136a83e7#code) requires that valid signature before it pays.

## Reviewer notes

### Mechanism

payForSale (FeralfileVault.sol 19-46) requires payByVaultContract, enough ETH in the vault and an unexpired sale, then hashes chain id, msg.sender and the sale data, requires isValidSignature and sends saleData.price to the caller with transfer. isValidSignature (ECDSASigner.sol 21-34) calls OpenZeppelin ECDSA.recover on the eth-signed hash and returns reqSigner == _signer. There is no ERC-1271 path: a signer whose account takes real code makes the recovery return nothing and no sale can be paid. setSigner (ECDSASigner.sol 38-41, onlyOwner) replaces _signer. At the block the signer 0x3d813cc03b1908c72d83d63cc51bc5651a41e095 and the owner 0x69e3140199dfdca149c0a2f51b88df1cd50ef7e1 are accounts without code, and the vault holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: isValidSignature uses ECDSA.recover only (ECDSASigner.sol 27-33).
- Ruled out: a direct owner call that does the same act: withdrawFund (FeralfileVault.sol 48-54) sends ETH to the owner, it does not pay a sale to its caller.
- Ruled out: the owner's own account taking real code: withdrawFund sends with a 2,300-gas transfer; that is the owner's own matter, not this notice.
- Ruled out: unpriced tokens: the vault only handles ETH (receive, payForSale, withdrawFund); token holdings were not read and are not claimed on the card.
- Ruled out: copies: the dossier lists none; FeralfileVaultV2 at 0xcbfaf4bde69c9b37835761e5228f9fe9e25b452f is other code with its own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
