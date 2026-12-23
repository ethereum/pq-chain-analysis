---
id: contract-71fd1cf6-signed-shortcut-lost
format: 2
title: 'StrategyArt token: permit stops for holders whose accounts take real code'
status: candidate
severity: INFORMATIONAL
justification: Breaks only the signed approval; a holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x71fd1cf694d967c316b2725a744c495402009c2b'
  code: bytecode
  code_url: https://etherscan.io/address/0x71fd1cf694d967c316b2725a744c495402009c2b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 5
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders by direct call instead of permit before their account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x71fd1cf694d967c316b2725a744c495402009c2b'
  fn: name()(string)
  is: StrategyArt
  says: the token's name is StrategyArt
  for:
  - what
- id: symbol
  call: '0x71fd1cf694d967c316b2725a744c495402009c2b'
  fn: symbol()(string)
  is: sART
  says: the token's symbol is sART
  for:
  - what
- id: supply
  call: '0x71fd1cf694d967c316b2725a744c495402009c2b'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has a supply at this address
  for:
  - what
- id: permit-ok
  call: '0x71fd1cf694d967c316b2725a744c495402009c2b'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c9288db213bb64a93f649d863059992aeeee334915ab549889ddce808541eb9ee3ac84c856f033a5b259dd27686bdc10ad3d95c92804ba46191f84441fc0ea7fa'
  is: ''
  says: permit succeeds for owner 0x7e5f...5bdf with an ECDSA signature by that address's key (private key 1)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-other
  call: '0x71fd1cf694d967c316b2725a744c495402009c2b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000003'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x9288db213bb64a93f649d863059992aeeee334915ab549889ddce808541eb9ee'
  - '0x3ac84c856f033a5b259dd27686bdc10ad3d95c92804ba46191f84441fc0ea7fa'
  reverts_with: '0xddafbaef'
  says: 'the same signature with another owner reverts with InvalidPermit: the recovered address must equal the
    owner'
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover-shape
  bytecode: '0x71fd1cf694d967c316b2725a744c495402009c2b'
  has: 60208060808960015afa
  says: a STATICCALL to address 1 (ecrecover) that forwards all gas (GAS then STATICCALL)
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x71fd1cf694d967c316b2725a744c495402009c2b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: one-1271
  call: '0x71fd1cf694d967c316b2725a744c495402009c2b'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 0x
  is: '0xffffffff'
  says: 0x1626ba7e is this contract's own isValidSignature entry, answering for itself
  for:
  - evidence-1
  - what
- id: approve-call
  call: '0x71fd1cf694d967c316b2725a744c495402009c2b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x0000000000000000000000000000000000000003'
  is: true
  says: approve sets an allowance by a direct call from the holder, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-71fd1cf6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StrategyArt (sART) token (unverified): permit accepts a signature only when the ECDSA-recovered
    address equals the holder, reverting InvalidPermit otherwise, and never asks the holder''s account (its own
    isValidSignature does not consult holders); approve stays direct: migration notice, INFORMATIONAL (PQ-19), down
    from the study''s LOW. Bytecode evidence plus calls, a candidate; the refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok succeeds for key 1's own address and permit-other reverts InvalidPermit; one-1271 is the token's own entry; approve-call returns true; name/symbol show StrategyArt/sART"
  claims: "e9162503048d808901307cc0dd0c722e52d4b464d27277588744f8f957636a64"
related: []
---

## What happens

The StrategyArt (sART) token lets a holder approve a spender by an ECDSA signature (permit) or by a direct call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x71fd1cf694d967c316b2725a744c495402009c2b#code) accepts a signature only when the ECDSA-recovered address equals the holder; the holder's account is never asked.
- [approve](https://etherscan.io/address/0x71fd1cf694d967c316b2725a744c495402009c2b#code) sets the same allowance by a direct call from the holder, with no signature.

## Reviewer notes

### Mechanism

The code is unverified (14,725 bytes, no proxy, no admin read by the tool) and was read from bytecode and by calls at block 26,438,999. It is an ERC20 with a Solady-style permit (Permit typehash 0x6e71edae..., revert InvalidPermit 0xddafbaef) inside an NFT-strategy token whose collection() is 0xa7d8d9ef8d8ce8992df33d8b8cf4aebabd5bd270. permit builds the EIP-712 digest, calls the ecrecover precompile with all gas (GAS then STATICCALL to address 1), and reverts unless the returned address equals the owner argument; it then bumps the nonce, writes the allowance and emits Approval. A permit signed by private key 1 for its own address succeeds in an eth_call; the same signature with another owner reverts with InvalidPermit. The code has one STATICCALL to address 1; the other STATICCALLs go to the collection contract. approve(address,uint256) sets the allowance for the caller with no signature. The tables saw no calls to this address in 90 days (a lead, not checked here).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: the legacy selector 0x20c13b0b is absent and 0x1626ba7e occurs once, as this contract's own isValidSignature entry in the dispatcher (it answers 0xffffffff to an empty signature), not as a call to the holder.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to address 1 is preceded by GAS, so it forwards all gas.
- Ruled out: an unused copy or implementation: the address is the token itself (name StrategyArt, symbol sART, supply 1,000,000,000 tokens), not a proxy, and not paused.
- Ruled out: a missing direct path: approve called from an arbitrary address returns true.
- Ruled out: the 0.0025 ETH the address holds: whose it is is not established from bytecode, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
