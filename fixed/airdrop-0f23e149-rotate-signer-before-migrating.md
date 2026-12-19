---
id: airdrop-0f23e149-rotate-signer-before-migrating
format: 2
title: Airdrop signers must be swapped before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the owner can swap that key with setSigner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f23e1494e8c8888087229a007a3fbc7efe1aa98'
  name: Airdrop
  code: verified
  code_url: https://etherscan.io/address/0x0f23e1494e8c8888087229a007a3fbc7efe1aa98#code
  copies: 2
  family: 56630f13f3850fd0a3ebed06b319afd4
  upgradeable: 'no'
  admin: '0x249de01f2dcdf1b679c4efd88524ee93a01a1cdf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer and remove the old one with setSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0f23e1494e8c8888087229a007a3fbc7efe1aa98'
  file: Airdrop.sol
  line: 885
  has: address signer = SigUtils.ecrecover2(_hash, _sig);
  says: claim recovers the signer of the recipient and amount with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: issigner
  source: '0x0f23e1494e8c8888087229a007a3fbc7efe1aa98'
  file: Airdrop.sol
  line: 887
  has: require(isSigner[signer], "signature not valid");
  says: claim requires the recovered address to be an approved signer
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x0f23e1494e8c8888087229a007a3fbc7efe1aa98'
  file: Airdrop.sol
  line: 908
  has: shuffleToken.transfer(_to, claimVal);
  says: claim transfers Shuffle tokens to the recipient
  for:
  - what
- id: setter
  source: '0x0f23e1494e8c8888087229a007a3fbc7efe1aa98'
  file: Airdrop.sol
  lines:
  - 830
  - 833
  has: isSigner[_signer] = _active;
  says: setSigner, owner only, sets or clears a key in the signer list
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyowner
  source: '0x0f23e1494e8c8888087229a007a3fbc7efe1aa98'
  file: Airdrop.sol
  line: 17
  has: require(msg.sender == owner, "only owner");
  says: onlyOwner functions accept only the stored owner as caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x0f23e1494e8c8888087229a007a3fbc7efe1aa98'
  fn: owner()(address)
  is: '0x249de01f2dcdf1b679c4efd88524ee93a01a1cdf'
  says: the stored owner
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x249de01f2dcdf1b679c4efd88524ee93a01a1cdf'
  is: empty
  says: the owner account has no code
  for:
  - action
  - justification
- id: signer-on
  call: '0x0f23e1494e8c8888087229a007a3fbc7efe1aa98'
  fn: isSigner(address)(bool)
  args:
  - '0xbc2e693cf33ebeb063b6d0c39b054783bf64643d'
  is: 'true'
  says: 0xbc2e693cf33ebeb063b6d0c39b054783bf64643d is an approved signer
  for:
  - evidence-2
  - what
- id: token
  call: '0x0f23e1494e8c8888087229a007a3fbc7efe1aa98'
  fn: shuffleToken()(address)
  is: '0x9cb0ed5e015e0c4184e0664b7b23bbc709bc8a87'
  says: the token the airdrop pays
  for:
  - what
- id: balance
  call: '0x9cb0ed5e015e0c4184e0664b7b23bbc709bc8a87'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0f23e1494e8c8888087229a007a3fbc7efe1aa98'
  is: '1007108381563246339414308'
  says: the airdrop's balance of that token
  for:
  - what
- id: claims
  logs: '0x0f23e1494e8c8888087229a007a3fbc7efe1aa98'
  topic: '0x2442e7ccfd30564dcfd95cc7cfdaefdfc6298925b0c609461d5c69ca18ab1812'
  from: 8192406
  to: 8194405
  count: 8
  says: 8 Claimed events in blocks 8,192,406 to 8,194,405
  for:
  - what
- id: signers-set
  logs: '0x0f23e1494e8c8888087229a007a3fbc7efe1aa98'
  topic: '0x5fcbb78b58c04f459e28fba113b7b7248255a48fc71eca69650310daea630451'
  from: 8192406
  to: 8194405
  count: 21
  says: 21 SetSigner events in blocks 8,192,406 to 8,194,405
  for:
  - what
- id: claim-tx
  tx: '0x76597ac8f6c6f2d1d09ff85e71b7355b9fb63f52e7cb1891eff92ab00b9d6a0f'
  to: '0x0f23e1494e8c8888087229a007a3fbc7efe1aa98'
  ok: true
  says: a successful transaction to the airdrop
  for:
  - evidence-2
- id: claim-signer
  logs: '0x0f23e1494e8c8888087229a007a3fbc7efe1aa98'
  topic: '0x2442e7ccfd30564dcfd95cc7cfdaefdfc6298925b0c609461d5c69ca18ab1812'
  from: 8192482
  to: 8192482
  has: bc2e693cf33ebeb063b6d0c39b054783bf64643d
  says: the Claimed event at block 8,192,482 names 0xbc2e693cf33ebeb063b6d0c39b054783bf64643d
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0f23e149, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17) candidate: Shuffle airdrop claim needs one approved ECDSA signer; the owner
    can change signers with setSigner. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "903757db9843b7e2e014561447a980156d8e2e39c727304578b42e08190af3aa"
related: []
---

## What happens

This airdrop pays Shuffle tokens to an address that one approved signer key signed for with ECDSA. A signer whose account takes real code stops counting (an EIP-7702 delegation still works); the owner can swap it. It is open: a signer is approved and tokens remain; claims found are from July 2019.

## Evidence

- [claim](https://etherscan.io/address/0x0f23e1494e8c8888087229a007a3fbc7efe1aa98#code) recovers the signer with ECDSA and requires it to be an approved signer; setSigner (owner only) changes the list.
- A [claim in July 2019](https://etherscan.io/tx/0x76597ac8f6c6f2d1d09ff85e71b7355b9fb63f52e7cb1891eff92ab00b9d6a0f) was signed by a key that is still approved at the block.

## Reviewer notes

### Mechanism

claim (Airdrop.sol, lines 879-915) hashes the recipient and amount, recovers the signer with ecrecover through SigUtils.ecrecover2 (lines 755-780), and requires isSigner[signer] (line 887). It then pays up to 1,500 tokens per recipient from its own Shuffle token balance. One signature from any one approved key is enough: the fewest distinct keys on the path is one. setSigner and setSigners (lines 830-841, onlyOwner) set or clear any key in isSigner with no other condition and no payout, so the owner 0x249de01f2dcdf1b679c4efd88524ee93a01a1cdf, an account without code at the block, can rotate a key today. SetSigner logs show 21 keys approved at block 8,192,409, among them 0xbc2e693cf33ebeb063b6d0c39b054783bf64643d, which is still approved, has no code and has sent no transaction.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for signers with code: claim has none (lines 879-915).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover (line 774), which forwards the available gas.
- Ruled out: the zero address as a signer: isSigner(0x0000000000000000000000000000000000000000) is false at the block, so a failed recovery is refused.
- Ruled out: a closed path: the signer 0xbc2e693cf33ebeb063b6d0c39b054783bf64643d is approved and the contract holds 1,007,108 Shuffle tokens at the block.

### Questions

- When was claim last used? The claims found are 8 in blocks 8,192,406 to 8,194,405 (July 2019); later use was not read.
- Whose are the tokens it holds? They are undistributed airdrop tokens, unpriced; whose is left empty.
- Were signers added or removed after block 8,194,405? Only that window's SetSigner logs were read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
