---
id: node-fa858ea4-rotate-signer-before-migrating
format: 2
title: Referral claims stop if the claim signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the claim signer moves to real code; the admin can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa858ea4d6b9192c056a593765f22f6b9b36246f'
  name: Node
  code: verified
  code_url: https://etherscan.io/address/0xfa858ea4d6b9192c056a593765f22f6b9b36246f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new claim signer with setSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfa858ea4d6b9192c056a593765f22f6b9b36246f'
  file: contracts/node/Node.sol
  line: 308
  has: address recoveredSigner = hash.recover(v, r, s);
  says: claimRefCode recovers the signer of the claim with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xfa858ea4d6b9192c056a593765f22f6b9b36246f'
  file: contracts/node/Node.sol
  line: 310
  has: require(recoveredSigner == _signer, InvalidSignerError());
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xfa858ea4d6b9192c056a593765f22f6b9b36246f'
  file: contracts/node/Node.sol
  lines:
  - 326
  - 331
  has: IERC20(token).safeTransfer(receiver_, balance);
  says: a valid claim pays the referral code's accrued balance to the caller
  for:
  - what
- id: setsigner
  source: '0xfa858ea4d6b9192c056a593765f22f6b9b36246f'
  file: contracts/node/Node.sol
  lines:
  - 230
  - 234
  has: function setSigner(address signer_) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the default admin can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0xfa858ea4d6b9192c056a593765f22f6b9b36246f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf1ae63c3fc66a825e13384b0889b4b9bb8a4449b'
  is: true
  says: the deployer holds the default admin role at the block
  for:
  - action
  - evidence-2
  - justification
- id: admin-eoa
  code: '0xf1ae63c3fc66a825e13384b0889b4b9bb8a4449b'
  is: empty
  says: the admin is an account with no code
  for:
  - evidence-2
- id: admin-nonce
  nonce: '0xf1ae63c3fc66a825e13384b0889b4b9bb8a4449b'
  is: 203
  says: the admin account has sent 203 transactions
  for:
  - notes
- id: signer-slot
  storage: '0xfa858ea4d6b9192c056a593765f22f6b9b36246f'
  slot: 14
  is: '0x0000000000000000000000012a3b1ef5b0175908f39f348321fd9a0c89a48ff0'
  says: the stored signer is 0x2a3b…8ff0 (the global cell state, opened, is packed in the byte above)
  for:
  - what
- id: signer-eoa
  code: '0x2a3b1ef5b0175908f39f348321fd9a0c89a48ff0'
  is: empty
  says: the signer is an account with no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x2a3b1ef5b0175908f39f348321fd9a0c89a48ff0'
  is: 222
  says: the signer account has sent 222 transactions
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfa858ea4d6b9192c056a593765f22f6b9b36246f'
  is: 1500000
  says: the contract holds 1.5 USDC
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfa858ea4d6b9192c056a593765f22f6b9b36246f'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fa858ea4, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17), candidate: claimRefCode pays referral rewards only on
    an ECDSA signature from the stored signer (slot 14, no code); the live default admin replaces it with setSigner.
    whose stays open (1.5 USDC). Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; one stored ECDSA signer that a live owner or admin can replace: a PQ-17 notice at INFORMATIONAL."
  claims: "045bfe088163851aab55e980d6b40fb7fe990811172b2400994d638725d36f5e"
related: []
---

## What happens

This Node contract pays referral rewards through claimRefCode only when the stored signer signs the claim with ECDSA. If that signer's account moves to real code, every claim is refused until the admin sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [claimRefCode](https://etherscan.io/address/0xfa858ea4d6b9192c056a593765f22f6b9b36246f#code) recovers the signature with ECDSA and requires it to equal the stored signer.
- [setSigner](https://etherscan.io/address/0xfa858ea4d6b9192c056a593765f22f6b9b36246f#code) lets the default admin replace the signer; the deployer still holds that role.

## Reviewer notes

### Mechanism

claimRefCode (Node.sol, lines 302-336) builds an EIP-712 hash of the tokens, referral code, caller and deadline, recovers (v, r, s) with OpenZeppelin ECDSA (ecrecover) and requires the result to equal _signer (line 310), then pays the code's accrued rewards in ETH or tokens to the caller. _signer is in storage slot 14 (with the global cell state packed above it) and holds 0x2a3b1ef5b0175908f39f348321fd9a0c89a48ff0, an account with no code and 222 transactions at the block. setSigner (lines 230-234) is DEFAULT_ADMIN_ROLE only; the deployer 0xf1ae63c3fc66a825e13384b0889b4b9bb8a4449b holds that role at the block and is an account with no code and 203 transactions. The admin can also sweep ETH and tokens with recoverETH and recoverERC20 (lines 338-349).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: claimRefCode has none (lines 302-336).
- Ruled out: an unset or contract signer: slot 14 holds an account with no code at the block.
- Ruled out: a direct path for referrers without the signature: none; only the admin can move funds out, by recoverETH and recoverERC20.
- Ruled out: a lost admin: the deployer holds DEFAULT_ADMIN_ROLE at the block and has no code.

### Questions

- Whose money is at stake is not established: the address holds 1.5 USDC and no ETH at the block, but which referral codes have unclaimed balances (codeBalanceOf) needs the codes from the RefDataSetup logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
