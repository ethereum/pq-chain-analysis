---
id: tokenswap-2e776b7b-rotate-signer-before-migrating
format: 2
title: 'TokenSwap: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Swaps are shut at the block (the owner holds no new tokens). Once refilled, a signer with real code breaks swaps.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e776b7bfb8e8307e476ba4b77b21d4532ed47d2'
  name: TokenSwap
  code: verified
  code_url: https://etherscan.io/address/0x2e776b7bfb8e8307e476ba4b77b21d4532ed47d2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xedae4cfb12ecfcde46853f63aba76d8ea3cf3871'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2e776b7bfb8e8307e476ba4b77b21d4532ed47d2'
  file: TokenSwap.sol
  line: 635
  has: require(ecrecover(hashResult, v, r, s) == signerAddress, "Address was not properly signed by whitelisting
    serv
  says: _checkSenderSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2e776b7bfb8e8307e476ba4b77b21d4532ed47d2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2e776b7bfb8e8307e476ba4b77b21d4532ed47d2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2e776b7bfb8e8307e476ba4b77b21d4532ed47d2'
  file: TokenSwap.sol
  line: 686
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2e776b7bfb8e8307e476ba4b77b21d4532ed47d2'
  fn: signerAddress()(address)
  is: '0xda7117663a5d7d0dff2624643c834cac6637c15d'
  says: The signer it keeps in storage is 0xda7117663a5d7d0dff2624643c834cac6637c15d at the block
  for:
  - action
  - notes
  - justification
  - what
- id: signer-code
  code: '0xda7117663a5d7d0dff2624643c834cac6637c15d'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - notes
  - justification
  - what
- id: swap-pays-from-owner
  source: '0x2e776b7bfb8e8307e476ba4b77b21d4532ed47d2'
  file: TokenSwap.sol
  line: 618
  has: require(newToken.transferFrom(owner(), whom, amount), "Could not send new tokens");
  says: every swap pays the new token out of the owner's account
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: new-token
  call: '0x2e776b7bfb8e8307e476ba4b77b21d4532ed47d2'
  fn: newToken()(address)
  is: '0x580c8520deda0a441522aeae0f9f7a5f29629afa'
  says: the new token is 0x580c8520deda0a441522aeae0f9f7a5f29629afa
  for:
  - evidence-3
  - notes
- id: owner-new-balance
  call: '0x580c8520deda0a441522aeae0f9f7a5f29629afa'
  fn: balanceOf(address)(uint256)
  args:
  - '0xedae4cfb12ecfcde46853f63aba76d8ea3cf3871'
  is: 0
  says: the owner holds none of the new token at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: swap-transfer-fails
  call: '0x580c8520deda0a441522aeae0f9f7a5f29629afa'
  fn: transferFrom(address,address,uint256)(bool)
  args:
  - '0xedae4cfb12ecfcde46853f63aba76d8ea3cf3871'
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0x2e776b7bfb8e8307e476ba4b77b21d4532ed47d2'
  reverts_with: 'ERC777: transfer amount exceeds balance'
  says: a transfer of even one unit from the owner to a swapper reverts, so no positive swap goes through
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: allowance-left
  call: '0x2e776b7bfb8e8307e476ba4b77b21d4532ed47d2'
  fn: getTokensLeftToSwap()(uint256)
  is: 52155371825173805741460865
  says: the owner's approval to the swap is still about 52.2 million tokens, so tokens put back in its account can be swapped
  for:
  - what
  - evidence-2
  - notes
- id: not-paused
  call: '0x2e776b7bfb8e8307e476ba4b77b21d4532ed47d2'
  fn: paused()(bool)
  is: false
  says: swaps are not paused at the block
  for:
  - notes
- id: owner
  call: '0x2e776b7bfb8e8307e476ba4b77b21d4532ed47d2'
  fn: owner()(address)
  is: '0xedae4cfb12ecfcde46853f63aba76d8ea3cf3871'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner-code
  code: '0xedae4cfb12ecfcde46853f63aba76d8ea3cf3871'
  is: contract
  says: the owner is a contract
  for:
  - evidence-2
  - notes
- id: owner-threshold
  call: '0xedae4cfb12ecfcde46853f63aba76d8ea3cf3871'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a Safe that needs 3 signatures
  for:
  - evidence-2
  - notes
- id: owner-live
  call: '0xedae4cfb12ecfcde46853f63aba76d8ea3cf3871'
  fn: nonce()(uint256)
  is: 21
  says: the owner Safe has executed 21 transactions, so it can refill its account and replace the signer
  for:
  - what
  - action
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: TokenSwap.sol:635 compares ecrecover to stored signerAddress (0xda71\u2026c15d, no code), there is no 1271 selector, and the onlyOwner setSignerAddress (line 686) can rotate it."
  claims: "50aee0ced946d22bcf0d43067cd0dbcf9e0a885ddec9ddead91edb227719a58f"
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TokenSwap.sol:635 compares ecrecover to stored signerAddress (no code, no 1271 selector); onlyOwner setSignerAddress (686) rotates it; owner holds 0 new token, allowance 52.2M"
  claims: "079a36b89fe141ebbdb6f9df54fc72a58d15a729728d06efdcf85397993e91db"
related: []
---

## What happens

TokenSwap swaps old tokens for new ones paid from its owner's account, if the stored signer's ECDSA signature approves the caller. Swaps are shut at the block: the owner holds no new tokens. Once its Safe refills that account, a signer with real code breaks swaps. The signer can be replaced first.

## Evidence

- [_checkSenderSignature](https://etherscan.io/address/0x2e776b7bfb8e8307e476ba4b77b21d4532ed47d2#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x2e776b7bfb8e8307e476ba4b77b21d4532ed47d2#code) changes the signer; only the owner can call it. Each swap pays the new token from the owner's account.
- The owner, a [Safe](https://etherscan.io/address/0xedae4cfb12ecfcde46853f63aba76d8ea3cf3871), holds none of the [new token](https://etherscan.io/token/0x580c8520deda0a441522aeae0f9f7a5f29629afa) at the block; its approval of about 52.2 million is unused.

## Reviewer notes

### Mechanism

_checkSenderSignature (TokenSwap.sol, line 631) recovers a signer on line 635 and tests it on line 635 against the signer it keeps in storage (signerAddress() returns 0xda7117663a5d7d0dff2624643c834cac6637c15d). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (TokenSwap.sol, line 686) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: swapTokensForSender (line 645, whenNotPaused, paused() false) pays through newToken.transferFrom(owner(), whom, amount) (line 618), and the owner holds 0 of the new token 0x580c…9afa at the block, so a transfer of one unit reverts. The approval left (getTokensLeftToSwap, line 658) is about 52.2 million tokens. The owner, a Safe that needs 3 signatures and has executed 21 transactions, can put new tokens back in its account (any holder can also send them), which reopens swaps; the path is not closed for good. The signer at the block, 0xda71…c15d, has no code.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#517) states the owner's empty balance of the new token and the owner Safe's way to refill it; migration notice and rating stand.
