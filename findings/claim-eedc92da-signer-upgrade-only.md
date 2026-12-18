---
id: claim-eedc92da-signer-upgrade-only
format: 2
title: Token claims stop if the claim signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the proxy admin's owner can upgrade first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeedc92da5417241b2a518d9e1756b7f1cb6b7e15'
  name: Claim
  code: verified
  code_url: https://etherscan.io/address/0x9b0a2866f05cc131a0efc3c291d8eea82c21e874#code
  proxy_of: '0x9b0a2866f05cc131a0efc3c291d8eea82c21e874'
  copies: 1
  upgradeable: 'yes'
  admin: '0x06d625bff9446c0e3d8c62a9e943d7f436f16a5a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Upgrade the contract to code that can replace its signer before signer 0xeecc…0617 moves its account to
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x9b0a2866f05cc131a0efc3c291d8eea82c21e874'
  file: contracts/Claim.sol
  lines:
  - 117
  - 122
  has: address recovered = ecrecover(msgHash, v[i], r[i], s[i]);
  says: each signature is recovered with ecrecover and the recovered address must be a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0x9b0a2866f05cc131a0efc3c291d8eea82c21e874'
  file: contracts/Claim.sol
  lines:
  - 80
  - 82
  has: r.length == requiredSigners
  says: singleSendToken needs exactly requiredSigners signatures
  for:
  - evidence-1
  - what
- id: init-eq
  source: '0x9b0a2866f05cc131a0efc3c291d8eea82c21e874'
  file: contracts/Claim.sol
  lines:
  - 39
  - 41
  has: _requiredSigners == _signers.length
  says: initialize sets requiredSigners equal to the number of signers
  for:
  - what
- id: add
  source: '0x9b0a2866f05cc131a0efc3c291d8eea82c21e874'
  file: contracts/Claim.sol
  lines:
  - 59
  - 68
  has: requiredSigners++;
  says: addNewSigner adds a signer and raises the signatures required by one
  for:
  - action
  - evidence-1
  - what
- id: required
  call: '0xeedc92da5417241b2a518d9e1756b7f1cb6b7e15'
  fn: requiredSigners()(uint256)
  is: '1'
  says: one signature is required at the block, so one signer exists
  for:
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xeedc92da5417241b2a518d9e1756b7f1cb6b7e15'
  fn: isSigner(address)(bool)
  args:
  - '0xeecc0ff5ba8840fe0751cb528f78ce14b53a0617'
  is: 'true'
  says: 0xeecc…0617 is a stored signer
  for:
  - action
  - evidence-2
  - what
- id: signer-code
  code: '0xeecc0ff5ba8840fe0751cb528f78ce14b53a0617'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: tx
  tx: '0x736e53842d3743cad035f0d31f1cf7d03582f01437de259dcdf7da9087f2f6a0'
  to: '0xeedc92da5417241b2a518d9e1756b7f1cb6b7e15'
  ok: true
  says: a singleSendToken payout to this contract succeeded
  for:
  - evidence-2
  - what
- id: recover
  call: '0x0000000000000000000000000000000000000001'
  data: '0x26215db86263c15daeb006acdafe9a039adf7b23e547a4b748d336b6702475f1000000000000000000000000000000000000000000000000000000000000001cd8d7cebeb29fd6d1f03ffb7f91a3565dc0852d6d4998b8fab54b80a1c91796d307dd09ca8444919425428101b21d15c34ea4a5d28d4a36110f23f069cef644d4'
  is: '0x000000000000000000000000eecc0ff5ba8840fe0751cb528f78ce14b53a0617'
  says: the signature of that payout recovers to 0xeecc…0617
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x9b0a2866f05cc131a0efc3c291d8eea82c21e874'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: pa-owner
  call: '0x06d625bff9446c0e3d8c62a9e943d7f436f16a5a'
  fn: owner()(address)
  is: '0xDae9AAfE3b4BA01fF5E94573608380E29e8695FA'
  says: the proxy admin is owned by 0xdae9…95fa
  for:
  - action
  - justification
  - what
- id: upgrade-ok
  call: '0x06d625bff9446c0e3d8c62a9e943d7f436f16a5a'
  data: '0x9623609d000000000000000000000000eedc92da5417241b2a518d9e1756b7f1cb6b7e150000000000000000000000009b0a2866f05cc131a0efc3c291d8eea82c21e87400000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xdae9aafe3b4ba01ff5e94573608380e29e8695fa'
  is: 0x
  says: upgradeAndCall of this proxy from the admin's owner succeeds
  for:
  - action
  - justification
  - what
- id: owner-nonce
  nonce: '0xdae9aafe3b4ba01ff5e94573608380e29e8695fa'
  is: 24
  says: the admin's owner has sent 24 transactions
  for:
  - notes
- id: bal-tubes
  call: '0xfcc24ec0cce31306a9541bfbfe45ff8a0f34f36e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeedc92da5417241b2a518d9e1756b7f1cb6b7e15'
  is: '83377271000000000000000'
  says: the contract holds 83,377.271 TUBES (18 decimals)
  for:
  - evidence-3
  - what
- id: bal-bg18
  call: '0x2d6aa21721ace1a235b847ca3f58a6c5b1b144e4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeedc92da5417241b2a518d9e1756b7f1cb6b7e15'
  is: '40952250000000000000000'
  says: the contract holds 40,952.25 BG18 (18 decimals)
  for:
  - evidence-3
  - what
- id: bal-tube2
  call: '0xda86006036540822e0cd2861dbd2fd7ff9caa0e8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeedc92da5417241b2a518d9e1756b7f1cb6b7e15'
  is: '30000000000000000000000'
  says: the contract holds 30,000 TUBE2 (18 decimals)
  for:
  - evidence-3
  - what
- id: bal-tubes-then
  call: '0xfcc24ec0cce31306a9541bfbfe45ff8a0f34f36e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeedc92da5417241b2a518d9e1756b7f1cb6b7e15'
  is: '83377271000000000000000'
  at: 22663653
  says: right after the 2025-06-09 payout the contract held the same TUBES balance as at the block
  for:
  - what
- id: bal-bg18-then
  call: '0x2d6aa21721ace1a235b847ca3f58a6c5b1b144e4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeedc92da5417241b2a518d9e1756b7f1cb6b7e15'
  is: '40952250000000000000000'
  at: 22663653
  says: right after the 2025-06-09 payout the contract held the same BG18 balance as at the block
  for:
  - what
- id: bal-tube2-then
  call: '0xda86006036540822e0cd2861dbd2fd7ff9caa0e8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeedc92da5417241b2a518d9e1756b7f1cb6b7e15'
  is: '30000000000000000000000'
  at: 22663653
  says: right after the 2025-06-09 payout the contract held the same TUBE2 balance as at the block
  for:
  - what
- id: bal-tubes-before
  call: '0xfcc24ec0cce31306a9541bfbfe45ff8a0f34f36e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeedc92da5417241b2a518d9e1756b7f1cb6b7e15'
  is: '84034764900000000000000'
  at: 22663652
  says: before the 2025-06-09 payout the contract held 657.4939 TUBES more, so that payout moved TUBES
  for:
  - what
- id: signer-nonce-then
  nonce: '0xeecc0ff5ba8840fe0751cb528f78ce14b53a0617'
  is: 125
  at: 22663653
  says: the signer had sent 125 transactions after the 2025-06-09 payout
  for:
  - notes
- id: signer-nonce
  nonce: '0xeecc0ff5ba8840fe0751cb528f78ce14b53a0617'
  is: 127
  says: the signer has sent 2 more transactions since then
  for:
  - notes
- id: owner-nonce-then
  nonce: '0xdae9aafe3b4ba01ff5e94573608380e29e8695fa'
  is: 24
  at: 22663653
  says: the owner's transaction count is the same 24 as at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-eedc92da, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17, issue signer-upgrade-only: this Claim proxy pays out on a plain ecrecover
    signature from its one signer 0xeecc0ff5; addNewSigner only raises the count and nothing removes a signer, so
    only a ProxyAdmin upgrade can replace the key. Dormant at the block.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claim.sol:117-122 recovers with plain ecrecover against one stored signer (requiredSigners 1, isSigner true); addNewSigner:67 only raises the count; ProxyAdmin owner's upgradeAndCall succeeds."
  claims: "b2a6dfdbc2e84192f51da6aaf3e6d3f916393a0c0f9615788e0acd5b0d12ef97"
related: []
---

## What happens

This claim contract pays out when its one signer, 0xeecc…0617, signs with ECDSA; its TUBES, BG18 and TUBE2 balances have not moved since June 2025. If that signer's account takes real code, payouts stop; adding a signer raises the count needed, so only the proxy admin owner's upgrade replaces it.

## Evidence

- [singleSendToken](https://etherscan.io/address/0x9b0a2866f05cc131a0efc3c291d8eea82c21e874#code) recovers each signature with ecrecover; addNewSigner adds one to the signatures required.
- [A payout of 2025-06-09](https://etherscan.io/tx/0x736e53842d3743cad035f0d31f1cf7d03582f01437de259dcdf7da9087f2f6a0) carries a signature by 0xeecc…0617, the contract's one signer.
- [The contract](https://etherscan.io/address/0xeedc92da5417241b2a518d9e1756b7f1cb6b7e15) holds 83,377 TUBES, 40,952 BG18 and 30,000 TUBE2 tokens.

## Reviewer notes

### Mechanism

The proxy runs Claim. singleSendToken (lines 71-130) is callable by the owner or a CALLER_ROLE holder; it requires exactly requiredSigners signatures (line 80), hashes 0x19 0x00, the contract, uniqueId, token, recipient and amount, recovers each signature with plain ecrecover (line 118) and requires each recovered address to be a stored signer in ascending order (lines 119-122), then transfers the token. initialize requires requiredSigners to equal the number of signers given (line 40), and addNewSigner (lines 59-68) adds a signer and raises requiredSigners by one; no function removes a signer or lowers the count. requiredSigners is 1 at the block, so exactly one signer exists, and every transfer needs its signature. Recovering the signature of transaction 0x736e…f6a0 (uniqueId 613111, TUBES, recipient 0x19f2…1461, 657.4939 tokens) on the precompile gives 0xeecc…0617, which isSigner confirms; it is also the CALLER_ROLE holder that sent that transaction, and it has no code at the block. If it takes real code, ecrecover no longer returns it and no transfer passes; the owner can only add a signer whose signature is then needed as well. The ProxyAdmin 0x06d6…6a5a (OZ 5.0.0) is owned by 0xdae9…95fa, whose upgradeAndCall to this proxy succeeds in a call, so an upgrade can replace the signer logic.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation holds no isValidSignature selector and line 118 uses plain ecrecover.
- Ruled out: a direct path: the owner and the caller can call singleSendToken, but it still requires the signer's signature; the implementation has no other function that transfers tokens (lines 11-135).
- Ruled out: rotation by addNewSigner: it raises requiredSigners with each signer added (line 67), so the old signer's signature is still needed.
- Ruled out: a rated issue: the recovery forwards all gas (Solidity ecrecover), so nothing breaks unless the signer migrates.
- Ruled out: use: Blockscout lists the last call before the block on 2025-06-09 and one more on 2026-12-14, after the block; not cited on the card.
- Ruled out: the sibling proxy 0xd926fd0e runs the same implementation with its own state and is its own row.
- Ruled out: dormancy: the TUBES, BG18 and TUBE2 balances are the same at block 22,663,653 (the 2025-06-09 payout) and at the block; the owner's nonce stayed 24; the signer sent two transactions after that payout (Blockscout lists them as plain ETH transfers).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
