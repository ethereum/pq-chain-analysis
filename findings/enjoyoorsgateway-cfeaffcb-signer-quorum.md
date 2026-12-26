---
id: enjoyoorsgateway-cfeaffcb-signer-quorum
format: 2
title: "Bridge gateway runs messages on two of three forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Two forged keys run any message; the owner can upgrade the gateway."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xcfeaffcb0ec890a0594e7fcad415f1dc0338c3e3"
  name: "EnjoyoorsGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcfeaffcb0ec890a0594e7fcad415f1dc0338c3e3#code
  proxy_of: "0xe3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2a66f0df433e53124befbe192fd4d6ac480c8055"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the gateway to check post-quantum signatures."
evidence_level: source
checks:
- id: "recover"
  source: "0xe3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883"
  file: "contracts/gateway/EnjoyoorsGateway.sol"
  has: "ECDSA.recover(ethMessageHash, signatures[i])"
  says: "each signature is recovered with ECDSA"
  line: 191
  for: [evidence-1, what, justification, action, notes]
- id: "quorum"
  source: "0xe3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883"
  file: "contracts/gateway/EnjoyoorsGateway.sol"
  has: "uint64 requiredSignatures = (validSigners * 2 + 2) / 3;"
  says: "the signatures needed are two thirds of the valid signers, rounded up"
  line: 183
  for: [what, justification, action, notes]
- id: "exec"
  source: "0xe3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883"
  file: "contracts/gateway/EnjoyoorsGateway.sol"
  has: "function execute(bytes calldata message, bytes[] calldata signatures)"
  says: "execute takes a message and its signatures"
  line: 90
  for: [what, notes]
- id: "signers"
  call: "0xcfeaffcb0ec890a0594e7fcad415f1dc0338c3e3"
  fn: "signers()(address[])"
  is: ["0xbcecef2c0251c25ab23bcaf38cc3ebb9712f506d", "0xec09695b7485814d352a9b1e62ad9946d1924160", "0xf9785837f7d4275f5688489755f146df4184fdc4"]
  says: "the three signers the gateway stores at the block"
  for: [what, notes]
- id: "owner"
  call: "0xcfeaffcb0ec890a0594e7fcad415f1dc0338c3e3"
  fn: "owner()(address)"
  is: "0x2a66f0df433e53124befbe192fd4d6ac480c8055"
  says: "the owner at the block"
  for: [what, admin, notes]
- id: "expiry"
  source: "0xe3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883"
  file: "contracts/gateway/EnjoyoorsGateway.sol"
  line: 171
  has: "if (signerExpiration(signer) >= currentTime) {"
  says: "a stored signer counts as valid when its expiration is at or above the block time"
  for: [what, notes]
- id: "do-upgrade"
  call: "0xcfeaffcb0ec890a0594e7fcad415f1dc0338c3e3"
  data: "0x4f1ef286000000000000000000000000e3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd88300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2a66f0df433e53124befbe192fd4d6ac480c8055"
  is: "0x"
  says: "an upgrade passes when 0x2a66…8055 calls it"
  for: [evidence-2, justification, action, notes]
- id: "do-upgrade-other"
  call: "0xcfeaffcb0ec890a0594e7fcad415f1dc0338c3e3"
  data: "0x4f1ef286000000000000000000000000e3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd88300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [evidence-2, justification, action, notes]
- id: "name"
  source: "0xe3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883"
  file: "contracts/gateway/EnjoyoorsGateway.sol"
  has: "contract EnjoyoorsGateway is"
  says: "the implementation's contract declaration"
  line: 15
  for: [name, notes]
- id: "owner-ok"
  call: "0xcfeaffcb0ec890a0594e7fcad415f1dc0338c3e3"
  from: "0x2a66f0df433e53124befbe192fd4d6ac480c8055"
  reverts: false
  says: "the same call simulated from the owner passes"
  data: "0x16c2a1db000000000000000000000000bcecef2c0251c25ab23bcaf38cc3ebb9712f506d00000000000000000000000000000000000000000000000000000000967a8410"
  for: [upgradeable, notes]
- id: "impl"
  storage: "0xcfeaffcb0ec890a0594e7fcad415f1dc0338c3e3"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000e3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883"
  says: "the address's implementation slot names the implementation"
  for: [proxy_of, notes]
- id: "upgrade"
  source: "0xe3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883"
  file: "contracts/gateway/EnjoyoorsGateway.sol"
  has: "function _authorizeUpgrade(address newImplementation) internal virtual override onlyOwner"
  says: "upgrades are owner-authorized"
  line: 219
  for: [upgradeable, notes]
- id: "exp-1"
  call: "0xcfeaffcb0ec890a0594e7fcad415f1dc0338c3e3"
  fn: "signerExpiration(address)(uint64)"
  args: ["0xbcecef2c0251c25ab23bcaf38cc3ebb9712f506d"]
  is: 2524611600
  says: "the first signer is valid until 2,524,611,600"
  for: [what, notes]
- id: "exp-2"
  call: "0xcfeaffcb0ec890a0594e7fcad415f1dc0338c3e3"
  fn: "signerExpiration(address)(uint64)"
  args: ["0xec09695b7485814d352a9b1e62ad9946d1924160"]
  is: 2524611600
  says: "the second signer is valid until 2,524,611,600"
  for: [what, notes]
- id: "exp-3"
  call: "0xcfeaffcb0ec890a0594e7fcad415f1dc0338c3e3"
  fn: "signerExpiration(address)(uint64)"
  args: ["0xf9785837f7d4275f5688489755f146df4184fdc4"]
  is: 2524611600
  says: "the third signer is valid until 2,524,611,600"
  for: [what, notes]
- id: "upsert"
  source: "0xe3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883"
  file: "contracts/gateway/EnjoyoorsGateway.sol"
  lines: [63, 64]
  has: "function upsertSigner(address signer, uint64 expiresAt) external onlyOwner {"
  says: "the owner can add or replace a signer"
  for: [what, justification, action, notes]
- id: "remove"
  source: "0xe3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883"
  file: "contracts/gateway/EnjoyoorsGateway.sol"
  line: 70
  has: "function removeSigner(address signer) public onlyOwner {"
  says: "the owner can remove a signer"
  for: [what, justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: three signers valid until 2,524,611,600; owner can add or remove them."
  claims: "5fc3b17f5195ee0541a337f34594648e233f31cedab1286052337c3ac2e0a676"
related:
- enjoyoorsgateway-cfeaffcb-rotate-signer-before-migrating
---

## What happens

This gateway runs any message that two of its three signers sign with ECDSA. Any account can submit it. A quantum attacker who derives two keys can fake bridge messages, such as ones that pay out what the bridge holds.

## Evidence

- [_validateSignatures](https://etherscan.io/address/0xe3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883#code) recovers each signature with ECDSA and counts stored signers.
- The [owner](https://etherscan.io/address/0x2a66f0df433e53124befbe192fd4d6ac480c8055) can upgrade the code and replace signers.

## Reviewer notes

### Mechanism

execute calls _validateSignatures, which recovers each signature with ECDSA (191), counts a stored signer whose expiry hasn't passed, and needs two thirds of the valid signers (183). Then it makes the message's calls. upsertSigner, removeSigner and the upgrade are the owner's. The last message ran in block 23,874,777. The signed path is live: three signers are stored, each valid until 2,524,611,600, and execute has no pause guard; the owner can add or remove signers. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 170 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xe3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x2a66f0df433e53124befbe192fd4d6ac480c8055
- the verified source of 0xe3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883 can upgrade: _authorizeUpgrade in EnjoyoorsGateway does not always revert
- Sourcify and Etherscan (a Similar Match only) for 0xcfeaffcb0ec890a0594e7fcad415f1dc0338c3e3: not verified; Etherscan shows only a Similar Match of 0x7daaf1eb3bacf883eaa96acf8320ad8428192890, a lead
- Sourcify for 0xe3b5e37bfd2ebb5933fd316bd8a80f5f3c4dd883: verified, name EnjoyoorsGateway
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: one signature being enough: two are required.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signer expirations and owner signer functions read.
