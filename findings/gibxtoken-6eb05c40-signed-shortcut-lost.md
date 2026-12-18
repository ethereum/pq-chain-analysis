---
id: gibxtoken-6eb05c40-signed-shortcut-lost
format: 2
title: GIBX Swap holders who take real code lose signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed path; a direct delegate call stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6eb05c40ec6babd4a0bd2af35a6a6fc200a8c528'
  name: GIBXToken
  code: verified
  code_url: https://etherscan.io/address/0x6eb05c40ec6babd4a0bd2af35a6a6fc200a8c528#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb5791f688c89da07395945affabf030b977c5c44'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to call delegate directly; delegateBySig stops for them.
evidence_level: source
checks:
- id: code
  code: '0x6eb05c40ec6babd4a0bd2af35a6a6fc200a8c528'
  is: contract
  bytes: 8562
  says: the address holds the 8,562-byte GIBXToken contract
  for:
  - notes
- id: name
  call: '0x6eb05c40ec6babd4a0bd2af35a6a6fc200a8c528'
  fn: name()(string)
  is: GIBX Swap
  says: the token's on-chain name is GIBX Swap
  for:
  - what
- id: symbol
  call: '0x6eb05c40ec6babd4a0bd2af35a6a6fc200a8c528'
  fn: symbol()(string)
  is: X
  says: the token's symbol is X
  for:
  - what
- id: supply
  call: '0x6eb05c40ec6babd4a0bd2af35a6a6fc200a8c528'
  fn: totalSupply()(uint256)
  is: 0
  says: the token's total supply at the block is zero
  for:
  - evidence-3
  - what
- id: delegate-sel
  selector: '0x6eb05c40ec6babd4a0bd2af35a6a6fc200a8c528'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code dispatches delegateBySig
  for:
  - what
- id: delegate-fn
  source: '0x6eb05c40ec6babd4a0bd2af35a6a6fc200a8c528'
  file: GIBXToken.sol
  line: 81
  has: function delegateBySig(
  says: delegateBySig is defined in the verified source
  for:
  - evidence-1
  - what
- id: delegate-recover
  source: '0x6eb05c40ec6babd4a0bd2af35a6a6fc200a8c528'
  file: GIBXToken.sol
  line: 117
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-check
  source: '0x6eb05c40ec6babd4a0bd2af35a6a6fc200a8c528'
  file: GIBXToken.sol
  line: 118
  has: 'require(signatory != address(0), "GIBX::delegateBySig: invalid signature");'
  says: a recovery that returns nothing makes delegateBySig revert
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-nonce
  source: '0x6eb05c40ec6babd4a0bd2af35a6a6fc200a8c528'
  file: GIBXToken.sol
  line: 119
  has: 'require(nonce == nonces[signatory]++, "GIBX::delegateBySig: invalid nonce");'
  says: the signature must carry the signer's next nonce
  for:
  - evidence-1
  - what
- id: delegate-expiry
  source: '0x6eb05c40ec6babd4a0bd2af35a6a6fc200a8c528'
  file: GIBXToken.sol
  line: 120
  has: 'require(block.timestamp <= expiry, "GIBX::delegateBySig: signature expired");'
  says: the signature must not be expired
  for:
  - evidence-1
  - what
- id: delegate-act
  source: '0x6eb05c40ec6babd4a0bd2af35a6a6fc200a8c528'
  file: GIBXToken.sol
  line: 121
  has: return _delegate(signatory, delegatee);
  says: delegateBySig sets the recovered signer's delegation
  for:
  - evidence-1
  - what
- id: delegate-votes
  source: '0x6eb05c40ec6babd4a0bd2af35a6a6fc200a8c528'
  file: GIBXToken.sol
  lines:
  - 171
  - 181
  has: _moveDelegates(currentDelegate, delegatee, delegatorBalance);
  says: _delegate moves the delegator's balance votes to the new delegate
  for:
  - evidence-1
  - what
- id: delegate-direct-sel
  selector: '0x6eb05c40ec6babd4a0bd2af35a6a6fc200a8c528'
  fn: delegate(address)
  says: the deployed code dispatches delegate
  for:
  - evidence-2
  - what
- id: delegate-direct-src
  source: '0x6eb05c40ec6babd4a0bd2af35a6a6fc200a8c528'
  file: GIBXToken.sol
  lines:
  - 77
  - 79
  has: return _delegate(msg.sender, delegatee);
  says: delegate sets the caller's own delegation with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-gas
  bytecode: '0x6eb05c40ec6babd4a0bd2af35a6a6fc200a8c528'
  has: 60019261024280840193601f198301929081900390910190855afa
  says: the ecrecover call is a STATICCALL given all remaining gas, not a fixed amount
  for:
  - justification
  - what
- id: delegate-valid
  call: '0x6eb05c40ec6babd4a0bd2af35a6a6fc200a8c528'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001cb09e899d4ba5736b048673239f1325603acd85945b80cd4ebe7e600559b55434757c16a597e8f2557b432a21942173874450b6174eb5ed7825f1df0409d99dd3'
  from: '0x1111111111111111111111111111111111111111'
  is: ''
  says: delegateBySig accepts a valid ECDSA signature at the block
  for:
  - evidence-1
  - what
- id: delegate-direct-call
  call: '0x6eb05c40ec6babd4a0bd2af35a6a6fc200a8c528'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dEaD'
  is: ''
  says: a direct delegate call from any account succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x6eb05c40ec6babd4a0bd2af35a6a6fc200a8c528'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 single-hash signature check
  for:
  - justification
  - what
- id: no-1271-legacy
  selector: '0x6eb05c40ec6babd4a0bd2af35a6a6fc200a8c528'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 signature check
  for:
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: no-proxy
  storage: '0x6eb05c40ec6babd4a0bd2af35a6a6fc200a8c528'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - evidence-3
- id: no-upgrade
  selector: '0x6eb05c40ec6babd4a0bd2af35a6a6fc200a8c528'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - evidence-3
- id: no-pause
  selector: '0x6eb05c40ec6babd4a0bd2af35a6a6fc200a8c528'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-6eb05c40, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-153, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GIBX Swap (X) at 0x6eb05c40 is a directly deployed token (not a proxy, no upgrade or pause selector):
    delegateBySig recovers the signer with ecrecover and reverts when recovery is empty, with no ERC-1271 selector,
    beside direct delegate that calls _delegate(msg.sender, delegatee). A delegator whose account takes real code
    loses signed delegation only; direct delegate stays and an EIP-7702 delegation keeps it. At the block totalSupply
    is 0; the recovery forwards all gas. Migration notice PQ-19 INFORMATIONAL, liveness; refuter agreed.'
- who: "reader-153"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ecrecover and reverts on empty recovery, no ERC-1271, beside direct delegate; totalSupply 0 at the block, not a proxy."
  claims: "d9ee5aaa3d8c77f4f9ed826852717c0d2d8c86bf9441932dd99ff67791ff2073"
related: []
---

## What happens

The GIBX Swap token lets a holder set its vote delegate by an ECDSA-signed delegateBySig call or a direct delegate call. A holder whose account takes real code loses delegateBySig; a direct delegate call still works, and an EIP-7702 delegation keeps working. At the block its total supply is zero.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x6eb05c40ec6babd4a0bd2af35a6a6fc200a8c528#code) recovers the signer with ECDSA, checks its nonce and expiry, and delegates that signer's votes.
- [delegate](https://etherscan.io/address/0x6eb05c40ec6babd4a0bd2af35a6a6fc200a8c528#code) sets the caller's own delegation with no signature.
- At the block [totalSupply](https://etherscan.io/address/0x6eb05c40ec6babd4a0bd2af35a6a6fc200a8c528#readContract) reads 0; the contract is not a proxy and has no upgrade function.

## Reviewer notes

### Mechanism

GIBXToken (GIBXToken.sol) is an ERC-20 token with vote delegation. delegateBySig (lines 81-122) builds an EIP-712 digest from DOMAIN_TYPEHASH, the token name, chain id and contract address, and DELEGATION_TYPEHASH (lines 91-115), recovers the signer with ecrecover (line 117), requires it is not zero (line 118), checks nonce == nonces[signatory]++ (line 119) and block.timestamp <= expiry (line 120), then calls _delegate(signatory, delegatee) (line 121). _delegate stores _delegates[delegator] = delegatee and moves the delegator's balance votes to the new delegate (lines 171-181). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so signatory is zero and line 118 reverts; delegateBySig fails for that account, while an EIP-7702 delegation still recovers. delegate (lines 77-79) calls _delegate(msg.sender, delegatee) with no signature, so the same act stays open. No function asks the account through ERC-1271. At block 26,438,999 totalSupply is 0, name is GIBX Swap, symbol is X, and the contract is not a proxy and has no upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the runtime code, and delegateBySig has no such branch.
- Ruled out: a second signed function: delegateBySig is the only function in the verified source that calls ecrecover.
- Ruled out: a fixed gas amount on the recovery: the ecrecover STATICCALL is preceded by GAS, so all remaining gas is forwarded and nothing fails with nobody migrating.
- Ruled out: a stored or fixed signer: delegateBySig recovers the signer itself and acts on that signer's delegation; no stored key is compared.
- Ruled out: a signature another party holds and checks later (PQ-15): delegateBySig checks and uses the signature in the same call.
- Ruled out: a proxy, upgrade or pause: the EIP-1967 implementation slot is empty, and the code has no upgradeTo or pause selector.
- Ruled out: an implementation or retired copy: this address is the standalone token contract, not a proxy or clone, and the dossier lists no copies; its source is verified. Its total supply is 0 at the block; the card states that and does not claim holders exist.
- Ruled out: a sender-gas-limits card: the dossier has no replay or transaction lead for this row, and no transaction is known to fail on its sender's gas limit.
- Ruled out: an EIP-7702 delegation still recovers under EIP-8151, so only accounts that take real code lose the signed path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
