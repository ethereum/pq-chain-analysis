---
id: erc721arandomizedcollectionv2-059d6866-rotate-signer-before-migrating
format: 2
title: Collection mint signers must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Mint signatures stop counting if the owner's or dual signer's account takes real code; the owner
  can replace both first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x059d68668f57cb68155728780c0dcebde7ab2af6'
  name: ERC721ARandomizedCollectionV2
  code: verified
  code_url: https://etherscan.io/address/0xb56a44eb3f22569f4ddbafdfa00ca1a2411a4c0d#code
  proxy_of: '0xb56a44eb3f22569f4ddbafdfa00ca1a2411a4c0d'
  copies: 21
  family: d2e736ea2e9cf9178e3fee4818ee709d
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Rotate both signers with setDualSigner and transferOwnership before either takes real code; the proxy's
  upgrade keys are fixed.
evidence_level: source
checks:
- id: recover
  source: '0xb56a44eb3f22569f4ddbafdfa00ca1a2411a4c0d'
  file: ERC721ARandomizedCollectionV2.sol
  line: 1744
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature library recovers with ecrecover only
  for:
  - evidence-1
  - justification
  - what
- id: mint-sigs
  source: '0xb56a44eb3f22569f4ddbafdfa00ca1a2411a4c0d'
  file: ERC721ARandomizedCollectionV2.sol
  lines:
  - 2390
  - 2402
  has: hash.recover(dualSignature) != dualSignerAddress
  says: the signature must recover the signer and the dual signature the dual signer, else mint reverts
  for:
  - evidence-1
  - what
- id: allow-sig
  source: '0xb56a44eb3f22569f4ddbafdfa00ca1a2411a4c0d'
  file: ERC721ARandomizedCollectionV2.sol
  lines:
  - 2913
  - 2919
  has: hash.recover(signature) != owner()
  says: mintAllow accepts the owner's signature or the dual signer's
  for:
  - what
- id: no-1271
  bytecode: '0xb56a44eb3f22569f4ddbafdfa00ca1a2411a4c0d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: set-dual
  source: '0xb56a44eb3f22569f4ddbafdfa00ca1a2411a4c0d'
  file: ERC721ARandomizedCollectionV2.sol
  lines:
  - 2180
  - 2183
  has: function setDualSigner(address alt) external onlyOwner {
  says: the owner replaces the dual signer
  for:
  - action
  - justification
- id: transfer-owner
  source: '0xb56a44eb3f22569f4ddbafdfa00ca1a2411a4c0d'
  file: ERC721ARandomizedCollectionV2.sol
  line: 377
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner hands ownership to a new address
  for:
  - action
  - justification
- id: owner
  call: '0x059d68668f57cb68155728780c0dcebde7ab2af6'
  fn: owner()(address)
  is: '0x8EFaC4248B630EF61aeD9DF2334238981aD1Fb42'
  says: the stored owner
  for:
  - what
- id: owner-plain
  code: '0x8efac4248b630ef61aed9df2334238981ad1fb42'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: dual
  call: '0x059d68668f57cb68155728780c0dcebde7ab2af6'
  fn: dualSignerAddress()(address)
  is: '0x1BAAd9BFa20Eb279d2E3f3e859e3ae9ddE666c52'
  says: the stored dual signer
  for:
  - what
- id: dual-plain
  code: '0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52'
  is: empty
  says: the dual signer is an account without code
  for:
  - what
- id: minted-now
  call: '0x059d68668f57cb68155728780c0dcebde7ab2af6'
  fn: totalMinted()(uint256)
  is: '103'
  says: 103 tokens minted at the block
  for:
  - what
- id: minted-then
  call: '0x059d68668f57cb68155728780c0dcebde7ab2af6'
  fn: totalMinted()(uint256)
  at: 15900000
  is: '103'
  says: the same count at block 15,900,000
  for:
  - what
- id: proxy-upgrade-src
  source: '0x059d68668f57cb68155728780c0dcebde7ab2af6'
  file: CryptoPunkinz.sol
  lines:
  - 454
  - 458
  has: require(ecrecover(hash, v, r, s) == 0x1BAAd9BFa20Eb279d2E3f3e859e3ae9ddE666c52);
  says: the proxy's upgradeTo requires an ECDSA signature from the hardcoded dual signer
  for:
  - what
- id: proxy-dual-hardcoded
  bytecode: '0x059d68668f57cb68155728780c0dcebde7ab2af6'
  has: 1baad9bfa20eb279d2e3f3e859e3ae9dde666c52
  says: the dual signer address is a constant inside the proxy's runtime code
  for:
  - action
  - what
- id: proxy-owner-hardcoded
  bytecode: '0x059d68668f57cb68155728780c0dcebde7ab2af6'
  has: 8efac4248b630ef61aed9df2334238981ad1fb42
  says: the owner address is a constant inside the proxy's runtime code
  for:
  - what
- id: upgrade-selector
  selector: '0x059d68668f57cb68155728780c0dcebde7ab2af6'
  fn: upgradeTo(address,bytes,bool,uint8,bytes32,bytes32)
  says: the proxy exposes upgradeTo
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-059d6866, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action/justification: the proxy''s upgradeTo hardcodes the owner key and the dual signer (0x1BAA...)
    as constants, so the team cannot rotate them; if that dual signer takes code the proxy is never upgradeable
    again; the card should say so, and ''Upgradeable: not established'' is then a yes, by those two keys (the card
    was edited after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Collection mint signers must be replaced before their accounts take real code. Mints are authorised
    by ECDSA signatures of the stored owner and dual signer, plain accounts today. An account that takes real code
    is refused: there is no ERC-1271 path. 103 tokens are minted, unchanged since block 15,900,000. The proxy''s
    upgradeTo also hardcodes both keys. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact liveness,
    whose None. Refuter: disagree. Refuter''s objection applied.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mints need ecrecover signatures of owner() and dualSignerAddress (plain accounts, no ERC-1271); setDualSigner/transferOwnership rotate them, so it is a rotate-first notice; upgrade keys are hardcoded."
  claims: "d7a7f5d625448ad62d1b6430473b7ad00f2aa16aec0a3647121e9287aa24b613"
related: []
---

## What happens

Mints are authorised by ECDSA signatures of the stored owner and dual signer, plain accounts today. An account that takes real code is refused: there is no ERC-1271 path. 103 tokens are minted, unchanged since block 15,900,000. The proxy's upgradeTo also hardcodes both keys.

## Evidence

- [_checkHashAndSignatures](https://etherscan.io/address/0xb56a44eb3f22569f4ddbafdfa00ca1a2411a4c0d#code) recovers the signature and the dual signature with ECDSA and compares them with the owner and the dual signer.

## Reviewer notes

### Mechanism

The proxy delegates to ERC721ARandomizedCollectionV2. mint calls _checkHashAndSignatures(hash, owner(), ...), which requires hash.recover(signature) == owner() and, when dualSignerAddress is set, hash.recover(dualSignature) == dualSignerAddress. mintAllow accepts the owner's signature, or the dual signer's unless requireOwnerOnAllowlist is set. recover is OpenZeppelin-style ECDSA (ecrecover only, no SignatureChecker, no isValidSignature selector in the code). The owner replaces the dual signer with setDualSigner (onlyOwner, any address, zero included) and itself with transferOwnership. The signed hashes include owner(), so a new owner issues new signatures. ownerMint is a direct onlyOwner airdrop, not a priced sale, so the signed sale has no direct-call twin. The owner and dual signer are the addresses the 2022 mints recovered.

### Checks

- Header facts: this address alone, at block 26,438,999; 21 addresses run this code.
- Ruled out: PQ-19: ownerMint mints free to listed recipients; the priced mint and allowlist mint have no direct-call twin for the owner.
- Ruled out: ERC-1271 for a signer with code: none, the contract uses ecrecover only (and no 0x1626ba7e selector).
- Ruled out: The proxy's upgradeTo takes a fixed caller and a fixed signer written in its code, which cannot be rotated: a separate issue on this address, for the reader to file or link.
- Ruled out: No ETH is held at the block, so the card claims no funds at stake.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
