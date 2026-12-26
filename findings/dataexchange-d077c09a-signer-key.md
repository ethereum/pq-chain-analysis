---
id: dataexchange-d077c09a-signer-key
format: 2
title: "Data market escrow pays on one notary's forgeable ECDSA signature"
status: confirmed
severity: MEDIUM
justification: "One forged notary key decides who gets the escrow; the owner replaces notaries by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xd077c09a7e65c4cca490a776d5e395fb4fe7179a"
  name: "DataExchange"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd077c09a7e65c4cca490a776d5e395fb4fe7179a#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x0183b6ffc017ac4f767e460886291d09229a848b"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a market that checks a post-quantum notary signature and settle the open orders."
evidence_level: source
checks:
- id: "recover"
  source: "0xd077c09a7e65c4cca490a776d5e395fb4fe7179a"
  file: "DataExchange.sol"
  lines: [949, 950]
  has: "address recovered = ECRecovery.recover(prefixedHash, signature); return recovered == signer;"
  says: "isSignedBy recovers the signature with ECDSA and compares it with the expected signer, with no other branch"
  for: [evidence-1, what, justification, action, notes]
- id: "verdict"
  source: "0xd077c09a7e65c4cca490a776d5e395fb4fe7179a"
  file: "DataExchange.sol"
  lines: [1391, 1401]
  has: "CryptoUtils.isNotaryVeredictValid("
  says: "closeDataResponse requires the verdict signature of the notary stored for the seller"
  for: [evidence-1, what, justification, action, notes]
- id: "closer"
  source: "0xd077c09a7e65c4cca490a776d5e395fb4fe7179a"
  file: "DataExchange.sol"
  line: 1392
  has: "require(msg.sender == buyer || msg.sender == notary);"
  says: "the buyer or the notary itself sends the verdict"
  for: [evidence-1, justification, notes]
- id: "allowed"
  source: "0xd077c09a7e65c4cca490a776d5e395fb4fe7179a"
  file: "DataExchange.sol"
  line: 1266
  has: "require(allowedNotaries.exist(notary));"
  says: "an order accepts only a notary on the allowed list"
  for: [what, notes]
- id: "register"
  source: "0xd077c09a7e65c4cca490a776d5e395fb4fe7179a"
  file: "DataExchange.sol"
  lines: [1141, 1149]
  has: "onlyOwner whenNotPaused validAddress(notary) returns (bool) { bool isNew = notaryInfo[notary].addr == address(0); require(allowedNotaries.insert(notary));"
  says: "the owner adds a notary to the allowed list"
  for: [evidence-2, what, justification, notes]
- id: "unregister"
  source: "0xd077c09a7e65c4cca490a776d5e395fb4fe7179a"
  file: "DataExchange.sol"
  lines: [1170, 1173]
  has: "require(allowedNotaries.remove(notary));"
  says: "the owner removes a notary from the allowed list"
  for: [evidence-2, notes]
- id: "owner"
  call: "0xd077c09a7e65c4cca490a776d5e395fb4fe7179a"
  fn: "owner()(address)"
  is: "0x0183b6ffc017ac4f767e460886291d09229a848b"
  says: "the owner that edits the notary list"
  for: [evidence-2, justification, notes]
- id: "paused"
  call: "0xd077c09a7e65c4cca490a776d5e395fb4fe7179a"
  fn: "paused()(bool)"
  is: false
  says: "the contract is not paused"
  for: [evidence-2, notes]
- id: "wib"
  call: "0x3f17dd476faf0a4855572f0b6ed5115d9bba22ad"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd077c09a7e65c4cca490a776d5e395fb4fe7179a"]
  is: 393080590000000
  says: "the contract holds 393,080.59 WIB (9 decimals)"
  for: [evidence-2, notes]
- id: "wibname"
  call: "0x3f17dd476faf0a4855572f0b6ed5115d9bba22ad"
  fn: "symbol()(string)"
  is: "WIB"
  says: "the token is WIB"
  for: [evidence-2, notes]
- id: "project"
  source: "0xd077c09a7e65c4cca490a776d5e395fb4fe7179a"
  file: "DataExchange.sol"
  line: 1051
  has: "@author Wibson Development Team"
  says: "the verified source names the Wibson team as its author"
  for: [what, notes]
- id: "pause-guard"
  source: "0xd077c09a7e65c4cca490a776d5e395fb4fe7179a"
  file: "DataExchange.sol"
  line: 1386
  has: ") public whenNotPaused isOrderLegit(orderAddr) returns (bool) {"
  says: "closeDataResponse carries whenNotPaused and isOrderLegit"
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: data market escrow pays on one notary's forgeable ECDSA signature."
  claims: "4aa2fe42552129ceae9bac41520d6a99622f06a986d8e17c47f78b98f1165bb0"
related:
- dataexchange-d077c09a-rotate-signer-before-migrating
---

## What happens

This data market holds buyers' WIB in escrow and pays the seller, or refunds the buyer, on a verdict that the order's notary signed with ECDSA. A quantum attacker who derives that key can sign verdicts on open orders, and pay the escrow to a buyer or seller it controls.

## Evidence

- [closeDataResponse](https://etherscan.io/address/0xd077c09a7e65c4cca490a776d5e395fb4fe7179a#code) pays out only when the ECDSA signature matches the notary stored for that seller.
- The [owner](https://etherscan.io/address/0x0183b6ffc017ac4f767e460886291d09229a848b) adds and removes notaries; the contract is not paused and holds 393,080.59 WIB.

## Reviewer notes

### Mechanism

closeDataResponse (1380-1420) takes the buyer or the notary as caller, reads the notary stored for that seller, and isNotaryVeredictValid (942-951) compares ECRecovery.recover of the order, seller and verdict with it; then payPlayers pays from the buyer's escrow. The owner adds and removes notaries. No proxy. No call has succeeded since block 8,000,000. The signed path is live: the contract is not paused, a notary is allowed for the order, and the buyer or that notary sends closeDataResponse. Rated MEDIUM (exposure rubric, step 3): a new contract.

### Checks

- eth_getCode at block 26,700,000: 22,217 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x0183b6ffc017ac4f767e460886291d09229a848b
- Sourcify for 0xd077c09a7e65c4cca490a776d5e395fb4fe7179a: verified, name DataExchange
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a stranger closing an order: the caller must be its buyer or notary.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
