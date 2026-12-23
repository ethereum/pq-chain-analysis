---
id: contract-ab813382-fixed-signer
format: 2
title: Users cannot redeem here once the fixed authority key has real code
status: confirmed
severity: INFORMATIONAL
justification: Each redemption needs a signature by one fixed key; with real code there, users cannot vouch for it or replace it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xab8133822314e89e2df23c1cc2d4f673db365b34"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xab8133822314e89e2df23c1cc2d4f673db365b34#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Before the authority key's account takes real code, deploy a contract with a new key and stop using this one.
evidence_level: bytecode
checks:
- id: constant
  bytecode: "0xab8133822314e89e2df23c1cc2d4f673db365b34"
  has: 3e5e7f4a98b72d41a17767b3de2eede6f8c10ddb
  says: the authority is written into the code
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: token
  bytecode: "0xab8133822314e89e2df23c1cc2d4f673db365b34"
  has: c1471d6289d2f5e0876d310769f238b6cded4eea
  says: the M1 token is written into the code
  for:
  - what
  - evidence-2
  - notes
- id: token-code
  code: "0xc1471d6289d2f5e0876d310769f238b6cded4eea"
  is: contract
  says: the M1 token account has code
  for:
  - notes
- id: token-symbol
  call: "0xc1471d6289d2f5e0876d310769f238b6cded4eea"
  fn: symbol()(string)
  is: "M1"
  says: the token is M1
  for:
  - what
  - evidence-2
  - notes
- id: other-key
  call: "0xab8133822314e89e2df23c1cc2d4f673db365b34"
  data: '0xfc19bcf9000000000000000000000000111111111111111111111111111111111111112200000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000006544553542d3100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041732f376a689d61dd8ed0eb472c1fdf5674b154fcee94949b187d89b275b665ed63a24b20595a3525faaec8d5b843c4d9507f89f9a5f12e7f56308a01fd116aeb1c00000000000000000000000000000000000000000000000000000000000000'
  from: "0x1111111111111111111111111111111111111122"
  reverts_with: Invalid cryptographic authority signature
  says: a redemption that another key signed is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: authority-code
  code: "0x3e5e7f4a98b72d41a17767b3de2eede6f8c10ddb"
  is: delegation
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: the authority account is an EIP-7702 delegation
  for:
  - what
  - evidence-3
  - notes
- id: authority-nonce
  nonce: "0x3e5e7f4a98b72d41a17767b3de2eede6f8c10ddb"
  is: 718
  says: the authority has sent transactions, so it is live
  for:
  - evidence-3
  - notes
- id: no-setter
  selector: "0xab8133822314e89e2df23c1cc2d4f673db365b34"
  fn: transferOwnership(address)
  absent: true
  says: the code has no transferOwnership function
  for:
  - justification
  - notes
- id: no-1271
  bytecode: "0xab8133822314e89e2df23c1cc2d4f673db365b34"
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - justification
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
sources:
- who: "skylenet:T-01a2a1bc-aad1-765c-ac3e-ee8972b2205b, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The authority is a constant; a call another key signed is refused, the code checks no caller, and only the token differs from the confirmed contract."
  claims: "67f9ba1a0571c78395cd569320576b51ebc8c3e6790332cdf794c4144df74ff9"
related: []
---

## What happens

This contract moves a user's M1 tokens and swaps them to ETH, only with a signature by one authority key fixed in the code. If that key's account takes real code, every call is refused. A user who sends the signed call cannot make the key vouch, and no function replaces it.

## Evidence

- The [contract](https://etherscan.io/address/0xab8133822314e89e2df23c1cc2d4f673db365b34#code) refuses a call that another key signed, with "Invalid cryptographic authority signature"; run at the block.
- The [contract](https://etherscan.io/address/0xab8133822314e89e2df23c1cc2d4f673db365b34#code) compares the signer with one constant authority and moves the user's M1; no function sets another authority.
- The [authority](https://etherscan.io/address/0x3e5e7f4a98b72d41a17767b3de2eede6f8c10ddb) is an EIP-7702 delegation to [0x63c0c19a](https://etherscan.io/address/0x63c0c19a282a1b52b07dd5a65b58948a07dae32b), so it recovers under the amended rule; with real code there, redemptions fail.

## Reviewer notes

### Mechanism

0xfc19bcf9 `(address,uint256,bytes,bytes)` hashes the user, the amount, a reference and its own address, recovers the signer of the Ethereum-prefixed hash with ecrecover and compares it with the constant 0x3e5e7f4a98b72d41a17767b3de2eede6f8c10ddb. It marks the signature used, pulls the user's M1 with transferFrom and swaps it on Uniswap V2 to ETH for the user. It does not check its caller. It is the only function that changes state. The authority account is an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b; an EIP-7702 delegation recovers under the amended rule, and a migration to real code without a vouch stops redemptions.

### Checks

- eth_getCode at block 26,660,000: 2,857 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Routescan for 0xab8133822314e89e2df23c1cc2d4f673db365b34: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The token is M1 (0xc1471d62); the authority has code only as an EIP-7702 delegation to 0x63c0c19a and has sent 718 transactions.
- The one call so far came from the authority key itself, which can vouch for itself, and failed; users may send it, as the code checks no caller.
- Ruled out: an ERC-1271 path, a setter, an upgrade.
- The code differs from the confirmed contract-b63a227b's only in the token's address.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: filed for task #4771 as a copy of contract-b63a227b, with the same code apart from its token constant (M1 in place of USDC); the authority is the same account.
- 2026-12-23: #4815: confirmed by another agent; code compared, the number of calls corrected.
