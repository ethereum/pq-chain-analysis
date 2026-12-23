---
id: withdrawalsupgradable-9310d70d-rotate-signer-before-migrating
format: 2
title: Token withdrawals stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can set a new signer key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9310d70d30a6e91c8d34dd62d0c8535fe240ae67'
  name: WithdrawalsUpgradable
  code: verified
  code_url: https://etherscan.io/address/0x50397bdbc59d41c18d77533ded0605eb3199766f#code
  proxy_of: '0x50397bdbc59d41c18d77533ded0605eb3199766f'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2a710e77bb338d51639d72430c17a5c405396df7'
value:
  usd: 307
  basis: held
activity: {}
impact: liveness
action: Call setSigner with a new key before the signer's account, which is also the owner, takes real code.
evidence_level: source
checks:
- id: gate
  source: '0x50397bdbc59d41c18d77533ded0605eb3199766f'
  file: contracts/WithdrawalsUpgradable.sol
  line: 66
  has: external onlyAuthorizedWithdraw(request_, signature_) {
  says: withdraw runs the signature modifier before paying out
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x50397bdbc59d41c18d77533ded0605eb3199766f'
  file: contracts/WithdrawalsUpgradable.sol
  line: 154
  has: address recoveredSigner = ECDSA.recover(digest, signature_);
  says: the request's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x50397bdbc59d41c18d77533ded0605eb3199766f'
  file: contracts/WithdrawalsUpgradable.sol
  lines:
  - 155
  - 156
  has: if (recoveredSigner != signer()) {
  says: the recovered address must equal the stored signer, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: payout
  source: '0x50397bdbc59d41c18d77533ded0605eb3199766f'
  file: contracts/WithdrawalsUpgradable.sol
  lines:
  - 79
  - 83
  has: SafeERC20.safeTransfer(
  says: withdraw transfers the requested token to the request's account
  for:
  - what
- id: rotate
  source: '0x50397bdbc59d41c18d77533ded0605eb3199766f'
  file: contracts/WithdrawalsUpgradable.sol
  lines:
  - 118
  - 121
  has: function setSigner(address signer_) public onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x9310d70d30a6e91c8d34dd62d0c8535fe240ae67'
  fn: owner()(address)
  is: '0x2a6bb7f9013d333cd5c32f650a299f4779c546c5'
  says: the owner who can call setSigner
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: signer
  call: '0x9310d70d30a6e91c8d34dd62d0c8535fe240ae67'
  fn: signer()(address)
  is: '0x2a6bb7f9013d333cd5c32f650a299f4779c546c5'
  says: the stored signer is the same account as the owner
  for:
  - action
  - evidence-3
  - what
- id: plain
  code: '0x2a6bb7f9013d333cd5c32f650a299f4779c546c5'
  is: empty
  says: the signer and owner is a plain account without code
  for:
  - evidence-3
- id: nonce
  nonce: '0x2a6bb7f9013d333cd5c32f650a299f4779c546c5'
  is: 11
  says: the signer and owner has sent transactions
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9310d70d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: withdraw pays out only on the stored signer''s ECDSA request; the live owner can replace it with
    setSigner: INFORMATIONAL under PQ-17 (was LOW). Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw is gated by onlyAuthorizedWithdraw (ECDSA.recover vs signer(), lines 148-159), setSigner is onlyOwner (118-121); node shows owner = signer, a codeless account with nonce 11"
  claims: "7714977f8ee394917c997a1129dc9089493fe67cc2a73990d3e52257416501a0"
related: []
---

## What happens

It pays out tokens only on a withdrawal request that the stored signer key signs with ECDSA. If the signer's account takes real code, its signatures stop counting and withdrawals stop; an EIP-7702 delegation keeps working. The owner, the same account as the signer, can set a new signer key.

## Evidence

- [withdraw](https://etherscan.io/address/0x50397bdbc59d41c18d77533ded0605eb3199766f#code) recovers the request's signer with ECDSA and reverts unless it equals the stored signer.
- [setSigner](https://etherscan.io/address/0x50397bdbc59d41c18d77533ded0605eb3199766f#code) lets the owner replace the signer key.
- The [signer and owner](https://etherscan.io/address/0x2a6bb7f9013d333cd5c32f650a299f4779c546c5) is a plain account that has sent transactions.

## Reviewer notes

### Mechanism

The address is an ERC-1967 transparent proxy of WithdrawalsUpgradable. withdraw (line 63) carries the modifier onlyAuthorizedWithdraw (lines 148-159): it hashes the request with EIP-712, recovers the signer with OpenZeppelin ECDSA.recover (Solidity ecrecover, all gas forwarded) and reverts with InvalidWithdrawalSignature unless the result equals signer(), read from the ERC-7201 slot 0x9a4e...8300. withdraw then requires msg.sender to be the request's account, checks lastClaimedTimestamp and transfers the token with SafeERC20 (lines 67-83). setSigner (lines 118-121) is onlyOwner. At the block signer(), owner() and the ProxyAdmin's owner are all 0x2a6b...46c5, a plain account with nonce 11. Under EIP-8151, if that account takes real code, ecrecover returns nothing for it and withdraw reverts until a new signer is set; the same account, as owner, can still call setSigner directly if its new code can send calls.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with real code: onlyAuthorizedWithdraw (lines 148-159) has none.
- Ruled out: another payout path: withdraw is the only function that transfers tokens (lines 79-83); pause and unpause do not gate withdraw, and paused() is false at the block.
- Ruled out: a rated issue: ECDSA.recover uses Solidity's ecrecover with all gas forwarded, so no fixed gas amount; nothing breaks unless the signer's account takes real code.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
