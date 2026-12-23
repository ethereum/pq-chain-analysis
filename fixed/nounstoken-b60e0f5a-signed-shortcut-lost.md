---
id: nounstoken-b60e0f5a-signed-shortcut-lost
format: 2
title: Cypher holders whose accounts take real code lose delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed delegation path, and only by moving its account to real code; delegate
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb60e0f5ac61723c80a00e88dcd93746c921e30a9'
  name: NounsToken
  code: verified
  code_url: https://etherscan.io/address/0x298cc40ffd58397078ffacf3fc2a5858109c2f1b#code
  proxy_of: '0x298cc40ffd58397078ffacf3fc2a5858109c2f1b'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd8e16c7711fb018421dd3744143182c7dae1c002'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to call delegate directly; delegateBySig stops working for
  them.
evidence_level: source
checks:
- id: recover
  source: '0x298cc40ffd58397078ffacf3fc2a5858109c2f1b'
  file: NounsToken.sol
  line: 1082
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signatory from the ECDSA signature with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-delegates
  source: '0x298cc40ffd58397078ffacf3fc2a5858109c2f1b'
  file: NounsToken.sol
  line: 1086
  has: return _delegate(signatory, delegatee);
  says: delegateBySig delegates the recovered signatory's votes to the chosen delegatee
  for:
  - evidence-1
  - what
- id: no-signer
  source: '0x298cc40ffd58397078ffacf3fc2a5858109c2f1b'
  file: NounsToken.sol
  line: 1083
  has: require(signatory != address(0)
  says: a recovery that returns no address reverts delegateBySig
  for:
  - action
  - justification
  - what
- id: delegate-direct
  source: '0x298cc40ffd58397078ffacf3fc2a5858109c2f1b'
  file: NounsToken.sol
  lines:
  - 1055
  - 1057
  has: return _delegate(msg.sender, delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegates-slot
  source: '0x298cc40ffd58397078ffacf3fc2a5858109c2f1b'
  file: NounsToken.sol
  line: 1144
  has: _delegates[delegator] = delegatee;
  says: both paths write the same delegate record for the delegator
  for:
  - notes
- id: bysig-fn
  selector: '0x298cc40ffd58397078ffacf3fc2a5858109c2f1b'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code exposes delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0x298cc40ffd58397078ffacf3fc2a5858109c2f1b'
  fn: delegate(address)
  says: the implementation code exposes a direct delegate
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x298cc40ffd58397078ffacf3fc2a5858109c2f1b'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x298cc40ffd58397078ffacf3fc2a5858109c2f1b'
  has: 20c13b0b
  absent: true
  says: the implementation code holds no legacy isValidSignature selector
  for:
  - what
- id: supply
  call: '0xb60e0f5ac61723c80a00e88dcd93746c921e30a9'
  fn: totalSupply()(uint256)
  is: 2
  says: two tokens exist at the block
  for:
  - evidence-3
  - what
- id: name
  call: '0xb60e0f5ac61723c80a00e88dcd93746c921e30a9'
  fn: name()(string)
  is: Cypher Key Daily Public Auctions
  says: the token's name on chain is Cypher Key Daily Public Auctions
  for:
  - notes
- id: symbol
  call: '0xb60e0f5ac61723c80a00e88dcd93746c921e30a9'
  fn: symbol()(string)
  is: Cypher
  says: the token's symbol on chain is Cypher
  for:
  - notes
- id: holder-balance
  call: '0xb60e0f5ac61723c80a00e88dcd93746c921e30a9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbE20D3f61f6995996a5B8dd58B036ADa7cf30945'
  is: 2
  says: one account holds both tokens at the block
  for:
  - notes
- id: owner
  call: '0xb60e0f5ac61723c80a00e88dcd93746c921e30a9'
  fn: owner()(address)
  is: '0xbE20D3f61f6995996a5B8dd58B036ADa7cf30945'
  says: the contract owner at the block is 0xbE20D3f61f6995996a5B8dd58B036ADa7cf30945
  for:
  - notes
- id: impl-slot
  storage: '0xb60e0f5ac61723c80a00e88dcd93746c921e30a9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000298cc40ffd58397078ffacf3fc2a5858109c2f1b'
  says: the proxy implementation slot points to the NounsToken implementation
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
- who: r-b60e0f5a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Cypher token proxy at 0xb60e0f5ac61723c80a00e88dcd93746c921e30a9 (NounsToken, EIP-1967 implementation
    0x298cc40ffd58397078ffacf3fc2a5858109c2f1b) has delegateBySig recovering the signer with ecrecover and rejecting
    a zero recovery, beside a direct delegate call; no ERC-1271 path exists. A holder whose account takes real code
    loses only the signed path, so this is INFORMATIONAL PQ-19 (liveness). The proxy is initialized with totalSupply
    2 at the block; it is upgradeable with admin 0xd8e16c7711fb018421dd3744143182c7dae1c002. Refuter agreed with
    no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: delegateBySig recovers with ecrecover and rejects zero, delegate is the direct path, no ERC-1271 selector exists, and the proxy is initialized with two tokens; the PQ-19 notice and INFORMATIONAL severity follow."
  claims: "d9ce00304623dfd5ddd948ecaf3adf06164a3e84b9a6cf67d6dcd12a378fb51f"
related: []
---

## What happens

This token lets a holder delegate votes with an ECDSA signature through delegateBySig, or by calling delegate directly. A holder whose account takes real code can no longer use delegateBySig; an EIP-7702 delegation keeps working. Two tokens exist at the block.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x298cc40ffd58397078ffacf3fc2a5858109c2f1b#code) recovers the signatory with ecrecover and delegates that account's votes to the chosen delegatee.
- [delegate](https://etherscan.io/address/0x298cc40ffd58397078ffacf3fc2a5858109c2f1b#code) delegates the caller's own votes with no signature.
- [The token](https://etherscan.io/address/0xb60e0f5ac61723c80a00e88dcd93746c921e30a9#readContract) has two tokens in supply at the block.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy whose implementation is NounsToken at 0x298cc40ffd58397078ffacf3fc2a5858109c2f1b (verified). delegateBySig (NounsToken.sol, lines 1069-1087) builds the EIP-712 digest from the token name, chain id and this address, recovers the signatory with ecrecover at line 1082, reverts unless the signatory is non-zero at line 1083, checks the signatory's nonce and the expiry at lines 1084-1085, and calls _delegate(signatory, delegatee) at line 1086. delegate (lines 1055-1058) calls _delegate(msg.sender, delegatee); _delegate writes _delegates[delegator] at line 1144. There is no ERC-1271 branch. Under EIP-8151 ecrecover returns no address when the recovered account has real code, so delegateBySig reverts at line 1083 for such a holder; an EIP-7702 delegation still recovers. At the block the proxy is initialized: name is 'Cypher Key Daily Public Auctions', symbol is 'Cypher', totalSupply is 2, both tokens are held by 0xbE20D3f61f6995996a5B8dd58B036ADa7cf30945, which is also owner() and the owner of the proxy admin 0xd8e16c7711fb018421dd3744143182c7dae1c002; minter() is 0xE3fCaD485CE184C1b48930915396a9f0b98C86F3.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount on the recovery: the source calls ecrecover with all remaining gas at NounsToken.sol line 1082 and holds no gas cap or constant-gas call to the precompile.
- Ruled out: a signature checked again later: delegateBySig consumes the signature in the same call; ecrecover appears only at line 1082 and no stored signature is checked on chain.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the implementation bytecode and the source has no isValidSignature function.
- Ruled out: another signed function: ecrecover appears once in the source, in delegateBySig at line 1082.
- Ruled out: a guard that closes the signed path: delegateBySig is public and checks only the recovered signer, the nonce and the expiry (lines 1069-1087); no pause or owner check stands in front.
- Ruled out: an unused implementation: this row's address is the proxy; its name and symbol answer and totalSupply() is 2 at the block.
- Ruled out: a different effect for the direct call: delegate(msg.sender) writes the same _delegates record and moves the same votes (lines 1055-1058 and 1140-1150).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
