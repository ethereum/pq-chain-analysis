---
id: etherealstates-4c1af8f4-rotate-signer-before-migrating
format: 2
title: 'EtherealStates: replace the allowlist signer before its account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c1af8f4edebbd73302bfbdb4227ae92a6a64fde'
  name: EtherealStates
  code: verified
  code_url: https://etherscan.io/address/0x4c1af8f4edebbd73302bfbdb4227ae92a6a64fde#code
  copies: 1
  upgradeable: 'no'
  admin: '0xec680ed069bb44b2f8e81ec288f9fd2bc2c33c1d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Set a new allowances signer with setAllowancesSigner before the current signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x4c1af8f4edebbd73302bfbdb4227ae92a6a64fde'
  file: '@0xdievardump/signed-allowances/contracts/SignedAllowance.sol'
  line: 86
  has: require(message.recover(signature) == signer, '!INVALID_SIGNATURE!');
  says: the allowance check recovers the signature with ECDSA and accepts only the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: mintcall
  source: '0x4c1af8f4edebbd73302bfbdb4227ae92a6a64fde'
  file: contracts/EtherealStates/EtherealStatesMinter.sol
  lines:
  - 118
  - 124
  has: validateSignature(msg.sender, nonce, signature);
  says: the allowlist mint checks the caller's allowance signature against the stored signer
  for:
  - evidence-1
  - what
- id: minttier
  source: '0x4c1af8f4edebbd73302bfbdb4227ae92a6a64fde'
  file: contracts/EtherealStates/EtherealStatesMinter.sol
  lines:
  - 118
  - 122
  has: onlyMinimumTier(2)
  says: the allowlist mint entry requires tier 2
  for:
  - what
- id: no-1271
  bytecode: '0x4c1af8f4edebbd73302bfbdb4227ae92a6a64fde'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4c1af8f4edebbd73302bfbdb4227ae92a6a64fde'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shape
  bytecode: '0x4c1af8f4edebbd73302bfbdb4227ae92a6a64fde'
  has: 630b135d3f60e11b
  absent: true
  says: the code holds no OpenZeppelin-style PUSH4 0x0b135d3f, PUSH1 0xe1, SHL shape that computes an isValidSignature
    selector at runtime
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4c1af8f4edebbd73302bfbdb4227ae92a6a64fde'
  file: contracts/EtherealStates/EtherealStatesMinter.sol
  lines:
  - 179
  - 181
  has: function setAllowancesSigner(address newSigner) external onlyOwner {
  says: setAllowancesSigner replaces the stored signer; only the owner can call it
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x4c1af8f4edebbd73302bfbdb4227ae92a6a64fde'
  fn: allowancesSigner()(address)
  is: '0xf6d5c938644455005a00f5fb96a8863bc70afed5'
  says: the signer the contract keeps in storage at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xf6d5c938644455005a00f5fb96a8863bc70afed5'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - evidence-3
  - justification
- id: signer-nonce
  nonce: '0xf6d5c938644455005a00f5fb96a8863bc70afed5'
  is: 0
  says: the signer's account has never sent a transaction, so the key is presumed live
  for:
  - notes
- id: tier
  call: '0x4c1af8f4edebbd73302bfbdb4227ae92a6a64fde'
  fn: currentTier()(uint256)
  is: 0
  says: the mint tier is 0 at the block, so the allowlist mint is closed
  for:
  - what
- id: tiersetter
  source: '0x4c1af8f4edebbd73302bfbdb4227ae92a6a64fde'
  file: contracts/EtherealStates/EtherealStatesMinter.sol
  lines:
  - 173
  - 175
  has: function setTier(uint256 newTier) external onlyOwner {
  says: only the owner changes the tier, so the closed allowlist mint can reopen
  for:
  - what
- id: owner
  call: '0x4c1af8f4edebbd73302bfbdb4227ae92a6a64fde'
  fn: owner()(address)
  is: '0xec680ed069bb44b2f8e81ec288f9fd2bc2c33c1d'
  says: the owner that can call setTier and setAllowancesSigner
  for:
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xec680ed069bb44b2f8e81ec288f9fd2bc2c33c1d'
  is: empty
  says: the owner's account has no code
  for:
  - what
- id: owner-nonce
  nonce: '0xec680ed069bb44b2f8e81ec288f9fd2bc2c33c1d'
  min: 1
  says: the owner has sent transactions, so it can act
  for:
  - justification
  - what
- id: requestid
  call: '0x4c1af8f4edebbd73302bfbdb4227ae92a6a64fde'
  fn: requestId()(uint256)
  is: 0
  says: the reveal has not started, so the before-reveal guard does not block a reopened mint
  for:
  - what
- id: supply
  call: '0x4c1af8f4edebbd73302bfbdb4227ae92a6a64fde'
  fn: totalMinted()(uint256)
  is: 1021
  says: 1,021 tokens are minted, so the 7,000 cap is not reached
  for:
  - what
- id: cap
  source: '0x4c1af8f4edebbd73302bfbdb4227ae92a6a64fde'
  file: contracts/EtherealStates/EtherealStatesMinter.sol
  line: 33
  has: uint256 public constant MAX_SUPPLY = 7000;
  says: the 7,000 supply cap is fixed in code
  for:
  - what
- id: minted
  tx: '0xef9d3873311ffe5061bc68712a818801274f9514a3d6bdbc81664fb2acefaf2f'
  to: '0x4c1af8f4edebbd73302bfbdb4227ae92a6a64fde'
  ok: true
  says: a July 2022 transaction that called the allowlist mint on this contract succeeded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4c1af8f4-2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EtherealStates (verified source): the allowlist mint accepts only the stored allowances signer
    with one plain-ECDSA recovery (no ERC-1271 path, the OZ-5.6 byte shape ruled out of the bytecode beside the
    plain selectors), and that signer is a codeless, never-transacting account, so it stops verifying only if its
    account takes real code; the live owner rotates it with setAllowancesSigner. The mint is dormant at the block
    (tier 0, reveal unrequested, 1,021 of 7,000 minted) but reopenable (owner-only setTier; the live owner and requestId
    0 keep the before-reveal guard from blocking it), so the notice stands. PQ-17, INFORMATIONAL (the row was LOW).
    Re-settled after the sample audit''s correction (the filed card had whose: operator on a contract that holds
    nothing; the rules keep whose empty there) and the author''s rework: the cited mint transaction is dated July
    2022 (not January 2023 as the old draft said), the mechanism no longer claims the check marks the allowance
    used (it only reads usedAllowances; the marking helper is never called), and the per-account mintsCounter keeps
    every account at or under MAX_PER_LIST regardless of replays. Refuter agreed with no objections (a fresh second
    refuter on the reworked card: 19 attempts, 14 checks, the implementation source and selector absence re-read);
    reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks' node results match the cited source: SignedAllowance.sol:86 requires recover==stored signer, Minter 118-124/122/173-181/33 verified; one recovery, no ERC-1271, dormancy stated with reopen path; PQ-17 fits, no duplicate."
  claims: "ea2743e1694305c588b260c74420feac5baceec7eac998b5e319a636ab6dc57a"
related: []
---

## What happens

The allowlist mint accepts a caller only with an ECDSA signature of the signer kept in storage. The allowlist mint is closed at the block; the owner can reopen it by raising the tier. If the signer's account takes real code its signatures are refused; an EIP-7702 delegation keeps working.

## Evidence

- [The allowance check](https://etherscan.io/address/0x4c1af8f4edebbd73302bfbdb4227ae92a6a64fde#code) recovers each allowance signature with ECDSA and accepts only the stored signer; the code never asks that account.
- [setAllowancesSigner](https://etherscan.io/address/0x4c1af8f4edebbd73302bfbdb4227ae92a6a64fde#code) replaces the stored signer; only the owner can call it.
- The signer at the block is [0xF6d5…ED5](https://etherscan.io/address/0xf6d5c938644455005a00f5fb96a8863bc70afed5), an account without code.

## Reviewer notes

### Mechanism

mintWithAllowlist (contracts/EtherealStates/EtherealStatesMinter.sol, lines 118-124) takes (quantity, nonce, signature) and calls validateSignature(msg.sender, nonce, signature); _validateSignature (@0xdievardump/signed-allowances/contracts/SignedAllowance.sol, lines 79-92) recovers the signature with ECDSA on line 86 over keccak256(account, nonce, address(this)) as an EIP-191 message and requires it to equal the stored _allowancesSigner. allowancesSigner() is 0xf6d5c938644455005a00f5fb96a8863bc70afed5 at the block: an account without code that has never sent a transaction (a key that never sent one is presumed live). setAllowancesSigner (EtherealStatesMinter.sol, lines 179-181) is owner-only; owner() is 0xec680ed069bb44b2f8e81ec288f9fd2bc2c33c1d, an account without code that has sent transactions. The mint is dormant at the block: currentTier() is 0 while the allowlist entry requires tier 2 (onlyMinimumTier, lines 61-66), but setTier (lines 173-175), owner-only, can raise it, the reveal has not started (requestId() is 0; the before-reveal guard, EtherealStatesMeta.sol lines 57-62, wraps _mintStates at line 274), and 1,021 of the 7,000 cap are minted. Under EIP-8151 a recovery returns nothing once the signer's account takes real code, so every allowance signature reverts until the owner sets another signer; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer whose account has code: neither isValidSignature selector is in the runtime code, nor the runtime-computed shape (PUSH4 0x0b135d3f, PUSH1 0xe1, SHL); the one recovery in the verified source has no such branch.
- Ruled out: the path closed for good: setTier is owner-only and the owner is an account without code that has sent transactions; the request id is 0 and 1,021 of the 7,000 cap are minted, so a live owner can reopen the allowlist mint.
- Ruled out: the old row's key functions: addOperator, addOperators, removeOperator and removeOperators set operator flags for the operator-gated updateTokenDNA and never compare a recovered address; the key that signatures are compared with is the allowances signer, and setAllowancesSigner replaces it.
- Ruled out: the signed path unused: it last ran in July 2022 — tx 0xef9d38…af2f (calldata read beside the tx check: a 65-byte allowance signature, 0.16 ether, two tokens); the study's tables hold 202 recoveries in that window, all of the stored signer, and none in the latest transactions traced.
- Ruled out: other signed paths: a search of the verified source finds one recovery, the allowance check; the one-mint-per-block guard for contract minters compares tx.origin, not a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
