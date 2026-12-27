---
id: ccxinvest-0ea84468-rotate-signer-before-migrating
format: 2
title: CCX withdrawals stop if the signing key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing key's account moves to real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ea84468c06ed00a29af5615d2f44fe5ce950ec6'
  name: CCXInvest
  code: verified
  code_url: https://etherscan.io/address/0x0ea84468c06ed00a29af5615d2f44fe5ce950ec6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaa9058fa1fdb90cc5cef4754ee6685a2dd20ba03'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signing key with setSignController before the signer's account moves to real code.
evidence_level: source
checks:
- id: withdraw
  source: '0x0ea84468c06ed00a29af5615d2f44fe5ce950ec6'
  file: contracts/CCXInvest.sol
  line: 109
  has: verifySign(uniqueId, userId, msg.sender, ccxAmount, sign);
  says: withdraw checks the signature for the caller and amount
  for:
  - what
- id: transfer
  source: '0x0ea84468c06ed00a29af5615d2f44fe5ce950ec6'
  file: contracts/CCXInvest.sol
  line: 116
  has: require(ccx.transfer(msg.sender, ccxAmount), "CCX transfer failed");
  says: after the check, withdraw sends the CCX token to the caller
  for:
  - what
- id: ecdsa
  source: '0x0ea84468c06ed00a29af5615d2f44fe5ce950ec6'
  file: contracts/CCXInvest.sol
  lines:
  - 167
  - 181
  has: signController ==
  says: the ecrecover result must equal the stored signController; there is no other branch
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0ea84468c06ed00a29af5615d2f44fe5ce950ec6'
  file: contracts/CCXInvest.sol
  lines:
  - 188
  - 197
  has: function setSignController(address _signController) external onlyOwner {
  says: the owner can replace the signing key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sweep
  source: '0x0ea84468c06ed00a29af5615d2f44fe5ce950ec6'
  file: contracts/CCXInvest.sol
  lines:
  - 126
  - 136
  has: function withdrawTokens(address token, uint256 amount) external onlyOwner {
  says: the owner can send any token the contract holds to itself without a signature
  for:
  - evidence-2
- id: owner
  call: '0x0ea84468c06ed00a29af5615d2f44fe5ce950ec6'
  fn: owner()(address)
  is: '0xaa9058fa1fdb90cc5cef4754ee6685a2dd20ba03'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  nonce: '0xaa9058fa1fdb90cc5cef4754ee6685a2dd20ba03'
  is: 91
  says: the owner account has sent 91 transactions, so it is live
  for:
  - justification
  - what
- id: signer
  call: '0x0ea84468c06ed00a29af5615d2f44fe5ce950ec6'
  fn: signController()(address)
  is: '0x1b6d4b0c899ab3df6dd84137dd27c8b6a620e8d9'
  says: the stored signing key at the block
  for:
  - notes
- id: signercode
  code: '0x1b6d4b0c899ab3df6dd84137dd27c8b6a620e8d9'
  is: empty
  says: the signing key's account has no code today, so it signs
  for:
  - notes
- id: token
  call: '0x0ea84468c06ed00a29af5615d2f44fe5ce950ec6'
  fn: ccxToken()(address)
  is: '0xfa20f3acdc556ab172405e8814b0d4c4f8ae1627'
  says: the token withdraw pays out
  for:
  - notes
- id: bal
  call: '0xfa20f3acdc556ab172405e8814b0d4c4f8ae1627'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0ea84468c06ed00a29af5615d2f44fe5ce950ec6'
  is: '33979675000000000009000'
  says: the contract holds 33,979.675 CCX (18 decimals)
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0ea84468, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: withdrawals need the stored key''s signature, and the owner can replace it by
    a direct call'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw needs the stored key's signature; the live owner replaces the key and can withdraw by a direct call: PQ-17, INFORMATIONAL."
  claims: "cb96e6ad26a0fa069df61ca95691edb6d3e81a5a69be1031e065e78b6bb31f8a"
related: []
---

## What happens

This contract pays CCX tokens to a user who presents a withdrawal signed by one stored signing key, checked with ECDSA. If that key's account moves to real code, withdrawals stop until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x0ea84468c06ed00a29af5615d2f44fe5ce950ec6#code) compares the ecrecover result with the stored signController, which the owner can replace.
- The contract holds about 33,980 CCX; its [owner](https://etherscan.io/address/0xaa9058fa1fdb90cc5cef4754ee6685a2dd20ba03) can also withdraw any token directly.

## Reviewer notes

### Mechanism

withdraw (lines 100-119) calls verifySign with msg.sender, then transfers ccxAmount of ccxToken to the caller. verifySign (lines 146-182) hashes uniqueId, userId, user, amount, nonce, time and the contract address, marks the hash used, and requires that ecrecover of the personal-sign digest equals the stored signController. No ERC-1271 or code-size branch exists. setSignController (lines 188-197, onlyOwner) replaces the key with any non-zero address. withdrawTokens (lines 126-136, onlyOwner) sends any token to the owner without a signature. At block 26,438,999: owner 0xaa90...ba03 is an account without code with nonce 91; signController 0x1b6d...e8d9 has no code and nonce 0 (never sent a transaction, presumed live); ccxToken 0xfa20...1627 (symbol CCX, 18 decimals) balance of this contract is 33,979.675 CCX; no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verifySign has none (lines 167-181).
- Ruled out: a fixed gas amount for the recovery: ecrecover is the Solidity builtin, which forwards all gas.
- Ruled out: a voucher another party relies on (signature-rechecked): the owner can already move every token out with withdrawTokens without the signer migrating, so migrating the signer adds nothing to what a voucher holder already trusts.
- Ruled out: a proxy or copies: the code has no delegatecall and the dossier lists no copies or dependents.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
