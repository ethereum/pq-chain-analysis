---
id: d-61921ecb-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed shortcut, and only by moving its account to real code; approve and
  delegate still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f'
  name: D
  code: bytecode
  code_url: https://etherscan.io/address/0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 91
impact: liveness
action: Tell holders that permit and a signed delegation stop working once their account takes real code; approve
  and delegate still work.
evidence_level: bytecode
checks:
- id: token-name
  call: '0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f'
  fn: name()(string)
  is: D
  says: the token's name is D
  for:
  - name
- id: supply
  call: '0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f'
  fn: totalSupply()(uint256)
  is: 100000000000000000000
  says: the token has a supply of 100 units at the block
  for:
  - notes
- id: supply-max
  call: '0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f'
  fn: MAX_SUPPLY()(uint256)
  is: 100000000000000000000
  says: the supply equals the cap, so the whole supply is minted
  for:
  - notes
- id: balance-here
  call: '0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f'
  is: 0
  says: the contract holds none of its own token
  for:
  - notes
- id: permit-sel
  selector: '0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the dispatcher carries permit
  for:
  - evidence-1
  - what
- id: delegate-sig-sel
  selector: '0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the dispatcher carries delegateBySig
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f'
  fn: approve(address,uint256)
  says: the dispatcher carries a direct approve
  for:
  - evidence-1
  - justification
  - what
- id: delegate-sel
  selector: '0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f'
  fn: delegate(address)
  says: the dispatcher carries a direct delegate
  for:
  - evidence-1
  - justification
  - what
- id: votes-sel
  selector: '0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f'
  fn: getVotes(address)
  says: the token keeps voting power per account, so delegate moves votes
  for:
  - what
- id: no-1271
  selector: '0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check
  for:
  - evidence-1
  - what
- id: no-pause
  selector: '0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f'
  fn: paused()
  absent: true
  says: the code has no pause function
  for:
  - notes
- id: ecrecover-gas
  bytecode: '0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f'
  has: 60015afa1561
  says: the precompile is called with all remaining gas
  for:
  - evidence-1
- id: ecdsa-bound
  bytecode: '0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f'
  has: 6fa2a8918ca85bafe22016d0b997e4df60
  says: the recovery rejects s above half the curve order, an ECDSA check
  for:
  - notes
- id: approve-caller
  bytecode: '0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f'
  has: 5b602435903361156d56
  says: approve passes the caller as owner to the internal approve
  for:
  - what
- id: delegate-caller
  bytecode: '0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f'
  has: 5b3361148056
  says: delegate passes the caller as the delegator
  for:
  - what
- id: permit-ok
  call: '0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b117287b862262ab73a5ef4361925e77a61528f2321bc2b9b4e4c59e4038744c233d78e47a279af87a5547d950cae52b3682272c6e8c1cb55b14abaca7e863e29'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: a permit signed by a fresh key is accepted, submitted by a third account
  for:
  - evidence-2
  - what
- id: permit-wrong-owner
  call: '0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c73f224fcd4d1bf5640873b0a271d8da6a706fa5e8c158ae1fc4d0f8cdff45f9f7b2229a72ac01702c485ddb9f8f2040e06892caa6df72e99d8ab62cd061d8bfc'
  reverts_with: '0x4b800e460000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000001111111111111111111111111111111111111111'
  says: a signature by that key naming another owner reverts with both addresses
  for:
  - evidence-2
  - justification
  - what
- id: nonce-owner
  call: '0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b117287b862262ab73a5ef4361925e77a61528f2321bc2b9b4e4c59e4038744c233d78e47a279af87a5547d950cae52b3682272c6e8c1cb55b14abaca7e863e29'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f':
      stateDiff:
        '0x2a5ec4c46611b59e3a019355b89f7b10ed655746db11b9c60234ca624fd7842a': '0x0000000000000000000000000000000000000000000000000000000000000007'
  reverts_with: '0x4b800e46'
  says: 'the permit reads the owner''s nonce: that slot set to 7 breaks the same signature'
  for:
  - evidence-2
  - what
- id: delegate-sig-ok
  call: '0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c56b52a216185f124bf1ff2ab9c785542c56c6eea19b3270c956d101df876374a41d74a37d9aa80a27127dd4dde58a04a1f969ea03058a8cfeb2e3cc4262f868f'
  is: 0x
  says: a signed delegation from that key is accepted
  for:
  - evidence-3
  - what
- id: delegate-sig-nonce
  call: '0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b4c17e03308bdc95a5a37974570f6fad319374558ca44c47f2dbbd8aec392d9dd35f8f3f79af51c9781c586c4c6866590c3b9ee345cc6bb23f88da04eebac6084'
  reverts_with: '0x752d88c00000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000000000'
  says: with the wrong nonce the same key's signature reverts, naming the signer and its nonce
  for:
  - evidence-3
- id: approve-direct
  call: '0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 12345
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a plain account approves directly and gets true
  for:
  - action
  - justification
  - what
- id: delegate-direct
  call: '0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: a plain account delegates directly without a revert
  for:
  - action
  - justification
  - what
- id: nonce-zero
  call: '0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f'
  fn: nonces(address)(uint256)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 0
  says: the signing key's permit nonce is zero at the block
  for:
  - notes
- id: domain
  call: '0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xc78030c35046b58a00818972b6b9d1539ff1c28bfb726578cd5b92524e51fdd8'
  says: the permit domain is name D, version 1, chain 1 and this address
  for:
  - notes
- id: eip8151-spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns the address only for empty code or a 7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-61921ecb, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL, PQ-19 (migration notice): the unverified ERC-20 D carries permit (0xd505accf)
    and delegateBySig (0xc3cda520), both recovering with ECDSA and comparing with the named owner/account, and the
    same acts stay open by direct approve (0x095ea7b3) and delegate (0x5c19a95c); a made permit is accepted and
    a wrong owner reverts naming both, a signed delegation is accepted and a wrong nonce reverts, and there is no
    ERC-1271 selector, proxy or upgrade. A holder whose account takes real code loses only the shortcut; approve
    and delegate still work, and a 7702 delegation still signs. The team is unknown (unverified code, no owner function),
    so the card is a candidate with that question. Refuter agreed; check accepted.'
- who: "reader-67"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with ECDSA while approve and delegate work by direct call; a made permit is accepted, a wrong owner reverts, no ERC-1271 selector, and the token holds nothing"
  claims: "b1344b5cf3543cc882f6c04212f8ec3bd12d7086a9eeac7c95572de5425eb2f3"
related: []
---

## What happens

This ERC-20 takes a permit and a signed delegation, and the same two acts by a direct approve or delegate call. A holder whose account takes real code loses both signed ways; the direct calls stay open, so nothing is locked. An account with an EIP-7702 delegation still signs as before.

## Evidence

- The [code](https://etherscan.io/address/0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f#code) has permit, delegateBySig, approve and delegate, one recovery that gets all the gas, and no ERC-1271 check.
- A permit signed by a key that names another account as owner reverts, naming both; the same key named as owner is accepted in a call to the [contract](https://etherscan.io/address/0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f).
- A delegation signed by that key is accepted, and the same signature with a wrong nonce reverts naming the signer, in the same [contract](https://etherscan.io/address/0x61921ecb954ffaaf8cd3fd2e71eecb14b3ed529f).

## Reviewer notes

### Mechanism

Unverified runtime code of 7,627 bytes (solc 0.8.28 in its metadata). It is an ERC-20 with votes and a permit: the dispatcher carries name, symbol, decimals, totalSupply, approve, transfer, transferFrom, allowance, permit (0xd505accf), delegateBySig (0xc3cda520), delegate (0x5c19a95c), getVotes, delegates, checkpoints and the past-balance getters. The code makes exactly one external call, a STATICCALL to 0x01 with all remaining gas (PUSH1 0x01 GAS STATICCALL), reached only after the ECDSA bound on s (half the secp256k1 order). permit hashes Permit(owner,spender,value,nonce,deadline) with the ERC-2612 typehash 0x6e71edae, consumes the owner's nonce, recovers, and reverts ERC2612InvalidSigner(recovered, owner) unless the recovered address is the owner argument; on a match it reaches the internal approve at 0x156d that approve itself reaches with msg.sender as owner. delegateBySig hashes Delegation(delegatee,nonce,expiry) with typehash 0xe4832905, recovers, requires the nonce argument to equal the nonce stored for the recovered address, and delegates for that address. No CALL, DELEGATECALL or CALLCODE opcode and no isValidSignature selector: no ERC-1271 path, no proxy and no upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for accounts with code: the code has no CALL, DELEGATECALL or CALLCODE opcode (its one STATICCALL is to 0x01) and no isValidSignature selector.
- Ruled out: a closed or dormant signed path: a permit for a fresh key is accepted at the block, and the token's whole supply is minted.
- Ruled out: a missing direct path: approve returns true and delegate returns without revert from a plain account.
- Ruled out: an upgrade, an owner or a pause that could change this: no DELEGATECALL and no upgrade selector, no owner() and no paused() selector in the dispatcher; the tool reads upgradeable no.
- Ruled out: a fixed gas amount starving the recovery: it forwards all remaining gas, so what a holder loses here is the signature, not gas.
- Ruled out: a transaction to cite: the last 2,000 blocks hold no Transfer log from this address, and block 26,390,685, the last one the study counted a call in, holds no transaction to it, so the card rests on the code and on calls at the block.

### Questions

- Who runs this token? The code is unverified and no owner function answers, so the card names no team for the action.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
