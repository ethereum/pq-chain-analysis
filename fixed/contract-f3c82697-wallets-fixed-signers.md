---
id: contract-f3c82697-wallets-fixed-signers
format: 2
title: 'Wallet owners are fixed: move funds out before owners take real code'
status: candidate
severity: INFORMATIONAL
justification: Works until a second owner moves to real code; no function replaces an owner, so the wallet would
  lock.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3c82697f8d61a49f3efbeb879f7a229fde1786a'
  code: bytecode
  code_url: https://etherscan.io/address/0xf3c82697f8d61a49f3efbeb879f7a229fde1786a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move any funds out with two owner signatures before any owner moves its account to real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xf3c82697f8d61a49f3efbeb879f7a229fde1786a'
  has: 806301173672146100de5780631398a5f6146102145780631a2fe48e1461023f57806385b2566a1461037f578063a0e67e2b14610495578063bba85f2814610501578063c6a2a9f114610594578063d74f8edd146105bf575b7fc4c14883ae9fd8e26d5d59e3485ed29fd126d781d7e498a4ca5c54c8268e493630
  says: the dispatcher compares exactly eight selectors, then falls to a fallback that logs the balance
  for:
  - evidence-2
  - justification
  - what
- id: recover
  bytecode: '0xf3c82697f8d61a49f3efbeb879f7a229fde1786a'
  has: 600183601b89
  says: the signature loop pushes precompile address 1 and adds 27 to v
  for:
  - evidence-1
  - what
- id: recover2
  bytecode: '0xf3c82697f8d61a49f3efbeb879f7a229fde1786a'
  has: 6000865af1158015
  says: the precompile call forwards all remaining gas (GAS then CALL)
  for:
  - what
- id: isowner
  bytecode: '0xf3c82697f8d61a49f3efbeb879f7a229fde1786a'
  has: 60200190815260200160002060009054906101000a900460ff1615156111a957600080fd
  says: each recovered address must be set in the owner mapping at slot 0, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: required
  call: '0xf3c82697f8d61a49f3efbeb879f7a229fde1786a'
  fn: getRequired()(uint256)
  is: 2
  says: two signatures are required
  for:
  - action
  - evidence-1
  - justification
  - what
- id: reqcheck
  bytecode: '0xf3c82697f8d61a49f3efbeb879f7a229fde1786a'
  has: 5b600254875110151515610eb657600080fd
  says: fewer signatures than slot 2 (required) revert
  for:
  - evidence-1
- id: distinct
  bytecode: '0xf3c82697f8d61a49f3efbeb879f7a229fde1786a'
  has: 84838151811015156111f257fe5b9060200190602002015173ffffffffffffffffffffffffffffffffffffffff16141561121d57600080fd
  says: a recovered address equal to an earlier one reverts
  for:
  - evidence-1
  - what
- id: owners
  call: '0xf3c82697f8d61a49f3efbeb879f7a229fde1786a'
  fn: getOwners()(address[])
  is:
  - '0x68c14B6839A9487D656D4AF8A19B2C11C743CE62'
  - '0x1478dfB64A74016D3bC63E726F68e4c0a45B83dA'
  - '0xB7f192EE414e3a66E1fb7A66cDD1D83ba7ab83F0'
  says: the wallet has three owners
  for:
  - action
  - justification
  - what
- id: own1
  storage: '0xf3c82697f8d61a49f3efbeb879f7a229fde1786a'
  slot: '0x5f0ca90bccfd813fc97219569f1bcce88cd276267e64ac1a951a35999996bd14'
  is: 1
  says: the first owner is set in the owner mapping
  for:
  - action
- id: own2
  storage: '0xf3c82697f8d61a49f3efbeb879f7a229fde1786a'
  slot: '0x0ca6781b1d15c7815ba3a58d9d7528d59b554c53e42ee8721024b03f469bba5a'
  is: 1
  says: the second owner is set in the owner mapping
  for:
  - action
- id: own3
  storage: '0xf3c82697f8d61a49f3efbeb879f7a229fde1786a'
  slot: '0xa934a1a7cf1d4081c803e3dd3ecf50b7c5af6bc2533024f7991b7629a98967d9'
  is: 1
  says: the third owner is set in the owner mapping
  for:
  - action
- id: code1
  code: '0x68c14b6839a9487d656d4af8a19b2c11c743ce62'
  is: empty
  says: the first owner has no code
  for:
  - action
- id: code2
  code: '0x1478dfb64a74016d3bc63e726f68e4c0a45b83da'
  is: empty
  says: the second owner has no code
  for:
  - action
- id: code3
  code: '0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0'
  is: empty
  says: the third owner has no code
  for:
  - action
- id: noadd
  selector: '0xf3c82697f8d61a49f3efbeb879f7a229fde1786a'
  fn: addOwner(address)
  absent: true
  says: no addOwner
  for:
  - evidence-2
- id: noremove
  selector: '0xf3c82697f8d61a49f3efbeb879f7a229fde1786a'
  fn: removeOwner(address)
  absent: true
  says: no removeOwner
  for:
  - evidence-2
- id: noreplace
  selector: '0xf3c82697f8d61a49f3efbeb879f7a229fde1786a'
  fn: replaceOwner(address,address)
  absent: true
  says: no replaceOwner
  for:
  - evidence-2
- id: nochange
  selector: '0xf3c82697f8d61a49f3efbeb879f7a229fde1786a'
  fn: changeRequirement(uint256)
  absent: true
  says: no changeRequirement
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf3c82697f8d61a49f3efbeb879f7a229fde1786a'
  is: 0
  says: the wallet holds no ETH
  for:
  - what
- id: spendnonce
  call: '0xf3c82697f8d61a49f3efbeb879f7a229fde1786a'
  fn: getSpendNonce()(uint256)
  is: 0
  says: 'no signed function has ever succeeded: each increments this nonce'
  for:
  - what
- id: noncebump
  bytecode: '0xf3c82697f8d61a49f3efbeb879f7a229fde1786a'
  has: 5b6001600354016003819055
  says: a successful signed call increments slot 3, the spend nonce
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-f3c82697, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 2-of-3 wallet: spend, spendERC20 and a Compound mint/redeem function each check two
    owner ECDSA signatures first, recovered with all gas, and there is no ERC-1271 path. Its only storage write
    is the spend nonce, so owners and threshold are fixed. It locks once two owners move to real code: a migration
    notice, INFORMATIONAL (was HIGH), PQ-17. Its fixed 250,000 gas goes only to Compound mint, not to the recovery.
    It holds no ETH and its nonce is 0. whose stays empty. The refuter agreed.'
- who: "reader-17"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover, isowner and required show 2-of-3 ECDSA owners; dispatch and the absent setter selectors show no function changes owners or threshold"
  claims: "24ea424d61a30bf0176954be08d436736d9ed31274d39eaaeb74cbab97c6c04e"
- who: skylenet:T-01a29996-0694-73da-bc6d-635ac760fed2
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the runtime never reads the caller, so an owner submits the spend after calling the other signing
    owner''s account first; both signatures are recovered in that same call and the owners'' accounts vouch for
    them, and the wallet holds no ETH, so no stipend can lock'
- who: "skylenet:T-01a29996-0694-73da-bc6d-635ac760fed2, Amazon Ergo"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The runtime has no caller read, so an owner can submit the two-signature spend after calling the co-signer's account first; the wallet holds no ETH, and every check re-ran at the block."
  claims: "24ea424d61a30bf0176954be08d436736d9ed31274d39eaaeb74cbab97c6c04e"
related: []
---

## What happens

This wallet pays out only when two of its three fixed owners sign with ECDSA; no function changes the owners. If two owners move their accounts to real code, nothing can leave; an EIP-7702 delegation keeps working. It holds no ETH and has never made a signed payment.

## Evidence

- The [code](https://etherscan.io/address/0xf3c82697f8d61a49f3efbeb879f7a229fde1786a#code) recovers each signature with ecrecover and requires a stored owner, two at least, all distinct.
- The [code](https://etherscan.io/address/0xf3c82697f8d61a49f3efbeb879f7a229fde1786a#code) has eight functions: three signed payments and five reads; none changes the owners or the threshold.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly with a decompiler as a lead. The dispatcher has eight selectors: spend(address,uint256,uint8[],bytes32[],bytes32[]), spendERC20(address,address,uint256,uint8[],bytes32[],bytes32[]), 0x1a2fe48e (Compound mint/redeem actions), and the reads getOwners, getRequired, getSpendNonce, MAX_OWNER_COUNT, generateMessageToSign; any other call reaches a payable fallback that only logs a deposit. All three writing functions call one internal check (0x0e68): the v, r and s arrays have equal length, their count is at most the number of owners (slot 1) and at least getRequired (slot 2, value 2); the hash is prefixed with the Ethereum Signed Message header; each signature goes to the ecrecover precompile (address 1, all remaining gas, v+27); then 0x1115 requires isOwner[recovered] (mapping at slot 0) and that no address repeats. On success the spend nonce (slot 3) increments; the three SSTOREs in the code all write slot 3, so nothing writes the owners after deployment. The three owners are EOAs with no code at the block; two have never sent a transaction (presumed live). getSpendNonce is 0, so no signed function has ever succeeded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for owners with code: the recovered address goes straight to the isOwner lookup (0x1185-0x11a8).
- Ruled out: a fixed gas amount to the precompile: the ecrecover CALL takes GAS (0x0fb2); the only constant gas (250,000) goes to a Compound market's mint() in 0x1a2fe48e, not to the precompile.
- Ruled out: an owner setter or another exit: the dispatcher lists eight functions, addOwner/removeOwner/replaceOwner/changeRequirement are absent, the fallback only emits an event, and there is no SELFDESTRUCT or DELEGATECALL.
- Ruled out: an unused implementation: not a proxy target; its own storage holds three owners and a threshold of two.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
