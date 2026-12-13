---
id: contract-ebaa93de-rotate-signer-before-migrating
format: 2
title: Maker-quote contract whose signer check needs a key without code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a quote signer moves its key to code; no proxy that runs this code is known.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xebaa93deb22598882534ca2540aa9b136f48f100"
  name: "PropAMMLandingEthereum"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xebaa93deb22598882534ca2540aa9b136f48f100#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin:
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
  bytecode: "0xebaa93deb22598882534ca2540aa9b136f48f100"
  has: 0391909116929190602081600481875afa90
  says: the code calls the ecrecover precompile in the OZ try-recover layout, where the address is pushed 20 bytes before GAS
  for: [what, evidence-1]
- id: quote-shape
  selector: "0xebaa93deb22598882534ca2540aa9b136f48f100"
  fn: quoteFirm(address,address,(uint256,uint256,address),bytes,uint256,bytes,address,address)
  says: the code has the quoteFirm selector, which takes a quote and a signature in bytes
  for: [what, evidence-1]
- id: fill-shape
  selector: "0xebaa93deb22598882534ca2540aa9b136f48f100"
  fn: fillQuote(address,address,(uint256,uint256,address),bytes,uint256,uint256,address,bytes)
  says: the code has the fillQuote selector, which takes a quote and a signature in bytes
  for: [what]
- id: upgrade-shape
  selector: "0xebaa93deb22598882534ca2540aa9b136f48f100"
  fn: proxiableUUID()
  says: the contract has the UUPS proxiableUUID selector, as an upgradeable implementation does
  for: [upgradeable, what]
- id: impl-slot
  storage: "0xebaa93deb22598882534ca2540aa9b136f48f100"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 implementation slot is empty, so this address is not itself a proxy
  for: [what, upgradeable, notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L468
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [notes]
- id: nonce-construction
  nonce: "0xebaa93deb22598882534ca2540aa9b136f48f100"
  at: 26475532
  is: 2
  says: the account's nonce is already 2 in its own first block, before any other transaction names it
  for: [notes]
- id: desk-cell-zero
  call: "0xebaa93deb22598882534ca2540aa9b136f48f100"
  fn: deskCellOf(uint32)(address)
  args: ["0"]
  is: "0x000000000000000000000000acba1b554e73a3b90522d147b7a64cf106d3d3dc"
  says: deskCellOf(0) returns the address 0xacba1b554e73a3b90522d147b7a64cf106d3d3dc at the block
  for: [notes]
- id: desk-cell-no-code
  code: "0xacba1b554e73a3b90522d147b7a64cf106d3d3dc"
  is: empty
  says: the address deskCellOf(0) names has no code at the block, so desk 0 has no deployed cell
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the quote and fill selectors, the OZ try-recover layout and the UUPS proxiableUUID shape are checked at the block, with the implementation slot read empty"
  claims: "d5a316c090e1d15f52d61bd213de07546aecb7e6db5c599fec3f68b0eaec8205"
related: []
---

## What happens

A contract that takes signed maker quotes (quoteFirm, fillQuote) and recovers the signer with ecrecover. It has the shape of an upgradeable implementation, and no proxy that runs it is known.

## Evidence

- The [code](https://etherscan.io/address/0xebaa93deb22598882534ca2540aa9b136f48f100#code) has the quoteFirm and fillQuote selectors and calls the ecrecover precompile.

## Reviewer notes

### Mechanism

Checks `quote-shape`, `fill-shape` and `ecrecover` show quote functions that take a signature in bytes and one ecrecover call; `upgrade-shape` and `impl-slot` show an implementation-shaped contract that is not itself a proxy. `nonce-construction` shows the account's one CREATE happened during its own construction; `desk-cell-zero` and `desk-cell-no-code` show desk 0 has no deployed cell. Nothing seen binds a desk or names a proxy for this address, so whether the signed path is ever reachable is not settled.

### Checks

- eth_getCode at block 26,590,000: 22,977 bytes, no EIP-7702 designator; Sourcify and Blockscout hold no verified source; heimdall 0.9.2 found no function selectors in it, so no decompiled file is added.
- no log from this address in the 58 windows of 2,000 blocks from its first block with code (26,475,532) to the pinned block, and none in the next 2,000 (read with eth_getLogs; the gateway refuses wider windows).
- the account's nonce is 2 (check `nonce-construction`): one CREATE, already done in its first block with no other transaction naming the address that block, so it is construction, not use; `deskCellOf(0)` names an address with no code (checks `desk-cell-zero`, `desk-cell-no-code`), so desk 0 has no deployed cell.
- The earlier text named deskView, deskOf, routeFirm, custodyBlind and a `clock()` tuple; deskView(uint32) is not in the code (its selector is absent, deskView(uint32,uint8) is), and no check backs the rest, so the text no longer names them.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).
- 2026-12-11: second reading from bytecode and reads at block 26,590,000; question narrowed (task #1554).
- 2026-12-12: #1996: bytecode read to answer the narrowed question (below); the earlier mechanism text is cut to what checks show.

### Questions

- Which proxy runs this code, or does a desk get bound by a direct call to this address? Its implementation slot is empty and it has emitted no log, but its nonce shows one CREATE done during construction; nothing seen names a bound desk or a proxy, so the signed path's liveness is not settled.
- The comparison at the two call sites of the compact (r, vs) recover, read from the bytecode and not backed by a check: both compare the recovered address with an entry of one storage mapping keyed by a packed pair (an address-sized field and a 24-bit field), filled by bindListing (an address argument) and bindAtBirth (the caller). That mapping's hash preimage differs in shape from the one setWordKey writes (a plain uint32 desk id against a different base), so the two likely are different storage variables, but no desk is bound to check which value either holds. Settling it needs a bound desk and the word-key slot read for it.
