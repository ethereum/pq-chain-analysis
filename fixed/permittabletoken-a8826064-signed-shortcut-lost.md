---
id: permittabletoken-a8826064-signed-shortcut-lost
format: 2
title: Wrapped Pulse holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed approval, and only by moving its account to real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa882606494d86804b5514e07e6bd2d6a6ee6d68a'
  name: PermittableToken
  code: verified
  code_url: https://etherscan.io/address/0xa882606494d86804b5514e07e6bd2d6a6ee6d68a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe20e337db2a00b1c37139c873b92a0aad3f468bf'
value:
  usd: 32
  basis: held
activity: {}
impact: liveness
action: Tell WPLS holders that permit stops once their account takes real code; a direct approve keeps working.
evidence_level: source
checks:
- id: name
  call: '0xa882606494d86804b5514e07e6bd2d6a6ee6d68a'
  fn: name()(string)
  is: Wrapped Pulse from PulseChain
  says: the token's name is Wrapped Pulse from PulseChain
  for:
  - what
- id: symbol
  call: '0xa882606494d86804b5514e07e6bd2d6a6ee6d68a'
  fn: symbol()(string)
  is: WPLS
  says: the token's symbol is WPLS
  for:
  - what
- id: supply
  call: '0xa882606494d86804b5514e07e6bd2d6a6ee6d68a'
  fn: totalSupply()(uint256)
  is: '77089909007015755225276156883'
  says: 77.09 billion WPLS are outstanding at the block
  for:
  - what
- id: bridge
  call: '0xa882606494d86804b5514e07e6bd2d6a6ee6d68a'
  fn: bridgeContract()(address)
  is: '0xe20e337db2a00b1c37139c873b92a0aad3f468bf'
  says: the token's bridge contract is 0xe20e337d
  for:
  - what
- id: permit-match
  source: '0xa882606494d86804b5514e07e6bd2d6a6ee6d68a'
  file: PermittableToken.sol
  lines:
  - 961
  - 966
  has: require(_holder == _recover(digest, _v, _r, _s));
  says: the EIP-2612 permit requires the recovered address to be the holder named in the call, then sets its allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: legacy-match
  source: '0xa882606494d86804b5514e07e6bd2d6a6ee6d68a'
  file: PermittableToken.sol
  lines:
  - 925
  - 934
  has: require(_holder == _recover(digest, _v, _r, _s));
  says: the legacy permit requires the same, then sets an unlimited or zero allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xa882606494d86804b5514e07e6bd2d6a6ee6d68a'
  file: PermittableToken.sol
  lines:
  - 1021
  - 1022
  has: address signer = ecrecover(_digest, _v, _r, _s);
  says: _recover calls ecrecover and reverts on a zero result
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0xa882606494d86804b5514e07e6bd2d6a6ee6d68a'
  file: PermittableToken.sol
  lines:
  - 863
  - 866
  has: _approveAndResetExpirations(msg.sender, _to, _value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0xa882606494d86804b5514e07e6bd2d6a6ee6d68a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - '1'
  from: '0x2be5c96955aa755e07edcc647f52480e762981d0'
  is: true
  says: a holder sets an allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-call
  call: '0xa882606494d86804b5514e07e6bd2d6a6ee6d68a'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - '1'
  from: '0x2be5c96955aa755e07edcc647f52480e762981d0'
  is: true
  says: a holder moves its own tokens by a direct call
  for:
  - what
- id: permit-ok
  call: '0xa882606494d86804b5514e07e6bd2d6a6ee6d68a'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001cd47644539acec3da5e3ecf5fe8863c628a9c97e8b71e9ea9167a6f4f83c03c326a4c9d716b06d5025219f8f13041403b03fbb75826cb57f6839ea1db48a9784a'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a zero-allowance permit signed by the holder it names, with its ECDSA key, succeeds
  for:
  - what
- id: permit-wrong
  call: '0xa882606494d86804b5514e07e6bd2d6a6ee6d68a'
  data: '0xd505accf0000000000000000000000005a4c9f003bc41b40602819aa504ee23bd8117e4e000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001cd47644539acec3da5e3ecf5fe8863c628a9c97e8b71e9ea9167a6f4f83c03c326a4c9d716b06d5025219f8f13041403b03fbb75826cb57f6839ea1db48a9784a'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: the same signature naming another holder reverts
  for:
  - evidence-1
  - what
- id: use-log
  logs: '0xa882606494d86804b5514e07e6bd2d6a6ee6d68a'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  count: 19
  says: 19 WPLS Transfers in the last 2,000 blocks before the block
  for:
  - what
- id: direct-tx
  tx: '0xaab2a0bb47f1f47b1a5be54375724d3121f39dae13926672aad1cb91ee5eb0b2'
  to: '0xa882606494d86804b5514e07e6bd2d6a6ee6d68a'
  ok: true
  says: a holder called transfer on the token directly on 2026-11-18
  for:
  - evidence-3
- id: direct-log
  logs: '0xa882606494d86804b5514e07e6bd2d6a6ee6d68a'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000005a4c9f003bc41b40602819aa504ee23bd8117e4e'
  - '0x0000000000000000000000001b45335b25c4155760602eb083f5ce4083477b0b'
  from: 26438840
  to: 26438840
  count: 1
  says: that transfer moved WPLS from 0x5a4c9f00 to 0x1b45335b at block 26,438,840
  for:
  - evidence-3
- id: direct-code
  code: '0x5a4c9f003bc41b40602819aa504ee23bd8117e4e'
  is: empty
  says: the sender is a plain account
  for:
  - evidence-3
- id: no-1271
  bytecode: '0xa882606494d86804b5514e07e6bd2d6a6ee6d68a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa882606494d86804b5514e07e6bd2d6a6ee6d68a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a8826064, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (Wrapped Pulse, PermittableToken family''s copy in use): both permit forms
    recover with plain ecrecover and must equal the holder (no ERC-1271), beside approve and transfer; whose unset.
    INFORMATIONAL PQ-19, liveness. Refuter agreed with no objection.'
related: []
---

## What happens

Wrapped Pulse (WPLS), bridged from PulseChain, lets holders approve a spender by ECDSA signature (two permit forms) or by a direct approve. A holder whose account takes real code loses only the permit; it can still approve and transfer directly, and an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xa882606494d86804b5514e07e6bd2d6a6ee6d68a#code), in both forms, recovers the signer with ecrecover and requires it to be the holder named in the call; no ERC-1271 branch.
- [approve](https://etherscan.io/address/0xa882606494d86804b5514e07e6bd2d6a6ee6d68a#code) sets the caller's own allowance with no signature.
- A holder [sent WPLS directly](https://etherscan.io/tx/0xaab2a0bb47f1f47b1a5be54375724d3121f39dae13926672aad1cb91ee5eb0b2) with transfer on 2026-11-18.

## Reviewer notes

### Mechanism

PermittableToken (PermittableToken.sol) is the bridge token of an OmniBridge-style mediator. permit in the EIP-2612 form (lines 950-967) checks the deadline, takes the holder's nonce, builds the EIP-712 digest and requires _recover to return the holder named in the call (line 964), then sets the allowance. The legacy form (lines 913-935) does the same for an unlimited or zero allowance with an expiry (line 927). _recover (lines 1014-1025) checks v and s, calls the plain ecrecover builtin (no fixed gas amount) and reverts on a zero result. approve (lines 863-866) and increaseAllowance set the caller's own allowance; transfer moves the caller's own tokens. mint is limited to the owner, which is also the bridge contract, 0xe20e337d...68bf, a contract. Under EIP-8151 a holder whose account has real code no longer recovers; an EIP-7702 delegation still recovers. An EIP-2612 permit for a zero allowance signed with a test key (private key 1) succeeds at the block; the same signature naming the holder 0x5a4c9f00...7e4e reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-first route for holders with code: _recover asks nothing but ecrecover; neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: no direct path: approve and transfer take msg.sender; from the plain holder 0x2be5c969...81d0 (4.08 million WPLS) both succeed at the block.
- Ruled out: a break with nobody migrating: ecrecover gets no fixed gas amount. The family's replay (a settlement whose permit runs on this token, listed in the dossier of the copy 0xb5994750...eba1) bundles other signed steps of the same account, so it is not cited.
- Ruled out: an unused address: 19 Transfer logs in blocks 26,437,000-26,438,999.
- Ruled out: the $32 the token's own address holds: tokens sent to the token contract, which its owner, the bridge, can move out with claimTokens; EIP-8151 does not change that. Whose loss they were is not shown, so whose is left unset.
- Ruled out: the family: about 1,174 addresses share this code; the copy 0xb5994750...eba1 was removed in this review as unused and named this token as the copy in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
