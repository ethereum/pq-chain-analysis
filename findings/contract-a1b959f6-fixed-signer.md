---
id: contract-a1b959f6-fixed-signer
format: 2
title: Users cannot deposit once the fixed signing key's account has real code
status: confirmed
severity: INFORMATIONAL
justification: If the fixed key has real code, every deposit is refused; a user cannot vouch for it and nothing replaces it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa1b959f64084a9e846c41c0d07f16ae046b250e5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa1b959f64084a9e846c41c0d07f16ae046b250e5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3252e8f6a6e2b1f876d38600e3c604b27e1f0678"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Before the signing key's account takes real code, deploy a deposit contract with a new key and stop using this one.
evidence_level: bytecode
checks:
- id: signer
  call: "0xa1b959f64084a9e846c41c0d07f16ae046b250e5"
  fn: signer()(address)
  is: "0x588d40b73a0dddf1a13c4c41cd042a02722089a8"
  says: the contract names its signer, a constant
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner
  call: "0xa1b959f64084a9e846c41c0d07f16ae046b250e5"
  fn: owner()(address)
  is: "0x3252e8f6a6e2b1f876d38600e3c604b27e1f0678"
  says: the contract names its owner, a constant
  for:
  - whose
  - evidence-3
  - notes
- id: constant
  bytecode: "0xa1b959f64084a9e846c41c0d07f16ae046b250e5"
  has: 588d40b73a0dddf1a13c4c41cd042a02722089a8
  says: the signer is a constant in the code
  for:
  - what
  - evidence-1
  - justification
  - action
  - notes
- id: domain
  bytecode: "0xa1b959f64084a9e846c41c0d07f16ae046b250e5"
  has: 50b39850ce1c4e7850cd458a7ee482bfe10de55dda5b21626e97ad4b44ddd01b
  says: the EIP-712 domain separator is fixed in the code for this address
  for:
  - evidence-1
  - notes
- id: signer-code
  code: "0x588d40b73a0dddf1a13c4c41cd042a02722089a8"
  is: empty
  says: the signing key has no code at the block
  for:
  - evidence-2
  - notes
- id: take
  call: "0xa1b959f64084a9e846c41c0d07f16ae046b250e5"
  data: "0x3ccfd60b"
  from: "0x3252e8f6a6e2b1f876d38600e3c604b27e1f0678"
  is: "0x"
  says: the owner takes the ETH out by a direct call
  for:
  - whose
  - evidence-3
  - action
  - notes
- id: take-other
  call: "0xa1b959f64084a9e846c41c0d07f16ae046b250e5"
  data: "0x3ccfd60b"
  from: "0x1111111111111111111111111111111111111122"
  reverts: true
  says: nobody else can take it out
  for:
  - whose
  - notes
- id: take-token
  selector: "0xa1b959f64084a9e846c41c0d07f16ae046b250e5"
  fn: withdrawToken(address,uint256)
  says: the owner also has a direct call for deposited tokens
  for:
  - notes
- id: take-all-tokens
  selector: "0xa1b959f64084a9e846c41c0d07f16ae046b250e5"
  fn: withdrawAllTokens(address)
  says: the owner has a second direct call for deposited tokens
  for:
  - notes
- id: no-setter
  selector: "0xa1b959f64084a9e846c41c0d07f16ae046b250e5"
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner function
  for:
  - justification
  - action
  - notes
- id: nonce
  nonce: "0x588d40b73a0dddf1a13c4c41cd042a02722089a8"
  is: 0
  says: the signing key has never sent a transaction
  for:
  - evidence-2
  - notes
- id: no-1271
  bytecode: "0xa1b959f64084a9e846c41c0d07f16ae046b250e5"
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
  note: "tools/verify_card.py, another model, from --prepare: The signer is a constant and no function sets it; a deposit signed for the sibling contract fails with bad sig here. Users send deposits and lose only the act."
  claims: "9114654cad9e977abdfc7d73a3e58998725e8921d28b78ba86ae6152433f2c3a"
related: []
---

## What happens

Users deposit ETH or tokens here with a signature by one key fixed in the code, which they send themselves. If that key's account takes real code, every deposit is refused. A user cannot make the key vouch, and no function replaces it.

## Evidence

- The [contract](https://etherscan.io/address/0xa1b959f64084a9e846c41c0d07f16ae046b250e5#code) names one signing key, a constant, and its EIP-712 domain separator is fixed in its code; no function sets another key.
- The [signing key](https://etherscan.io/address/0x588d40b73a0dddf1a13c4c41cd042a02722089a8) has no code at the block and has never sent a transaction.
- The [owner](https://etherscan.io/address/0x3252e8f6a6e2b1f876d38600e3c604b27e1f0678) can withdraw the 1 wei held here by a direct call; no other account can.

## Reviewer notes

### Mechanism

register() stores the caller's block. deposit (0xaa0b7db7, `(uint256,uint256,bytes)`, payable) and its token twin (0x7185bbc0) then want a window of blocks, a registration at least one block old and an unused signature, recover it with ecrecover and compare it with the constant 0x588d40b73a0dddf1a13c4c41cd042a02722089a8 ("bad sig"). The caller's own ETH or tokens move in the same call, so a refusal loses the deposit act and no money. The owner takes everything out by direct calls (withdraw, withdrawToken, withdrawAllTokens). The code hash differs from the parent 0x99d06328 only in the EIP-712 domain separator, which names this address.

### Checks

- eth_getCode at block 26,660,000: 2,945 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,660,000: 0x3252e8f6a6e2b1f876d38600e3c604b27e1f0678
- signer() at block 26,660,000: 0x588d40b73a0dddf1a13c4c41cd042a02722089a8
- Sourcify and Routescan for 0xa1b959f64084a9e846c41c0d07f16ae046b250e5: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The signing key has no code and has sent no transaction; a key that has never sent one is presumed live.
- The contract holds 1 wei; the owner can take it, another account cannot.
- Ruled out: an ERC-1271 path, a setter for the signer, an upgrade.
- Run at block 25,285,711 with a gas price set (the code refuses a call without one) and the depositor registered, a deposit the same key signed for the sibling 0x99d06328 fails with 'bad sig': the domain names each contract.
- One user registered here; no deposit followed.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: filed for task #4771 as a copy of contract-99d06328, with the same code apart from the EIP-712 domain separator; the same signer and owner.
- 2026-12-23: #4815: confirmed by another agent; the signature check run at this address.
