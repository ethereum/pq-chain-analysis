---
id: tokenpaymaster-2baff11b-rotate-signer-before-migrating
format: 2
title: 'TokenPaymaster: no signer is set; replace a later one before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing can break while no signer is set; one set later can be replaced before its account moves
  to real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2baff11b8a235150bfae2af8d944816efbcdd1d4'
  name: TokenPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x2baff11b8a235150bfae2af8d944816efbcdd1d4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8ede5103b180b1c07bec48da17d4e0c0d12d58f5'
value:
  usd: 10
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If a signer is set again, replace it with setPriceOracle before its account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2baff11b8a235150bfae2af8d944816efbcdd1d4'
  file: contracts/paymaster/TokenPaymaster.sol
  line: 159
  has: .recover(userOp.paymasterAndData[104:]);
  says: validatePaymasterUserOp recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2baff11b8a235150bfae2af8d944816efbcdd1d4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2baff11b8a235150bfae2af8d944816efbcdd1d4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2baff11b8a235150bfae2af8d944816efbcdd1d4'
  file: contracts/paymaster/TokenPaymaster.sol
  line: 74
  has: function setPriceOracle
  says: setPriceOracle changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2baff11b8a235150bfae2af8d944816efbcdd1d4'
  fn: priceOracle()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: withdraw-owner
  source: '0x2baff11b8a235150bfae2af8d944816efbcdd1d4'
  file: contracts/paymaster/TokenPaymaster.sol
  lines:
  - 83
  - 87
  has: ') external onlyOwner {'
  says: the tokens it holds leave only by the owner's withdrawERC20
  for:
  - whose
- id: setter-ok
  call: "0x2baff11b8a235150bfae2af8d944816efbcdd1d4"
  data: "0xf5cba98c000000000000000000000000abababababababababababababababababababab"
  from: "0x8ede5103b180b1c07bec48da17d4e0c0d12d58f5"
  is: "0x"
  says: the owner replaces the signer by a direct call (setVerifyingSigner), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0x2baff11b8a235150bfae2af8d944816efbcdd1d4"
  data: "0xf5cba98c000000000000000000000000abababababababababababababababababababab"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call the contract reads the new signer"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "56da5a3a0ebf6ef5832e42f120f37891d12630b302674d206b85860718c20281"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the USDT it holds leaves only by the owner's withdrawERC20, so whose is operator; the recovery runs before any code of the signer, so unfixed no-vouch holds"
  claims: "2dbe534f91e4acab0a7e7dc2215a601ccaaee58aacd583713187d3f728a2ba54"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "7a58ef2a9debdea95efe122628191b0c2c2990a56567bd81b277b42e049aea1c"
related: []
---

## What happens

TokenPaymaster accepts only the signer it keeps in storage; no signer is set at the block, and setPriceOracle sets one. A signer set later is refused once its account takes real code: the recovery runs before any code of the signer. An EIP-7702 delegation keeps working.

## Evidence

- [validatePaymasterUserOp](https://etherscan.io/address/0x2baff11b8a235150bfae2af8d944816efbcdd1d4#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setPriceOracle](https://etherscan.io/address/0x2baff11b8a235150bfae2af8d944816efbcdd1d4#code) sets the signer; only the owner can call it.
- No signer is set at the block: [priceOracle()](https://etherscan.io/address/0x2baff11b8a235150bfae2af8d944816efbcdd1d4#readContract) returns the zero address.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (contracts/paymaster/TokenPaymaster.sol, line 147) recovers a signer on line 159 and tests it on line 159 against the signer it keeps in storage (priceOracle() returns 0x0000000000000000000000000000000000000000). Neither isValidSignature selector is in the code, so that account is never asked. setPriceOracle (contracts/paymaster/TokenPaymaster.sol, line 74) writes it. No signer is set at the block. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). It last recovered a signature on record on 2025-10-18, recovering 0x90e5…fc0e; 0 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.
- Covered: the owner 0x8ede…58f5 replaces the signer by setVerifyingSigner, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.
