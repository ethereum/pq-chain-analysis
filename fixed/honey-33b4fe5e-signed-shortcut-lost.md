---
id: honey-33b4fe5e-signed-shortcut-lost
format: 2
title: HONEY permit and signed transfer stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing is locked: a holder whose account takes real code can still approve and transfer directly.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33b4fe5e40e4903a0849ca97b3292eac3eb0aa36'
  name: Honey
  code: verified
  code_url: https://etherscan.io/address/0x33b4fe5e40e4903a0849ca97b3292eac3eb0aa36#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe821c366f3091b09d5ab066ceef038df63c4781a'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Tell HONEY holders to stop relying on permit before moving an account to real code; direct approve and transfer
  still work.
evidence_level: source
checks:
- id: code
  code: '0x33b4fe5e40e4903a0849ca97b3292eac3eb0aa36'
  is: contract
  bytes: 13833
  says: the address runs the token's own 13,833-byte code, not a proxy
  for:
  - evidence-1
- id: permit-src
  source: '0x33b4fe5e40e4903a0849ca97b3292eac3eb0aa36'
  file: contracts/ERC20.sol
  lines:
  - 188
  - 189
  has: ECDSA.recover(hash, v, r, s); require(signer == _owner
  says: permit recovers the signer with ECDSA and accepts it only when it equals the holder named in the call
  for:
  - action
  - evidence-1
  - what
- id: twp-src
  source: '0x33b4fe5e40e4903a0849ca97b3292eac3eb0aa36'
  file: contracts/ERC20.sol
  lines:
  - 209
  - 210
  has: ECDSA.recover(hash, v, r, s); require(signer == _owner
  says: transferWithPermit repeats the same recovery and moves the holder's tokens
  for:
  - evidence-2
  - what
- id: ecdsa-src
  source: '0x33b4fe5e40e4903a0849ca97b3292eac3eb0aa36'
  file: contracts/external/openzeppelin/ECDSA.sol
  line: 84
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover precompile call with no ERC-1271 branch
  for:
  - what
- id: approve-src
  source: '0x33b4fe5e40e4903a0849ca97b3292eac3eb0aa36'
  file: contracts/ERC20.sol
  lines:
  - 60
  - 61
  has: _approve(msg.sender, spender, amount);
  says: approve acts for the caller directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-src
  source: '0x33b4fe5e40e4903a0849ca97b3292eac3eb0aa36'
  file: contracts/ERC20.sol
  lines:
  - 55
  - 56
  has: _transfer(msg.sender, recipient, amount);
  says: transfer acts for the caller directly, with no signature
  for:
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x33b4fe5e40e4903a0849ca97b3292eac3eb0aa36'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code holds no ERC-1271 entry point, so a holder with code is not asked another way
  for:
  - what
- id: no1271-legacy
  selector: '0x33b4fe5e40e4903a0849ca97b3292eac3eb0aa36'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy draft signature-check selector is absent too
  for:
  - notes
- id: live-permit
  call: '0x33b4fe5e40e4903a0849ca97b3292eac3eb0aa36'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  - 1099511627776
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: invalid signature
  says: 'permit runs at the block, past its deadline check, and rejects a junk signature: the signed path is open'
  for:
  - what
- id: swap-tx
  tx: '0xbe044b21c3d5ea4a94a3b06c41d4269444d4d1553d78c96672a4b87995ff2dbe'
  to: '0x1111111254fb6c44bac0bed2854e76f90643097d'
  ok: true
  says: the cited swap went through the 1inch router and completed
  for:
  - evidence-3
- id: swap-approval
  logs: '0x33b4fe5e40e4903a0849ca97b3292eac3eb0aa36'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 15101446
  to: 15101446
  topics:
  - '0x000000000000000000000000dbb8b1e4f100da8b07426894cad28bd8270a0499'
  - '0x0000000000000000000000001111111254fb6c44bac0bed2854e76f90643097d'
  count: 1
  says: in that block the token emitted its approval of the router for the signer, the event the permit path sets
  for:
  - evidence-3
- id: supply
  call: '0x33b4fe5e40e4903a0849ca97b3292eac3eb0aa36'
  fn: totalSupply()(uint256)
  is: 4000000000000000000000000000
  says: 4,000,000,000 HONEY exist
  for:
  - whose
- id: owner-balance
  call: '0x33b4fe5e40e4903a0849ca97b3292eac3eb0aa36'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe821c366f3091b09d5ab066ceef038df63c4781a'
  is: 0
  says: the token's owner holds none of the supply
  for:
  - whose
- id: token-balance
  call: '0x33b4fe5e40e4903a0849ca97b3292eac3eb0aa36'
  fn: balanceOf(address)(uint256)
  args:
  - '0x33b4fe5e40e4903a0849ca97b3292eac3eb0aa36'
  is: 0
  says: the token contract itself holds none of the supply
  for:
  - whose
- id: throttle-off
  storage: '0x33b4fe5e40e4903a0849ca97b3292eac3eb0aa36'
  slot: '0x0d'
  is: '0x000000000000000000000100a7bdc4687e118011d0758f91834852b73b441db8'
  says: 'the slot packing the fee settings with the antibot flags: the active flag reads 0, so transfers ran unthrottled
    at the block'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-33b4fe5e, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HONEY, an ERC-20 with two signed paths (verified source): permit and transferWithPermit recover
    the signer with a plain ecrecover precompile call (no gas stipend, so not the fixed-gas issue) and require it
    to equal the holder named in the call, with neither ERC-1271 selector in the 13,833-byte runtime code, while
    approve and transfer act for the caller with no signature - the PQ-19 shape, INFORMATIONAL (the row was LOW):
    a holder whose account takes real code loses both signed paths while the direct calls keep working; a delegation
    keeps recovers; nothing is locked. The token is not a proxy, so no update path restores the signed checks. The
    signed approval was in real use (a 2022 1inch swap holding the token''s Approval for the signer; the study''s
    table records 14 permit-shaped recoveries from 11 holders, and the card honestly notes which functions the last
    90 days'' calls used is unrecorded). The transfer throttle was off at the block; the owner and the token hold
    none of the 4B supply, whose left unset. Refuter agreed with no objections; reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds for this contract: permit and transferWithPermit recover the signer with a plain ecrecover precompile call (source lines 188-189, 209-210 and ECDSA.sol line 84 re-read, no gas stipend so not PQ-14) and set the approval or move tokens only when the recovered address equals the holder named in the call, with neither ERC-1271 selector in the 13,833-byte runtime code; approve (line 60) and transfer (line 55) act for the caller with no signature, so a holder whose account takes real code loses both signed paths while the direct calls keep working - the PQ-19 shape - and an EIP-7702 delegation still recovers. The token is not a proxy, so no update path restores the signed checks. The signed approval was in real use: the cited 2022 1inch swap holds the token's Approval of the router for the signer, and the study's table records 14 permit-shaped recoveries from 11 holders with the card honestly noting which functions the last 90 days' calls used is unrecorded. The transfer throttle was off at the block. INFORMATIONAL fits; nothing is locked. whose left unset is conservative and honest. No other card covers this address."
  claims: "6b860430da609cfd05ec1fd4a3853654f1d658f520a99a2586c15bbb46198e7e"
related: []
---

## What happens

HONEY holders can approve a spender or move tokens by signing a permit instead of sending a transaction. A holder whose account takes real code loses both signed paths (an EIP-7702 delegation still recovers); direct approve and transfer calls keep working.

## Evidence

- [permit](https://etherscan.io/address/0x33b4fe5e40e4903a0849ca97b3292eac3eb0aa36#code) recovers the signer with ecrecover and sets the approval only when it equals the holder named in the call.
- [transferWithPermit](https://etherscan.io/address/0x33b4fe5e40e4903a0849ca97b3292eac3eb0aa36#code) moves the holder's tokens through the same recovery; [approve](https://etherscan.io/address/0x33b4fe5e40e4903a0849ca97b3292eac3eb0aa36#code) and [transfer](https://etherscan.io/address/0x33b4fe5e40e4903a0849ca97b3292eac3eb0aa36#code) act for the caller with no signature.
- A [1inch swap](https://etherscan.io/tx/0xbe044b21c3d5ea4a94a3b06c41d4269444d4d1553d78c96672a4b87995ff2dbe) holds the token's approval of the router for the signer: the signed approval was in real use.

## Reviewer notes

### Mechanism

permit (ERC20.sol lines 173-191) hashes the typed permit struct with the token's domain, increments the holder's nonce, and recovers the signer with ECDSA.recover, a plain ecrecover precompile call with no ERC-1271 branch (ECDSA.sol line 84); it sets the allowance only when the recovered address equals the holder named in the call. transferWithPermit (lines 194-213) repeats the same recovery and moves the tokens. Under EIP-8151 the precompile returns nothing for an account that holds real code, so ECDSA.recover reverts ('ECDSA: invalid signature') and both signed paths fail for that holder; an EIP-7702 delegation still recovers. approve (line 60) and transfer (line 55) act for the caller with no signature. The token is not a proxy: the address runs its own 13,833-byte code, so the check cannot be updated in place. The recovery is a normal Solidity call with no fixed gas stipend, so the fixed-gas issue does not apply. The transfer throttle was off at the block (the active flag in storage reads 0), so transfers ran unthrottled. The study's table records 14 permit-shaped recoveries up to block 24,700,000 from 11 distinct holders, the last at block 23,942,987; the cited swap is one of them, and which functions the 14 calls of the last 90 days used is not recorded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a holder with code: the recovery is a plain ecrecover call (ECDSA.sol line 84) and the runtime code holds neither the final nor the legacy isValidSignature selector.
- Ruled out: A fixed gas amount below the new recovery price: the code calls the precompile from Solidity with no gas limit, so the fixed-gas issue does not apply.
- Ruled out: The signed paths being closed already: a call to permit at the block runs past the deadline check and reverts on a junk signature with the recovery's error, so the path is open and nothing pauses it.
- Ruled out: A real transaction failing at its sender's gas limit: the family has no replay in the study's record, so no sender-gas-limit case is claimed here.
- Ruled out: This address being unused implementation code: it is the token itself, called by 14 transactions in the last 90 days, and holders were moving it through the signed path as late as the cited swap.
- Ruled out: An upgrade that could add another path: the address runs the token's own code (not a proxy), so no update can add an ERC-1271 branch; holders would need a new token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
