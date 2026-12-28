---
id: bvbbox-2ce8e902-rotate-signer-before-migrating
format: 2
title: 'BvbBox: replace a signer before its account moves to real code'
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ce8e90200c02ee7f82f99708dc0dfee9c292bd7'
  name: BvbBox
  code: verified
  code_url: https://etherscan.io/address/0x2ce8e90200c02ee7f82f99708dc0dfee9c292bd7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4451f3673fcc07099626952102e49cb165b519a4'
value:
  usd: 21113
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Before a signer's account moves to real code, have the owner name another key for its channel with setSigners.
evidence_level: source
checks:
- id: recover
  source: '0x2ce8e90200c02ee7f82f99708dc0dfee9c292bd7'
  file: BvbBox.sol
  line: 2122
  has: ECDSA.recover(x, signature) == signers[channel],
  says: mintByWhitelist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2ce8e90200c02ee7f82f99708dc0dfee9c292bd7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2ce8e90200c02ee7f82f99708dc0dfee9c292bd7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2ce8e90200c02ee7f82f99708dc0dfee9c292bd7'
  file: BvbBox.sol
  lines: [2182, 2183]
  has: signers[channel] = _signer;
  says: setSigners, owner only, writes a channel's signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-rotates
  call: '0x2ce8e90200c02ee7f82f99708dc0dfee9c292bd7'
  data: '0xc7b3570800000000000000000000000000000000000000000000000000000000000000000000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11'
  from: '0x4451f3673fcc07099626952102e49cb165b519a4'
  is: '0x'
  says: the owner's direct setSigners call names a new key at the block
  for:
  - action
  - justification
- id: stranger-refused
  call: '0x2ce8e90200c02ee7f82f99708dc0dfee9c292bd7'
  data: '0xc7b3570800000000000000000000000000000000000000000000000000000000000000000000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11'
  from: '0x7777777777777777777777777777777777777713'
  reverts_with: 'Ownable: caller is not the owner'
  says: another account's setSigners call is refused
  for:
  - action
  - justification
- id: signer-code
  code: '0xfffff1b5d514c577be108e2a3678b8f98e246c73'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: still-runs
  call: '0x2ce8e90200c02ee7f82f99708dc0dfee9c292bd7'
  data: '0x4d740f3d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  value: 150000000000000000
  reverts_with: 'mint: signature error'
  says: 'a whitelist mint with a wrong signature passes every other test and stops at the signature'
  for: [notes]
- id: stock-left
  call: '0x2ce8e90200c02ee7f82f99708dc0dfee9c292bd7'
  fn: stockOf(uint8)(uint256)
  args: [0]
  is: '984'
  says: 'boxes left on the whitelist channel'
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews: []
related: []
---

## What happens

BvbBox accepts a call to mintByWhitelist only with an ECDSA signature of an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. The owner names another signer with setSigners.

## Evidence

- [mintByWhitelist](https://etherscan.io/address/0x2ce8e90200c02ee7f82f99708dc0dfee9c292bd7#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [setSigners](https://etherscan.io/address/0x2ce8e90200c02ee7f82f99708dc0dfee9c292bd7#code) lets the owner name another signer for a channel by a direct call.
- The address recovered in its latest signature check on record is [0xffff…6c73](https://etherscan.io/address/0xfffff1b5d514c577be108e2a3678b8f98e246c73), an account without code.

## Reviewer notes

### Mechanism

mintByWhitelist (BvbBox.sol, line 2110) recovers a signer on line 2122 and tests it on line 2122 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setSigners (BvbBox.sol, lines 2182-2183, onlyOwner) writes it; the owner's direct call succeeds at the block and another account's is refused. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: mintByWhitelist has no end date, and channel 0 has 984 boxes left (checks `still-runs`, `stock-left`). Only the owner changes the stock (addStock, reduceStock). It last recovered a signature on record on 2022-11-20, recovering 0xffff…6c73; 1 transactions called the address in the 90 days before the block. 2 different addresses were recovered on record (a wrong signature recovers a random one).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): its action names a function that checks the signature, not one that replaces the signer.
- 2026-12-28: re-read: the action named the mint, not the setter; the owner's setSigners replaces the signer by a direct call, so the card is covered and returns to fixed/.
