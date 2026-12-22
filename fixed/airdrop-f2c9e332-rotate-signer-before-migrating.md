---
id: airdrop-f2c9e332-rotate-signer-before-migrating
format: 2
title: Airdrop claims stop if its signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf2c9e332466d3cbdbc5d2215484d85cc203c6a3f'
  name: Airdrop
  code: verified
  code_url: https://etherscan.io/address/0xf2c9e332466d3cbdbc5d2215484d85cc203c6a3f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x32828887ae45b263b73159179eea4c36559f1d94'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf2c9e332466d3cbdbc5d2215484d85cc203c6a3f'
  file: Airdrop.sol
  lines:
  - 2114
  - 2117
  has: ecrecover(digest, v, r, s) == cSigner
  says: a claim needs an ECDSA signature that recovers to the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xf2c9e332466d3cbdbc5d2215484d85cc203c6a3f'
  file: Airdrop.sol
  lines:
  - 2057
  - 2062
  has: cSigner = _signer;
  says: changeSigner, onlyOwner, replaces the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xf2c9e332466d3cbdbc5d2215484d85cc203c6a3f'
  file: Airdrop.sol
  lines:
  - 2125
  - 2130
  has: IERC20(_tokenAddress).safeTransfer(owner(), _tokenAmount);
  says: recoverERC20, onlyOwner, sends any token amount to the owner
  for:
  - evidence-2
  - whose
- id: owner
  call: '0xf2c9e332466d3cbdbc5d2215484d85cc203c6a3f'
  fn: owner()(address)
  is: '0x32828887ae45b263b73159179eea4c36559f1d94'
  says: the owner that can call changeSigner and recoverERC20
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: ownernonce
  nonce: '0x32828887ae45b263b73159179eea4c36559f1d94'
  is: 275
  says: the owner is a live account that has sent transactions
  for:
  - justification
- id: csigner
  call: '0xf2c9e332466d3cbdbc5d2215484d85cc203c6a3f'
  fn: cSigner()(address)
  is: '0xcd2a3d9f938e13cd947ec05abc7fe734df8dd826'
  says: the stored signer key
  for:
  - what
- id: signercode
  code: '0xcd2a3d9f938e13cd947ec05abc7fe734df8dd826'
  is: delegation
  target: '0x8a67b5020ee254ef48e3b6a04927f39baf7e408a'
  says: the signer holds an EIP-7702 delegation, not real code
  for:
  - what
- id: token
  call: '0xf2c9e332466d3cbdbc5d2215484d85cc203c6a3f'
  fn: token()(address)
  is: '0xb44e11153316bd02d26c2f7c5b402e8a95ea66d8'
  says: the token the airdrop pays, TRH
  for:
  - what
- id: balance
  call: '0xb44e11153316bd02d26c2f7c5b402e8a95ea66d8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf2c9e332466d3cbdbc5d2215484d85cc203c6a3f'
  is: '34975383084000000000000000'
  says: the airdrop holds 34,975,383.084 TRH
  for:
  - evidence-2
- id: paused
  call: '0xf2c9e332466d3cbdbc5d2215484d85cc203c6a3f'
  fn: paused()(bool)
  is: false
  says: claims are not paused
  for:
  - evidence-2
- id: symbol
  call: '0xb44e11153316bd02d26c2f7c5b402e8a95ea66d8'
  fn: symbol()(string)
  is: TRH
  says: the token's symbol is TRH
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f2c9e332, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Airdrop pays TRH to a claim signed with ECDSA by one stored signer, cSigner; no ERC-1271 path.
    The owner (a live account) replaces it with changeSigner, so it breaks only if the signer moves to real code
    unprepared (its EIP-7702 delegation today keeps working): a migration notice, PQ-17 INFORMATIONAL (was LOW).
    Claims are open; the owner can pause them or take the pool back with recoverERC20, so a held signature is no
    voucher the signer could void by migrating. The refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim requires ecrecover == cSigner (Airdrop.sol:2115) with no ERC-1271 branch; onlyOwner changeSigner (2057) can rotate it; owner live (nonce 275), not paused, holds TRH"
  claims: "3e7bb3c54cca51c10b83c99db1cb12a987ccb5ac1f01a020a77bb9ac8c4c72f5"
related: []
---

## What happens

This airdrop pays TRH tokens to a caller whose claim carries an ECDSA signature from one stored signer key. If that key's account takes real code, every claim fails until the owner sets a new signer; an EIP-7702 delegation, which the signer has today, keeps working.

## Evidence

- [claim](https://etherscan.io/address/0xf2c9e332466d3cbdbc5d2215484d85cc203c6a3f#code) requires ecrecover of the signed amount to equal the stored signer, and changeSigner lets the owner replace it.
- The contract holds 34,975,383 TRH and is not paused; its [owner](https://etherscan.io/address/0x32828887ae45b263b73159179eea4c36559f1d94) can withdraw any token with recoverERC20.

## Reviewer notes

### Mechanism

claim (Airdrop.sol, lines 2093-2123) splits v from the amount, builds an EIP-712 digest of (msg.sender, amount) wrapped in the eth_sign prefix, and requires ecrecover(digest, v, r, s) == cSigner (line 2115); it then marks the caller as claimed and transfers the amount (halved once the balance is at or below MAX/2). There is no ERC-1271 or code-size branch. changeSigner (lines 2057-2062, onlyOwner) replaces cSigner with any nonzero address. recoverERC20 (lines 2125-2130) and withdrawOtherCurrency (2081-2091), both onlyOwner, move any token out to the owner, so the TRH held is not locked if claims stop.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: claim has none (lines 2114-2117).
- Ruled out: a key that is already a contract: the signer 0xcd2a3d9f938e13cd947ec05abc7fe734df8dd826 holds an EIP-7702 delegation (23 bytes, 0xef0100 prefix) and has nonce 2818, so it still recovers under the change.
- Ruled out: a dead owner: owner() is 0x32828887ae45b263b73159179eea4c36559f1d94, an account without code and with nonce 275, so changeSigner can be called.
- Ruled out: a closed path: paused() is false and the contract holds 34,975,383 TRH below MAX of 50,000,000, so claims are open at the block.
- Ruled out: a failure under the change by itself: the recovery forwards all gas (Solidity ecrecover builtin), no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
