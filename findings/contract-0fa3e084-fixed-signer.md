---
id: contract-0fa3e084-fixed-signer
format: 2
title: Deposit address rescue key is fixed and stops working if it takes real code
status: candidate
severity: INFORMATIONAL
justification: Rescue works until the fixed signer's account takes real code; nothing can replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0fa3e084b13f4385d1159a8d80f0b08666800c24'
  code: bytecode
  code_url: https://etherscan.io/address/0x0fa3e084b13f4385d1159a8d80f0b08666800c24#code
  copies: 30
  family: ef27b39d5b67943a389128d954190b6e
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
unfixed: third-party
action: Before the signer key's account takes real code, rescue any ETH or tokens left here with a signed withdrawal.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0x0fa3e084b13f4385d1159a8d80f0b08666800c24'
  has: 363d3d373d3d3d363d73a2b76635a0378f66a2720ad99cbd37b1489f95c25af4
  says: the address is a clone that delegates every call to the logic at 0xa2b766…95c2
  for:
  - evidence-1
  - justification
- id: signer-arg
  bytecode: '0x0fa3e084b13f4385d1159a8d80f0b08666800c24'
  has: 000000000000000000000000af6cbce603028456d73357b358f4c04942d45f03
  says: the clone's fixed arguments, part of its code, hold the signer address
  for:
  - evidence-1
  - justification
  - what
- id: signer-getter
  call: '0x0fa3e084b13f4385d1159a8d80f0b08666800c24'
  data: '0x710eb26c'
  is: '0x000000000000000000000000af6cbce603028456d73357b358f4c04942d45f03'
  says: the field the signature is compared with is 0xaf6cbce6…5f03
  for:
  - evidence-1
  - justification
  - what
- id: signer-code
  code: '0xaf6cbce603028456d73357b358f4c04942d45f03'
  is: empty
  says: the signer account has no code at the block, so its signatures recover today
  for:
  - action
  - evidence-1
- id: recover
  bytecode: '0xa2b76635a0378f66a2720ad99cbd37b1489f95c2'
  has: 60019060a0016020604051602081039080840390855afa
  says: the logic calls the ecrecover precompile with all remaining gas
  for:
  - evidence-2
  - justification
  - what
- id: compare
  bytecode: '0xa2b76635a0378f66a2720ad99cbd37b1489f95c2'
  has: 5b6001600160a01b03161461053c576040516372bf29e760e11b
  says: the recovered address must equal the stored signer, else the call reverts
  for:
  - evidence-2
  - justification
  - what
- id: ecdsa-error
  bytecode: '0xa2b76635a0378f66a2720ad99cbd37b1489f95c2'
  has: 63f645eedf
  says: a zero recovery reverts with OpenZeppelin's ECDSAInvalidSignature
  for:
  - what
- id: eth-out
  bytecode: '0xa2b76635a0378f66a2720ad99cbd37b1489f95c2'
  has: 5b5f83815260208190526040808220805460ff19166001179055516001600160a01b0386169084908381818185875af1
  says: after the signature matches, the logic marks it used and sends ETH to the recipient
  for:
  - action
  - what
- id: sel-eth
  bytecode: '0xa2b76635a0378f66a2720ad99cbd37b1489f95c2'
  has: 634f079834
  says: the logic dispatches the signed ETH withdrawal 0x4f079834
  for:
  - action
  - what
- id: sel-token
  bytecode: '0xa2b76635a0378f66a2720ad99cbd37b1489f95c2'
  has: 6376dfb20e
  says: the logic dispatches the signed token withdrawal 0x76dfb20e
  for:
  - action
  - what
- id: sel-deposit
  bytecode: '0xa2b76635a0378f66a2720ad99cbd37b1489f95c2'
  has: 6280d3fe
  says: the logic dispatches the unsigned deposit function 0x0080d3fe
  for:
  - what
- id: deposit-call
  bytecode: '0xa2b76635a0378f66a2720ad99cbd37b1489f95c2'
  has: 63b304c2c1
  says: the deposit function calls the rollup's deposit 0xb304c2c1
  for:
  - what
- id: version-here
  call: '0x0fa3e084b13f4385d1159a8d80f0b08666800c24'
  data: '0xb0893887'
  is: '0x00000000000000000000000000000000000000000000000000000000fd39c8f7'
  says: the version stored in this clone is 0xfd39c8f7
  for:
  - what
- id: version-rollup
  call: '0x4427103745f6f62b3cd03990f21b412a4246f148'
  data: '0xb0893887'
  is: '0x00000000000000000000000000000000000000000000000000000000fd39c8f7'
  says: the rollup reports the same version, so the deposit path is open at the block
  for:
  - what
- id: no-1271
  bytecode: '0xa2b76635a0378f66a2720ad99cbd37b1489f95c2'
  has: 1626ba7e
  absent: true
  says: the logic holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no-1271-shifted
  bytecode: '0xa2b76635a0378f66a2720ad99cbd37b1489f95c2'
  has: 0b135d3f
  absent: true
  says: the logic holds no shifted form of the ERC-1271 selector either
  for:
  - evidence-2
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets an account with real code vouch, but only its own code can
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0fa3e084, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Rollup deposit clone (unverified logic): anyone can forward tokens to the rollup, but sending stranded
    ETH or tokens to a chosen recipient needs an ECDSA signature from a key hard-coded in the clone''s code, with
    no ERC-1271 path and no way to replace it. No unsigned call does the same act, so moved from signed-shortcut-lost
    to fixed-signer (PQ-17, INFORMATIONAL, funds-locked), a candidate on bytecode evidence. The refuter agreed with
    the card and the move.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show a clone with the signer fixed in its arguments, ECDSA-only recovery and no 1271; the logic's selectors are only the signed rescues, the deposit and getters."
  claims: "8d78e8851c13cb456af32345fbf024337227a3e95d9a63b4b58ca972c8822677"
- who: "skylenet:T-01a2a539-a197-7707-a85c-246592eaa32d, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer-arg and signer-getter fix the key in the clone's code; recover, compare and no-1271 show ECDSA only, and the only unsigned path deposits to the rollup"
  claims: "c486b40ba2b7f462acef294542381a71a0122cea020ebd3b831b6aff4417580f"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: the signer is fixed in the clone's code and only its ECDSA signature releases stranded funds. Its holder is unknown, so unfixed third-party with the question open."
  claims: "105956e8728457084320d922d838fad2896cac30512589387547fe5c3f738d7c"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims only a fixed no-code signer, ECDSA compare, no 1271, no setter; no loser or whose claimed, key-holder question left in Questions; no caller opcode in logic (0x33 hit is metadata length)."
  claims: "6be4fc18357e9a4200f2045ee11cd9b890dfd377ccbc4c368a27d4cc19588a93"
related: []
---

## What happens

This deposit address forwards tokens it receives to a rollup contract when anyone calls it. Stranded ETH or tokens leave to a chosen recipient only on a signature from one key fixed in its code. If that key's account takes real code, these rescues fail; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x0fa3e084b13f4385d1159a8d80f0b08666800c24#code) is a clone whose fixed arguments name the signer, an account with no code at the block.
- The [logic it runs](https://etherscan.io/address/0xa2b76635a0378f66a2720ad99cbd37b1489f95c2#code) recovers the signer with ECDSA and has no ERC-1271 check.

## Reviewer notes

### Mechanism

The address is a 237-byte clone with immutable arguments that delegates every call to 0xa2b76635a0378f66a2720ad99cbd37b1489f95c2. The arguments hold a bytes32, the signer 0xaf6cbce603028456d73357b358f4c04942d45f03, a rollup version 0xfd39c8f7, the rollup contract 0x4427103745f6f62b3cd03990f21b412a4246f148, a helper 0x1c06e76a15accef40f3932398b9100b73c514a96 and a reusable flag (1). Function 0x0080d3fe(token) takes no signature and checks no caller: it requires the rollup's version to equal the stored one, approves the rollup for the token balance and calls the rollup's 0xb304c2c1 deposit. Function 0x4f079834 sends the whole ETH balance to a recipient, and 0x76dfb20e sends a token balance to a recipient; both build an Ethereum signed-message hash over this address, the chain id and their arguments, recover it with OpenZeppelin ECDSA (precompile 1, all gas forwarded), require the result to equal the signer read from the clone arguments (else revert 0xe57e53ce), mark the hash used and transfer. A zero recovery reverts with ECDSAInvalidSignature. The logic has no ERC-1271 call, no delegatecall and no owner function, so the signer cannot be replaced and the code cannot be upgraded. Amended text: not covered, because no check shows that the depositor, who is owed the funds, holds the signer key.

### Checks

- Header facts: this address alone, at block 26,438,999; 30 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither 1626ba7e nor its shifted form 0b135d3f is in the logic's bytecode.
- Ruled out: a direct-call path: the only unsigned function deposits tokens into the rollup; it pays no chosen recipient and moves no ETH.
- Ruled out: a fixed gas amount: the recovery staticcall forwards GAS, not a constant.
- Ruled out: the deposit path being closed: the rollup's version 0xfd39c8f7 equals the stored one at the block, and the reusable flag is set.
- Ruled out: other copies: the code family has 30 addresses; this card is about this address only.
- Ruled out: a caller check on the signed withdrawals: the logic has no CALLER or ORIGIN opcode outside its metadata, so they do not look at who sends them.

### Questions

- Who holds the signer key 0xaf6cbce603028456d73357b358f4c04942d45f03 (the depositing user or the rollup's operator)? It has sent no transaction by the block. If the one owed the funds holds it, its wallet can vouch and the card is covered.
- Which tokens has this address ever received? Only ETH (0) was read at the block; unpriced or other token balances were not listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: unfixed third-party until a check shows who holds the key (the lead's ruling, #4943).
- 2026-12-26: #5535: Part B: no check shows who holds the key or who is owed the funds, so it stays a candidate with that question; INFORMATIONAL, funds-locked and unfixed third-party stand.
