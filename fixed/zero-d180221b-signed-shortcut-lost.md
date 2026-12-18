---
id: zero-d180221b-signed-shortcut-lost
format: 2
title: ZERO token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed way to set an allowance; calling approve
  still sets it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd180221b86d2111be357630f739c7d2ff949ae7b'
  name: ZERO
  code: bytecode
  code_url: https://etherscan.io/address/0xd180221b86d2111be357630f739c7d2ff949ae7b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Tell ZERO holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: bytecode
checks:
- id: permit-selector
  selector: '0xd180221b86d2111be357630f739c7d2ff949ae7b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code carries the EIP-2612 permit selector
  for:
  - evidence-1
  - what
- id: approve-selector
  selector: '0xd180221b86d2111be357630f739c7d2ff949ae7b'
  fn: approve(address,uint256)
  says: the runtime code carries the approve selector
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0xd180221b86d2111be357630f739c7d2ff949ae7b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 check for a holder that is a contract
  for:
  - justification
  - what
- id: no-1271-legacy
  selector: '0xd180221b86d2111be357630f739c7d2ff949ae7b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 check either
  for:
  - what
- id: ecrecover
  bytecode: '0xd180221b86d2111be357630f739c7d2ff949ae7b'
  has: 60208060808960015afa
  says: the permit path calls the signature precompile with all gas
  for:
  - evidence-1
  - what
- id: permit-accepts
  call: '0xd180221b86d2111be357630f739c7d2ff949ae7b'
  data: '0xd505accf0000000000000000000000000c16a05360757755a2d32e6569c46edcf1dc9d94000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000075bcd150000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c8223951a8859783664d3fa43a858d392c3591fa1466e74934ba5dbca5b73e6be30aa1e8af3c31aea4e801dafff16d5949f2ec142133e50d4f4ba851919d93bd1'
  from: '0x0000000000000000000000000000000000000001'
  is: 0x
  says: a permit signed for a holder is accepted when another address sends it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-other-holder
  call: '0xd180221b86d2111be357630f739c7d2ff949ae7b'
  data: '0xd505accf0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000075bcd150000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c8223951a8859783664d3fa43a858d392c3591fa1466e74934ba5dbca5b73e6be30aa1e8af3c31aea4e801dafff16d5949f2ec142133e50d4f4ba851919d93bd1'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0xddafbaef'
  says: the same signature reverts with InvalidPermit for another holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-allowance
  call: '0x00000000000000000000000000000000000000aa'
  data: '0xd505accf0000000000000000000000000c16a05360757755a2d32e6569c46edcf1dc9d94000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000075bcd150000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c8223951a8859783664d3fa43a858d392c3591fa1466e74934ba5dbca5b73e6be30aa1e8af3c31aea4e801dafff16d5949f2ec142133e50d4f4ba851919d93bd1'
  is: '0x00000000000000000000000000000000000000000000000000000000075bcd15'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x36600060003760006000366000600073d180221b86d2111be357630f739c7d2ff949ae7b5af15063dd62ed3e60e01b6000526020600460043760206024602437602060006044600073d180221b86d2111be357630f739c7d2ff949ae7b5afa1560685760206000f35b60006000fd'
  says: after the permit, the holder's allowance to the spender is the signed amount
  for:
  - what
- id: approve-allowance
  call: '0x00000000000000000000000000000000000000bb'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000022b'
  is: '0x000000000000000000000000000000000000000000000000000000000000022b'
  override:
    '0x00000000000000000000000000000000000000bb':
      code: '0x36600060003760006000366000600073d180221b86d2111be357630f739c7d2ff949ae7b5af15063dd62ed3e60e01b6000523060045260206004602437602060006044600073d180221b86d2111be357630f739c7d2ff949ae7b5afa1560655760206000f35b60006000fd'
  says: a contract that calls approve holds that allowance itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0xd180221b86d2111be357630f739c7d2ff949ae7b'
  fn: name()(string)
  is: ZERO
  says: the token's name is ZERO
  for:
  - evidence-3
  - name
  - what
- id: supply
  call: '0xd180221b86d2111be357630f739c7d2ff949ae7b'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token's total supply is 1,000,000,000 tokens
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-batch-2rows, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ZERO is an unverified ERC-20 whose permit (body at 0x342) builds the EIP-2612 digest from the stored
    domain separator and nonce, calls ecrecover with all gas, and reverts InvalidPermit unless the recovered word
    equals the holder argument, while approve writes the caller''s allowance directly. Neither ERC-1271 selector
    is in the code, so a holder whose account takes real code loses the signed approval and an EIP-7702 delegation
    keeps it: a migration notice, INFORMATIONAL under PQ-19. The card proves both paths write the same allowance
    with state-override helpers, and the refuter re-decoded those helpers and re-ran them. The token also exposes
    a Permit2 hook and blocks transfers to contracts unless whitelisted, which the refuter recorded as notes, not
    objections. The card is bytecode evidence and stays a candidate; the filing check accepted it.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The permit at 0x342 recovers the holder with ecrecover and reverts InvalidPermit for another holder, approve sets the caller's own allowance, and the code has no ERC-1271 selector and no fixed gas amount."
  claims: "814e04b234a2af048abaf4454306186d2a1d507545a1e3c9f3e54af98d0f0a03"
related: []
---

## What happens

Holders of ZERO set allowances by signing a permit that the token recovers with ECDSA and matches to the holder named in it; anyone can submit it. A holder whose account takes real code loses that signature, since the recovery returns nothing, and sets the allowance by calling approve.

## Evidence

- [The permit function](https://etherscan.io/address/0xd180221b86d2111be357630f739c7d2ff949ae7b#code) recovers the signer with ECDSA and reverts with InvalidPermit unless it is the holder named in the call.
- [approve](https://etherscan.io/address/0xd180221b86d2111be357630f739c7d2ff949ae7b#code) sets the caller's own allowance with no signature, and a contract that calls it holds that allowance itself.
- [The token](https://etherscan.io/address/0xd180221b86d2111be357630f739c7d2ff949ae7b#readContract) is live at the block: it reports the name ZERO and a total supply of 1,000,000,000 tokens.

## Reviewer notes

### Mechanism

The runtime code sends selector 0xd505accf to 0x342. It reads the holder and the spender from the calldata (0x175e, 0x1774 mask each to 20 bytes), checks the deadline against block.timestamp, builds the EIP-712 digest from the stored domain separator and the permit typehash 0x6e71edae..., and calls 0x01 with GAS (0x476-0x47f). It reverts with InvalidPermit (0xddafbaef) unless the returned word equals the holder argument; on success it increments the holder's nonce, writes the allowance and logs Approval (0x8c5be1e5...). approve (0x095ea7b3) writes the caller's own allowance with no signature. The runtime code holds neither ERC-1271 selector; its one STATICCALL is this permit path, and the two other calls in the code carry a function selector, so neither is the precompile.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the runtime code, and a permit naming a holder other than the recovered address reverts with InvalidPermit.
- Ruled out: a fixed key rather than the holder: the same signature succeeds with its own address as the holder and reverts with another holder, so the recovered address is compared with the argument.
- Ruled out: that the direct call is missing: approve sets the caller's own allowance, read back after the call, and it answers true to an account with no code and to a contract.
- Ruled out: a fixed gas amount: the permit path calls the recovery precompile with GAS, so the extra cost of a recovery does not make the call run out of gas.
- Ruled out: a dormant or closed path: the permit call succeeds at the block, and the token reports the name ZERO and a supply of 1,000,000,000 tokens; the dossier's use read records 5 transactions calling it in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
