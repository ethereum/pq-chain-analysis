---
id: contract-561426b8-rotate-signer-before-migrating
format: 2
title: Two-of-three signer set stops working if two signers take code
status: candidate
severity: INFORMATIONAL
justification: Two of three stored plain-key signers are needed for the ecrecover path; if two take real code it stops recovering.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x561426b8205730f00597bfde802adc549b4b16fc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x561426b8205730f00597bfde802adc549b4b16fc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action:
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: "0x561426b8205730f00597bfde802adc549b4b16fc"
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile in the OZ try-recover layout
  for: [what, evidence-1]
- id: no-1271
  bytecode: "0x561426b8205730f00597bfde802adc549b4b16fc"
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is nowhere in the code, so a signer with code is never asked
  for: [what, evidence-1]
- id: signer-list
  call: "0x561426b8205730f00597bfde802adc549b4b16fc"
  data: "0xd24df893"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000002d9adbe827b8501dfb71e1b740f443cf38337b830000000000000000000000005b1ea69c8d8e909d6bed3e2363cae89614c1f78f0000000000000000000000008972724215d38e6b8bd3b82b4737221f9945af34"
  says: the stored signer list holds three addresses at the block
  for: [what, evidence-2]
- id: threshold
  call: "0x561426b8205730f00597bfde802adc549b4b16fc"
  fn: threshold()(uint256)
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: the threshold reads 2
  for: [what, evidence-2, justification]
- id: signer-1-plain
  code: "0x2d9adbe827b8501dfb71e1b740f443cf38337b83"
  is: empty
  says: the first signer's account has no code at the block
  for: [what, evidence-2, justification]
- id: signer-2-plain
  code: "0x5b1ea69c8d8e909d6bed3e2363cae89614c1f78f"
  is: empty
  says: the second signer's account has no code at the block
  for: [what, evidence-2, justification]
- id: signer-3-plain
  code: "0x8972724215d38e6b8bd3b82b4737221f9945af34"
  is: empty
  says: the third signer's account has no code at the block
  for: [what, evidence-2, justification]
- id: paused
  call: "0x561426b8205730f00597bfde802adc549b4b16fc"
  fn: paused()(bool)
  is: false
  says: the pause flag is off at the block
  for: [what]
- id: usdc-balance
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0x561426b8205730f00597bfde802adc549b4b16fc"]
  is: "0"
  says: the contract holds no USDC at the block
  for: [what]
- id: setpaused-stranger
  call: "0x561426b8205730f00597bfde802adc549b4b16fc"
  data: "0x16c38b3c0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x00000000000000000000000000000000000dead1"
  reverts_with: "0xef6d0f02"
  says: setPaused(true) from an arbitrary account reverts
  for: [what, evidence-3]
- id: setpaused-guardian
  call: "0x561426b8205730f00597bfde802adc549b4b16fc"
  data: "0x16c38b3c0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
  is: "0x"
  says: the same call from the guardian address succeeds
  for: [what, evidence-3]
- id: sweep-unlisted
  call: "0x561426b8205730f00597bfde802adc549b4b16fc"
  data: "0x4aef40701111111111111111111111111111111111111111111111111111111111111111000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  from: "0x00000000000000000000000000000000000dead1"
  reverts_with: "0x665c1c57"
  says: sweep(id, WETH) from an arbitrary account reverts for a token that is not listed
  for: [what, evidence-3]
- id: sweep-base
  call: "0xabababababababababababababababababababab"
  data: "0xdeadbeef"
  from: "0x00000000000000000000000000000000000dead1"
  override:
    "0xabababababababababababababababababababab":
      code: "0x7f70a08231000000000000000000000000000000000000000000000000000000006000527f000000000000000000000000561426b8205730f00597bfde802adc549b4b16fc60045260205f60245f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485afa507f5c975abb00000000000000000000000000000000000000000000000000000000604052602060206004604073561426b8205730f00597bfde802adc549b4b16fc5afa5060405ff3"
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0x126260e8d858e029b0ac3868dc05643e4d65aae49c2232634ac55ecfd804cde9": "0x000000000000000000000000000000000000000000000000000000003b9aca00"
  is: "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: with 1e9 USDC placed at the deposit address of id 0x11..11 on a stubbed fork, the contract's USDC balance and pause flag read 0 and 0
  for: [what, evidence-3]
- id: sweep-open
  call: "0xabababababababababababababababababababab"
  data: "0xdeadbeef"
  from: "0x00000000000000000000000000000000000dead1"
  override:
    "0xabababababababababababababababababababab":
      code: "0x7f4aef4070000000000000000000000000000000000000000000000000000000006000527f11111111111111111111111111111111111111111111111111111111111111116004527f000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb486024525f5f60445f5f73561426b8205730f00597bfde802adc549b4b16fc5af1507f70a08231000000000000000000000000000000000000000000000000000000006000527f000000000000000000000000561426b8205730f00597bfde802adc549b4b16fc60045260205f60245f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485afa507f5c975abb00000000000000000000000000000000000000000000000000000000604052602060206004604073561426b8205730f00597bfde802adc549b4b16fc5afa5060405ff3"
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0x126260e8d858e029b0ac3868dc05643e4d65aae49c2232634ac55ecfd804cde9": "0x000000000000000000000000000000000000000000000000000000003b9aca00"
  is: "0x000000000000000000000000000000000000000000000000000000003b9aca000000000000000000000000000000000000000000000000000000000000000000"
  says: "same setup, but the stub calls sweep(id, USDC) first; the 1e9 USDC is now in the contract; the stub is no signer"
  for: [what, evidence-3]
- id: guardian-setpaused-keeps-funds
  call: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
  data: "0xdeadbeef"
  from: "0x00000000000000000000000000000000000dead1"
  override:
    "0xc4e5bb484f97a99169732931fcc0b5ab503a798d":
      code: "0x7f16c38b3c000000000000000000000000000000000000000000000000000000006000527f00000000000000000000000000000000000000000000000000000000000000016004525f5f60245f5f73561426b8205730f00597bfde802adc549b4b16fc5af1507f70a08231000000000000000000000000000000000000000000000000000000006000527f000000000000000000000000561426b8205730f00597bfde802adc549b4b16fc60045260205f60245f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485afa507f5c975abb00000000000000000000000000000000000000000000000000000000604052602060206004604073561426b8205730f00597bfde802adc549b4b16fc5afa5060405ff3"
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0xb4ab479f3fc3d474920f8d97df4b67b68f0d3a5f4a823b78ad1a16e91573b3fe": "0x000000000000000000000000000000000000000000000000000000003b9aca00"
  is: "0x000000000000000000000000000000000000000000000000000000003b9aca000000000000000000000000000000000000000000000000000000000000000001"
  says: with 1e9 USDC placed in the contract, the guardian's setPaused(true) leaves it there and sets the pause flag to 1
  for: [what, evidence-3]
- id: epoch
  call: "0x561426b8205730f00597bfde802adc549b4b16fc"
  fn: epoch()(uint256)
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: epoch() reads 0 at the block
  for: [notes]
- id: start-epoch
  call: "0x561426b8205730f00597bfde802adc549b4b16fc"
  data: "0xa2c8b177"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: startEpoch() reads 0; its value is a constant in the code and no storage slot holds it
  for: [notes]
- id: guardian
  call: "0x561426b8205730f00597bfde802adc549b4b16fc"
  fn: guardian()(address)
  is: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
  says: the guardian address at the block
  for: [notes, admin]
- id: factory-vault
  call: "0x73ee63b459dce9f2ac516f30af520a894c3f3e7f"
  fn: vault()(address)
  is: "0x561426b8205730f00597bfde802adc549b4b16fc"
  says: the deposit-address factory that sweep calls reports this contract as its vault()
  for: [notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L457
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what, justification]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

The contract checks signatures with ecrecover against three stored signers, two needed, all plain keys now; if two take code it stops recovering. Anyone may call sweep; on a fork it moved USDC from a deposit address into the contract. A stranger's setPaused reverts, the guardian's succeeds.

## Evidence

- The [code](https://etherscan.io/address/0x561426b8205730f00597bfde802adc549b4b16fc#code) calls the ecrecover precompile and holds no ERC-1271 isValidSignature selector.
- `signerList()` reads three accounts without code and `threshold()` reads 2 at block 26,590,000 ([the account](https://etherscan.io/address/0x561426b8205730f00597bfde802adc549b4b16fc)).
- `setPaused(true)` from an arbitrary account reverts; `sweep(id, USDC)` from an arbitrary account moved USDC into the contract on a fork ([the account](https://etherscan.io/address/0x561426b8205730f00597bfde802adc549b4b16fc#writeContract)).

## Reviewer notes

### Mechanism

- Signed path: ecrecover present, no ERC-1271 selector (ecrecover, no-1271); three signers, no code, threshold 2 (signer-list, threshold, signer-1-plain to signer-3-plain). No check names which functions move deposits out.
- sweep(bytes32,address): reverts for an unlisted token from an arbitrary account (sweep-unlisted); for USDC the deposit address's balance moved into the contract (sweep-base against sweep-open).
- setPaused: one arbitrary account's call reverts, the guardian's succeeds (setpaused-stranger, setpaused-guardian); with funds in the contract it leaves them (guardian-setpaused-keeps-funds). The factory's vault() returns this contract (factory-vault).
- Live or not: unpaused (paused), no USDC (usdc-balance), so the path is live and empty. epoch() reads 0 (epoch); startEpoch() reads a constant 0 (start-epoch). Nothing here shows what either gates.

### Checks

- eth_getCode at block 26,590,000; no EIP-7702 designator; not a proxy.
- Stub checks (sweep-base, sweep-open, guardian-setpaused-keeps-funds) run hand-written EVM stubs at an empty address and at the guardian address through eth_call overrides; no stub is deployed.
- The action field is empty: whether a re-key path exists is not shown by any check (see Questions).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).
- 2026-12-11: second reading on #1553: corrected, the guardian does not re-key the set; question narrowed.
- 2026-12-12: #1996: read the sweep, setPaused and guardian paths on a local fork; setPaused is guardian-only; title, text and checks rewritten to what checks show; action emptied; questions kept.
- 2026-12-12: #1996: dropped "only the guardian" (one stranger's revert shows no "only"): now "a stranger's setPaused reverts"; justification names the ecrecover path instead of "signed operations".

### Questions

- Which functions of the code, besides sweep, move deposits out, and to whom? No check names them.
- Is the quorum-signed 0xcab80044 the only way to change the signer set, and does the guardian's second function (0x127e8745) touch funds or signers? Not shown by a check.
- What do epoch() and startEpoch() gate? Not shown; if the signers are re-keyed there may be no re-key path once two of them take code.
