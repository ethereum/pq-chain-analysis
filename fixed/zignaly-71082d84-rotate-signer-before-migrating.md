---
id: zignaly-71082d84-rotate-signer-before-migrating
format: 2
title: This ZIG vesting contract's signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the trusted signer moves to real code; the live owner can then add a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x71082d8413d50c147a2705ec9f60888a5d0980d0'
  name: Zignaly
  code: verified
  code_url: https://etherscan.io/address/0x71082d8413d50c147a2705ec9f60888a5d0980d0#code
  copies: 3
  family: a80d22509f5dfa3328ce652e04c0f8d8
  upgradeable: 'no'
  admin: '0x9f1d63b4fe982689d5bd657894fa5abc8b584fcb'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the trusted signer with changeSignerList before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x71082d8413d50c147a2705ec9f60888a5d0980d0'
  file: E/ZOKYO/bit_sheesha/sheesha-token-distribution-git/Sheesha-token-distribution/contracts/BaseContracts/BaseVesting.sol
  lines:
  - 133
  - 134
  has: address sender = ecrecover(message, v, r, s);
  says: the signature is recovered with ecrecover and the recovered address must be a trusted signer
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x71082d8413d50c147a2705ec9f60888a5d0980d0'
  file: E/ZOKYO/bit_sheesha/sheesha-token-distribution-git/Sheesha-token-distribution/contracts/BaseContracts/BaseVesting.sol
  lines:
  - 161
  - 171
  has: require(access, "Permission not granted");
  says: withdrawReward pays only after the signature check passes
  for:
  - evidence-1
  - what
  - whose
- id: pay
  source: '0x71082d8413d50c147a2705ec9f60888a5d0980d0'
  file: E/ZOKYO/bit_sheesha/sheesha-token-distribution-git/Sheesha-token-distribution/contracts/BaseContracts/BaseVesting.sol
  line: 213
  has: token.safeTransfer(beneficiary, amountToPay);
  says: the vested tokens go to the investor who calls
  for:
  - what
  - whose
- id: setter
  source: '0x71082d8413d50c147a2705ec9f60888a5d0980d0'
  file: E/ZOKYO/bit_sheesha/sheesha-token-distribution-git/Sheesha-token-distribution/contracts/BaseContracts/BaseVesting.sol
  lines:
  - 75
  - 80
  has: function changeSignerList(address signer, bool permission)
  says: the owner can add or remove a trusted signer
  for:
  - action
  - evidence-1
  - justification
- id: token
  call: '0x71082d8413d50c147a2705ec9f60888a5d0980d0'
  fn: token()(address)
  args: []
  is: '0x7BeBd226154E865954A87650FAefA8F485d36081'
  says: the vested token is ZIG at 0x7bebd226...
  for:
  - what
- id: end
  call: '0x71082d8413d50c147a2705ec9f60888a5d0980d0'
  fn: vestingTimeEnd()(uint256)
  args: []
  is: '1640019600'
  says: vesting ended on 2021-12-20
  for:
  - what
- id: zig-zero
  call: '0x7bebd226154e865954a87650faefa8f485d36081'
  fn: balanceOf(address)(uint256)
  args:
  - '0x71082d8413d50c147a2705ec9f60888a5d0980d0'
  is: '0'
  says: the contract holds no ZIG
  for:
  - what
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x71082d8413d50c147a2705ec9f60888a5d0980d0'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: trusted
  call: '0x71082d8413d50c147a2705ec9f60888a5d0980d0'
  fn: trustedSigner(address)(bool)
  args:
  - '0x614c3da0b11b5f86aa6d4c5a7620a35d82d08fac'
  is: 'true'
  says: 0x614c3da0... is a trusted signer at the block
  for:
  - justification
  - what
- id: signer-eoa
  code: '0x614c3da0b11b5f86aa6d4c5a7620a35d82d08fac'
  is: empty
  says: the trusted signer's account has no code today
  for:
  - what
- id: signer-added
  tx: '0x353882d534faa35462a166662cd124e75673ba6650e463c4ec78bb1301ed8cb6'
  to: '0x71082d8413d50c147a2705ec9f60888a5d0980d0'
  ok: true
  says: the deployer's changeSignerList call that added 0x614c3da0...
  for:
  - notes
- id: zero-untrusted
  call: '0x71082d8413d50c147a2705ec9f60888a5d0980d0'
  fn: trustedSigner(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 'false'
  says: a failed recovery, the zero address, is not trusted
  for:
  - what
- id: owner
  call: '0x71082d8413d50c147a2705ec9f60888a5d0980d0'
  fn: owner()(address)
  args: []
  is: '0x9f1d63b4fE982689d5Bd657894fA5abc8B584fcB'
  says: the owner at the block
  for:
  - action
  - justification
- id: owner-live
  nonce: '0x9f1d63b4fe982689d5bd657894fa5abc8b584fcb'
  is: 29
  says: the owner has sent transactions
  for:
  - action
  - justification
- id: rotate-owner
  call: '0x71082d8413d50c147a2705ec9f60888a5d0980d0'
  data: '0x80f646d0000000000000000000000000614c3da0b11b5f86aa6d4c5a7620a35d82d08fac0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9f1d63b4fe982689d5bd657894fa5abc8b584fcb'
  is: 0x
  says: the owner can remove the current signer with changeSignerList
  for:
  - action
  - justification
- id: rotate-other
  call: '0x71082d8413d50c147a2705ec9f60888a5d0980d0'
  data: '0x80f646d0000000000000000000000000614c3da0b11b5f86aa6d4c5a7620a35d82d08fac0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can change the signers
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-71082d84, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Zignaly ZIG vesting: payouts need an ECDSA signature from a trusted signer; the live owner can
    change the signer list with changeSignerList. INFORMATIONAL PQ-17 notice, not LOW. Holds nothing at the block;
    the signer set at deployment was replaced. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawReward pays only if ecrecover gives a trustedSigner (BaseVesting.sol:133-134,161-171); the live EOA owner's changeSignerList succeeds and others revert; balances 0"
  claims: "476d18793e1939abd874560bad0ad0ea67ce3de01045dedb21d8700f9e304167"
related: []
---

## What happens

This contract pays vested ZIG to an investor who shows a signature from a trusted signer, checked with ECDSA. Its vesting ended in December 2021 and it holds no ZIG or ETH now. If the signer's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [withdrawReward](https://etherscan.io/address/0x71082d8413d50c147a2705ec9f60888a5d0980d0#code) pays only when the address ecrecover returns is a trusted signer; the owner edits that list.

## Reviewer notes

### Mechanism

withdrawReward (BaseVesting.sol, lines 148-172) calls isValidData, which hashes the contract, the caller, the two portions, the caller's nonce and a deadline, recovers the signer with ecrecover (line 133) and accepts it only if trustedSigner[sender] is true (line 134). _withdrawReward then pays the vested amount, capped at the contract's ZIG balance (lines 203-213). changeSignerList (lines 75-80, onlyOwner) sets or clears a trusted signer (line 258). At the block the trusted signer is 0x614c3da0..., an account with no code and nonce 30, added by the deployer in tx 0x353882d5... (block 13,849,070); the deployment's signer 0xc9fb107d... was removed in tx 0xced90dfb.... The owner 0x9f1d63b4... has no code, nonce 29, and a simulated changeSignerList from it succeeds; from another address it reverts. A signer with real code recovers to nothing, and the zero address is not trusted.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 path or a code-size branch for a signer with code: isValidData has none (lines 107-140).
- Ruled out: A direct path for investors without a signature: withdrawReward always requires isValidData (line 170). The owner's emergencyTokenWithdraw (lines 87-98) sends tokens to the owner, not to investors.
- Ruled out: Path closed for good: the contract holds no ZIG, but anyone can send ZIG to it and the live owner can change signers, so the signed path can pay again.
- Ruled out: Breaks by itself: the recovery uses Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: Copies: the dossier lists none; other addresses running this code are not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
