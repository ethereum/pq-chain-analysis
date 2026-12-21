---
id: multibitnftbridge-b425f5bc-rotate-signer-before-migrating
format: 2
title: MultiBit NFT bridge signers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer moves to real code; the owner multisig can then replace that signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb425f5bc83995f7359e16fb8b0972eab6071b500'
  name: MultibitNFTBridge
  project: multibit
  code: verified
  code_url: https://etherscan.io/address/0x14fe6153e57aa9db531810bb742c40b87925bc19#code
  proxy_of: '0x14fe6153e57aa9db531810bb742c40b87925bc19'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0935e6ffd0a43acaf463d18e22f3d974309db7f7'
value:
  usd: 433
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace a signer with removeSigner and addSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x14fe6153e57aa9db531810bb742c40b87925bc19'
  file: src/MultibitNFTBridge.sol
  lines:
  - 318
  - 320
  has: address signer = ecrecover(digest, v[i], r[i], s[i]);
  says: withdraw recovers each signature with ecrecover and refuses a signer that is not authorized
  for:
  - evidence-1
  - justification
  - what
- id: all
  source: '0x14fe6153e57aa9db531810bb742c40b87925bc19'
  file: src/MultibitNFTBridge.sol
  lines:
  - 312
  - 314
  has: length != v.length
  says: withdraw needs exactly as many signatures as stored signers
  for:
  - evidence-1
  - justification
  - what
- id: mintrec
  source: '0x14fe6153e57aa9db531810bb742c40b87925bc19'
  file: src/MultibitNFTBridge.sol
  lines:
  - 407
  - 415
  has: address signer = ecrecover(digest, v[i], r[i], s[i]);
  says: mint needs a signature from every stored signer the same way
  for:
  - what
- id: add
  source: '0x14fe6153e57aa9db531810bb742c40b87925bc19'
  file: src/MultibitNFTBridge.sol
  lines:
  - 457
  - 459
  has: function addSigner(address account) external onlyOwner
  says: the owner adds a signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x14fe6153e57aa9db531810bb742c40b87925bc19'
  file: src/MultibitNFTBridge.sol
  lines:
  - 476
  - 499
  has: function removeSigner(address account) external onlyOwner
  says: the owner removes a signer while more than one remains
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xb425f5bc83995f7359e16fb8b0972eab6071b500'
  fn: owner()(address)
  is: '0x0935e6ffd0a43acaf463d18e22f3d974309db7f7'
  says: the owner that can replace signers
  for:
  - action
  - evidence-2
  - justification
- id: safe
  call: '0x0935e6ffd0a43acaf463d18e22f3d974309db7f7'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs two owner approvals
  for:
  - action
  - evidence-2
  - justification
- id: len
  call: '0xb425f5bc83995f7359e16fb8b0972eab6071b500'
  fn: getSignerLength()(uint256)
  is: 3
  says: three signers are stored
  for:
  - what
- id: s0
  code: '0x9e19b52caa8c86568b2d2b43e981caf4be1dd67e'
  is: empty
  says: the first signer has no code
  for:
  - what
- id: s1
  code: '0xb87f548fe0cfd057605e6c59283c8bd436554006'
  is: empty
  says: the second signer has no code
  for:
  - what
- id: s2
  code: '0xa998f18fb5fe798a8f85574362eb9cad9204b43e'
  is: empty
  says: the third signer has no code
  for:
  - what
- id: fees
  call: '0xb425f5bc83995f7359e16fb8b0972eab6071b500'
  fn: totalFees()(uint256)
  is: '240000000000000000'
  says: accumulated fees are 0.24 ETH
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb425f5bc83995f7359e16fb8b0972eab6071b500'
  is: '240000000000000000'
  says: the bridge holds 0.24 ETH, exactly its fees
  for:
  - whose
- id: feewd
  source: '0x14fe6153e57aa9db531810bb742c40b87925bc19'
  file: src/MultibitNFTBridge.sol
  lines:
  - 449
  - 450
  has: function withdrawTotalFees(address recipient) external onlyOwner
  says: the fees belong to the operator, who withdraws them
  for:
  - whose
- id: team
  source: '0x14fe6153e57aa9db531810bb742c40b87925bc19'
  file: src/MultibitNFTBridge.sol
  line: 117
  has: keccak256("MultiBit")
  says: the verified code names its signing domain MultiBit
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b425f5bc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-35, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MultibitNFTBridge proxy: withdraw and mint need ECDSA signatures from all three stored signers,
    no ERC-1271; the owner, a 2-of-3 Safe 1.3.0, swaps signers. PQ-17, INFORMATIONAL (re-rated from LOW); 0.24 ETH
    equals totalFees, the operator''s. Team from the EIP-712 domain name. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw/mint need all signers.length ecrecover signatures (MultibitNFTBridge.sol:312-320, 407-415), no ERC-1271; onlyOwner addSigner/removeSigner (457-499), owner a 2-of-3 Safe"
  claims: "ae022a18cb87af8ec67e19822893bcc28d3efc259d5ea7f35932bd8f93c27c8f"
related: []
---

## What happens

This NFT bridge releases or mints NFTs only when every one of its three stored signers signs with ECDSA. If a signer's account moves to real code, withdraw and mint fail for everyone until the owner replaces it; an EIP-7702 delegation keeps working.

## Evidence

- [withdraw](https://repo.sourcify.dev/contracts/full_match/1/0x14fe6153e57aa9db531810bb742c40b87925bc19/) recovers each signature with ecrecover and needs every stored signer to sign.
- The [owner](https://etherscan.io/address/0x0935e6ffd0a43acaf463d18e22f3d974309db7f7), a 2-of-3 Safe, can add and remove signers.

## Reviewer notes

### Mechanism

The proxy runs MultibitNFTBridge. withdraw (lines 275-336) and mint (lines 367-431) build an EIP-712 digest, require exactly signers.length signatures (lines 312-315, 407-410), recover each with ecrecover, require authorized[signer] and no duplicate (lines 317-328, 412-423), then transfer or mint the NFTs. So all stored signers must sign. At the block there are three signers, all accounts without code, and the bridge is not paused. addSigner and removeSigner (lines 457-499) are onlyOwner; the owner is a Safe 1.3.0 with threshold 2 of 3 owners. The 0.24 ETH held equals totalFees, the operator's accumulated fees, which withdrawTotalFees sends to the owner's choice.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: withdraw and mint only compare the ecrecover result with authorized (lines 317-320, 412-415).
- Ruled out: a path that breaks by itself: the recovery is a plain ecrecover with all gas forwarded, no fixed gas amount.
- Ruled out: a key already with real code: all three signers have no code at the block.
- Ruled out: a paused or closed path: paused() is false at the block, and the owner can pause and unpause.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
