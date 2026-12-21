---
id: contract-f21c573e-rotate-signer-before-migrating
format: 2
title: Signed orders rest on one stored signer key its owner can replace
status: confirmed
severity: INFORMATIONAL
justification: The signed path stops once the stored signer's account takes code; the manager's owner can re-key at once.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf21c573e7d20943f6ecc7696c917b6b9ea909f83"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9109670719d25b10da5fc42e4e31be0889aee8f5#code
  proxy_of: "0x9109670719d25b10da5fc42e4e31be0889aee8f5"
  copies: 1
  family: "0x1ebe6908b88efec1b068f9ddec8ff1c036da8c709d1d30467d67277a5696ee6e"
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Call setSigner on the manager with a fresh key before the stored signer's account takes code; its owner can do it at once.
evidence_level: onchain
checks:
- id: selector
  bytecode: "0x9109670719d25b10da5fc42e4e31be0889aee8f5"
  has: "301cf6e7"
  says: the implementation dispatches the payoutsPaused getter
  for: [notes]
- id: not-paused
  call: "0xf21c573e7d20943f6ecc7696c917b6b9ea909f83"
  fn: "payoutsPaused()(bool)"
  is: false
  says: the pause flag is off at the block
  for: [notes]
- id: ecrecover
  bytecode: "0x9109670719d25b10da5fc42e4e31be0889aee8f5"
  has: "60019060a0016020604051602081039080840390855afa15"
  says: the implementation's signature routine staticcalls address 1, the ecrecover precompile
  for: [what, evidence-1]
- id: manager-read
  bytecode: "0x9109670719d25b10da5fc42e4e31be0889aee8f5"
  has: "63926a2ede"
  says: the implementation reads the manager's getter 0x926a2ede, which returns the asset and the signer
  for: [notes]
- id: manager-getter
  call: "0xccb93644d2a05d271d5b7e004f66d1a88fddbbea"
  data: "0x926a2ede"
  is: "0x000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000e42267694902f74be18559105f3d7b682257d4a7"
  says: the manager's getter returns the asset and the stored signer 0xe422…d4a7
  for: [what, evidence-2, notes]
- id: signer-slot
  storage: "0xccb93644d2a05d271d5b7e004f66d1a88fddbbea"
  slot: "0x2"
  is: "0xe42267694902f74be18559105f3d7b682257d4a7"
  says: slot 2 of the manager holds the stored signer
  for: [what, evidence-2, notes]
- id: signer-code
  code: "0xe42267694902f74be18559105f3d7b682257d4a7"
  is: empty
  says: the stored signer is a plain account at the block
  for: [notes]
- id: signer-nonce
  nonce: "0xe42267694902f74be18559105f3d7b682257d4a7"
  is: 0
  says: the stored signer has sent no transaction at the block
  for: [notes]
- id: refused
  call: "0xf21c573e7d20943f6ecc7696c917b6b9ea909f83"
  data: "0xec6661f0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001200000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041d2d9a18de5e2bfcce4d3ced35f66be97c3333477561ebfa85aa9d25673c0916e229c447f7e3a8084f77fa001affaaf3c19a28a3f7850035bbfad42c4b44b3c1b1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  override: {"0xf21c573e7d20943f6ecc7696c917b6b9ea909f83": {"stateDiff": {"0x4164b72b7ad7e8c6f78123a025a0205435ed31c8809302aa981d27be8641f112": "0x00000000000000000000000000000000000000000000000000000000000000ff"}}, "0xdac17f958d2ee523a2206206994597c13d831ec7": {"stateDiff": {"0x92216ba3514ebf16845f96214aff13a7a737302ffee8ddcaf1147d5e3c6c46eb": "0x00000000000000000000000000000000000000000000000000000000000000ff"}}}
  reverts_with: "0xa7932e6a"
  says: a throwaway key's signature on an order is refused as WrongSigner, with the round funded and the token held
  for: [what, evidence-1, notes]
- id: accepted
  call: "0xf21c573e7d20943f6ecc7696c917b6b9ea909f83"
  data: "0xec6661f0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001200000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041d2d9a18de5e2bfcce4d3ced35f66be97c3333477561ebfa85aa9d25673c0916e229c447f7e3a8084f77fa001affaaf3c19a28a3f7850035bbfad42c4b44b3c1b1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  override: {"0xf21c573e7d20943f6ecc7696c917b6b9ea909f83": {"stateDiff": {"0x4164b72b7ad7e8c6f78123a025a0205435ed31c8809302aa981d27be8641f112": "0x00000000000000000000000000000000000000000000000000000000000000ff"}}, "0xdac17f958d2ee523a2206206994597c13d831ec7": {"stateDiff": {"0x92216ba3514ebf16845f96214aff13a7a737302ffee8ddcaf1147d5e3c6c46eb": "0x00000000000000000000000000000000000000000000000000000000000000ff"}}, "0xccb93644d2a05d271d5b7e004f66d1a88fddbbea": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000002": "0x000000000000000000000000eead4343a5a8a6c8ece2d35adf7ca98d32a69413"}}}
  is: "0x"
  says: the same call succeeds once only the manager's stored signer is set to that throwaway key
  for: [what, evidence-1, notes]
- id: caller-not-signer
  call: "0xf21c573e7d20943f6ecc7696c917b6b9ea909f83"
  data: "0xec6661f000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000120000000000000000000000000eead4343a5a8a6c8ece2d35adf7ca98d32a69413000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000411dfb39d50adfc25960003ae301ecafc58af1c67fbf243c2af10cfd6ebbe435006f8f08e40925ef78dfe12d37f5046bdd7c04ed1149ef11c3e4c8a7a91519d8ad1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xeead4343a5a8a6c8ece2d35adf7ca98d32a69413"
  reverts_with: "0xa7932e6a"
  says: an order signed by the caller named in it, with its own key, is refused as WrongSigner
  for: [what, notes]
- id: set-signer-selector
  selector: "0x83b26bcb8b4c05a1c659bc44b43779f186a8d28b"
  fn: "setSigner(address)"
  says: the manager's implementation dispatches setSigner(address)
  for: [evidence-2, action]
- id: set-signer
  call: "0xccb93644d2a05d271d5b7e004f66d1a88fddbbea"
  data: "0x6c19e783000000000000000000000000eead4343a5a8a6c8ece2d35adf7ca98d32a69413"
  from: "0x12a0d544f02e03fd378c95c3eb353463e6bc888b"
  is: "0x"
  says: the manager's owner can call setSigner
  for: [justification, action, evidence-2]
- id: set-signer-other
  call: "0xccb93644d2a05d271d5b7e004f66d1a88fddbbea"
  data: "0x6c19e783000000000000000000000000eead4343a5a8a6c8ece2d35adf7ca98d32a69413"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x118cdaa7"
  says: any other caller is refused by setSigner with the owner-only error
  for: [justification, action, evidence-2]
- id: owner
  call: "0xccb93644d2a05d271d5b7e004f66d1a88fddbbea"
  fn: "owner()(address)"
  is: "0x12a0d544f02e03fd378c95c3eb353463e6bc888b"
  says: the manager's owner is 0x12a0…888b
  for: [justification, action, evidence-2]
- id: owner-code
  code: "0x12a0d544f02e03fd378c95c3eb353463e6bc888b"
  is: empty
  says: the manager's owner is a plain account at the block
  for: [justification, notes]
- id: owner-nonce
  nonce: "0x12a0d544f02e03fd378c95c3eb353463e6bc888b"
  min: 1
  says: the manager's owner has sent transactions
  for: [notes]
- id: asset-balance
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf21c573e7d20943f6ecc7696c917b6b9ea909f83"]
  is: "0"
  says: the module holds none of the manager's asset at the block
  for: [what, notes]
- id: round-unfunded
  call: "0xf21c573e7d20943f6ecc7696c917b6b9ea909f83"
  data: "0xec6661f0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001200000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041d2d9a18de5e2bfcce4d3ced35f66be97c3333477561ebfa85aa9d25673c0916e229c447f7e3a8084f77fa001affaaf3c19a28a3f7850035bbfad42c4b44b3c1b1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  override: {"0xccb93644d2a05d271d5b7e004f66d1a88fddbbea": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000002": "0x000000000000000000000000eead4343a5a8a6c8ece2d35adf7ca98d32a69413"}}}
  reverts_with: "0x7cec0641"
  says: the same order, signer set, reverts (0x7cec0641) with the round and balance as they are at the block
  for: [what, notes]
- id: round-slot
  storage: "0xf21c573e7d20943f6ecc7696c917b6b9ea909f83"
  slot: "0x4164b72b7ad7e8c6f78123a025a0205435ed31c8809302aa981d27be8641f112"
  is: "0x0"
  says: the round slot the accepted run funds is empty at the block
  for: [what, notes]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-17
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fork runs refuse any key but the manager stored signer; setSigner is owner-only; the order round is unfunded and the module holds no USDT, which the card states as dormant."
  claims: "c9d85bf832367a0b100c5662df6c078ff4e39004a404fe069e8a049f534e2b60"
related: []
---

## What happens

Run on a local fork, the signed order entry accepts only the signer stored in its manager, not another key or the caller's own. The manager's owner can replace it with setSigner. At the block the order's round is unfunded and the module holds none of its asset: the path is dormant.

## Evidence

- The [implementation](https://etherscan.io/address/0x9109670719d25b10da5fc42e4e31be0889aee8f5#code) refuses a throwaway key's signature until the manager's stored signer is that key.
- The [manager](https://etherscan.io/address/0xccb93644d2a05d271d5b7e004f66d1a88fddbbea) holds the signer in its slot 2; setSigner succeeds from its owner, a plain account, and reverts for another caller.

## Reviewer notes

### Mechanism

The signed entry 0xec6661f0 reads the manager's 0x926a2ede (asset, signer) and refuses a signature by any other key with WrongSigner (0xa7932e6a): checks refused, accepted and caller-not-signer. The manager's setSigner(address) succeeds from its owner and reverts with 0x118cdaa7 for another caller (set-signer, set-signer-other); the owner has no code and has sent transactions. Under EIP-8151 a stored signer whose account takes real code stops counting.

### Checks

- The accepted run funds the round and the module's token balance by override; no run is read against a live round.
- The stored signer has sent no transaction and holds no code at the block.
- Header facts: the family counts 1 address at block 26,590,000.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: read the manager indirection, the manager's signer and owner, the pause flag and the implementation's verification at the block; the compare target is the manager's stored key, and the signed payout path is live as far as its read guards go. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-11: confirmed at the stamp; dropped the replace-by-owner wording no check backs, and emptied the action. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-11: returned to candidate in triage/ per the lead's ruling on #1563; the stamp is removed and the narrowed question (whether any manager function can replace the key, and who may call it) stated. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-11: second reading (#1386): runtime read from the node at the block and matched; compare target and guard traced in the disassembly; question narrowed.
- 2026-12-11: rebased on #1563's reading; this reading keeps the open question; the manager's signer() call is the lead for it.
- 2026-12-11: #1841: answered by running the entry on a local fork: the expected signer is the manager's stored key (slot 2), shown by a differential run; setSigner is owner-only and the owner is a plain account; the question is dropped.
- 2026-12-13: #1974 (parithosh:01a257b2-46d3): answered the question: the round the order names is unfunded and the module holds no USDT, so the signed path is dormant (round-unfunded, round-slot); the traces in the study's tables show no call into the module since its deployment. Confirmed.
