---
id: contract-53fba82f-7702-own-key-only
format: 2
title: Mobius69sol account's own-key logic stops working if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x53fba82fa313a1b95b1de015ae0b42600e104b5d"
  name: Mobius69sol
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8a678dc077d7aa7b9fae76c4ecb712e3ef8d9821#code
  proxy_of:
  copies: 5
  family: '0x45bb1563ab298795268c6e59a189f3e24067049120e3ae7c1827b1ff704658a2'
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x53fba82fa313a1b95b1de015ae0b42600e104b5d'
  is: delegation
  target: '0x8a678dc077d7aa7b9fae76c4ecb712e3ef8d9821'
  says: the account's code is an EIP-7702 delegation to Mobius69sol
  for:
  - evidence-3
  - justification
  - name
  - what
- id: nonce
  nonce: '0x53fba82fa313a1b95b1de015ae0b42600e104b5d'
  is: 7
  says: 'the account''s transaction nonce is 7: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x53fba82fa313a1b95b1de015ae0b42600e104b5d'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: name
  source: '0x8a678dc077d7aa7b9fae76c4ecb712e3ef8d9821'
  file: MOBIUS69.sol
  line: 14
  has: contract Mobius69sol {
  says: the verified logic is Mobius69sol
  for:
  - name
  - what
- id: recover
  source: '0x8a678dc077d7aa7b9fae76c4ecb712e3ef8d9821'
  file: MOBIUS69.sol
  line: 65
  has: address signer = _recoverSigner(digest, signature);
  says: the router recovers the signer of the sponsored call
  for:
  - evidence-1
  - what
- id: own
  source: '0x8a678dc077d7aa7b9fae76c4ecb712e3ef8d9821'
  file: MOBIUS69.sol
  line: 66
  has: require(signer == account, "Invalid signature");
  says: the signer must be the account the call goes to
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deleg-check
  source: '0x8a678dc077d7aa7b9fae76c4ecb712e3ef8d9821'
  file: MOBIUS69.sol
  line: 125
  has: valid := and(eq(prefix, 0xef0100), eq(delegateAddr, self))
  says: the router accepts only an account whose code is a delegation to this logic
  for:
  - evidence-2
  - what
- id: router-only
  source: '0x8a678dc077d7aa7b9fae76c4ecb712e3ef8d9821'
  file: MOBIUS69.sol
  line: 40
  has: require(msg.sender == _SELF, "Only callable via MOBIUS69 router");
  says: the account's M69 runs only when the router calls it
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MOBIUS69.sol:66 requires the recovered signer to equal the account, :115-129 require its code to be the delegation, and :40 limits M69 to the router; bal reads 0 ETH"
  claims: "0204835ac7a128ccbcb04a8c0a6f0c1b562f4e240958ad2d43c3584ae83b654e"
related: []
---

## What happens

This account delegates to Mobius69sol. Its router runs a sponsored call on the account only with a signature recovering the account itself, and only while the account delegates to this logic. As real code nothing could run it and the account could not send transactions; it holds no ETH.

## Evidence

- The [verified logic](https://etherscan.io/address/0x8a678dc077d7aa7b9fae76c4ecb712e3ef8d9821#code) runs a sponsored call only when the signature recovers the account itself.
- The [router](https://etherscan.io/address/0x8a678dc077d7aa7b9fae76c4ecb712e3ef8d9821#code) accepts the account only while its code is a delegation to this logic, and the account's entry accepts only the router.
- The [account](https://etherscan.io/address/0x53fba82fa313a1b95b1de015ae0b42600e104b5d) delegates to this logic, has nonce 7 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to Mobius69sol 0x8a678dc077d7aa7b9fae76c4ecb712e3ef8d9821 (verified). MOBIUS69(account, M69data, deadline, signature) (lines 49-84) runs only at the logic's own address (onlySelf), checks that the account's code is the 23-byte delegation to it (lines 115-129), builds a digest over the router, account, sponsor, payload, deadline, nonces[account][sponsor] and chain id, recovers the signer with ecrecover (lines 131-154) and requires it to equal the account (line 66). It then calls M69 on the account, which accepts only the router (line 40) and moves tokens and ETH with fees. No owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it, the delegation check would fail, and EIP-3607 would stop it sending. 5 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x8a678dc077d7aa7b9fae76c4ecb712e3ef8d9821)
- the delegate 0x8a678dc077d7aa7b9fae76c4ecb712e3ef8d9821 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x53fba82fa313a1b95b1de015ae0b42600e104b5d: not verified
- Sourcify/Blockscout/Routescan for 0x8a678dc077d7aa7b9fae76c4ecb712e3ef8d9821: verified, name Mobius69sol
- value at block 26,650,000: 0.00 ETH; one multicall of balanceOf over the priced tokens returned 0 for each at the block
- Read: the verified source of the delegate (one file, 277 lines).
- Ruled out: a signer other than the account: line 66 compares with the account argument, and lines 115-129 require that account to delegate to this logic, so the recovered key is the account's own.
- Copies: 5 accounts delegate to 0x8a678dc077d7aa7b9fae76c4ecb712e3ef8d9821 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's source: the delegate's every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; corrections: "holds nothing" now "holds no ETH"; `copies` (5) is the finder's scan count and stays unconfirmed until its list is published.
- 2026-12-24: copies stay 5, every account on the delegate at block 26,650,000 (#3670).
