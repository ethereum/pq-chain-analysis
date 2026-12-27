---
id: contract-0926338c-rotate-signer-before-migrating
format: 2
title: Paymaster's next signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0926338cedeeb18eab6ee28235f74cbf643e59e5'
  code: bytecode
  code_url: https://etherscan.io/address/0x0926338cedeeb18eab6ee28235f74cbf643e59e5#code
  copies: 2
  family: 5225f4613ce2f78a6f046a4695e60890
  upgradeable: 'no'
  admin: '0xf6e22abb52013aab032c496e5edd313d1b533323'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the verifying signer with changeVerifyingSigner before that key's account takes real code; a 7702
  delegation keeps working.
evidence_level: bytecode
checks:
- id: paymaster
  selector: '0x0926338cedeeb18eab6ee28235f74cbf643e59e5'
  fn: validatePaymasterUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the code has the ERC-4337 paymaster validation function
  for:
  - what
- id: recover
  bytecode: '0x0926338cedeeb18eab6ee28235f74cbf643e59e5'
  has: 82805260015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x0926338cedeeb18eab6ee28235f74cbf643e59e5'
  has: 80600254169116036118ce
  says: the recovered address is compared with the signer in storage slot 2
  for:
  - evidence-1
  - justification
  - what
- id: setter
  bytecode: '0x0926338cedeeb18eab6ee28235f74cbf643e59e5'
  has: 6108c6611299565b6108ce611648565b16801561093d
  says: changeVerifyingSigner runs the owner check and refuses the zero address before writing the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-only
  call: '0x0926338cedeeb18eab6ee28235f74cbf643e59e5'
  fn: changeVerifyingSigner(address)()
  args:
  - '0xd14929833f115b7b7ed0dc437159459e65c3f00c'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7'
  says: an account other than the owner cannot replace the signer
  for:
  - evidence-1
  - justification
  - what
- id: owner-call
  call: '0x0926338cedeeb18eab6ee28235f74cbf643e59e5'
  fn: changeVerifyingSigner(address)()
  args:
  - '0xd14929833f115b7b7ed0dc437159459e65c3f00c'
  from: '0xf6e22abb52013aab032c496e5edd313d1b533323'
  is: ''
  says: the owner's call to replace the signer succeeds at the block
  for:
  - action
  - justification
- id: owner
  call: '0x0926338cedeeb18eab6ee28235f74cbf643e59e5'
  fn: owner()(address)
  is: '0xf6e22abb52013aab032c496e5edd313d1b533323'
  says: the owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0xf6e22abb52013aab032c496e5edd313d1b533323'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: owner-live
  nonce: '0xf6e22abb52013aab032c496e5edd313d1b533323'
  is: 34
  says: the owner has sent 34 transactions
  for:
  - notes
- id: signer-self
  call: '0x0926338cedeeb18eab6ee28235f74cbf643e59e5'
  fn: verifyingSigner()(address)
  is: '0x0926338cedeeb18eab6ee28235f74cbf643e59e5'
  says: the stored signer is the paymaster's own address
  for:
  - evidence-2
  - what
- id: signer-before
  call: '0x0926338cedeeb18eab6ee28235f74cbf643e59e5'
  fn: verifyingSigner()(address)
  is: '0xd14929833f115b7b7ed0dc437159459e65c3f00c'
  at: 24683703
  says: earlier the signer was an ordinary key
  for:
  - notes
- id: deposit
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0926338cedeeb18eab6ee28235f74cbf643e59e5'
  is: 0
  says: the paymaster has no deposit at its entry point
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x0926338cedeeb18eab6ee28235f74cbf643e59e5'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: validate-sel
  bytecode: '0x0926338cedeeb18eab6ee28235f74cbf643e59e5'
  has: '52b7512c'
  says: the runtime code has the validatePaymasterUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: setter-ok
  call: "0x0926338cedeeb18eab6ee28235f74cbf643e59e5"
  data: "0xa0ad70d3000000000000000000000000abababababababababababababababababababab"
  from: "0xf6e22abb52013aab032c496e5edd313d1b533323"
  is: "0x"
  says: the owner replaces the signer by a direct call (changeVerifyingSigner), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0x0926338cedeeb18eab6ee28235f74cbf643e59e5"
  data: "0xa0ad70d3000000000000000000000000abababababababababababababababababababab"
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
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0926338c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0x0926338c is an unverified ERC-4337 token paymaster that accepts an
    ECDSA signature only from the signer in slot 2, with no ERC-1271 path and all gas forwarded; the live code-less
    owner (nonce 34) can replace it with changeVerifyingSigner: PQ-17 migration notice, INFORMATIONAL. It is dormant
    at the block (the signer is the paymaster''s own address and its entry-point deposit is 0), but the owner can
    reopen it, so the path is not closed for good. Bytecode evidence only, so it stays a candidate; whose is empty.
    The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 13 checks pass at the block: ecrecover compared with slot-2 signer, owner-only changeVerifyingSigner callable by the live codeless owner, signer is self, deposit zero."
  claims: "cec9eed381b6995741e5735dca5d305c803170902746619876635d46cf7e295d"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the stored signer is the paymaster's own address and its code as deployed never writes the vouch, so the recovery still returns nothing; unfixed no-vouch holds."
  claims: "bd4dea06fdd58b251ed2cdcf437a990b8ecb0ad9cc20f306a84b56fb091a65cb"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "3c3661279b7685d451f839046fe267b0f390624d0fb06a781028123ba000280d"
related: []
---

## What happens

This ERC-4337 paymaster sponsors an operation only with an ECDSA signature from one stored signer. It is dormant: the signer is its own address, which cannot sign, and its entry point deposit is zero. The owner can set a new signer by a direct call at any time.

## Evidence

- The [code](https://etherscan.io/address/0x0926338cedeeb18eab6ee28235f74cbf643e59e5#code) recovers the signature and compares it with the stored signer; changeVerifyingSigner, owner only, replaces it.
- [verifyingSigner()](https://etherscan.io/address/0x0926338cedeeb18eab6ee28235f74cbf643e59e5#readContract) returns the paymaster's own address, and its entry point deposit is zero.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (0x52b7512c) is gated by a stored entry point allow-list (slot 3, error 'Sender not EntryPoint'). It parses paymasterAndData (validity window, token, rate, a 64- or 65-byte signature), hashes it with the user operation, chain id and address(this), applies the eth_sign prefix and calls the ecrecover precompile with all remaining gas (PUSH1 1 GAS STATICCALL). The recovered address is compared with storage slot 2 (verifyingSigner); a mismatch returns validation data with the failure bit set. changeVerifyingSigner(address) (0xa0ad70d3) checks owner (slot 0, OwnableUnauthorizedAccount 0x118cdaa7), refuses zero and writes slot 2. At block 26,438,999 slot 2 holds the paymaster's own address, so no signature can match; at block 24,683,703 the signer was 0xd149...f00c, which the study's table shows recovered 6,704 times up to that block. The owner 0xf6e2...3323 is an account without code with nonce 34, so it can set a new signer and restart sponsorship after a deposit.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 path for a signer with code: the selector 0x1626ba7e does not occur in the code.
- Ruled out: A fixed gas amount for the recovery: the precompile call forwards all gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: Closed for good: the owner is a live account without code and changeVerifyingSigner accepts its call at the block, so the signed path can reopen.
- Ruled out: The row's other copy is not examined here; this card is this address's own state.
- Covered: the owner 0xf6e2…3323 replaces the signer by changeVerifyingSigner, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.
