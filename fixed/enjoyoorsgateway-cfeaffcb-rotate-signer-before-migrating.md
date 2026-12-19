---
id: enjoyoorsgateway-cfeaffcb-rotate-signer-before-migrating
format: 2
title: A signer on real code stops counting toward the gateway quorum
status: confirmed
severity: INFORMATIONAL
justification: A stored signer that takes real code stops counting; the owner can add and remove signers.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcfeaffcb0ec890a0594e7fcad415f1dc0338c3e3'
  name: EnjoyoorsGateway
  code: verified
  code_url: https://etherscan.io/address/0xe3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883#code
  proxy_of: '0xe3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883'
  copies: 2
  family: 916c6ece36450ffd3cebeac2befe2ada
  upgradeable: 'yes'
  admin: '0x2a66f0df433e53124befbe192fd4d6ac480c8055'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the owner add a replacement signer and remove the old one before its account takes real code; an EIP-7702
  delegation still recovers.
evidence_level: source
checks:
- id: name
  source: '0xe3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883'
  file: contracts/gateway/EnjoyoorsGateway.sol
  has: contract EnjoyoorsGateway is
  says: the implementation's contract declaration
  line: 15
  for:
  - name
- id: recover
  source: '0xe3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883'
  file: contracts/gateway/EnjoyoorsGateway.sol
  has: ECDSA.recover(ethMessageHash, signatures[i])
  says: each signature is recovered with ECDSA
  line: 191
  for:
  - evidence-1
  - justification
  - what
- id: validate
  source: '0xe3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883'
  file: contracts/gateway/EnjoyoorsGateway.sol
  has: function _validateSignatures(
  says: the whole signature check is this function, with one recovery and no ERC-1271 call
  lines:
  - 163
  - 215
  for:
  - evidence-1
  - what
- id: quorum
  source: '0xe3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883'
  file: contracts/gateway/EnjoyoorsGateway.sol
  has: uint64 requiredSignatures = (validSigners * 2 + 2) / 3;
  says: the signatures needed are two thirds of the valid signers, rounded up
  line: 183
  for:
  - what
- id: exec
  source: '0xe3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883'
  file: contracts/gateway/EnjoyoorsGateway.sol
  has: function execute(bytes calldata message, bytes[] calldata signatures)
  says: execute takes a message and its signatures
  line: 90
  for:
  - what
- id: upsert
  source: '0xe3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883'
  file: contracts/gateway/EnjoyoorsGateway.sol
  has: function upsertSigner(address signer, uint64 expiresAt) external onlyOwner
  says: upsertSigner is owner-only
  line: 63
  for:
  - action
  - justification
- id: remove
  source: '0xe3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883'
  file: contracts/gateway/EnjoyoorsGateway.sol
  has: function removeSigner(address signer) public onlyOwner
  says: removeSigner is owner-only
  line: 70
  for:
  - action
  - justification
- id: signers
  call: '0xcfeaffcb0ec890a0594e7fcad415f1dc0338c3e3'
  fn: signers()(address[])
  is:
  - '0xbcecef2c0251c25ab23bcaf38cc3ebb9712f506d'
  - '0xec09695b7485814d352a9b1e62ad9946d1924160'
  - '0xf9785837f7d4275f5688489755f146df4184fdc4'
  says: the three signers the gateway stores at the block
  for:
  - evidence-2
  - what
- id: min
  call: '0xcfeaffcb0ec890a0594e7fcad415f1dc0338c3e3'
  fn: minValidSigners()(uint64)
  is: 2
  says: the minimum number of valid signers reads 2
  for:
  - notes
- id: owner
  call: '0xcfeaffcb0ec890a0594e7fcad415f1dc0338c3e3'
  fn: owner()(address)
  is: '0x2a66f0df433e53124befbe192fd4d6ac480c8055'
  says: the owner at the block
  for:
  - admin
  - what
- id: owner-eoa
  code: '0x2a66f0df433e53124befbe192fd4d6ac480c8055'
  is: empty
  says: the owner account holds no code
  for:
  - what
- id: guard
  call: '0xcfeaffcb0ec890a0594e7fcad415f1dc0338c3e3'
  fn: upsertSigner(address,uint64)()
  args:
  - '0xbcecef2c0251c25ab23bcaf38cc3ebb9712f506d'
  - 2524611600
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: upsertSigner reverts OwnableUnauthorizedAccount for a non-owner
  for:
  - action
  - evidence-2
  - justification
- id: owner-ok
  call: '0xcfeaffcb0ec890a0594e7fcad415f1dc0338c3e3'
  from: '0x2a66f0df433e53124befbe192fd4d6ac480c8055'
  reverts: false
  says: the same call simulated from the owner passes
  data: '0x16c2a1db000000000000000000000000bcecef2c0251c25ab23bcaf38cc3ebb9712f506d00000000000000000000000000000000000000000000000000000000967a8410'
  for:
  - action
  - justification
  - upgradeable
- id: erc1271
  bytecode: '0xe3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883'
  has: '0x1626ba7e'
  absent: true
  says: the implementation's bytecode has no ERC-1271 isValidSignature selector
  for:
  - what
- id: impl
  storage: '0xcfeaffcb0ec890a0594e7fcad415f1dc0338c3e3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883'
  says: the address's implementation slot names the implementation
  for:
  - proxy_of
- id: upgrade
  source: '0xe3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883'
  file: contracts/gateway/EnjoyoorsGateway.sol
  has: function _authorizeUpgrade(address newImplementation) internal virtual override onlyOwner
  says: upgrades are owner-authorized
  line: 219
  for:
  - upgradeable
- id: s0-code
  code: '0xbcecef2c0251c25ab23bcaf38cc3ebb9712f506d'
  is: empty
  says: signer 1 holds no code
  for:
  - evidence-2
- id: s0-nonce
  nonce: '0xbcecef2c0251c25ab23bcaf38cc3ebb9712f506d'
  min: 1
  says: signer 1 has sent transactions
  for:
  - evidence-2
- id: s0-exp
  call: '0xcfeaffcb0ec890a0594e7fcad415f1dc0338c3e3'
  fn: signerExpiration(address)(uint64)
  args:
  - '0xbcecef2c0251c25ab23bcaf38cc3ebb9712f506d'
  is: 2524611600
  says: signer 1's expiration reads 2524611600
  for:
  - notes
- id: s1-code
  code: '0xec09695b7485814d352a9b1e62ad9946d1924160'
  is: empty
  says: signer 2 holds no code
  for:
  - evidence-2
- id: s1-nonce
  nonce: '0xec09695b7485814d352a9b1e62ad9946d1924160'
  min: 1
  says: signer 2 has sent transactions
  for:
  - evidence-2
- id: s1-exp
  call: '0xcfeaffcb0ec890a0594e7fcad415f1dc0338c3e3'
  fn: signerExpiration(address)(uint64)
  args:
  - '0xec09695b7485814d352a9b1e62ad9946d1924160'
  is: 2524611600
  says: signer 2's expiration reads 2524611600
  for:
  - notes
- id: s2-code
  code: '0xf9785837f7d4275f5688489755f146df4184fdc4'
  is: empty
  says: signer 3 holds no code
  for:
  - evidence-2
- id: s2-nonce
  nonce: '0xf9785837f7d4275f5688489755f146df4184fdc4'
  min: 1
  says: signer 3 has sent transactions
  for:
  - evidence-2
- id: s2-exp
  call: '0xcfeaffcb0ec890a0594e7fcad415f1dc0338c3e3'
  fn: signerExpiration(address)(uint64)
  args:
  - '0xf9785837f7d4275f5688489755f146df4184fdc4'
  is: 2524611600
  says: signer 3's expiration reads 2524611600
  for:
  - notes
- id: expiry
  source: '0xe3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883'
  file: contracts/gateway/EnjoyoorsGateway.sol
  line: 171
  has: if (signerExpiration(signer) >= currentTime) {
  says: a stored signer counts as valid when its expiration is at or above the block time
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
- who: r-0xcfeaffcb, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A stored signer that takes real code stops counting; the owner can add and
    remove signers.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: ECDSA.recover at line 191 with no ERC-1271 path (validate lines 163-215, selector absent), 2/3 rounded-up quorum (183), expiry check (171), owner-only upsert/remove (63,70; guard revert and owner-ok sim), three signers with no code, owner no code. Signed path stated live from guards read: no pause, three stored signers with expiry 2524611600, minValidSigners 2; execute only checks chain, executed, deadline."
  claims: "ec17fc63fe32537128347a805aea145df24a4d990b17ad6fb127347f9d626841"
related: []
---

## What happens

The gateway runs a message when ECDSA signatures from two thirds of its non-expired stored signers arrive. A signer whose account takes real code no longer recovers and stops counting; the owner is an account with no code.

## Evidence

- [_validateSignatures](https://etherscan.io/address/0xe3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883#code) recovers each signature with ECDSA.
- [The gateway](https://etherscan.io/address/0xcfeaffcb0ec890a0594e7fcad415f1dc0338c3e3#readProxyContract) stores three signers that hold no code and have sent transactions; its owner replaces them.

## Reviewer notes

### Mechanism

execute calls _validateSignatures, which recovers each signature with ECDSA (recover) and counts it when the recovered address has a stored expiration at or above the block time; the required count is two thirds of valid signers (quorum). upsertSigner and removeSigner are owner-only (upsert, remove, guard, owner-ok).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path: the whole signature check (validate) has one recovery and the implementation has no ERC-1271 selector (erc1271).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
