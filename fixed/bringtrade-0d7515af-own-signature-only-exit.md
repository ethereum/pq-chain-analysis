---
id: bringtrade-0d7515af-own-signature-only-exit
format: 2
title: BringTrade users must withdraw before moving accounts to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a user moves its own account to real code; the admin Safe can still move the liquidity.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d7515af7a3f97f0678b0ac41a4408bbede25782'
  name: BringTrade
  code: verified
  code_url: https://etherscan.io/address/0x0d7515af7a3f97f0678b0ac41a4408bbede25782#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1d398ce9258fec578b30a78617c8c8e9400ad408'
value:
  usd: 699
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users to request and complete withdrawals before moving their accounts to real code, or add a direct-call
  or ERC-1271 path for them.
evidence_level: source
checks:
- id: req
  source: '0x0d7515af7a3f97f0678b0ac41a4408bbede25782'
  file: src/BringTrade.sol
  lines:
  - 173
  - 189
  has: function withdrawRequest(
  says: withdrawRequest records a withdrawal request with a signature
  for:
  - action
  - justification
  - what
- id: reqchk
  source: '0x0d7515af7a3f97f0678b0ac41a4408bbede25782'
  file: src/BringTrade.sol
  line: 197
  has: if(signer != msg.sender) revert SignerCheckErr();
  says: the request's ECDSA signer must be the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: wd
  source: '0x0d7515af7a3f97f0678b0ac41a4408bbede25782'
  file: src/BringTrade.sol
  line: 104
  has: if(signer != user) revert SignerCheckErr();
  says: withdraw re-checks the user's stored signature before paying
  for:
  - action
  - evidence-1
  - what
- id: dep1
  source: '0x0d7515af7a3f97f0678b0ac41a4408bbede25782'
  file: src/BringTrade.sol
  line: 165
  has: 'vault.call{value: msg.value}'
  says: ETH deposits go to the vault
  for:
  - whose
- id: dep2
  source: '0x0d7515af7a3f97f0678b0ac41a4408bbede25782'
  file: src/BringTrade.sol
  line: 168
  has: safeTransferFrom(msg.sender, vault, amount)
  says: token deposits go to the vault
  for:
  - whose
- id: transfer
  source: '0x0d7515af7a3f97f0678b0ac41a4408bbede25782'
  file: src/BringTrade.sol
  lines:
  - 144
  - 152
  has: onlyRole(GUARD_ROLE)
  says: payout liquidity is added by the GUARD_ROLE through transferAsset
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0d7515af7a3f97f0678b0ac41a4408bbede25782'
  is: '96934222683509600'
  says: the contract holds about 0.097 ETH
  for:
  - whose
- id: remove
  source: '0x0d7515af7a3f97f0678b0ac41a4408bbede25782'
  file: src/BringTrade.sol
  line: 80
  has: function removeAsset(address asset) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: the admin can unlist an asset
  for:
  - justification
- id: rescue
  source: '0x0d7515af7a3f97f0678b0ac41a4408bbede25782'
  file: src/BringTrade.sol
  lines:
  - 130
  - 135
  has: account.call{value:amount}
  says: rescueFunds moves unlisted assets to any account
  for:
  - justification
- id: owner
  call: '0x0d7515af7a3f97f0678b0ac41a4408bbede25782'
  fn: owner()(address)
  is: '0x1d398ce9258fec578b30a78617c8c8e9400ad408'
  says: the admin is a Safe
  for:
  - justification
- id: safe
  call: '0x1d398ce9258fec578b30a78617c8c8e9400ad408'
  fn: getThreshold()(uint256)
  is: '2'
  says: the admin Safe is a live 2-of-2 multisig
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: RefuterB37c, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BringTrade: withdrawRequest and withdraw recover the user''s own ECDSA key (no ERC-1271, no direct
    path), but the admin Safe (DEFAULT_ADMIN_ROLE and GUARD_ROLE) can remove the asset and rescue funds to a migrated
    user: liveness. Re-rated MEDIUM to INFORMATIONAL, PQ-16. Refuter agreed.'
related: []
---

## What happens

BringTrade pays a user out only after the user signs a withdrawal request with ECDSA, re-checked when the payout runs. A user whose account takes real code can no longer sign it; an EIP-7702 delegation keeps working.

## Evidence

- [withdrawRequest](https://etherscan.io/address/0x0d7515af7a3f97f0678b0ac41a4408bbede25782#code) requires the recovered address to equal the caller; withdraw checks it again.

## Reviewer notes

### Mechanism

withdrawRequest (BringTrade.sol 173-205) stores the request and requires verify712Signature (ECDSA.recover of an EIP-712 Withdraw) to equal msg.sender. withdraw (92-121), callable only by WITHDRAW_ROLE, recovers the stored signature again and requires it to equal the user, then an APPROVE_ROLE signature, then pays the user. No ERC-1271 or direct-call path exists. Deposits go straight to the vault (158-171); this contract's balance is liquidity the GUARD_ROLE adds through transferAsset (144-155). The admin (owner(), a 2-of-2 Safe) can removeAsset and grant itself GUARD_ROLE, then rescueFunds moves the balance, so nothing is locked and the operator can pay a migrated user another way.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for users with code: none in withdrawRequest or withdraw.
- Ruled out: APPROVE_ROLE signer: a role the admin can regrant, a separate rotate-before-migrating notice, not this card.
- Ruled out: Activity: last recoveries near block 21.1M; no calls in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
