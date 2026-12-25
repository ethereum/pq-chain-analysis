---
id: rootbridge-48aedd2c-signer-key
format: 2
title: "Root bridge pays out ETH on one stored ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged key withdraws any ETH the bridge holds; its admin can upgrade it."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x48aedd2cea0293cc35ddecb53cedd1d8f233656b"
  name: "RootBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x48aedd2cea0293cc35ddecb53cedd1d8f233656b#code
  proxy_of: "0x80de143b84406037f9a385e0595a89d7ac1a8bda"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum signature on each withdrawal."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x80de143b84406037f9a385e0595a89d7ac1a8bda"
  file: "RootBridge.sol"
  lines: [2147, 2155]
  has: "return _proofSigner == ecrecover("
  says: "verifyProof accepts a proof only when ecrecover returns the stored signer"
  for:
  - evidence-1
  - what
- id: "req"
  source: "0x80de143b84406037f9a385e0595a89d7ac1a8bda"
  file: "RootBridge.sol"
  line: 2127
  has: "require(verifyProof(proof, sigR, sigS, sigV), \"Invalid proof signature\");"
  says: "withdrawEther requires the signed proof"
  for:
  - evidence-1
  - what
- id: "balguard"
  source: "0x80de143b84406037f9a385e0595a89d7ac1a8bda"
  file: "RootBridge.sol"
  line: 2140
  has: "require(amount <= address(this).balance"
  says: "a withdrawal cannot exceed the contract's ETH balance"
  for:
  - evidence-1
- id: "pay"
  source: "0x80de143b84406037f9a385e0595a89d7ac1a8bda"
  file: "RootBridge.sol"
  line: 2142
  has: "payable(receiverAddress).transfer(amount);"
  says: "the withdrawal pays the receiver named in the proof"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x80de143b84406037f9a385e0595a89d7ac1a8bda"
  file: "RootBridge.sol"
  lines: [2067, 2074]
  has: "function setSigner(address signer_) public only(DEFAULT_ADMIN_ROLE) {"
  says: "the admin role can replace the stored signer"
  for:
  - evidence-2
- id: "adminmember"
  call: "0x48aedd2cea0293cc35ddecb53cedd1d8f233656b"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0"]
  is: "0x51b63c9a3f274b868790af743aa148e320831e6d"
  says: "the admin is 0x51b6...1e6d"
  for:
  - evidence-2
- id: "setok"
  call: "0x48aedd2cea0293cc35ddecb53cedd1d8f233656b"
  data: "0x6c19e7830000000000000000000000001111111111111111111111111111111111111111"
  from: "0x51b63c9a3f274b868790af743aa148e320831e6d"
  is: "0x"
  says: "setSigner succeeds from the admin"
  for:
  - evidence-2
  - justification
  - action
- id: "setno"
  call: "0x48aedd2cea0293cc35ddecb53cedd1d8f233656b"
  data: "0x6c19e7830000000000000000000000001111111111111111111111111111111111111111"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "RootBridge: INSUFFICIENT_PERMISSIONS"
  says: "setSigner reverts from anyone else"
  for:
  - evidence-2
- id: "deposit"
  source: "0x80de143b84406037f9a385e0595a89d7ac1a8bda"
  file: "RootBridge.sol"
  line: 2107
  has: "function depositEtherFor(address userAddress, uint256 amount) external override payable {"
  says: "anyone can deposit ETH"
  for:
  - what
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x48aedd2cea0293cc35ddecb53cedd1d8f233656b"]
  is: "0"
  says: "the bridge holds no ETH at the block"
  for:
  - what
- id: "admincount"
  call: "0x48aedd2cea0293cc35ddecb53cedd1d8f233656b"
  fn: "getRoleMemberCount(bytes32)(uint256)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000"]
  is: "1"
  says: "the admin role has one member"
  for:
  - justification
  - action
- id: "test-signer"
  call: "0x48aedd2cea0293cc35ddecb53cedd1d8f233656b"
  data: "0xc6c037420000000000000000000000000000000000000000000000000000000000000080628d70dc05ffe4d21b9adf72f1cf14ae0505719ddca6bdec7f12821992a0e82d63d6f338ca7c2c87609376434c736208d3949d4aebe5e7810b80dffef423187e000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000018d701941111111111111111111111111111111111111111010000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override:
    "0x48aedd2cea0293cc35ddecb53cedd1d8f233656b":
      stateDiff:
        "0x000000000000000000000000000000000000000000000000000000000000015f": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
  reverts_with: "Withdrawal amount exceeds the fund balance"
  says: "with a test key stored as signer, its signed proof passes verifyProof and stops only at the empty balance"
  for:
  - evidence-1
  - what
- id: "real-signer"
  call: "0x48aedd2cea0293cc35ddecb53cedd1d8f233656b"
  data: "0xc6c037420000000000000000000000000000000000000000000000000000000000000080628d70dc05ffe4d21b9adf72f1cf14ae0505719ddca6bdec7f12821992a0e82d63d6f338ca7c2c87609376434c736208d3949d4aebe5e7810b80dffef423187e000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000018d701941111111111111111111111111111111111111111010000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Invalid proof signature"
  says: "the same proof is refused with the real signer stored"
  for:
  - evidence-1
  - what
- id: "signer-slot"
  storage: "0x48aedd2cea0293cc35ddecb53cedd1d8f233656b"
  slot: "0x000000000000000000000000000000000000000000000000000000000000015f"
  is: "0x00000000000000000000000041cc0a09704330f49e5770b813d5c452e69a768f"
  says: "the proof signer is 0x41cc...768f"
  for:
  - notes
- id: "admin-live"
  nonce: "0x51b63c9a3f274b868790af743aa148e320831e6d"
  min: 140
  says: "the admin key has sent 140 transactions, so the upgrade and setSigner paths are live"
  for:
  - justification
  - action
- id: "deposits"
  logs: "0x48aedd2cea0293cc35ddecb53cedd1d8f233656b"
  topic: "0x81b2cf08091c404abb8e563805a83ae9b5977e477aad5fc44c2127a18aa7070b"
  from: 12966402
  to: 14916628
  count: 28
  says: "users made 28 ETH deposits, the last at block 14,916,628"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawEther pays on one stored ECDSA signer with no pause; the admin key is live and can upgrade or replace the signer, so MEDIUM (a contract upgrade) fits."
  claims: "af1c64a0ae46e3d70ee3c51e182410deca6a2a3cc69336ff1830c91b267dc0ba"
related:
- rootbridge-48aedd2c-rotate-signer-before-migrating
---

## What happens

This bridge pays out ETH when one stored key has signed a withdrawal proof with ECDSA. A quantum attacker who derives that key can withdraw any ETH that is in the bridge. It holds none at the block, and deposits are open.

## Evidence

- [withdrawEther](https://etherscan.io/address/0x80de143b84406037f9a385e0595a89d7ac1a8bda#code) pays out only if ecrecover returns the stored signer, and only up to the contract's ETH balance.
- [setSigner](https://etherscan.io/address/0x80de143b84406037f9a385e0595a89d7ac1a8bda#code) lets the admin, an account that has sent transactions, replace the signer.

## Reviewer notes

### Mechanism

The address is a UUPS proxy running RootBridge (0x80de...8bda). withdrawEther (lines 2126-2145) requires verifyProof (lines 2147-2155): ecrecover over the Ethereum-signed-message hash of keccak256(proof) must equal _proofSigner. setSigner (line 2067) is gated by DEFAULT_ADMIN_ROLE, whose one member is 0x51b6...1e6d, an account without code that has sent 140 transactions; a simulated setSigner from it succeeds and from another address reverts. The same role authorises upgrades (line 2039). ETH enters through depositEtherFor (public, line 2107) and fundEther (FUNDER_ROLE, line 2048); FUNDER_ROLE can also take ETH out with defundEther (line 2054) without the signer. Rated MEDIUM (exposure rubric, step 3): a contract upgrade by its admin.

### Checks

- eth_getCode at block 26,700,000: 680 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x80de143b84406037f9a385e0595a89d7ac1a8bda
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- the verified source of 0x80de143b84406037f9a385e0595a89d7ac1a8bda can upgrade: _authorizeUpgrade in RootBridge does not always revert
- Sourcify for 0x48aedd2cea0293cc35ddecb53cedd1d8f233656b: verified, name UUPSProxy
- Sourcify for 0x80de143b84406037f9a385e0595a89d7ac1a8bda: verified, name RootBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Re-checked at block 26,700,000: the signer (slot 351) is a key that has sent no transaction; a test-key proof passes verifyProof with that slot replaced and stops at the balance check, and the real slot refuses it. No pause guards withdrawEther; processedWithdrawals blocks replays. The 28 deposits ran from block 12,966,402 to 14,916,628 and none since; the last defund was at 18,971,034.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at MEDIUM; added the test-key, admin and deposit checks.
