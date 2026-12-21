---
id: premuvault-73db1424-rotate-signer-before-migrating
format: 2
title: 'PremuVault: replace the withdrawal signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the signer
  with setSigner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x73db1424f1d1c3f8be9201ac642f901cbcb4cbfb'
  name: PremuVault
  code: verified
  code_url: https://etherscan.io/address/0x73db1424f1d1c3f8be9201ac642f901cbcb4cbfb#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc307c7d81b4267daebbc8f41933c9cde39a4d8e4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setSigner with a new key before moving the signer account 0xc307…d8e4 to real code.
evidence_level: source
checks:
- id: recover
  source: '0x73db1424f1d1c3f8be9201ac642f901cbcb4cbfb'
  file: src/PremuVault.sol
  line: 114
  has: address recovered = ECDSA.recover(digest, signature);
  says: withdraw recovers the signer of the authorization with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x73db1424f1d1c3f8be9201ac642f901cbcb4cbfb'
  file: src/PremuVault.sol
  line: 115
  has: if (recovered != signer) revert InvalidSignature();
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: payout
  source: '0x73db1424f1d1c3f8be9201ac642f901cbcb4cbfb'
  file: src/PremuVault.sol
  line: 117
  has: USDC.safeTransfer(auth.to, auth.amount);
  says: a valid withdrawal transfers USDC to the recipient
  for:
  - what
- id: rescue
  source: '0x73db1424f1d1c3f8be9201ac642f901cbcb4cbfb'
  file: src/PremuVault.sol
  lines:
  - 140
  - 141
  has: if (address(token) == address(USDC)) revert CannotRescueUSDC();
  says: the owner's rescueToken refuses USDC
  for:
  - what
- id: usdc
  call: '0x73db1424f1d1c3f8be9201ac642f901cbcb4cbfb'
  fn: USDC()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the vault's token is USDC
  for:
  - what
- id: oz-zero
  source: '0x73db1424f1d1c3f8be9201ac642f901cbcb4cbfb'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 143
  - 144
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is reported as an invalid signature
  for:
  - what
- id: oz-throw
  source: '0x73db1424f1d1c3f8be9201ac642f901cbcb4cbfb'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 166
  - 167
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature
  for:
  - what
- id: no-1271
  bytecode: '0x73db1424f1d1c3f8be9201ac642f901cbcb4cbfb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x73db1424f1d1c3f8be9201ac642f901cbcb4cbfb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0x73db1424f1d1c3f8be9201ac642f901cbcb4cbfb'
  file: src/PremuVault.sol
  lines:
  - 123
  - 126
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner replaces the stored signer with setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x73db1424f1d1c3f8be9201ac642f901cbcb4cbfb'
  fn: owner()(address)
  is: '0xc307c7d81b4267daebbc8f41933c9cde39a4d8e4'
  says: the owner is 0xc307…d8e4
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x73db1424f1d1c3f8be9201ac642f901cbcb4cbfb'
  fn: signer()(address)
  is: '0xc307c7d81b4267daebbc8f41933c9cde39a4d8e4'
  says: the stored signer is the same account as the owner
  for:
  - action
  - evidence-2
- id: signer-code
  code: '0xc307c7d81b4267daebbc8f41933c9cde39a4d8e4'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner and signer account holds an EIP-7702 delegation, not real code
  for:
  - action
  - evidence-2
  - justification
- id: signer-nonce
  nonce: '0xc307c7d81b4267daebbc8f41933c9cde39a4d8e4'
  is: 882
  says: the owner and signer account has sent 882 transactions
  for:
  - notes
- id: paused
  call: '0x73db1424f1d1c3f8be9201ac642f901cbcb4cbfb'
  fn: paused()(bool)
  is: 'false'
  says: the vault is not paused
  for:
  - what
- id: usdc-bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x73db1424f1d1c3f8be9201ac642f901cbcb4cbfb'
  is: '0'
  says: the vault holds no USDC
  for:
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x73db1424f1d1c3f8be9201ac642f901cbcb4cbfb'
  is: '0'
  says: the vault holds no ETH
  for:
  - what
- id: w-tx
  tx: '0xf101ce3b15c2ea83af863537dda8fa7020ac318ffc9cf953f3ca7c73f0c92b22'
  to: '0x73db1424f1d1c3f8be9201ac642f901cbcb4cbfb'
  ok: true
  says: a withdraw call to this vault that succeeded
  for:
  - evidence-3
- id: w-log
  logs: '0x73db1424f1d1c3f8be9201ac642f901cbcb4cbfb'
  topic: '0xf4b527c16a7a0c49cd80a7ec9e7073d454753312f6655544f880208306cf6974'
  from: 25143843
  to: 25143843
  count: 1
  has: fbd0caabcfbcf1cd4e1c6c4bee710bb7ff8da2f6
  says: the vault logged one Withdrawal to 0xfbd0…a2f6 in block 25,143,843
  for:
  - evidence-3
- id: w-amount
  logs: '0x73db1424f1d1c3f8be9201ac642f901cbcb4cbfb'
  topic: '0xf4b527c16a7a0c49cd80a7ec9e7073d454753312f6655544f880208306cf6974'
  from: 25143843
  to: 25143843
  count: 1
  has: b2cd63bb
  says: that Withdrawal is for 3,000,853,435 units, 3,000.853435 USDC
  for:
  - evidence-3
- id: new-owner
  call: '0xfbd0caabcfbcf1cd4e1c6c4bee710bb7ff8da2f6'
  fn: owner()(address)
  is: '0xc307c7d81b4267daebbc8f41933c9cde39a4d8e4'
  says: the recipient vault has the same owner
  for:
  - evidence-3
- id: new-signer
  call: '0xfbd0caabcfbcf1cd4e1c6c4bee710bb7ff8da2f6'
  fn: signer()(address)
  is: '0xc307c7d81b4267daebbc8f41933c9cde39a4d8e4'
  says: the recipient vault has the same signer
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
- who: r-73db1424, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PremuVault 0x73db1424 (verified, deployed block 25,139,286). withdraw recovers an EIP-712 authorization
    with OZ 5 ECDSA.recover (line 114) and requires it to equal the stored signer (line 115). It has no ERC-1271
    path. A zero recovery reverts with ECDSAInvalidSignature. The owner can replace the signer with setSigner (onlyOwner).
    rescueToken refuses USDC. At block 26,438,999 owner() and signer() are both 0xc307…d8e4, which has an EIP-7702
    delegation (no real code) and nonce 882. The vault is not paused and holds no ETH and no USDC. A signed withdrawal
    in block 25,143,843 sent 3,000.85 USDC to 0xfbd0…a2f6, which has the same owner and signer. Live but empty.
    Migration notice, INFORMATIONAL, PQ-17. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms ECDSA-only withdrawals, owner signer rotation and USDC rescue exclusion; pinned checks confirm unpaused state, delegated signer and balances; no duplicate exists."
  claims: "871706cb98d3e31e15927ae4ba8a7864973a01bb89dca6c3f4e6f7e75fafb6ed"
related: []
---

## What happens

PremuVault pays out USDC on withdrawals its stored signer signs with ECDSA; the owner's token rescue refuses USDC. If the signer's account takes real code, withdrawals revert until the owner sets a new signer. At block 26,438,999 it is not paused and holds no ETH and no USDC.

## Evidence

- [withdraw](https://etherscan.io/address/0x73db1424f1d1c3f8be9201ac642f901cbcb4cbfb#code) recovers the signature with ECDSA and reverts unless it matches the stored signer.
- [setSigner](https://etherscan.io/address/0x73db1424f1d1c3f8be9201ac642f901cbcb4cbfb#code) is owner-only; owner and signer are both 0xc307…d8e4, whose EIP-7702 delegation keeps working.
- [A signed withdrawal](https://etherscan.io/tx/0xf101ce3b15c2ea83af863537dda8fa7020ac318ffc9cf953f3ca7c73f0c92b22) at block 25,143,843 sent 3,000.85 USDC to 0xfbd0…a2f6, a vault with the same owner and signer.

## Reviewer notes

### Mechanism

withdraw (lines 95-119) checks amount, recipient and expiry, builds the EIP-712 digest, marks it used, recovers the signer with OpenZeppelin ECDSA.recover (line 114) and reverts unless it equals the stored signer (line 115); it then transfers USDC to auth.to (line 117). Neither ERC-1271 selector is in the runtime code. Under EIP-8151 ecrecover returns zero for a signer with real code; OpenZeppelin's tryRecover maps zero to InvalidSignature (lines 143-144) and recover reverts with ECDSAInvalidSignature (lines 166-167), so every withdrawal reverts. setSigner (lines 123-128) is onlyOwner; owner() and signer() both return 0xc307c7d81b4267daebbc8f41933c9cde39a4d8e4, an account with an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b that has sent 882 transactions. rescueToken (lines 140-145) refuses USDC. The contract is not paused, so deposit (line 86) stays open. At the block it holds no ETH and no USDC. The withdrawal in block 25,143,843 sent 3,000.853435 USDC to 0xfbd0caabcfbcf1cd4e1c6c4bee710bb7ff8da2f6, whose owner() and signer() are the same account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with real code: withdraw has none (lines 95-119) and neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a direct path that releases USDC without the signature: rescueToken refuses USDC (line 141).
- Ruled out: a signature another party holds and has already acted on: a withdrawal is checked in the same call that pays it, and after setSigner a new key can sign a fresh withdrawal for the same user.
- Ruled out: a failure with nobody migrating: OpenZeppelin ECDSA calls ecrecover without a fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
