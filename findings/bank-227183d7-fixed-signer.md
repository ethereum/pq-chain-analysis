---
id: bank-227183d7-fixed-signer
format: 2
title: Token claims stop if the fixed claim signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the token claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x227183d7fb7b0c89e6ec3b89dc13094222d2ae50'
  name: Bank
  code: verified
  code_url: https://etherscan.io/address/0x227183d7fb7b0c89e6ec3b89dc13094222d2ae50#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a new claim contract with another signer before the signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x227183d7fb7b0c89e6ec3b89dc13094222d2ae50'
  file: src/BankClaimV2.sol
  line: 47
  has: address signer = msgForSign.recover(signature);
  says: withdraw recovers the claim signer with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x227183d7fb7b0c89e6ec3b89dc13094222d2ae50'
  file: src/BankClaimV2.sol
  line: 50
  has: require(signer == trustedSignerAddress
  says: the recovered address must equal trustedSigner
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x227183d7fb7b0c89e6ec3b89dc13094222d2ae50'
  file: src/BankClaimV2.sol
  line: 12
  has: address immutable public trustedSigner;
  says: 'the signer is immutable: no function can change it'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x227183d7fb7b0c89e6ec3b89dc13094222d2ae50'
  file: src/BankClaimV2.sol
  line: 22
  has: trustedSigner = _signer;
  says: the signer is set only at deployment
  for:
  - action
- id: pay
  source: '0x227183d7fb7b0c89e6ec3b89dc13094222d2ae50'
  file: src/BankClaimV2.sol
  line: 54
  has: IERC20(token).safeTransferFrom(wallet, msg.sender, amount);
  says: a claim pulls tokens from the wallet to the claimant
  for:
  - what
- id: paused
  call: '0x227183d7fb7b0c89e6ec3b89dc13094222d2ae50'
  fn: paused()(bool)
  is: 'true'
  says: claims are paused at the block
  for:
  - what
- id: unpause
  source: '0x227183d7fb7b0c89e6ec3b89dc13094222d2ae50'
  file: src/BankClaimV2.sol
  line: 62
  has: function pauseOFF() external onlyRole(DEFAULT_ADMIN_ROLE)
  says: an admin can lift the pause
  for:
  - what
- id: admin-holds
  call: '0x227183d7fb7b0c89e6ec3b89dc13094222d2ae50'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xb2d216d44d6f0359bee4ccfa4f6c0fbda7241352'
  is: 'true'
  says: the deployer still holds DEFAULT_ADMIN_ROLE (granted at block 22882011)
  for:
  - what
- id: admin-eoa
  code: '0xb2d216d44d6f0359bee4ccfa4f6c0fbda7241352'
  is: empty
  says: the admin is an EOA
  for:
  - what
- id: "who-sends"
  source: "0x227183d7fb7b0c89e6ec3b89dc13094222d2ae50"
  file: "src/BankClaimV2.sol"
  line: 34
  has: "require(!alreadyWithdraw[msg.sender], \"Already withdraw\");"
  says: "withdraw acts for its sender: claimants send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-227183d7, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-24, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Bank (verified, BankClaimV2): withdraw pays SUPER from a wallet only when the recovered signer
    equals trustedSigner, immutable from deployment (lines 12, 22, 47-54), no ERC-1271 path. Paused at the block;
    the refuter settled the author''s question: the deployer 0xb2d216d4 still holds DEFAULT_ADMIN_ROLE (hasRole)
    and is a plain account, so it can unpause. Re-rated from MEDIUM to INFORMATIONAL PQ-17 with that added.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw (src/BankClaimV2.sol:47-54) pays only on ECDSA recovery of the immutable trustedSigner set in the constructor; no setter, no ERC-1271 or other claim path"
  claims: "7bb9280dacda4efa615595f73133f21499e834602bf6e127ef70c932494af118"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw recovers ECDSA and requires immutable trustedSigner (lines 12, 47-50), no setter; claims paused but admin (EOA) can unpause (line 62); claimants lose, unfixed third-party"
  claims: "05d1bc6dd37b82d576e17732d898711b06652f52a187301cbdef2e2af86cd27d"
related: []
---

## What happens

This contract pays token claims from a wallet when a signer fixed at deployment signs the claim with ECDSA. If that signer's account takes real code, claims stop. Claimants cannot make it vouch; an EIP-7702 delegation keeps working. Claims are paused now; the deployer, a live admin, can resume them.

## Evidence

- [withdraw](https://etherscan.io/address/0x227183d7fb7b0c89e6ec3b89dc13094222d2ae50#code) recovers the signature and requires it to equal the immutable trustedSigner.

## Reviewer notes

### Mechanism

withdraw (lines 28-56) hashes (this, amount, sender, chainid, pid, deadline), recovers the signer with OpenZeppelin ECDSA (plain ecrecover with all gas) and requires it to equal trustedSigner, an immutable set in the constructor (lines 12, 22). It then pulls tokens from wallet with transferFrom. No function changes trustedSigner; admin functions only pause, unpause, setToken and setWallet. At the block the contract is paused; pauseOFF needs DEFAULT_ADMIN_ROLE. Amended text: claimants need the key's signature and lose the token claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or second path for the signer: withdraw has none (lines 28-56).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all gas (ECDSA.sol line 142).
- Ruled out: a direct path without signature: no other function pays claimants.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
