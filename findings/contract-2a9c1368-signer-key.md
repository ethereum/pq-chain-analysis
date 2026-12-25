---
id: contract-2a9c1368-signer-key
format: 2
title: "Bridge pays claims in ETH or tokens on one owner's ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged key claims any funds in the bridge; that owner can also install new owners, and an upgrade is possible."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x2a9c1368349c503647078ec72784eb3cc71a9fcd"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2a9c1368349c503647078ec72784eb3cc71a9fcd#code
  proxy_of: "0x37409e3e85fff95edfd12511e53014a49153da5f"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x9af7344721236dadcf794b259d9077128b90029a"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum signature on each claim."
evidence_level: bytecode
checks:
- id: "impl"
  storage: "0x2a9c1368349c503647078ec72784eb3cc71a9fcd"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x37409e3e85fff95edfd12511e53014a49153da5f"
  says: "the proxy runs the implementation 0x37409e3e…"
  for:
  - evidence-1
  - justification
  - action
- id: "ecrecover"
  bytecode: "0x37409e3e85fff95edfd12511e53014a49153da5f"
  has: "82805260015afa"
  says: "the implementation calls the ecrecover precompile (address 1) with all remaining gas"
  for:
  - evidence-1
  - what
- id: "notowner"
  bytecode: "0x37409e3e85fff95edfd12511e53014a49153da5f"
  has: "4c696e6b56323a207369676e6572206e6f74206f776e6572"
  says: "a recovered signer outside the owner set is rejected with 'LinkV2: signer not owner'"
  for:
  - evidence-1
  - what
- id: "owners"
  call: "0x2a9c1368349c503647078ec72784eb3cc71a9fcd"
  fn: "getOwners()(address[])"
  is: ["0x9af7344721236dadcf794b259d9077128b90029a"]
  says: "the owner set is one address"
  for:
  - evidence-2
  - what
- id: "propose-ok"
  call: "0x2a9c1368349c503647078ec72784eb3cc71a9fcd"
  data: "0x0eaff6a60000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x9af7344721236dadcf794b259d9077128b90029a"
  is: "0x"
  says: "the owner can propose a new owner set (one new owner, threshold 1, weight 1) by its own call"
  for:
  - evidence-2
  - justification
  - action
  - admin
- id: "propose-other"
  call: "0x2a9c1368349c503647078ec72784eb3cc71a9fcd"
  data: "0x0eaff6a60000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "LinkV2: not an owner"
  says: "another account cannot propose it"
  for:
  - evidence-2
- id: "approve-gate"
  call: "0x2a9c1368349c503647078ec72784eb3cc71a9fcd"
  data: "0x1c9f76b50000000000000000000000000000000000000000000000000000000000000001"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "LinkV2: not an owner"
  says: "approving a proposal is gated on the caller being an owner, not on a signature"
  for:
  - evidence-2
- id: "required"
  call: "0x2a9c1368349c503647078ec72784eb3cc71a9fcd"
  fn: "required_sigs()(uint256)"
  is: 1
  says: "one signature is required"
  for:
  - what
- id: "balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x2a9c1368349c503647078ec72784eb3cc71a9fcd"]
  is: 0
  says: "the proxy holds no ETH"
  for:
  - what
- id: "ethfail"
  bytecode: "0x37409e3e85fff95edfd12511e53014a49153da5f"
  has: "4c696e6b56323a20455448207472616e73666572206661696c6564"
  says: "the claim pays ETH ('LinkV2: ETH transfer failed') beside its ERC-20 transfer"
  for:
  - notes
  - justification
- id: "ownereoa"
  code: "0x9af7344721236dadcf794b259d9077128b90029a"
  is: "empty"
  says: "the owner has no code at the block"
  for:
  - notes
  - justification
- id: "execute-gate"
  call: "0x2a9c1368349c503647078ec72784eb3cc71a9fcd"
  data: "0x1934e9560000000000000000000000000000000000000000000000000000000000000001"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "LinkV2: not an owner"
  says: "executing a proposal is gated on the caller being an owner"
  for:
  - notes
  - justification
- id: "owners-write"
  bytecode: "0x37409e3e85fff95edfd12511e53014a49153da5f"
  has: "4c696e6b56323a2071756f72756d206e6f742072656163686564"
  says: "execution checks the proposal's quorum ('LinkV2: quorum not reached') before it rewrites the owner set"
  for:
  - notes
  - justification
- id: "upgrade-ok"
  call: "0x2a9c1368349c503647078ec72784eb3cc71a9fcd"
  data: "0xc915fc9300000000000000000000000037409e3e85fff95edfd12511e53014a49153da5f"
  from: "0x9af7344721236dadcf794b259d9077128b90029a"
  is: "0x"
  says: "the owner can propose an upgrade"
  for:
  - notes
  - justification
- id: "upgrade-other"
  call: "0x2a9c1368349c503647078ec72784eb3cc71a9fcd"
  data: "0xc915fc9300000000000000000000000037409e3e85fff95edfd12511e53014a49153da5f"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "LinkV2: not an owner"
  says: "another account cannot propose an upgrade"
  for:
  - notes
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode read: one owner key, one signature required, owner proposes upgrades by its own call; question answered; MEDIUM per step 3."
  claims: "1ef27e65ba6eaea24599bf83dfa305b045d3383d4c0157bf208bb55a8547d8c7"
related:
- contract-2a9c1368-rotate-signer-before-migrating
---

## What happens

This bridge pays claims in ETH or tokens when enough of its owners have signed them with ECDSA. It has one owner. A quantum attacker who derives that key can claim whatever the bridge holds. It holds no ETH at the block.

## Evidence

- Its [code](https://etherscan.io/address/0x2a9c1368349c503647078ec72784eb3cc71a9fcd#code) recovers each claim signature and rejects a signer outside the owner set.
- The [owner](https://etherscan.io/address/0x9af7344721236dadcf794b259d9077128b90029a) proposes, approves and executes a new owner set with its own transactions, not signatures.

## Reviewer notes

### Mechanism

claim (selector 0x343685d1) builds a typed claim hash, adds the Ethereum Signed Message prefix, splits the signature bytes into 65-byte parts and recovers each through the ecrecover precompile with all gas; each recovered address must be marked in the owner mapping (slot 3), the signers must be sorted without duplicates, and their count must reach required_sigs. It then pays the recipient in ETH or by an ERC-20 transfer. Governance is by proposals that owners create, approve and execute by sending transactions themselves (the owner mapping is checked on the caller): one proposal kind (selector 0x0eaff6a6, owners, threshold, weights) replaces the owner array (slot 2), the owner mapping and the threshold when executed (selector 0x1934e956) after quorum and a deliberation period; another (proposeUpgrade) upgrades the implementation through upgradeToAndCall. Rated MEDIUM (exposure rubric, step 3): a contract upgrade. The implementation is upgradeable: the one owner, a key account without code, can propose an upgrade by its own call, and another account cannot; proposals execute after quorum, which one owner reaches.

### Checks

- eth_getCode at block 26,700,000: 130 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x37409e3e85fff95edfd12511e53014a49153da5f
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x2a9c1368349c503647078ec72784eb3cc71a9fcd: not verified
- Sourcify and Etherscan for 0x37409e3e85fff95edfd12511e53014a49153da5f: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the owner set, the threshold, the ETH held and the owner's proposal and upgrade calls read at the block; the question on the upgrade path answered; MEDIUM kept (exposure rubric, step 3: an upgrade by the owner).