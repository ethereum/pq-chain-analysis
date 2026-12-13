---
id: tide-101b1f5e-signed-shortcut-lost
format: 2
title: TIDE token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x101b1f5e1aacb93d4344f4c05498549329ea6dbd'
  name: TIDE
  code: bytecode
  code_url: https://etherscan.io/address/0x101b1f5e1aacb93d4344f4c05498549329ea6dbd#code
  copies: 3
  family: a3544686ac888587055d5d4bce614df5
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell any holder that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0x101b1f5e1aacb93d4344f4c05498549329ea6dbd'
  fn: name()(string)
  is: TIDE
  says: the token calls itself TIDE
  for:
  - name
  - what
- id: permit-fn
  selector: '0x101b1f5e1aacb93d4344f4c05498549329ea6dbd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x101b1f5e1aacb93d4344f4c05498549329ea6dbd'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0x101b1f5e1aacb93d4344f4c05498549329ea6dbd'
  data: '0xd505accf00000000000000000000000090f8bf6a479f320ead074411a4b0e7944ea8c9c1000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cfda55139a69a3e5aa287f795271213df0b0d0c8333267ff14a30fb5348a549987a13d0e5eaa105e2d8a61533a11d82b1d6021b0e3d2aed628a5fab5cba5d57b7'
  is: 0x
  says: a permit signed by a holder is accepted, whoever sends the call
  for:
  - evidence-2
  - what
- id: permit-owner
  call: '0x101b1f5e1aacb93d4344f4c05498549329ea6dbd'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cfda55139a69a3e5aa287f795271213df0b0d0c8333267ff14a30fb5348a549987a13d0e5eaa105e2d8a61533a11d82b1d6021b0e3d2aed628a5fab5cba5d57b7'
  reverts_with: '0x4b800e46'
  says: 'a permit naming another owner is refused: the recovered address must be the owner'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-expired
  call: '0x101b1f5e1aacb93d4344f4c05498549329ea6dbd'
  data: '0xd505accf00000000000000000000000090f8bf6a479f320ead074411a4b0e7944ea8c9c1000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001cfda55139a69a3e5aa287f795271213df0b0d0c8333267ff14a30fb5348a549987a13d0e5eaa105e2d8a61533a11d82b1d6021b0e3d2aed628a5fab5cba5d57b7'
  reverts_with: '0x62791302'
  says: a permit past its deadline is refused before the signature is read
  for:
  - notes
- id: approve-ok
  call: '0x101b1f5e1aacb93d4344f4c05498549329ea6dbd'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '5'
  from: '0x000000000000000000000000000000000000beef'
  is: true
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-3
  - justification
- id: supply
  call: '0x101b1f5e1aacb93d4344f4c05498549329ea6dbd'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at the block
  for:
  - evidence-3
  - what
- id: new-code
  code: '0x101b1f5e1aacb93d4344f4c05498549329ea6dbd'
  is: empty
  at: 26119825
  says: the address held no code before block 26,119,826, so the token is new
  for:
  - notes
- id: code-now
  code: '0x101b1f5e1aacb93d4344f4c05498549329ea6dbd'
  is: contract
  bytes: 6436
  says: the address runs 6,436 bytes of code at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x101b1f5e1aacb93d4344f4c05498549329ea6dbd'
  is: 0
  says: the contract holds no ETH
  for:
  - evidence-3
  - what
- id: no-1271
  bytecode: '0x101b1f5e1aacb93d4344f4c05498549329ea6dbd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x101b1f5e1aacb93d4344f4c05498549329ea6dbd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: gas
  bytecode: '0x101b1f5e1aacb93d4344f4c05498549329ea6dbd'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to the precompile that forwards all remaining gas
  for:
  - evidence-1
- id: impl-slot
  storage: '0x101b1f5e1aacb93d4344f4c05498549329ea6dbd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: 'no implementation address is stored: this is not a proxy'
  for:
  - notes
- id: admin-slot
  storage: '0x101b1f5e1aacb93d4344f4c05498549329ea6dbd'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0'
  says: no proxy admin is stored either
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x101b1f5e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TIDE is an unverified ERC-20 token whose permit (0xd505accf) recovers an ECDSA signer with the
    precompile called after GAS, masks the answer and reverts ERC2612InvalidSigner unless it equals the owner named
    in the call; approve sets the caller''s own allowance; neither ERC-1271 selector is in the 6,436 bytes and the
    code makes no other external call. PQ-19, INFORMATIONAL from LOW: only the signed shortcut is lost, by the holder
    moving its own account to real code. Total supply is 0, it holds no ETH and nothing called it in the 90 days
    before the block, which the card states; the owner''s rule of 2026-12-07 keeps the card. The code is unverified,
    so the card is a candidate at bytecode level. Refuter agreed, having set an allowance by permit and by approve
    in one Multicall3 call.'
- who: "reader-63"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the unverified bytecode's permit recovers an ECDSA signer and reverts ERC2612InvalidSigner unless it equals the named owner, approve sets the caller's own allowance, no ERC-1271 selector exists and total supply is 0"
  claims: "de9272c1b2e6b9300da6f43366b064a7c6e503b121041f357e7a28c4ca1c5d77"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: behavioral checks re-ran at the block: a valid permit passes, wrong-owner reverts ERC2612InvalidSigner, an expired deadline reverts first, approve returns true, no 1271 selector in 6,436 bytes"
  claims: "de9272c1b2e6b9300da6f43366b064a7c6e503b121041f357e7a28c4ca1c5d77"
related: []
---

## What happens

The TIDE token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Total supply is 0, so no holder is affected yet, and the contract holds no ETH.

## Evidence

- [The deployed code](https://etherscan.io/address/0x101b1f5e1aacb93d4344f4c05498549329ea6dbd#code) (unverified) has permit and approve, no ERC-1271 selector, and a staticcall to the recovery precompile that gets all remaining gas.
- [A signed permit](https://etherscan.io/address/0x101b1f5e1aacb93d4344f4c05498549329ea6dbd#code) naming the signer as owner is accepted from any sender; naming another owner reverts with ERC2612InvalidSigner.
- [approve](https://etherscan.io/address/0x101b1f5e1aacb93d4344f4c05498549329ea6dbd#code) returns true for any caller without a signature; total supply is 0 and the contract holds no ETH.

## Reviewer notes

### Mechanism

Unverified 6,436-byte ERC-20 token (name and symbol TIDE, decimals 18). Read from the runtime bytecode: permit (selector 0xd505accf) builds the EIP-712 digest from the owner, spender, value, nonce and deadline arguments and the contract's own domain separator (name TIDE, version 1, chain 1), then calls address 1 with STATICCALL after GAS, masks the answer to 160 bits, and reverts with ERC2612InvalidSigner(recovered, owner) unless the recovered address is the owner argument; a zero answer is refused the same way, and a deadline in the past reverts with ERC2612ExpiredSignature. approve (0x095ea7b3) sets the caller's own allowance. The code holds neither ERC-1271 selector and makes no other external call, so a holder's account is never asked.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL is preceded by GAS, so the precompile gets all remaining gas; it is not the fixed-gas pattern.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and the disassembly shows one external call, the STATICCALL to the precompile.
- Ruled out: a proxy or an upgrade path: the EIP-1967 implementation and admin slots read zero at the block and the contract has no admin.
- Ruled out: another signed function in this code: the selector table holds permit alone among signature functions and the code has one precompile call.
- Ruled out: a replay: the study's record holds no replay for this code family, so none is cited.
- Ruled out: the two other addresses that run this code: their state, supply and use are their own and are not read here.
- Ruled out: an address that is not in use: it is a token deployed at its own address at block 26,119,826, not a proxy implementation and not a retired copy; its supply and holdings are stated on the card.
- Ruled out: a holder that keeps its account: an EIP-7702 delegation still recovers under the change, so only real code loses the permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
