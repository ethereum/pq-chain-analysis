---
id: physicalclaim-dd4013a6-platform-signer
format: 2
title: Manifold's physical claim accepts redemptions signed by one ECDSA key
status: confirmed
severity: MEDIUM
justification: A forged key redeems items with no burn or price; the signer stays ECDSA, so creators must move to a new contract.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-16
block: 26640000
contract:
  address: "0xdd4013a64ca6b99cf4c976f76d85c1946134496e"
  name: "PhysicalClaim"
  project: manifold
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdd4013a64ca6b99cf4c976f76d85c1946134496e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x7ef0d682280193fb1fb8dc6174f8a0c5bc4f02b0"
value:
  usd: 92
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Move physical claims to a contract that checks a post-quantum signature; updating the signer only stores another ECDSA key.
evidence_level: executed
checks:
- id: recover
  source: "0xdd4013a64ca6b99cf4c976f76d85c1946134496e"
  file: contracts/physicalclaim/PhysicalClaim.sol
  lines: [106, 108]
  has: "address signer = submission.message.recover(submission.signature); if (submission.message != expectedMessage || signer != _signingAddress) revert InvalidSignature();"
  says: the redemption terms are recovered with ECDSA and must be signed by the stored signing address
  for: [what, evidence-1, justification]
- id: terms
  source: "0xdd4013a64ca6b99cf4c976f76d85c1946134496e"
  file: contracts/physicalclaim/PhysicalClaim.sol
  line: 106
  has: "keccak256(abi.encode(submission.instanceId, submission.burnTokens, submission.variation, submission.variationLimit, submission.totalLimit, submission.erc20, submission.price, submission.fundsRecipient, submission.expiration, submission.nonce));"
  says: the signer sets the tokens to burn, the limits, the price and its recipient
  for: [what, notes]
- id: signer-slot
  storage: "0xdd4013a64ca6b99cf4c976f76d85c1946134496e"
  slot: 5
  is: "0x000000000000000000000000572ef7f0425002a458ccc10c402cd51456e072e3"
  says: the stored signing address, which has no getter
  for: [what, evidence-1, notes]
- id: signer-code
  code: "0x572ef7f0425002a458ccc10c402cd51456e072e3"
  is: empty
  says: the signing address is a key with no code
  for: [what, evidence-1]
- id: signer-nonce
  nonce: "0x572ef7f0425002a458ccc10c402cd51456e072e3"
  is: 0
  says: the signing key has sent no transaction; its signatures reach the chain inside redeemers' calls
  for: [notes]
- id: wrong-signer
  call: "0xdd4013a64ca6b99cf4c976f76d85c1946134496e"
  data: "0xd05045b300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000180eec981799679fb7f5ebda1148e9495493e29196217d12519d3e7cba60426fe0f00000000000000000000000000000000000000000000000000000000ce0648f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000006b2225c00000000000000000000000000000000000000000000000000000000000c0ffee00000000000000000000000000000000000000000000000000000000000000415003977b22f9067a8c97117b4b624fcdae1726f9942367c5d0d515588f4c98d73f2873b02f0d6a43638ec26d27fe64d8b9571005d8d189343a7c2913ff5fc2901b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x3cc67c3aaf4fcdf07e28cbb14b844cac52288bdc"
  reverts_with: "0x8baa579f"
  says: a redemption with no burn and price zero, signed by a test key, reverts as an invalid signature
  for: [evidence-2, notes]
- id: forged-redeem
  call: "0xdd4013a64ca6b99cf4c976f76d85c1946134496e"
  data: "0xd05045b300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000180eec981799679fb7f5ebda1148e9495493e29196217d12519d3e7cba60426fe0f00000000000000000000000000000000000000000000000000000000ce0648f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000006b2225c00000000000000000000000000000000000000000000000000000000000c0ffee00000000000000000000000000000000000000000000000000000000000000415003977b22f9067a8c97117b4b624fcdae1726f9942367c5d0d515588f4c98d73f2873b02f0d6a43638ec26d27fe64d8b9571005d8d189343a7c2913ff5fc2901b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x3cc67c3aaf4fcdf07e28cbb14b844cac52288bdc"
  override:
    "0xdd4013a64ca6b99cf4c976f76d85c1946134496e":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000005": "0x000000000000000000000000fcad0b19bb29d4674531d6f115237e16afce377c"
  reverts_with: "0xfc512fde"
  says: with the test key stored as signer the same call passes the signature check and stops only at payment, as it sends no fee
  for: [evidence-2, what, notes]
- id: fee
  source: "0xdd4013a64ca6b99cf4c976f76d85c1946134496e"
  file: contracts/physicalclaim/PhysicalClaim.sol
  lines: [371, 374]
  has: "payableCost += submission.burnTokens.length <= 1 ? BURN_FEE : MULTI_BURN_FEE;"
  says: a redeemer who is not an active member pays Manifold's burn fee on top of the signed price
  for: [what, whose, notes]
- id: fee-amount
  call: "0xdd4013a64ca6b99cf4c976f76d85c1946134496e"
  fn: BURN_FEE()(uint256)
  is: 690000000000000
  says: the burn fee is 0.00069 ETH
  for: [notes]
- id: price-forwarded
  source: "0xdd4013a64ca6b99cf4c976f76d85c1946134496e"
  file: contracts/physicalclaim/PhysicalClaim.sol
  lines: [382, 384]
  has: "_forwardValue(submission.fundsRecipient, submission.price);"
  says: the signed ETH price is sent on to its recipient, so what stays in the contract is fees
  for: [whose, notes]
- id: withdraw
  source: "0xdd4013a64ca6b99cf4c976f76d85c1946134496e"
  file: contracts/physicalclaim/PhysicalClaim.sol
  line: 47
  has: "function withdraw(address payable recipient, uint256 amount) external override adminRequired {"
  says: the admins withdraw what the contract holds
  for: [whose, notes]
- id: no-membership
  call: "0xdd4013a64ca6b99cf4c976f76d85c1946134496e"
  fn: manifoldMembershipContract()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: no membership contract is set, so every redeemer pays the fee and nobody counts as a member
  for: [notes, whose]
- id: hooks-closed
  source: "0xdd4013a64ca6b99cf4c976f76d85c1946134496e"
  file: contracts/physicalclaim/PhysicalClaim.sol
  lines: [347, 350]
  has: "if ((erc20 == address(0) && price != 0) || !_isActiveMember(from)) { revert InvalidInput();"
  says: the token-transfer hooks need an active member, so with no membership contract they revert
  for: [notes]
- id: limits
  source: "0xdd4013a64ca6b99cf4c976f76d85c1946134496e"
  file: contracts/physicalclaim/PhysicalClaim.sol
  lines: [115, 116]
  has: "if (submission.totalLimit > 0 && _totalCount[submission.instanceId] >= submission.totalLimit) return false;"
  says: the limits come from the signed terms and compare with counts shared by every redemption of the instance
  for: [what, notes]
- id: counts
  source: "0xdd4013a64ca6b99cf4c976f76d85c1946134496e"
  file: contracts/physicalclaim/PhysicalClaim.sol
  lines: [366, 368]
  has: "_totalCount[submission.instanceId]++;"
  says: every redemption raises the instance's counts
  for: [what, notes]
- id: update-signer
  source: "0xdd4013a64ca6b99cf4c976f76d85c1946134496e"
  file: contracts/physicalclaim/PhysicalClaim.sol
  lines: [61, 62]
  has: "function updateSigner(address signingAddress) external override adminRequired { _signingAddress = signingAddress;"
  says: the admins can only store another signing address, still checked with ECDSA
  for: [justification, action, notes]
- id: owner
  call: "0xdd4013a64ca6b99cf4c976f76d85c1946134496e"
  fn: owner()(address)
  is: "0x7ef0d682280193fb1fb8dc6174f8a0c5bc4f02b0"
  says: the owner at the block
  for: [notes]
- id: owner-threshold
  call: "0x7ef0d682280193fb1fb8dc6174f8a0c5bc4f02b0"
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs two signatures
  for: [notes]
- id: no-proxy
  storage: "0xdd4013a64ca6b99cf4c976f76d85c1946134496e"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [justification, action]
- id: no-upgrade
  selector: "0xdd4013a64ca6b99cf4c976f76d85c1946134496e"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for: [justification, action]
- id: real-redeem
  tx: "0x2ef1c996385cb27f5870e7efcaf822bed9e86f33a21bfdd570d8c8d56a6d99f6"
  to: "0xdd4013a64ca6b99cf4c976f76d85c1946134496e"
  ok: true
  says: a redemption at block 26,400,627 carrying a signature by the signing key succeeded
  for: [notes]
- id: recent-redeems
  logs: "0xdd4013a64ca6b99cf4c976f76d85c1946134496e"
  topic: "0x736c5f07779933ea906c6bcf1fd124c86ed19c453397d86230cd7bddbe239d0c"
  from: 26400001
  to: 26410000
  count: 2
  says: two redemptions in blocks 26,400,001 to 26,410,000
  for: [notes]
- id: manifold-addresses
  ref: "https://github.com/manifoldxyz/manifold-contract-addresses/blob/71953ee726dca6ad2845fce49e8b3161b6dabf60/README.md"
  says: Manifold's address list names this address as Physical Claim V1 on mainnet
  for: [project]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redemption terms recovered with ECDSA to the stored signing address; 188 redemptions by 169 redeemers on 21 instances; no proxy or upgrade, signer only replaced by the owner Safe (threshold 2); 0.066 ETH fees held, whose operator; fulfilment off chain."
  claims: "a0ba153ecae4440954cbf63bfe49021378df29fbc6dd62ad2ee1dc40af3a027c"
related: [physicalclaim-dd4013a6-rotate-signer-before-migrating]
---

## What happens

Manifold's physical claim records a redemption of a creator's physical item when one Manifold key has signed its terms, checked with ECDSA: price, limits and tokens to burn. A quantum attacker with it signs its own terms, redeems with nothing burned for only the fee, and fills the limits.

## Evidence

- [_validateSubmission](https://etherscan.io/address/0xdd4013a64ca6b99cf4c976f76d85c1946134496e#code) recovers the terms with ECDSA and reverts unless they come from the stored signing address, a key with no code.
- At block 26,640,000 a [redemption](https://etherscan.io/address/0xdd4013a64ca6b99cf4c976f76d85c1946134496e) with no burn and no price, signed by a test key, reverts; with that key stored as signer it passes the signature check and asks only the fee.

## Reviewer notes

### Mechanism

burnRedeem (lines 75 and 85) and the token-transfer hooks call _validateSubmission: the expiry, then the hash of the instance, burn tokens, variation, limits, currency, price, recipient, expiry and nonce must match the message and recover with ECDSA to _signingAddress (lines 106-108); a nonce is used once per instance. The limits come from the signed terms and compare with counts every redemption raises (lines 115-116, 366-368), so forged redemptions also leave genuine redeemers sold out. _redeem forwards the signed price to its recipient and keeps the burn fee from non-members (lines 371-384); no membership contract is set, so every redeemer pays it and the hooks revert (lines 347-350). The path is live through burnRedeem. updateSigner (line 61) only stores another ECDSA key, and the contract has no proxy or upgrade function: the fix is a new deployment creators move to (MEDIUM, step 3). value.usd is the fees held, withdrawn by the admins (line 47): operator.

### Checks

- eth_getCode at block 26,640,000: 12,383 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,640,000: 0x7ef0d682280193fb1fb8dc6174f8a0c5bc4f02b0
- Sourcify/Blockscout/Routescan for 0xdd4013a64ca6b99cf4c976f76d85c1946134496e: verified, name PhysicalClaim
- value at block 26,640,000: 0.07 ETH + 0 priced tokens = $92
- Signing address: storage slot 5 (no getter). The signature in the redemption at block 26,400,627 recovers to it.
- Test calls at the block from the redeemer of that transaction, sending no ETH: a submission for its instance with no burn tokens, no limits and price zero, signed by a test key, reverts with InvalidSignature; with slot 5 overridden to that key it reverts with InvalidPaymentAmount, the fee check after the signature.
- In use: 21 claim instances, 188 redemptions by 169 distinct redeemers, from block 20,279,112 to block 26,400,627 (explorer's log index of Redeem).
- What Manifold's fulfilment does with a Redeem event is off chain and not read; the finding rests on the contract's own record: every redemption raises the instance's counts (counts) and can fill the limits (limits).

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26640000.
- 2026-12-17: judgment written for #3246.
- 2026-12-17: confirmed for #3273 (DeepSeek): 21 instances and 188 redemptions; fulfilment off chain, not read.
