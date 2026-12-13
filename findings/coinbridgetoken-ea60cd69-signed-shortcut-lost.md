---
id: coinbridgetoken-ea60cd69-signed-shortcut-lost
format: 2
title: Wecan holders whose accounts take real code lose permit and signed transfers
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea60cd69f2b9fd6eb067bddbbf86a5bdeffbbc55'
  name: CoinBridgeToken
  code: verified
  code_url: https://etherscan.io/address/0x354d28d197c8be69ffa19267ac68f49eb992c8bb#code
  proxy_of: '0x354d28d197c8be69ffa19267ac68f49eb992c8bb'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8664d8bcb35015a355745f959b75d8c6597b9296'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and signed transfers stop once their account takes real code; direct calls keep
  working.
evidence_level: source
checks:
- id: symbol
  call: '0xea60cd69f2b9fd6eb067bddbbf86a5bdeffbbc55'
  fn: symbol()(string)
  is: WECAN
  says: the token's symbol is WECAN
  for:
  - what
- id: supply
  call: '0xea60cd69f2b9fd6eb067bddbbf86a5bdeffbbc55'
  fn: totalSupply()(uint256)
  is: '6000000000000000000000000000'
  says: the token has a supply at this address
  for:
  - what
- id: permit-body
  source: '0x354d28d197c8be69ffa19267ac68f49eb992c8bb'
  file: CoinBridgeToken.sol
  line: 2112
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: permit-match
  source: '0x354d28d197c8be69ffa19267ac68f49eb992c8bb'
  file: CoinBridgeToken.sol
  line: 2132
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == owner,
  says: permit requires the recovered address to be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: twa-body
  source: '0x354d28d197c8be69ffa19267ac68f49eb992c8bb'
  file: CoinBridgeToken.sol
  line: 2152
  has: function transferWithAuthorization(
  says: transferWithAuthorization is defined here
  for:
  - what
- id: twa-match
  source: '0x354d28d197c8be69ffa19267ac68f49eb992c8bb'
  file: CoinBridgeToken.sol
  line: 2175
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == from,
  says: transferWithAuthorization requires the recovered address to be the payer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x354d28d197c8be69ffa19267ac68f49eb992c8bb'
  file: CoinBridgeToken.sol
  line: 1840
  has: address signer = ecrecover(digest, v, r, s);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x354d28d197c8be69ffa19267ac68f49eb992c8bb'
  file: CoinBridgeToken.sol
  lines:
  - 1139
  - 1141
  has: _approve(_msgSender(), _spender, _value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-body
  source: '0x354d28d197c8be69ffa19267ac68f49eb992c8bb'
  file: CoinBridgeToken.sol
  lines:
  - 1056
  - 1063
  has: '_msgSender(), '
  says: transfer moves the caller's own tokens without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x354d28d197c8be69ffa19267ac68f49eb992c8bb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x354d28d197c8be69ffa19267ac68f49eb992c8bb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r57-ea60cd69, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Wecan (WECAN, supply 6e27) proxy running CoinBridgeToken 0x354d28d1: permit and the EIP-3009
    authorizations check plain ecrecover against the named holder, no ERC-1271; each act has a direct twin (approve,
    transfer, increase/decreaseApproval). Re-rated LOW to INFORMATIONAL, PQ-19; whose and project empty (Mt Pelerin
    code, terms point to wecangroup.ch). Refuter agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and EIP-3009 authorizations compare plain ecrecover with the named holder, no 1271; approve and transfer direct; DOMAIN_SEPARATOR set"
  claims: "814afb92bbe2f7898782edc7cb2bfc8e2d08f55a1d44e7bb18d5bc731d39c436"
related: []
---

## What happens

The Wecan token lets a holder approve or transfer with an ECDSA-signed permit or authorization, or with a direct approve or transfer call. A holder whose account takes real code can no longer use the signed functions; an EIP-7702 delegation keeps working.

## Evidence

- [permit and transferWithAuthorization](https://etherscan.io/address/0x354d28d197c8be69ffa19267ac68f49eb992c8bb#code) recover the signer with ECDSA and require it to equal the holder.
- [approve and transfer](https://etherscan.io/address/0x354d28d197c8be69ffa19267ac68f49eb992c8bb#code) act for the caller without a signature.

## Reviewer notes

### Mechanism

The address is a ZeppelinOS proxy running CoinBridgeToken (Mt Pelerin's Bridge token code). permit (line 2112) and the EIP-3009 functions transferWithAuthorization (2152), approveWithAuthorization, increase/decreaseApprovalWithAuthorization and cancelAuthorization build an EIP-712 digest and call EIP712.recover, which calls ECRecover.recover and ecrecover (line 1840); the recovered address must equal the named holder (lines 2132, 2175, 2218, 2261, 2304, 2336). Nothing asks the holder's account: neither ERC-1271 selector is in the implementation code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused (the require on a non-zero signer reverts); a delegated account still recovers. approve (line 1139) and transfer (line 1056), and increaseApproval/decreaseApproval, act for the caller directly, so the same acts stay open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code.
- Ruled out: an unused token: totalSupply() at this address is 6,000,000,000 tokens (18 decimals) and its symbol is WECAN at the block.
- Ruled out: a key that signs for others: every recovery is compared with the holder named in the call, never a stored signer, so no rated issue applies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
