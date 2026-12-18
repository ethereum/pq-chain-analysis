---
id: contract-ba0152f0-signed-shortcut-lost
format: 2
title: Deeptensor owner loses the signed trading switch if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The owner loses only the signed way, and only by moving its account to real code; the direct call
  stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba0152f01f33946742d1bb0b14015d8d8944c6ec'
  code: bytecode
  code_url: https://etherscan.io/address/0xba0152f01f33946742d1bb0b14015d8d8944c6ec#code
  copies: 15
  family: 2ff8c4d530e9231a588181fb31f9ca98
  upgradeable: 'no'
  admin: '0xc71fd0c9fc2a7ba87c67e77a6f75bc8d6a66c3de'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call enableTrading directly instead of signing, if the owner's account takes real code before trading needs
  switching on again.
evidence_level: bytecode
checks:
- id: ecrecover
  source: '0x6a7eff1e2c355ad6eb91bebb5ded49257f3fed98'
  file: OpSec.sol
  line: 677
  has: address sender = ecrecover(digest, v, r, s);
  says: the signed path recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: owner-cmp
  source: '0x6a7eff1e2c355ad6eb91bebb5ded49257f3fed98'
  file: OpSec.sol
  line: 678
  has: require(sender == owner(), "Invalid signature");
  says: the recovered address must be the owner
  for:
  - evidence-1
  - justification
  - what
- id: direct-src
  source: '0x6a7eff1e2c355ad6eb91bebb5ded49257f3fed98'
  file: OpSec.sol
  lines:
  - 645
  - 648
  has: function enableTrading() external onlyOwner {
  says: the owner can switch trading on by a direct call, which sets the same flags
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-fn
  selector: '0xba0152f01f33946742d1bb0b14015d8d8944c6ec'
  fn: enableTradingWithPermit(uint8,bytes32,bytes32)
  says: this address has the signed function
  for:
  - what
- id: direct-fn
  selector: '0xba0152f01f33946742d1bb0b14015d8d8944c6ec'
  fn: enableTrading()
  says: this address has the direct function
  for:
  - action
  - what
- id: literals
  bytecode: '0xba0152f01f33946742d1bb0b14015d8d8944c6ec'
  has: 456e61626c652054726164696e67
  says: this address's code holds the 'Enable Trading' text of the signed message
  for:
  - what
- id: no-1271
  bytecode: '0xba0152f01f33946742d1bb0b14015d8d8944c6ec'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xba0152f01f33946742d1bb0b14015d8d8944c6ec'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: owner
  call: '0xba0152f01f33946742d1bb0b14015d8d8944c6ec'
  fn: owner()(address)
  is: '0xc71FD0c9fc2a7BA87C67e77A6F75bC8d6a66c3de'
  says: the owner at the block
  for:
  - action
- id: owner-eoa
  code: '0xc71fd0c9fc2a7ba87c67e77a6f75bc8d6a66c3de'
  is: empty
  says: the owner's account has no code at the block
  for:
  - justification
  - what
- id: trading-on
  call: '0xba0152f01f33946742d1bb0b14015d8d8944c6ec'
  fn: tradingActive()(bool)
  is: 'true'
  says: trading is already on at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ba0152f0, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: 'agree: action wording ''before trading needs switching on again'': tradingActive cannot be switched off,
    only swapEnabled can; advice itself holds'
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Deeptensor (unverified, bytecode-identical to a verified sibling): enableTradingWithPermit recovers
    the owner''s signature, but enableTrading() does the same act with no signature (onlyOwner) and the owner is
    a plain account with nonce 10: PQ-19, not PQ-17. Trading is already on. Refuter agreed; its one objection is
    wording (''before trading needs switching on again'': tradingActive cannot be switched off, only swapEnabled),
    which does not change the advice. Candidate INFORMATIONAL PQ-19.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verified twin's source lines 645-678 ok; selectors 0xa90eab8c/0x8a8c523c and 'Enable Trading' literal present here; no 1271; owner plain"
  claims: "bc9965746a976e4aaea3f89a2bd366e72ecfbba668a5a82cad0f8a24492ad59a"
related: []
---

## What happens

Deeptensor's trading switch takes the owner's signature, or the owner's direct call to enableTrading. Trading is already on. If the owner's account takes real code, the signed way stops and the direct call stays; an EIP-7702 delegation keeps working.

## Evidence

- In [a verified copy of this code](https://etherscan.io/address/0x6a7eff1e2c355ad6eb91bebb5ded49257f3fed98#code), enableTradingWithPermit recovers the signer with ECDSA and requires it to be the owner.
- The same copy's [enableTrading](https://etherscan.io/address/0x6a7eff1e2c355ad6eb91bebb5ded49257f3fed98#code) does the same act for the owner without a signature.

## Reviewer notes

### Mechanism

This address is unverified. A verified token with the same runtime code (0x6a7eff1e..., OpSec) differs from it only in 31 bytes at the end of the code, where the compiler metadata sits (read with cast code at the block). In that source enableTradingWithPermit(v, r, s) (lines 650-682) builds a fixed EIP-712 digest ('Enable Trading', nonce 0), recovers it with ecrecover and requires the result to equal owner(); it then sets tradingActive and swapEnabled. enableTrading() (lines 645-648) is onlyOwner and sets the same two flags. The owner at the block is an account with no code. If it takes real code, ecrecover returns nothing under EIP-8151 and the signed path reverts; the direct call keeps working because onlyOwner compares msg.sender, and nothing here asks ERC-1271 of the owner. Trading is already active, so nothing is pending.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: PQ-17: the recovered address is owner(), and the owner can do the same act by a direct call (enableTrading), so this is a signed shortcut, not a key to rotate.
- Ruled out: ERC-1271: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in this address's code.
- Ruled out: Rated issues: the only recovery sits in enableTradingWithPermit, which gives ecrecover no fixed gas amount in the verified copy; no call of this address was made in the 90 days to the block (dossier use).
- Ruled out: Copies: 14 other addresses run this code; each has its own owner and state and is a row of its own. This address holds no ETH or priced tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
