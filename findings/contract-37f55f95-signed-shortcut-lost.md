---
id: contract-37f55f95-signed-shortcut-lost
format: 2
title: ATST holders whose accounts take real code lose signed approvals
status: candidate
severity: INFORMATIONAL
justification: Only signed approvals and vote delegation stop for holders whose accounts take real code; direct
  calls stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37f55f95b5f8d264acf78782062f8130c46b8076'
  code: bytecode
  code_url: https://etherscan.io/address/0x37f55f95b5f8d264acf78782062f8130c46b8076#code
  copies: 3
  family: 58d8e712103dde989df107fe5ee348ea
  upgradeable: 'no'
  admin: '0xd731ec387c051cdf260c27052c12c5e0f25969c8'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve and delegate by direct call, or keep an EIP-7702 delegation, once their accounts
  take real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x37f55f95b5f8d264acf78782062f8130c46b8076'
  has: 60015afa
  says: the code calls precompile 1 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x37f55f95b5f8d264acf78782062f8130c46b8076'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no1271-legacy
  bytecode: '0x37f55f95b5f8d264acf78782062f8130c46b8076'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through the legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0x37f55f95b5f8d264acf78782062f8130c46b8076'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000d731ec387c051cdf260c27052c12c5e0f25969c8000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b40f884757c8971394f1387110c061433354b299fe58a7cd4ed201f83095e1b6b10d1eb07bd04a64822cf8353f31dbd8cd103764b75752016204fc12c05107588'
  is: 0x
  says: permit with a valid ECDSA signature by the named owner succeeds
  for:
  - action
  - what
- id: permit-bad
  call: '0x37f55f95b5f8d264acf78782062f8130c46b8076'
  data: '0xd505accf000000000000000000000000d731ec387c051cdf260c27052c12c5e0f25969c8000000000000000000000000d731ec387c051cdf260c27052c12c5e0f25969c8000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b40f884757c8971394f1387110c061433354b299fe58a7cd4ed201f83095e1b6b10d1eb07bd04a64822cf8353f31dbd8cd103764b75752016204fc12c05107588'
  reverts_with: '0x4b800e46'
  says: permit reverts with ERC2612InvalidSigner when the recovered address is not the named owner
  for:
  - what
- id: dbs-ok
  call: '0x37f55f95b5f8d264acf78782062f8130c46b8076'
  data: '0xc3cda520000000000000000000000000d731ec387c051cdf260c27052c12c5e0f25969c8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c9ee0350fff652d6b33e71cc3045955c5d7c3f4f57f02ba1d82a37502cce77e4f6f9d4dc9891fd0edb1ee1702d297fc242599f5447019e1d2f64321c4e5d48016'
  is: 0x
  says: delegateBySig with a valid ECDSA signature succeeds
  for:
  - what
- id: approve-direct
  call: '0x37f55f95b5f8d264acf78782062f8130c46b8076'
  fn: approve(address,uint256)(bool)
  args:
  - '0xd731ec387c051cdf260c27052c12c5e0f25969c8'
  - '1'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: 'true'
  says: a holder can approve directly without a signature
  for:
  - action
  - justification
  - what
- id: delegate-direct
  call: '0x37f55f95b5f8d264acf78782062f8130c46b8076'
  data: '0x5c19a95c000000000000000000000000d731ec387c051cdf260c27052c12c5e0f25969c8'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: 0x
  says: a holder can delegate directly without a signature
  for:
  - action
  - justification
  - what
- id: w-delegated
  code: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: delegation
  says: the test signer holds an EIP-7702 delegation, and its permit signature still passes
  for:
  - action
  - what
- id: paused
  call: '0x37f55f95b5f8d264acf78782062f8130c46b8076'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - what
- id: owner
  call: '0x37f55f95b5f8d264acf78782062f8130c46b8076'
  fn: owner()(address)
  is: '0xd731ec387c051cdf260c27052c12c5e0f25969c8'
  says: the owner of the token
  for:
  - evidence-2
  - whose
- id: owner-eoa
  code: '0xd731ec387c051cdf260c27052c12c5e0f25969c8'
  is: empty
  says: the owner is an account with no code
  for:
  - whose
- id: bal-owner
  call: '0x37f55f95b5f8d264acf78782062f8130c46b8076'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd731ec387c051cdf260c27052c12c5e0f25969c8'
  is: '100000000000000000000000000'
  says: the owner holds 100,000,000 ATST
  for:
  - evidence-2
  - whose
- id: total
  call: '0x37f55f95b5f8d264acf78782062f8130c46b8076'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: the total supply is 100,000,000 ATST
  for:
  - evidence-2
  - whose
- id: nonce-owner
  call: '0x37f55f95b5f8d264acf78782062f8130c46b8076'
  fn: nonces(address)(uint256)
  args:
  - '0xd731ec387c051cdf260c27052c12c5e0f25969c8'
  is: '0'
  says: the owner has never used a permit nonce
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-37f55f95, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ATST permit and delegateBySig are ECDSA-only, direct approve and
    delegate open; the refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "2d4f0727af8e44c69d6b4c3c8bffe692544e91480f10a466eded3c8f2512e35c"
related: []
---

## What happens

This token lets a holder approve by permit and delegate votes by delegateBySig with an ECDSA signature; permit needs the named owner's. A holder whose account takes real code loses both; direct approve and delegate still work, as does an EIP-7702 delegation. Both are live; the token is not paused.

## Evidence

- The [contract code](https://etherscan.io/address/0x37f55f95b5f8d264acf78782062f8130c46b8076#code) is unverified; it calls the signature-recovery precompile and has no ERC-1271 check.
- The [owner account](https://etherscan.io/address/0xd731ec387c051cdf260c27052c12c5e0f25969c8) holds the whole supply of 100,000,000 ATST and its permit nonce is zero.

## Reviewer notes

### Mechanism

Unverified code (hash 0xc3959bf2…ec9, matches the dossier). The only call to precompile 1 is at pc 0x399b (PUSH1 1, GAS, STATICCALL), forwarding all gas. permit (0xd505accf) with a valid EIP-712 signature from a test key succeeds in an eth_call at the block; the same signature with another owner reverts with ERC2612InvalidSigner(recovered, owner) (0x4b800e46), so the recovered address must equal the owner argument. delegateBySig (0xc3cda520) with a valid signature succeeds; it delegates the votes of whoever signed. Neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, so a signer with real code has no other signed way. approve (0x095ea7b3) and delegate (0x5c19a95c) called directly by the holder succeed. The test signer holds an EIP-7702 delegation at the block and its permit passes today; EIP-8151 keeps recovering delegated accounts.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b appears in the runtime code.
- Ruled out: a fixed gas amount: the recovery call forwards GAS, so nothing breaks under EIP-8151 with nobody migrating; the dossier lists no replays.
- Ruled out: a signature another party holds and acts on later: permit and delegateBySig act at once when submitted.
- Ruled out: the row's lead of 3 transactions in 90 days: the dossier's use read shows 0 calls in 90 days; the card makes no claim about recent use.
- Ruled out: holdings: the address holds 0 ETH and 0 of its own token; other tokens were not read, so the card does not say it holds nothing. Two more addresses run this code; they were not named in the dossier and are not covered here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
