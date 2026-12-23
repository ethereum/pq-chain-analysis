---
id: tokenvaulteth-0b641fef-rotate-signer-before-migrating
format: 2
title: 'TOKENVaultETH: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Payouts are shut at the block (the vault holds no tokens). Once refilled, a signer with real code breaks them.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b641fefd2dddf467803b723246c703ab580e5af'
  name: TOKENVaultETH
  code: verified
  code_url: https://etherscan.io/address/0x0b641fefd2dddf467803b723246c703ab580e5af#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setValidator before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0b641fefd2dddf467803b723246c703ab580e5af'
  file: TOKENVaultETH.sol
  line: 296
  has: 'require(hash.recover(signature) == getValidator(), "Vault: Invalid transaction.");'
  says: swapFromBSC recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0b641fefd2dddf467803b723246c703ab580e5af'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0b641fefd2dddf467803b723246c703ab580e5af'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0b641fefd2dddf467803b723246c703ab580e5af'
  file: TOKENVaultETH.sol
  line: 271
  has: function setValidator
  says: setValidator changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0b641fefd2dddf467803b723246c703ab580e5af'
  fn: getValidator()(address)
  is: '0x7b6242cc800fc540754633d54cab3dc98016e693'
  says: The signer it keeps in storage is 0x7b6242cc800fc540754633d54cab3dc98016e693 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x7b6242cc800fc540754633d54cab3dc98016e693'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: payout-line
  source: '0x0b641fefd2dddf467803b723246c703ab580e5af'
  file: TOKENVaultETH.sol
  line: 299
  has: TOKEN.transfer(_msgSender(), amount);
  says: swapFromBSC pays the amount out of the vault's own token balance
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: token
  storage: '0x0b641fefd2dddf467803b723246c703ab580e5af'
  slot: 2
  is: '0x0000000000000000000000004819a96eb4b22454d628cd683ae052c2c9076808'
  says: the vault's token is 0x4819a96eb4b22454d628cd683ae052c2c9076808
  for:
  - evidence-3
  - notes
- id: vault-empty
  call: '0x0b641fefd2dddf467803b723246c703ab580e5af'
  fn: vaultBalance()(uint256)
  is: 0
  says: the vault holds none of its token at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: payout-fails
  call: '0x4819a96eb4b22454d628cd683ae052c2c9076808'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0x0b641fefd2dddf467803b723246c703ab580e5af'
  reverts: true
  says: a transfer of even one unit out of the vault reverts, so no positive payout goes through
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: deposit-line
  source: '0x0b641fefd2dddf467803b723246c703ab580e5af'
  file: TOKENVaultETH.sol
  lines:
  - 282
  - 284
  has: function swapToBSC(uint256 amount) public virtual { address user = _msgSender(); TOKEN.transferFrom(user, address(this), amount);
  says: anyone can deposit the token into the vault with swapToBSC, without a signature
  for:
  - what
  - evidence-2
  - action
  - notes
- id: token-supply
  call: '0x4819a96eb4b22454d628cd683ae052c2c9076808'
  fn: totalSupply()(uint256)
  is: 10769000000000000000000
  says: 10,769 tokens exist outside the vault, so holders can refill it
  for:
  - what
  - evidence-2
  - notes
- id: validator-live
  nonce: '0x7b6242cc800fc540754633d54cab3dc98016e693'
  min: 1
  says: the signer's account has sent transactions, so it can replace itself with setValidator
  for:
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: swapFromBSC (line 296) accepts only an ECDSA match with the stored validator, no 1271 selector; setValidator (line 271) rotates it; validator 0x7b62\u2026e693 has no code, nonce 4"
  claims: "f06eb177bcfc51c79da0a3885a58e95f9976638399cdf0b4fcbff74523a79009"
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: swapFromBSC (TOKENVaultETH.sol:296) accepts only an ECDSA match with the stored validator, no 1271 selector; setValidator (:271) lets the validator, a codeless EOA with nonce 4, rotate"
  claims: "24e3ca879b49a26e3ea15382457f2666fe537a36636e25fc930a5e7f28535225"
related: []
---

## What happens

TOKENVaultETH pays out tokens with swapFromBSC only if the stored signer's ECDSA signature approves. Payouts are shut at the block: the vault holds no tokens. Anyone can refill it with swapToBSC; then a signer with real code breaks payouts. The signer can replace itself first with setValidator.

## Evidence

- [swapFromBSC](https://etherscan.io/address/0x0b641fefd2dddf467803b723246c703ab580e5af#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setValidator](https://etherscan.io/address/0x0b641fefd2dddf467803b723246c703ab580e5af#code) lets the signer replace itself; swapToBSC lets anyone deposit tokens into the vault.
- The vault holds none of its [token](https://etherscan.io/token/0x4819a96eb4b22454d628cd683ae052c2c9076808) at the block; the signer is [0x7b62…e693](https://etherscan.io/address/0x7b6242cc800fc540754633d54cab3dc98016e693), an account without code.

## Reviewer notes

### Mechanism

swapFromBSC (TOKENVaultETH.sol, line 292) recovers a signer on line 296 and tests it on line 296 against the signer it keeps in storage (getValidator() returns 0x7b6242cc800fc540754633d54cab3dc98016e693). Neither isValidSignature selector is in the code, so that account is never asked. setValidator (TOKENVaultETH.sol, line 271) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: swapFromBSC has no other guard and pays with TOKEN.transfer (line 299), but the vault holds 0 of its token 0x4819…6808 at the block (vaultBalance), and a transfer of one unit from the vault reverts. Anyone can refill it with the public swapToBSC (lines 282 to 284), and 10,769 tokens exist; the path is not closed for good. setValidator (line 271) can be called only by the signer, an account that has sent transactions.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#517) states the vault's empty token balance and the public swapToBSC deposit that refills it; migration notice and rating stand.
