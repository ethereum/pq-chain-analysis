---
id: multibitnftbridge-b425f5bc-signer-quorum
format: 2
title: "MultiBit NFT bridge releases NFTs on three forgeable signer keys"
status: confirmed
severity: MEDIUM
justification: "Three forged signer keys release or mint NFTs; the proxy can be upgraded."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xb425f5bc83995f7359e16fb8b0972eab6071b500"
  name: "MultibitNFTBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb425f5bc83995f7359e16fb8b0972eab6071b500#code
  proxy_of: "0x14fe6153e57aa9db531810bb742c40b87925bc19"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x0935e6ffd0a43acaf463d18e22f3d974309db7f7"
value:
  usd: 374
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum signer signatures."
evidence_level: source
checks:
- id: "recover"
  source: "0x14fe6153e57aa9db531810bb742c40b87925bc19"
  file: "src/MultibitNFTBridge.sol"
  lines: [318, 320]
  has: "address signer = ecrecover(digest, v[i], r[i], s[i]);"
  says: "withdraw recovers each signature with ecrecover and refuses a signer that is not authorized"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "all"
  source: "0x14fe6153e57aa9db531810bb742c40b87925bc19"
  file: "src/MultibitNFTBridge.sol"
  lines: [312, 314]
  has: "length != v.length"
  says: "withdraw needs exactly as many signatures as stored signers"
  for:
  - what
  - evidence-1
- id: "mintrec"
  source: "0x14fe6153e57aa9db531810bb742c40b87925bc19"
  file: "src/MultibitNFTBridge.sol"
  lines: [407, 415]
  has: "address signer = ecrecover(digest, v[i], r[i], s[i]);"
  says: "mint needs a signature from every stored signer the same way"
  for:
  - what
  - evidence-1
- id: "add"
  source: "0x14fe6153e57aa9db531810bb742c40b87925bc19"
  file: "src/MultibitNFTBridge.sol"
  lines: [457, 459]
  has: "function addSigner(address account) external onlyOwner"
  says: "the owner adds a signer"
  for:
  - evidence-3
- id: "remove"
  source: "0x14fe6153e57aa9db531810bb742c40b87925bc19"
  file: "src/MultibitNFTBridge.sol"
  lines: [476, 499]
  has: "function removeSigner(address account) external onlyOwner"
  says: "the owner removes a signer while more than one remains"
  for:
  - evidence-3
- id: "owner"
  call: "0xb425f5bc83995f7359e16fb8b0972eab6071b500"
  fn: "owner()(address)"
  is: "0x0935e6ffd0a43acaf463d18e22f3d974309db7f7"
  says: "the owner that can replace signers"
  for:
  - evidence-3
- id: "safe"
  call: "0x0935e6ffd0a43acaf463d18e22f3d974309db7f7"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the owner is a Safe that needs two owner approvals"
  for:
  - evidence-3
- id: "len"
  call: "0xb425f5bc83995f7359e16fb8b0972eab6071b500"
  fn: "getSignerLength()(uint256)"
  is: 3
  says: "three signers are stored"
  for:
  - what
  - evidence-2
  - justification
- id: "fees"
  call: "0xb425f5bc83995f7359e16fb8b0972eab6071b500"
  fn: "totalFees()(uint256)"
  is: "240000000000000000"
  says: "accumulated fees are 0.24 ETH"
  for:
  - notes
  - whose
- id: "balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xb425f5bc83995f7359e16fb8b0972eab6071b500"]
  is: "240000000000000000"
  says: "the bridge holds 0.24 ETH, exactly its fees"
  for:
  - notes
  - whose
- id: "team"
  source: "0x14fe6153e57aa9db531810bb742c40b87925bc19"
  file: "src/MultibitNFTBridge.sol"
  line: 117
  has: "keccak256(\"MultiBit\")"
  says: "the verified code names its signing domain MultiBit"
  for:
  - notes
- id: "up-ok"
  call: "0xb425f5bc83995f7359e16fb8b0972eab6071b500"
  data: "0x4f1ef28600000000000000000000000014fe6153e57aa9db531810bb742c40b87925bc1900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0935e6ffd0a43acaf463d18e22f3d974309db7f7"
  is: "0x"
  says: "the owner Safe can upgrade the contract at the block"
  for:
  - justification
  - action
- id: "up-other"
  call: "0xb425f5bc83995f7359e16fb8b0972eab6071b500"
  data: "0x4f1ef28600000000000000000000000014fe6153e57aa9db531810bb742c40b87925bc1900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - action
- id: "lock-in"
  source: "0x14fe6153e57aa9db531810bb742c40b87925bc19"
  file: "src/MultibitNFTBridge.sol"
  line: 268
  has: "IERC721(token).safeTransferFrom(msg.sender, address(this), ids[i]);"
  says: "a deposit locks the user's NFTs in the bridge"
  for:
  - what
- id: "not-paused"
  call: "0xb425f5bc83995f7359e16fb8b0972eab6071b500"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused, so withdraw and mint, both whenNotPaused, run"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa0c-fe38-727a-b2a4-cbbf3fbd287f, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and mint need every stored signer's ecrecover'd signature (MultibitNFTBridge.sol:318,407); three signers, not paused; the 0.24 ETH equals totalFees; the Safe can upgrade"
  claims: "b84d45e4a47d43b5c36d2831e226d006f586d3984b60e0cbd60a0e8330dad612"
related:
- multibitnftbridge-b425f5bc-rotate-signer-before-migrating
---

## What happens

This bridge locks the NFTs users send to another chain, and mints NFTs that come from there. It does both when all three of its signers sign with ECDSA. A quantum attacker who derives the three keys can take or mint the NFTs.

## Evidence

- [withdraw and mint](https://etherscan.io/address/0x14fe6153e57aa9db531810bb742c40b87925bc19#code) recover each signature with ecrecover and need one from every stored signer.
- The bridge stores [three signers](https://etherscan.io/address/0xb425f5bc83995f7359e16fb8b0972eab6071b500).
- Its owner, a [2-signature Safe](https://etherscan.io/address/0x0935e6ffd0a43acaf463d18e22f3d974309db7f7), can replace them, still with ECDSA keys.

## Reviewer notes

### Mechanism

withdraw (lines 275-336) and mint (367-431) build an EIP-712 digest, need signers.length signatures, recover each with ecrecover and require authorized[signer] without repeats, then transfer or mint. The ETH it holds is the operator's fees. Rated MEDIUM (exposure rubric, step 3): the scheme is in the proxy's code, so the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 183 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x14fe6153e57aa9db531810bb742c40b87925bc19
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x0935e6ffd0a43acaf463d18e22f3d974309db7f7
- the verified source of 0x14fe6153e57aa9db531810bb742c40b87925bc19 can upgrade: _authorizeUpgrade in MultibitNFTBridge does not always revert
- Sourcify for 0xb425f5bc83995f7359e16fb8b0972eab6071b500: verified, name ERC1967Proxy
- Sourcify for 0x14fe6153e57aa9db531810bb742c40b87925bc19: verified, name MultibitNFTBridge
- value at block 26,700,000: 0.24 ETH + 0 priced tokens = $374
- Ruled out: a second list of signers for mints: both functions use the same.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Guards at the block: withdraw and mint are whenNotPaused and paused is false; they also need the withdraw or mint fee in ETH, paid by the sender. The path is live.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: pause, deposit lock and whose (the 0.24 ETH is exactly totalFees) checked; MEDIUM kept (step 3: the Safe's upgrade).
