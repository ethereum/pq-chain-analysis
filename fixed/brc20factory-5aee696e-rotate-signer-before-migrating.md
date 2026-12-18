---
id: brc20factory-5aee696e-rotate-signer-before-migrating
format: 2
title: Token factory stops minting if a signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the owner can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5aee696eb8ebab3bccbb502a8461fac81f46f1d8'
  name: BRC20Factory
  code: verified
  code_url: https://etherscan.io/address/0x337ed8593542f24b41ab2d2450f011e0f598e640#code
  proxy_of: '0x337ed8593542f24b41ab2d2450f011e0f598e640'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0e2152bab52bde49c962197e902117c505b6021a'
value:
  usd: 433
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace a signer with addSigner and removeSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: all
  source: '0x337ed8593542f24b41ab2d2450f011e0f598e640'
  file: SpaceZero.sol
  line: 90
  has: require(v.length == signers.length, "invalid signatures");
  says: mint needs as many signatures as there are registered signers
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x337ed8593542f24b41ab2d2450f011e0f598e640'
  file: SpaceZero.sol
  lines:
  - 98
  - 101
  has: address signer = ecrecover(digest, v[i], r[i], s[i]);
  says: each signature is recovered with ECDSA, must be authorized and distinct
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0x337ed8593542f24b41ab2d2450f011e0f598e640'
  file: SpaceZero.sol
  lines:
  - 135
  - 140
  has: function addSigner(address account) external onlyOwner {
  says: the owner adds a signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x337ed8593542f24b41ab2d2450f011e0f598e640'
  file: SpaceZero.sol
  lines:
  - 145
  - 160
  has: function removeSigner(address account) external onlyOwner {
  says: the owner removes a signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x337ed8593542f24b41ab2d2450f011e0f598e640'
  file: SpaceZero.sol
  line: 52
  has: require(msg.sender == owner, "UNAUTHORIZED");
  says: onlyOwner functions need the stored owner
  for:
  - evidence-2
- id: owner
  call: '0x5aee696eb8ebab3bccbb502a8461fac81f46f1d8'
  fn: owner()(address)
  is: '0x0e2152bab52bde49c962197e902117c505b6021a'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerlive
  nonce: '0x0e2152bab52bde49c962197e902117c505b6021a'
  is: 28
  says: the owner has sent 28 transactions
  for:
  - evidence-2
- id: s0
  call: '0x5aee696eb8ebab3bccbb502a8461fac81f46f1d8'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x7189b671e14da6f40d7f34241bb864f0f780d179'
  says: first registered signer
  for:
  - what
- id: s1
  call: '0x5aee696eb8ebab3bccbb502a8461fac81f46f1d8'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x137378fd755bd5fb8866eb3d584489345a674793'
  says: second registered signer
  for:
  - what
- id: s2
  call: '0x5aee696eb8ebab3bccbb502a8461fac81f46f1d8'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0xf1d9e22e96ad57d862cbf4e4e63da25bcb3a3da6'
  says: third registered signer
  for:
  - what
- id: s3none
  call: '0x5aee696eb8ebab3bccbb502a8461fac81f46f1d8'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - what
- id: zero
  call: '0x5aee696eb8ebab3bccbb502a8461fac81f46f1d8'
  fn: authorized(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address is not an authorized signer, so a failed recovery is refused
  for:
  - what
- id: fee
  source: '0x337ed8593542f24b41ab2d2450f011e0f598e640'
  file: SpaceZero.sol
  line: 112
  has: require(msg.value >= fee, "invalid ether");
  says: the ETH it holds comes from burn fees
  for:
  - whose
- id: withdraw
  source: '0x337ed8593542f24b41ab2d2450f011e0f598e640'
  file: SpaceZero.sol
  lines:
  - 120
  - 122
  has: function withdraw(address to) external onlyOwner {
  says: the owner withdraws the collected ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-5aee696e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-35, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BRC20Factory proxy: mints only with ECDSA signatures from all three registered signers; the owner
    (also proxy admin, 28 txs) swaps them with addSigner/removeSigner. PQ-17, INFORMATIONAL (re-rated from LOW);
    0.24 ETH of burn fees, the operator''s. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint needs one ecrecover signature per registered signer, each authorized (SpaceZero.sol:90-101), no ERC-1271; owner EOA can addSigner/removeSigner (135-160)"
  claims: "94d671d726d3eba443ff48e1023591ca72e059bfe2e4ffef7cf279d6d02b446c"
related: []
---

## What happens

This factory mints its bridged tokens only when every one of its three registered signers signs the mint with ECDSA. If a signer moves its account to real code, its signature no longer recovers and minting stops until the owner replaces it; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x337ed8593542f24b41ab2d2450f011e0f598e640#code) needs one ECDSA signature per registered signer, each recovering to an authorized address.
- The [owner](https://etherscan.io/address/0x0e2152bab52bde49c962197e902117c505b6021a) can add and remove signers with addSigner and removeSigner.

## Reviewer notes

### Mechanism

The proxy delegates to BRC20Factory. mint (SpaceZero.sol lines 89-109) requires v.length == signers.length, recovers each signature with ecrecover over an EIP-712 digest, requires authorized[signer] and no duplicate, then calls BRC20(token).mint. So all registered signers (three at the block) must sign. Under EIP-8151 a signer whose account has real code recovers to zero; authorized[address(0)] is false, so the mint reverts with 'invalid signer'. addSigner (lines 135-143) and removeSigner (lines 145-163) are onlyOwner; the owner at the block is the EOA 0x0e21...021a, which is also the proxy admin and has sent 28 transactions. burn collects a fee in ETH (0.04 ETH at the block) that withdraw sends to the owner's chosen address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: mint has none (lines 89-109).
- Ruled out: signers already with code: the three signers have no code and nonce 0 at the block; they sign off-chain.
- Ruled out: a gas amount fixed in code: ecrecover is called as a Solidity builtin, which forwards all gas.
- Ruled out: re-initialisation: init requires owner == address(0), and the owner is set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
