---
id: nesslandbox-462928e0-rotate-signer-before-migrating
format: 2
title: Box presale signers must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until a box signer's account takes real code; the owner can then set a new signer for that
  box.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x462928e0850a97a1899ebeebe8cd799f40f83930'
  name: NessLandBox
  code: bytecode
  code_url: https://etherscan.io/address/0x462928e0850a97a1899ebeebe8cd799f40f83930#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcf925e2ec4ae8f55fcfe7d9b3727c79d30bec9b3'
value:
  usd: 144
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a box's signer with the owner's box setter before that signer's account moves to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x462928e0850a97a1899ebeebe8cd799f40f83930'
  has: 6000600187878787604051600081526020016040526040516137dc9493929190614af1565b6020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas, as OpenZeppelin ECDSA does
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x462928e0850a97a1899ebeebe8cd799f40f83930'
  has: 600c600086815260200190815260200160002060009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff166110588461104a8761101c612453565b8760405160200161102f93929190614b58565b6040516020818303038152906040528051906020012061245b565b61248b90919063ffffffff16565b73ffffffffffffffffffffffffffffffffffffffff16146110ae57
  says: the presale mint recovers a hash of its arguments and msg.sender, and reverts unless it equals the box's
    stored signer (slot 12)
  for:
  - evidence-1
  - justification
  - what
- id: setter
  bytecode: '0x462928e0850a97a1899ebeebe8cd799f40f83930'
  has: 85600c600089815260200190815260200160002060006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: the box setter writes a new address into the box's signer entry (mapping at slot 12)
  for:
  - action
  - evidence-1
  - justification
- id: setter-entry
  bytecode: '0x462928e0850a97a1899ebeebe8cd799f40f83930'
  has: 5b3480156107ba57600080fd5b506107d560048036038101906107d091906140ec565b611f5e565b
  says: selector 0xfc09984f is routed to the box setter at 0x1f5e
  for:
  - action
  - evidence-1
- id: setter-owner
  bytecode: '0x462928e0850a97a1899ebeebe8cd799f40f83930'
  has: 5b611f66612453565b73ffffffffffffffffffffffffffffffffffffffff16611f846116a1565b73ffffffffffffffffffffffffffffffffffffffff1614611fda57
  says: the box setter first requires the caller to be the owner
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x462928e0850a97a1899ebeebe8cd799f40f83930'
  fn: owner()(address)
  is: '0xcf925e2ec4ae8f55fcfe7d9b3727c79d30bec9b3'
  says: the owner is set
  for:
  - action
  - justification
- id: owner-eoa
  code: '0xcf925e2ec4ae8f55fcfe7d9b3727c79d30bec9b3'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0xcf925e2ec4ae8f55fcfe7d9b3727c79d30bec9b3'
  min: 14
  says: the owner has sent transactions
  for:
  - notes
- id: signer-1
  storage: '0x462928e0850a97a1899ebeebe8cd799f40f83930'
  slot: '0xd421a5181c571bba3f01190c922c3b2a896fc1d84e86c9f17ac10e67ebef8b5c'
  is: '0x700b4c3c1cf0294e5ea1181651beee9c1546dd46'
  says: box 1's signer
  for:
  - what
- id: signer-2
  storage: '0x462928e0850a97a1899ebeebe8cd799f40f83930'
  slot: '0x5d6016397a73f5e079297ac5a36fef17b4d9c3831618e63ab105738020ddd720'
  is: '0xb8cd774c6d543a6abd1c0287c08d2751ca2ad379'
  says: box 2's signer
  for:
  - what
- id: signer-3
  storage: '0x462928e0850a97a1899ebeebe8cd799f40f83930'
  slot: '0xc0da782485e77ae272268ae0a3ff44c1552ecb60b3743924de17a815e0a3cfd7'
  is: '0x94b22c515eede1fe69480d3327ac23a35dfea9a8'
  says: box 3's signer
  for:
  - what
- id: signer-4
  storage: '0x462928e0850a97a1899ebeebe8cd799f40f83930'
  slot: '0x5b84bb9e0f5aa9cc45a8bb66468db5d4816d1e75ff86b5e1f1dd8d144dab8097'
  is: '0x26c9967aadb95d876d2d1fbae14d0fa2498d6391'
  says: box 4's signer
  for:
  - what
- id: signer-code-1
  code: '0x700b4c3c1cf0294e5ea1181651beee9c1546dd46'
  is: empty
  says: box 1's signer has no code
  for:
  - notes
- id: signer-code-2
  code: '0xb8cd774c6d543a6abd1c0287c08d2751ca2ad379'
  is: empty
  says: box 2's signer has no code
  for:
  - notes
- id: signer-code-3
  code: '0x94b22c515eede1fe69480d3327ac23a35dfea9a8'
  is: empty
  says: box 3's signer has no code
  for:
  - notes
- id: signer-code-4
  code: '0x26c9967aadb95d876d2d1fbae14d0fa2498d6391'
  is: empty
  says: box 4's signer has no code
  for:
  - notes
- id: box-1
  call: '0x462928e0850a97a1899ebeebe8cd799f40f83930'
  fn: boxMap(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint64)
  args:
  - 1
  is:
  - 1
  - 60000000000000000
  - 30000000000000000
  - 2
  - 1
  - 2022
  - 10
  - 1651298400
  says: 'box 1: public price 0.06 ETH, presale price 0.03 ETH, 2 sold of 2,022, limit 10 per wallet, public start
    2022-04-30'
  for:
  - what
- id: public-entry
  bytecode: '0x462928e0850a97a1899ebeebe8cd799f40f83930'
  has: 5b6102d860048036038101906102d3919061422d565b610a4556
  says: selector 0x1b2ef1ca is routed to the public mint at 0x0a45, which takes no signature
  for:
  - what
- id: public-time
  bytecode: '0x462928e0850a97a1899ebeebe8cd799f40f83930'
  has: 5b600a600084815260200190815260200160002060070160009054906101000a900467ffffffffffffffff1667ffffffffffffffff164211610c5557
  says: the public mint requires the block time to be past the box's start time
  for:
  - what
- id: tx
  tx: '0x0e32f365b065bb5115406e20f5704b7f6d512731f9bd11826f1a7e1d02453604'
  to: '0x462928e0850a97a1899ebeebe8cd799f40f83930'
  ok: true
  says: a presale mint of box 1 succeeded
  for:
  - evidence-2
- id: bind-sender
  call: '0x462928e0850a97a1899ebeebe8cd799f40f83930'
  at: 14600452
  from: '0xcf925e2ec4ae8f55fcfe7d9b3727c79d30bec9b3'
  data: '0xf4300ca30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000104e4c43363235623839613365316632340000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417a56873c42fe388725b98ab1521153d5cc6202eda38a07e5c4cf05ad8008be3f4c6eae41f81ad6740963da8b13cec14b39ae59164d68d7eec336db7cb617005a1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: just before the mint, the signature check passes for the transaction's sender
  for:
  - evidence-2
- id: bind-other
  call: '0x462928e0850a97a1899ebeebe8cd799f40f83930'
  at: 14600452
  from: '0x0000000000000000000000000000000000000001'
  data: '0xf4300ca30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000104e4c43363235623839613365316632340000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417a56873c42fe388725b98ab1521153d5cc6202eda38a07e5c4cf05ad8008be3f4c6eae41f81ad6740963da8b13cec14b39ae59164d68d7eec336db7cb617005a1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same signature fails for another sender
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x462928e0850a97a1899ebeebe8cd799f40f83930'
  has: 631626ba7e
  absent: true
  says: the code never calls or exposes ERC-1271 isValidSignature
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x462928e0850a97a1899ebeebe8cd799f40f83930'
  is: 80000000000000000
  says: the contract holds 0.08 ETH
  for:
  - whose
- id: withdraw-entry
  bytecode: '0x462928e0850a97a1899ebeebe8cd799f40f83930'
  has: 5b3480156103ce57600080fd5b506103e960048036038101906103e49190613c75565b611344565b
  says: withdraw(address) is routed to 0x1344
  for:
  - whose
- id: withdraw
  bytecode: '0x462928e0850a97a1899ebeebe8cd799f40f83930'
  has: 5b600260048190555061139a612453565b73ffffffffffffffffffffffffffffffffffffffff166113b86116a1565b73ffffffffffffffffffffffffffffffffffffffff161461140e576040517f08c379a000000000000000000000000000000000000000000000000000000000815260040161140590614e36565b60405180910390fd5b600047
  says: 'withdraw requires the owner and then reads the contract''s whole balance: the ETH is the operator''s sale
    proceeds'
  for:
  - whose
- id: name
  call: '0x462928e0850a97a1899ebeebe8cd799f40f83930'
  fn: name()(string)
  is: NessLandBox
  says: the contract names itself NessLandBox
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-462928e0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NessLandBox (unverified, bytecode): presale box sales need a signature from that box''s stored signer
    (no code), no ERC-1271; open (no window, pause or phase; a test call reverts only at the signature compare,
    NLB05). The live owner (nonce 14) can store a new signer per box with 0xfc09984f. Candidate. PQ-17, INFORMATIONAL.
    Refuter agreed.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NessLandBox (unverified, bytecode): presale box sales need a signature from that box's stored signer (no code), no ERC-1271; open (no window, pause or phase; a test call reverts only at the signatu..."
  claims: "21223401ceb8b6c3bcd7720ccf460073345e10f3aacc613f5184372292ae5299"
related: []
---

## What happens

This box sale mints at a presale price when the buyer brings a signature from that box's signer, a key stored for each box. If a signer's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working, and the public sale stays open at full price.

## Evidence

- The [runtime code](https://etherscan.io/address/0x462928e0850a97a1899ebeebe8cd799f40f83930#code) compares the ECDSA-recovered address with the box's stored signer; the owner's box setter replaces it.
- [A presale mint](https://etherscan.io/tx/0x0e32f365b065bb5115406e20f5704b7f6d512731f9bd11826f1a7e1d02453604) signed by box 1's signer; the signature is valid only for that transaction's sender.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. The presale mint (selector 0x2dd8f20b: box id, nonce, signature, amount; payable) requires an unused nonce (mapping at slot 13), a box that exists, the per-wallet presale limit and the box supply, then hashes the nonce, msg.sender and amount, applies the eth_sign prefix, recovers with OpenZeppelin ECDSA (staticcall to precompile 1 with all gas) and requires the result to equal the signer stored for that box (mapping at slot 12, keyed by box id). It then charges the box's presale price, marks the nonce used and mints. The view 0xf4300ca3 runs the same check and returns a bool. The signer is written only by 0xfc09984f, which is owner-only (Ownable, owner in slot 0) and rewrites the whole box record (prices, supply, limit, start time) together with the signer, keeping the sold counts. The public mint 0x1b2ef1ca (box id, amount) needs no signature: it requires block.timestamp above the box's start time and charges the higher public price. There is no ERC-1271 path. withdraw(address) is owner-only and sends the contract's balance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is not in the code (check no-1271).
- Ruled out: a closed path: box 1 has sold 2 of 2,022 and the presale mint checks no time or pause; the owner is a live account with no code and 14 transactions (checks box-1, owner, owner-eoa).
- Ruled out: a direct path replacing the signed one: the public mint needs no signature but charges the full price (0.06 ETH against 0.03 ETH for box 1); the presale price is lost, not the purchase.
- Ruled out: a key already with code: the four stored signers have no code and have never sent a transaction (checks signer-code-1 to signer-code-4).
- Ruled out: copies: the dossier lists none, and nothing points at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: the mechanical pass probed 0xf4300ca3, the view that re-runs the signature check (checks bind-sender/bind-other), not a setter; the actual signer setter, 0xfc09984f, requires the caller to be the stored owner (check setter-owner). Holds.
