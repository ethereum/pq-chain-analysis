---
id: batchcallandsponsor-db9eab7d-7702-own-key-only
format: 2
title: BatchCallAndSponsor account's funds lock if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-19
block: 26664000
contract:
  address: '0xdb9eab7de44ad7bed5315c9f1b4de4a8a76447bc'
  name: BatchCallAndSponsor
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xbeac50a3a9dd6393170933dfbb6a28b28363d8fa#code
  proxy_of: null
  copies: 3
  family: '0x61af4e664549bbad92c0335f8ada1c71370870c2f879f86956390b25fd531286'
  upgradeable: null
  admin: null
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
sources:
- who: skylenet:T-01a28e56-8221-7186-acc1-fcc085460fc5, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related:
- batchcallandsponsor-015a7fac-7702-own-key-only
checks:
- id: name
  source: '0xbeac50a3a9dd6393170933dfbb6a28b28363d8fa'
  file: BatchCallAndSponsor.sol
  has: contract BatchCallAndSponsor {
  says: the verified logic is BatchCallAndSponsor
  for:
  - name
  - what
  line: 23
- id: rec
  source: '0xbeac50a3a9dd6393170933dfbb6a28b28363d8fa'
  file: BatchCallAndSponsor.sol
  has: address recovered = ECDSA.recover(ethSignedMessageHash, signature);
  says: the signed batch recovers its signer with ECDSA
  for:
  - evidence-1
  - what
  line: 63
- id: own
  source: '0xbeac50a3a9dd6393170933dfbb6a28b28363d8fa'
  file: BatchCallAndSponsor.sol
  has: require(recovered == address(this), "Invalid signature");
  says: the recovered signer must be the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 64
- id: self
  source: '0xbeac50a3a9dd6393170933dfbb6a28b28363d8fa'
  file: BatchCallAndSponsor.sol
  has: require(msg.sender == address(this), "Invalid authority");
  says: the unsigned batch is closed to callers other than the account
  for:
  - evidence-2
  - what
  line: 76
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
- id: deleg
  code: '0xdb9eab7de44ad7bed5315c9f1b4de4a8a76447bc'
  is: delegation
  target: '0xbeac50a3a9dd6393170933dfbb6a28b28363d8fa'
  says: the account's code is an EIP-7702 delegation to the verified BatchCallAndSponsor logic
  for:
  - what
  - justification
  - action
  - evidence-3
  - whose
- id: nonce
  nonce: '0xdb9eab7de44ad7bed5315c9f1b4de4a8a76447bc'
  is: 1
  says: the account's transaction nonce is 1
  for:
  - evidence-3
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdb9eab7de44ad7bed5315c9f1b4de4a8a76447bc'
  is: 0
  says: the account holds no ETH
  for:
  - evidence-3
- id: tok-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdb9eab7de44ad7bed5315c9f1b4de4a8a76447bc'
  is: 920000
  says: the account holds 0.92 USDC
  for:
  - evidence-3
  - notes
---

## What happens

This account runs BatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A batch runs only with a signature that recovers to the account itself, or when it calls itself. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0xbeac50a3a9dd6393170933dfbb6a28b28363d8fa#code) runs a signed batch only when ECDSA recovers the account's own address.
- Its [unsigned batch](https://etherscan.io/address/0xbeac50a3a9dd6393170933dfbb6a28b28363d8fa#code) runs only when the account calls itself; no owner or stored key stands beside the own key.
- The [account](https://etherscan.io/address/0xdb9eab7de44ad7bed5315c9f1b4de4a8a76447bc) delegates to this logic, has nonce 1 and holds no ETH and 0.92 USDC.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to BatchCallAndSponsor. execute(calls, signature) recovers the signer with ECDSA and requires it to equal address(this); execute(calls) requires msg.sender == address(this). The logic keeps no stored key, owner or ERC-1271 reply. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code neither path can run.

### Checks

- At block 26,664,000: the account's code is an EIP-7702 delegation to 0xbeac50a3a9dd6393170933dfbb6a28b28363d8fa; the delegate's runtime code is 1,954 bytes and its hash equals the carded twin delegate 0xad9cca330a131cd3bf3886db21d734ec60ab3076's code. The account holds no ETH and 0.92 USDC and has nonce 1.
- Accounts on this delegate: 3. This account holds the most on the delegate (by USD value, then ETH); the other 2 accounts are its copies.
- The code reading is the carded twin's (batchcallandsponsor-015a7fac-7702-own-key-only); its checks on the delegate's code are asked at this delegate, and the account's delegation and holdings are read here.

### History

- 2026-12-19: found by the own-key-only class of delegate code on #3659; scaffolded by tools/new_finding.py at block 26664000; the code reading is the carded twin's (batchcallandsponsor-015a7fac-7702-own-key-only).
