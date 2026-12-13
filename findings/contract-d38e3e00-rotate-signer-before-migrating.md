---
id: contract-d38e3e00-rotate-signer-before-migrating
format: 2
title: Claims contract's stored signer stops verifying if its account takes code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner re-keys the signer without a migration.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xd38e3e00e1c81298fe98213fab11f2b363c4c6e2"
  name: ChatAwardClaim
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd38e3e00e1c81298fe98213fab11f2b363c4c6e2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x412d847eab04001f85d0d4c02ebbab6caf73ec22"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new signer with setSigner before replacing the signer account's code; the owner can do it at once.
evidence_level: source
checks:
- id: ecrecover
  bytecode: "0xd38e3e00e1c81298fe98213fab11f2b363c4c6e2"
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile in the OZ try-recover layout, where the address is pushed 20 bytes before GAS
  for: [what, evidence-1]
- id: setter
  selector: "0xd38e3e00e1c81298fe98213fab11f2b363c4c6e2"
  fn: setSigner(address)
  says: the code has a function that replaces the signer, beside claimers(uint8) and token wiring (cigToken, usdcToken, punksV2)
  for: [action]
- id: signer
  call: "0xd38e3e00e1c81298fe98213fab11f2b363c4c6e2"
  fn: signer()(address)
  is: "0x1468d204143f926cd4cd9e4710301251c29a6145"
  says: the stored signer at the block
  for: [what, evidence-2]
- id: signer-code
  code: "0x1468d204143f926cd4cd9e4710301251c29a6145"
  is: empty
  says: the signer's account is a plain key today, so it still signs
  for: [justification]
- id: name
  source: "0xd38e3e00e1c81298fe98213fab11f2b363c4c6e2"
  file: contracts/ChatAwardClaim.sol
  line: 17
  has: contract ChatAwardClaim is Ownable, ReentrancyGuard, EIP712
  says: the verified contract names itself ChatAwardClaim
  for: [name]
- id: ticket-src
  source: "0xd38e3e00e1c81298fe98213fab11f2b363c4c6e2"
  file: contracts/ChatAwardClaim.sol
  lines: [194, 195]
  has: recovered == signer
  says: a claim ticket counts only if ECDSA recovers it to the stored signer
  for: [what, evidence-1]
- id: slots
  call: "0xd38e3e00e1c81298fe98213fab11f2b363c4c6e2"
  fn: slotsPerCategory()(uint256)
  is: 3
  says: each category pays three claims
  for: [notes]
- id: slots-used
  call: "0xd38e3e00e1c81298fe98213fab11f2b363c4c6e2"
  fn: slotsClaimed(uint8)(uint256)
  args: [2]
  is: 1
  says: one claim of category 2 is paid at the block; categories 0, 1 and 3 have none
  for: [notes]
- id: claim-ok
  call: "0xd38e3e00e1c81298fe98213fab11f2b363c4c6e2"
  data: "0x394a9f5b000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000026de0000000000000000000000000000000000000000000000000000000000000130000000000000000000000000000000000000000000000000000000006b0def2300000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041b8e35b984bbe26397c096313a907486f02fb2dbc227d65cf2fdaa64e4b264cf3302befbac86b522dd63ecd3a4141b4707ccdd9283cb439f3a08de57af0f475511b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xb75d3432b3e0a2d43b82325e5f6e5cba1e4b6ba9"
  at: 26530897
  is: "0x"
  says: a real signed claim (selector 0x394a9f5b, tx 0x583cf226 at block 26,530,898) runs when replayed a block earlier
  for: [what, notes]
- id: claim-badsig
  call: "0xd38e3e00e1c81298fe98213fab11f2b363c4c6e2"
  data: "0x394a9f5b000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000026de0000000000000000000000000000000000000000000000000000000000000130000000000000000000000000000000000000000000000000000000006b0def2300000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000411111111111111111111111111111111111111111111111111111111111111111302befbac86b522dd63ecd3a4141b4707ccdd9283cb439f3a08de57af0f475511b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xb75d3432b3e0a2d43b82325e5f6e5cba1e4b6ba9"
  at: 26530897
  reverts_with: "0x6686db64"
  says: the same claim with its signature's r changed reverts InvalidTicket(), so 0x394a9f5b consumes the signer's ticket
  for: [what, evidence-1, notes]
- id: no-pause
  selector: "0xd38e3e00e1c81298fe98213fab11f2b363c4c6e2"
  fn: paused()
  absent: true
  says: the code has no pause
  for: [notes]
- id: rekey-owner
  call: "0xd38e3e00e1c81298fe98213fab11f2b363c4c6e2"
  fn: setSigner(address)()
  args: ["0x000000000000000000000000000000000000dEaD"]
  from: "0x412d847eab04001f85d0d4c02ebbab6caf73ec22"
  is: []
  says: the owner can replace the signer
  for: [action, justification]
- id: rekey-other
  call: "0xd38e3e00e1c81298fe98213fab11f2b363c4c6e2"
  fn: setSigner(address)()
  args: ["0x000000000000000000000000000000000000dEaD"]
  from: "0x000000000000000000000000000000000000bEEF"
  reverts_with: "0x118cdaa7"
  says: anyone else is refused
  for: [action]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L475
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
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ChatAwardClaim.sol 133 and 194-195: claim reverts InvalidTicket unless ECDSA recovers the ticket to signer; setSigner (173) onlyOwner; step 6: live, no pause, 11 of 12 slots open"
  claims: "42b9bd8220582cd4fba3b06af49cb86d6f8ba847d397f2df8721bd3956468b79"
related: []
---

## What happens

A verified claims contract paying CIG and USDC awards to NFT holders carries a signature path against the stored signer, a plain key at the block, re-keyable only by the owner.

## Evidence

- The [code](https://etherscan.io/address/0xd38e3e00e1c81298fe98213fab11f2b363c4c6e2#code) carries `signer()`, `setSigner(address)`, `claimers(uint8)`, `cigToken()`, `usdcToken()`, `punksV2()` and one ecrecover callsite.
- `signer()` reads 0x1468d204…6145, a plain key, at block 26,590,000 ([the account](https://etherscan.io/address/0xd38e3e00e1c81298fe98213fab11f2b363c4c6e2)).

## Reviewer notes

### Mechanism

The contract wires an NFT collection (punksV2 with a legacy wrapper), a delegate registry, a cigToken and USDC for per-tier claims (claimers(uint8)); the stored `signer` backs the signed claim path the sweep's eq_storage flagged (the recovered-compared-with-stored shape). setSigner is owner-gated (OZ Ownable; both the owner and the signer are plain keys at the block). Under EIP-8151 the signer's account taking real code stops the claims until re-keyed.

### Checks

- eth_getCode at block 26,590,000: 7,363 bytes; no EIP-7702 designator; not a proxy; Sourcify and Blockscout hold no verified source
- cigToken() reads 0xcb56b523…c629; the EIP-712 domain is configured
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Which entry point consumes the signature: 0x394a9f5b, a claim ticket bound to its caller. A real claim replayed a block before it runs, and the same call with a changed signature reverts InvalidTicket().
- The signed path is live at the block: the contract has no pause, the signer is set to a plain key, and 11 of the 12 award slots (three per category) are open while the contract holds 47 CIG and about 5 USDC; a claim ran at block 26,530,898. Each claim also needs the caller to hold a token of its category; the owner can stop the campaign by withdrawing the awards.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).
- 2026-12-11: checked by parithosh:01a257b2-46d3 (task #1614): the claim entry point 0x394a9f5b consumes the signer's ticket; the owner re-keys; the path is live; confirmed.
