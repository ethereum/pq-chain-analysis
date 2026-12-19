---
id: projectenvisionproxy-095ecae0-rotate-signer-before-migrating
format: 2
title: Project Envision summon signer must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Summoning stops if the signing key's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x095ecae07c03791680d25f910749ba6180e404dc'
  name: ProjectEnvisionProxy
  code: bytecode
  code_url: https://etherscan.io/address/0x095ecae07c03791680d25f910749ba6180e404dc#code
  proxy_of: '0xe8a4c981b890c8933d7a0a8839be4e7e8737941e'
  copies: 2
  family: 77fccb056f4a7d4fb4d9b7c14f8b02aa
  upgradeable: 'yes'
  admin: '0x76d1e54a65d8e786511809fbdc2c663264383952'
value:
  usd: 3
  basis: held
activity:
  txs_90d: 96
impact: liveness
action: Set a new signer with setSigner before the current signing key's account moves to real code.
evidence_level: bytecode
checks:
- id: proxy
  storage: '0x095ecae07c03791680d25f910749ba6180e404dc'
  slot: '0xf7f483ff1916e63c14790f9c8bd1f715e1ffa6a089843b606bbc96607229b804'
  is: '0x000000000000000000000000e8a4c981b890c8933d7a0a8839be4e7e8737941e'
  says: the proxy's implementation slot points at 0xe8a4...941e
  for:
  - evidence-2
  - proxy_of
- id: proxy-src
  source: '0x095ecae07c03791680d25f910749ba6180e404dc'
  file: lib/solidstate-solidity/contracts/proxy/upgradeable/UpgradeableProxyStorage.sol
  lines:
  - 10
  - 11
  has: keccak256('solidstate.contracts.storage.UpgradeableProxy')
  says: the implementation is kept at the keccak of solidstate.contracts.storage.UpgradeableProxy
  for:
  - proxy_of
  - upgradeable
- id: upgrade-src
  source: '0x095ecae07c03791680d25f910749ba6180e404dc'
  file: lib/solidstate-solidity/contracts/proxy/upgradeable/UpgradeableProxyOwnable.sol
  line: 21
  has: function setImplementation(address implementation) external onlyOwner
  says: the owner can replace the implementation
  for:
  - upgradeable
- id: owner
  call: '0x095ecae07c03791680d25f910749ba6180e404dc'
  fn: owner()(address)
  is: '0x76d1e54a65d8e786511809fbdc2c663264383952'
  says: the owner at the block is 0x76d1...3952
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
- id: owner-eoa
  nonce: '0x76d1e54a65d8e786511809fbdc2c663264383952'
  min: 110
  says: the owner account has sent transactions and is live
  for:
  - action
  - upgradeable
- id: ecrec
  bytecode: '0xe8a4c981b890c8933d7a0a8839be4e7e8737941e'
  has: 602060406080600060015afa
  says: the implementation recovers with a staticcall to the ecrecover precompile forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0xe8a4c981b890c8933d7a0a8839be4e7e8737941e'
  has: 7b19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash carries the eth_sign prefix before recovery
  for:
  - evidence-1
  - justification
  - what
- id: badbone
  bytecode: '0xe8a4c981b890c8933d7a0a8839be4e7e8737941e'
  has: 6742616420426f6e65
  says: the revert text Bad Bone that follows the signer comparison
  for:
  - evidence-1
  - what
- id: notbone
  bytecode: '0xe8a4c981b890c8933d7a0a8839be4e7e8737941e'
  has: 674e6f7420426f6e65
  says: the revert text Not Bone for a token not flagged as a bone
  for:
  - what
- id: signer
  storage: '0x095ecae07c03791680d25f910749ba6180e404dc'
  slot: '0x270c533d28f00dd65e3b7f8153c97cb575f81183d846e4f29c9618c9428eb789'
  is: '0x000000000000000000000000aa084fbd31ac389837156da4f3efd1a50a847ed1'
  says: the stored signer is 0xaa08...7ed1
  for:
  - evidence-2
  - what
- id: setter
  bytecode: '0xe8a4c981b890c8933d7a0a8839be4e7e8737941e'
  has: 7f270c533d28f00dd65e3b7f8153c97cb575f81183d846e4f29c9618c9428eb789
  says: the signer slot is written by setSigner after an owner check
  for:
  - action
  - evidence-2
  - justification
- id: sel-setsigner
  selector: '0xe8a4c981b890c8933d7a0a8839be4e7e8737941e'
  fn: setSigner(address)
  says: the implementation has setSigner
  for:
  - action
- id: bones
  call: '0x095ecae07c03791680d25f910749ba6180e404dc'
  data: '0x1314be6a00000000000000000000000000000000000000000000000000000000000000f8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: token 248 is flagged as a bone
  for:
  - what
- id: bone-owner
  call: '0x095ecae07c03791680d25f910749ba6180e404dc'
  fn: ownerOf(uint256)(address)
  args:
  - 248
  is: '0xac68b0dec9233a7e4c36ef773e35cb49b017d652'
  says: bone token 248 still has an owner who could summon
  for:
  - what
- id: no1271
  selector: '0xe8a4c981b890c8933d7a0a8839be4e7e8737941e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 path
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-095ecae0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: summoning mints as many tokens as the signed request names (the _mint quantity is a stack
    value, not 1); the card should say it mints new tokens, not ''a new one'' (the card was edited after this answer)'
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Project Envision proxy (unverified implementation 0xe8a4c981…): burning a bone token and minting
    new tokens needs an ECDSA signature from the stored signer (never sent a tx, presumed live), no ERC-1271; the
    owner replaces it with setSigner; 64 bone tokens still owned. PQ-17, INFORMATIONAL (re-rated from LOW), candidate
    on bytecode. Refuter''s wording point fixed (mints the requested amount, not one token).'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at block 26438999 (stored signer, ecrecover and Bad Bone in bytecode, live bone 248); setSigner succeeds from owner 0x76d1...3952 and reverts 0x2f7a8ee1 for others"
  claims: "e8a2c5534b2bb5aff3776b2472e9211f9a30f14706fd7a69f8b8f5f76571c82f"
related: []
---

## What happens

Project Envision lets a holder burn a token marked as a bone and mint new tokens when a stored signer has signed the request with ECDSA. If that signer's account takes real code, summoning stops; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation code](https://etherscan.io/address/0xe8a4c981b890c8933d7a0a8839be4e7e8737941e#code) recovers the signer with ECDSA and reverts with "Bad Bone" when it is not the stored signer.
- The [proxy](https://etherscan.io/address/0x095ecae07c03791680d25f910749ba6180e404dc#code) stores the signer, which the owner can replace with setSigner.

## Reviewer notes

### Mechanism

The address is a SolidState upgradeable proxy whose implementation slot (keccak of solidstate.contracts.storage.UpgradeableProxy) holds 0xe8a4...941e; the owner (Ownable slot, 0x76d1...3952, an account without code, nonce 110) can call setImplementation. The implementation is unverified; read from its bytecode. Function 0x064bd41a(uint256,uint256,bytes) hashes the two numbers, applies the eth_sign prefix, and recovers with a staticcall to the precompile that forwards all gas. It reverts "Bad Bone" unless the result equals the address at storage slot 0x270c...b789, which holds 0xaa08...7ed1 at the block. It then requires the caller to own the token ("Not Owner"), the token to be flagged in the bone mapping ("Not Bone", view 0x1314be6a), and the token not to be a summoned one above id 5,500 ("Already Summoned"); it burns the token and mints the amount named in the signed request to the caller. No pause flag is read on this path. setSigner (0x6c19e783) checks that the caller is the Ownable owner and writes slot 0x270c...b789. A Multicall3 read at the block found 64 token ids flagged as bones that still have an owner (for example id 248), so the path is open while the signer signs.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the implementation has no isValidSignature selector 0x1626ba7e.
- Ruled out: a fixed gas amount: the recovery staticcall forwards GAS, so nothing breaks under the change with nobody migrating.
- Ruled out: a closed path: 64 flagged bone tokens still have owners at the block (for example id 248) and no pause is read on the path; the signer key 0xaa08...7ed1 has never sent a transaction and is presumed live.
- Ruled out: an unused address: the proxy holds the token state (totalSupply 5,124) and was called in 96 transactions in the 90 days to the block; the scan lists one more address with the same code, which this card does not cover.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
