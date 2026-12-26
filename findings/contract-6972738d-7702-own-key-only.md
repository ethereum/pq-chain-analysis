---
id: contract-6972738d-7702-own-key-only
format: 2
title: Account's own-key-only batch logic stops working if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x6972738d6d655efe736bb70ea29dd56dd56f07d7"
  name: BatchCallAndSponsor
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3efe7fe04bed5f9e7150897a9d57fe8d16eeccd1#code
  proxy_of:
  copies: 91
  family: '0x0d26e7d70f048f93a182f5db91b51103a681a32b92786d80e2fb445bad991880'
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
  code: '0x6972738d6d655efe736bb70ea29dd56dd56f07d7'
  is: delegation
  target: '0x3efe7fe04bed5f9e7150897a9d57fe8d16eeccd1'
  says: the account's code is an EIP-7702 delegation to unverified batch logic
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0x6972738d6d655efe736bb70ea29dd56dd56f07d7'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6972738d6d655efe736bb70ea29dd56dd56f07d7'
  is: '1000000000'
  says: the account holds 0.000000001 ETH
  for:
  - evidence-3
- id: sel-signed
  selector: '0x3efe7fe04bed5f9e7150897a9d57fe8d16eeccd1'
  fn: execute((address,uint256,bytes)[],bytes)
  says: the logic has the signed batch entry execute(calls, signature)
  for:
  - what
- id: sel-self
  selector: '0x3efe7fe04bed5f9e7150897a9d57fe8d16eeccd1'
  fn: execute((address,uint256,bytes)[])
  says: the logic has the unsigned batch entry execute(calls)
  for:
  - evidence-2
- id: own
  bytecode: '0x3efe7fe04bed5f9e7150897a9d57fe8d16eeccd1'
  has: 5b306001600160a01b039091160361018c57
  says: ADDRESS is subtracted from a value masked to 20 bytes and the code jumps to 0x018c when they differ
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own-revert
  bytecode: '0x3efe7fe04bed5f9e7150897a9d57fe8d16eeccd1'
  has: 5b60405162461bcd60e51b
  says: the code at 0x018c (and at 0x029e) starts a revert with an error string
  for:
  - evidence-1
- id: msg
  bytecode: '0x3efe7fe04bed5f9e7150897a9d57fe8d16eeccd1'
  has: 70496e76616c6964207369676e6174757265
  says: the code pushes the text 'Invalid signature'
  for:
  - evidence-1
- id: self
  bytecode: '0x3efe7fe04bed5f9e7150897a9d57fe8d16eeccd1'
  has: 5b9030330361029e57
  says: CALLER is subtracted from ADDRESS and the code jumps to 0x029e when they differ
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0x3efe7fe04bed5f9e7150897a9d57fe8d16eeccd1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic offers no ERC-1271 path
  for:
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
- id: name
  source: '0x3efe7fe04bed5f9e7150897a9d57fe8d16eeccd1'
  file: src/BatchCallAndSponsor.sol
  line: 23
  has: contract BatchCallAndSponsor {
  says: the delegate's verified source names the contract BatchCallAndSponsor
  for:
  - name
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28ba2-ef70-759a-9b5e-e504d578ee1a, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BatchCallAndSponsor.sol requires recovered == address(this) (line 64) and msg.sender == address(this) (line 76); the account holds 1 gwei and no priced token"
  claims: "ef2241e7ea74d0c9803b0f851748bf8a2ad7e7765aeb6581ba737a7514720712"
related: []
---

## What happens

This account delegates to batch logic that runs a sponsored batch only when the signature recovers the account itself, or when the account calls itself. A delegation keeps working. As real code its key would recover nothing and it could not send transactions; it holds almost nothing.

## Evidence

- The [logic](https://sourcify.dev/#/lookup/0x3efe7fe04bed5f9e7150897a9d57fe8d16eeccd1) (verified on Sourcify, not on Etherscan) compares the recovered signer with the address the code runs at, and reverts with 'Invalid signature' otherwise.
- Its [unsigned batch](https://sourcify.dev/#/lookup/0x3efe7fe04bed5f9e7150897a9d57fe8d16eeccd1) runs only when the account calls itself.
- The [account](https://etherscan.io/address/0x6972738d6d655efe736bb70ea29dd56dd56f07d7) delegates to this logic, has nonce 1 and holds 0.000000001 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0x3efe7fe04bed5f9e7150897a9d57fe8d16eeccd1 (verified on Sourcify, not on Etherscan; 1,954 bytes), a compact build of the BatchCallAndSponsor design with three entries: execute(calls, signature) 0x6171d1c9, execute(calls) 0x3f707e6b and nonce(). The signed entry hashes the nonce (slot 0) and the calls with the eth-signed prefix, recovers the signer (ecrecover at pc 0x072f) and requires it to equal ADDRESS (pc 0x0173-0x0183), else 'Invalid signature'. execute(calls) requires CALLER == ADDRESS (pc 0x028e-0x0294), else a revert with an error string ('Invalid authority' is in the code). No stored key, owner or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending. 91 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x3efe7fe04bed5f9e7150897a9d57fe8d16eeccd1)
- the delegate 0x3efe7fe04bed5f9e7150897a9d57fe8d16eeccd1 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x6972738d6d655efe736bb70ea29dd56dd56f07d7: not verified
- Sourcify/Blockscout/Routescan for 0x3efe7fe04bed5f9e7150897a9d57fe8d16eeccd1: verified, name BatchCallAndSponsor
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Read: the source verified on Sourcify (src/BatchCallAndSponsor.sol: lines 23, 64, 76) and the disassembly and text constants of the delegate's runtime code at block 26,650,000; the dispatcher has three selectors (0x3f707e6b, 0x6171d1c9, 0xaffed0e0 nonce()).
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent.
- Code 0x99ccad1d and 0x3efe7fe0 differ only in their metadata hash.
- Copies: 91 accounts delegate to 0x3efe7fe04bed5f9e7150897a9d57fe8d16eeccd1 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3550: second reading from the delegate's source: the delegate's every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; the delegate's source (src/BatchCallAndSponsor.sol) is verified on Sourcify, not on Etherscan, so the card now links the Sourcify source; `copies` (91) is the finder's scan count and stays unconfirmed until its list is published.
- 2026-12-24: copies stay 91, every account on the delegate at block 26,650,000 (#3670).
