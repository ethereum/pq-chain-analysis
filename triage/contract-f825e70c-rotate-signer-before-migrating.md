---
id: contract-f825e70c-rotate-signer-before-migrating
format: 2
title: Uninitialized OFT hub checks no signature while its owner is unset
status: candidate
severity: INFORMATIONAL
justification: The owner and the hub configuration are unset at the block, so nothing is checked and nothing breaks by migration.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf825e70c23668b55d92f52f466f7323195aab48c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf825e70c23668b55d92f52f466f7323195aab48c#code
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
- id: erc1271
  bytecode: "0xf825e70c23668b55d92f52f466f7323195aab48c"
  has: 1626ba7e
  says: the contract implements ERC-1271 checks (the selector constant appears twice), and a simulated call with a dummy signature reverts empty
  for: [what, justification]
- id: hub-unset
  call: "0xf825e70c23668b55d92f52f466f7323195aab48c"
  fn: getHubDomain()(bytes32)
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the hub domain is unset at the block, so the cross-chain side is not configured
  for: [what, evidence-2, justification]
- id: owner
  call: "0xf825e70c23668b55d92f52f466f7323195aab48c"
  fn: owner()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: the owner is unset at the block, so initialize has not run
  for: [what, evidence-2, justification]
- id: upgrade-shape
  selector: "0xf825e70c23668b55d92f52f466f7323195aab48c"
  fn: proxiableUUID()
  says: the contract is a UUPS implementation with an upgrade interface
  for: [upgradeable]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L474
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

An unverified LayerZero-shaped omnichain hub vault (deposit and withdrawal with dust accounting, token listing, lzReceive handle) carries ERC-1271 checks and one ecrecover site the sweep ties to a stored comparison.

## Evidence

- The [code](https://etherscan.io/address/0xf825e70c23668b55d92f52f466f7323195aab48c#code) carries `handle(uint32,bytes32,bytes)`, `getHubDomain()`, `getHubChainId()`, `deposit(address,uint256)`, `withdrawDust`, `enableToken`, a UUPS upgrade interface and the ERC-1271 marker.
- `owner()` and `getHubDomain()` read zero, and a simulated isValidSignature reverts, at block 26,590,000 ([the account](https://etherscan.io/address/0xf825e70c23668b55d92f52f466f7323195aab48c)).

## Reviewer notes

### Mechanism

The dispatch decodes to an OZ Ownable2Step + Initializable + UUPS hub vault on LayerZero (handle with a src chain and guid, hub domain and chain id getters, normalized balances with dust withdrawals, token listing, a deposit gas limit). The signature path (one ecrecover site, the 1271 markers) is the sweep's eq_storage lead; the comparison target is not decoded from bytecode, and at the block the deployment is uninitialized (owner zero, hub domain zero, the 1271 answer reverting). Under EIP-8151, once live, the compared key's account taking code stops that path until re-keyed or re-deployed through the UUPS upgrade.

### Checks

- eth_getCode at block 26,590,000: 15,684 bytes; no EIP-7702 designator; the EIP-1967 slot reads zero (an implementation, not behind a live proxy)
- Sourcify and Blockscout hold no verified source
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).

### Questions

- Which stored value the recovered signature must match once initialized, and who will initialize the hub.
