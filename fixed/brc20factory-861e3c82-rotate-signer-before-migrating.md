---
id: brc20factory-861e3c82-rotate-signer-before-migrating
format: 2
title: MultiBit bridge mint signers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Minting works until a signer moves to real code; the owner Safe can then replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x861e3c82bc2753ea64ae5f962d993df6853a6700'
  name: BRC20Factory
  project: multibit
  code: verified
  code_url: https://etherscan.io/address/0x861e3c82bc2753ea64ae5f962d993df6853a6700#code
  copies: 2
  family: 813c495104d720bba60c7d22ca0146a8
  upgradeable: 'no'
  admin: '0x0935e6ffd0a43acaf463d18e22f3d974309db7f7'
value:
  usd: 253
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace a signer with removeSigner and addSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: team
  source: '0x861e3c82bc2753ea64ae5f962d993df6853a6700'
  file: BRC20Factory.sol
  line: 121
  has: bytes32 private constant DOMAIN_NAME = keccak256("MultiBit");
  says: the contract signs mints under the MultiBit domain name
  for:
  - project
  - what
- id: all
  source: '0x861e3c82bc2753ea64ae5f962d993df6853a6700'
  file: BRC20Factory.sol
  line: 195
  has: require(v.length == signers.length, "invalid signatures");
  says: a mint carries one signature per listed signer
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x861e3c82bc2753ea64ae5f962d993df6853a6700'
  file: BRC20Factory.sol
  line: 203
  has: address signer = ecrecover(digest, v[i], r[i], s[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: auth
  source: '0x861e3c82bc2753ea64ae5f962d993df6853a6700'
  file: BRC20Factory.sol
  lines:
  - 204
  - 207
  has: require(authorized[signer], "invalid signer");
  says: every recovered address must be an authorized signer, with no duplicates
  for:
  - evidence-1
  - justification
  - what
- id: mintcall
  source: '0x861e3c82bc2753ea64ae5f962d993df6853a6700'
  file: BRC20Factory.sol
  line: 211
  has: BRC20(token).mint(to, amount);
  says: after the signature checks the factory mints the tokens
  for:
  - what
- id: add
  source: '0x861e3c82bc2753ea64ae5f962d993df6853a6700'
  file: BRC20Factory.sol
  lines:
  - 240
  - 248
  has: function addSigner(address account) external onlyOwner {
  says: the owner adds a signer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: remove
  source: '0x861e3c82bc2753ea64ae5f962d993df6853a6700'
  file: BRC20Factory.sol
  lines:
  - 250
  - 268
  has: function removeSigner(address account) external onlyOwner {
  says: the owner removes a signer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: onlyowner
  source: '0x861e3c82bc2753ea64ae5f962d993df6853a6700'
  file: BRC20Factory.sol
  line: 163
  has: require(msg.sender == owner, "UNAUTHORIZED");
  says: onlyOwner functions accept only the stored owner
  for:
  - evidence-3
- id: fee
  source: '0x861e3c82bc2753ea64ae5f962d993df6853a6700'
  file: BRC20Factory.sol
  line: 217
  has: require(msg.value >= fee, "invalid ether");
  says: the ETH the contract holds comes from burn fees
  for:
  - whose
- id: withdraw
  source: '0x861e3c82bc2753ea64ae5f962d993df6853a6700'
  file: BRC20Factory.sol
  lines:
  - 225
  - 228
  has: function withdraw(address to) external onlyOwner {
  says: only the owner withdraws the ETH
  for:
  - whose
- id: owner
  call: '0x861e3c82bc2753ea64ae5f962d993df6853a6700'
  fn: owner()(address)
  is: '0x0935e6ffd0a43acaf463d18e22f3d974309db7f7'
  says: the owner at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: threshold
  call: '0x0935e6ffd0a43acaf463d18e22f3d974309db7f7'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe with threshold 2
  for:
  - evidence-3
  - what
- id: safe-nonce
  call: '0x0935e6ffd0a43acaf463d18e22f3d974309db7f7'
  fn: nonce()(uint256)
  is: 80
  says: the owner Safe has executed 80 transactions, so it is in use
  for:
  - justification
- id: s0
  call: '0x861e3c82bc2753ea64ae5f962d993df6853a6700'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x9e19b52caa8c86568b2d2b43e981caf4be1dd67e'
  says: first listed signer
  for:
  - what
- id: s1
  call: '0x861e3c82bc2753ea64ae5f962d993df6853a6700'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0xb87f548fe0cfd057605e6c59283c8bd436554006'
  says: second listed signer
  for:
  - what
- id: s2
  call: '0x861e3c82bc2753ea64ae5f962d993df6853a6700'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0xa998f18fb5fe798a8f85574362eb9cad9204b43e'
  says: third listed signer
  for:
  - what
- id: s3
  call: '0x861e3c82bc2753ea64ae5f962d993df6853a6700'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - what
- id: zero
  call: '0x861e3c82bc2753ea64ae5f962d993df6853a6700'
  fn: authorized(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address is not a signer, so a failed recovery is refused
  for:
  - what
- id: c0
  code: '0x9e19b52caa8c86568b2d2b43e981caf4be1dd67e'
  is: empty
  says: the first signer has no code today
  for:
  - what
- id: c1
  code: '0xb87f548fe0cfd057605e6c59283c8bd436554006'
  is: empty
  says: the second signer has no code today
  for:
  - what
- id: c2
  code: '0xa998f18fb5fe798a8f85574362eb9cad9204b43e'
  is: empty
  says: the third signer has no code today
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x861e3c82bc2753ea64ae5f962d993df6853a6700'
  is: 140000000000000000
  says: the contract holds 0.14 ETH
  for:
  - whose
- id: mint-tx
  tx: '0x744cccaf94f97848efb0894a0b4c9c7bec4b23bb468e61451fc951bc3b0afd1c'
  to: '0x861e3c82bc2753ea64ae5f962d993df6853a6700'
  ok: true
  says: a mint call to this contract succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-861e3c82, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MultiBit''s BRC20 bridge mints only when all listed signers sign with ECDSA; the owner (a 2-of-3
    Safe) can remove or replace a signer: INFORMATIONAL under PQ-17 (was LOW); whose operator. Refuter agreed; no
    reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint needs an ecrecover signature from every listed signer (BRC20Factory.sol:195-207); onlyOwner addSigner/removeSigner (240-268); owner is a 2-of-3 Safe 1.3.0; no other card"
  claims: "e36d68552f38a82d1c2c1451aa73503b2e20e03bafbd50cec3d01f16e7f0f8cd"
related: []
---

## What happens

MultiBit's bridge mints BRC20 tokens on Ethereum only when every listed signer signs the mint with ECDSA; three signers are listed. If a signer's account takes real code, its signature stops counting and minting stops until the owner Safe replaces it; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x861e3c82bc2753ea64ae5f962d993df6853a6700#code) recovers each signature with ecrecover and needs one from every listed signer.
- [A mint transaction](https://etherscan.io/tx/0x744cccaf94f97848efb0894a0b4c9c7bec4b23bb468e61451fc951bc3b0afd1c) to this contract succeeded, so the signed path is in use.
- [addSigner and removeSigner](https://etherscan.io/address/0x861e3c82bc2753ea64ae5f962d993df6853a6700#code) let the owner, a 2-of-3 Safe, change the signer list.

## Reviewer notes

### Mechanism

mint (lines 194-214) requires as many signatures as listed signers (line 195), builds an EIP-712 digest with the MultiBit domain, marks it used, then recovers each signature with ecrecover (line 203) and requires authorized[signer] (line 204) with no duplicates, then calls the token's mint (line 211). Under EIP-8151 a signer whose account has real code recovers to zero, authorized(0) is false at the block, so the mint reverts with 'invalid signer'; since every listed signer must sign, one migrated signer stops all minting. removeSigner (lines 250-268) and addSigner (lines 240-248) are onlyOwner (line 163). At block 26,438,999 the owner is 0x0935e6ff, a Safe 1.3.0 with threshold 2 and nonce 80; signers(0..2) are 0x9e19b52c, 0xb87f548f, 0xa998f18f, all authorized and with no code, and signers(3) reverts. The three signers are the ones recovered in the mint transaction 0x744cccaf.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for signers with code: mint has none (lines 194-214).
- Ruled out: a direct mint by the owner without signatures: no such function; BRC20.mint accepts only the factory (line 39), and the factory calls it only from mint.
- Ruled out: a fault today from a failed recovery: authorized(0x0) is false at the block.
- Ruled out: a gas problem with nobody migrating: ecrecover is called by Solidity with all gas forwarded, and the mint transaction 0x744cccaf used 98,842 of a 182,183 gas limit; no replay is listed for this code.
- Ruled out: the permit of the BRC20 tokens this factory deploys (lines 80-95): those are separate contracts, a signed shortcut beside approve, not this card.
- Ruled out: the second address with this code is not this card's; the dossier lists no copy address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
