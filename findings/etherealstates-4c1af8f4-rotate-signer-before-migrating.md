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
  whose: operator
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
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4c1af8f4edebbd73302bfbdb4227ae92a6a64fde'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - whose
- id: withdraw
  source: '0x4c1af8f4edebbd73302bfbdb4227ae92a6a64fde'
  file: contracts/EtherealStates/EtherealStatesCore.sol
  lines:
  - 50
  - 63
  has: 'function withdraw(address token) external onlyOwner {'
  says: mint proceeds, ETH or tokens, leave only through the owner's withdraw, so what the contract holds is the operator's
  for:
  - whose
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
  says: a January 2023 transaction that called the allowlist mint on this contract succeeded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4c1af8f4, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EtherealStates NFT collection (verified): the signed path is mintWithAllowance, whose ECDSA signature
    must recover to the stored allowances signer, replaceable by the owner with setAllowancesSigner. PQ-17 migration
    notice, INFORMATIONAL (the row was LOW): nothing breaks until the signer''s own account takes real code; the
    holder rotates the key first and nothing is lost, and an EIP-7702 delegation keeps working. The signed path
    is closed at the block (mint tier 0, reveal not started, 1,021 of 7,000 minted) but a live owner (0xEc68...c1d,
    nonce 72) can reopen it with setTier, so the code is not dead and the notice stands, stating the dormancy. The
    old claim''s mechanism was wrong about which functions replace the key (addOperator/removeOperator set operator
    flags and never compare a recovered address); the signer is the allowances signer. The signed path really ran:
    tx 0xef9d3873 (January 2023) minted with a 65-byte signature, and the study''s 202 recoveries on record all
    returned the stored signer. Refuter agreed with no objections.'
- who: "reader-80"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds for this contract: the allowance mint recovers its signature with ECDSA and requires the stored signer (SignedAllowance.sol line 86 re-read), no ERC-1271 selector in either form exists in the bytecode, setAllowancesSigner is owner-only (lines 179-181) and the owner (0xec680ed0..., 72 transactions, no code) is live; the stored signer 0xf6d5c938... is a codeless account that never sent a transaction, so the key is presumed live; the allowlist mint is closed at the block (tier 0 against a required tier 2) but setTier (owner-only, lines 173-175) can reopen it, the reveal has not started (requestId 0) and only 1,021 of the 7,000 fixed cap are minted, so the dormancy is correctly stated as reopenable rather than the code being called dead; the cited January 2023 transaction shows the signed path really ran and recovered the stored signer. PQ-17 (a stored key a function replaces) and INFORMATIONAL fit: nothing breaks unless the signer's account takes real code, the holder rotates the key first, and an EIP-7702 delegation keeps working; a public tier mint would be a different act, not a PQ-19 direct path. whose is left empty honestly - nothing establishes who holds the signer key. No other card covers this address."
  claims: "6574a1e6b8a564d1f65ff0316960aa6bdef60ae0eb7955ae2b5fc1b2bbb44858"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SignedAllowance line 86 accepts only the stored signer, no 1626ba7e/20c13b0b; owner-only setAllowancesSigner; tier 0 closes the mint and the card says the owner can reopen it"
  claims: "6574a1e6b8a564d1f65ff0316960aa6bdef60ae0eb7955ae2b5fc1b2bbb44858"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SignedAllowance line 86 accepts only the stored signer, no 1626ba7e/20c13b0b; owner-only setAllowancesSigner; tier 0 closes the mint; whose operator: 0 ETH held, proceeds leave only via onlyOwner withdraw"
  claims: "df2cdb53ca6268e5195ca01d47074ee5c53a66d544ca8826675e0494b647561c"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SignedAllowance line 86 accepts only the stored signer, no 1626ba7e/20c13b0b; owner-only setAllowancesSigner; tier 0 closes the mint; whose operator: 0 ETH held, proceeds leave only via onlyOwner withdraw"
  claims: "c94e93d780795fc2707fcfa859b762281ec5d400fcd01bc6d75be9a62d3af152"
related: []
---

## What happens

An allowlisted account mints only with an ECDSA signature of the signer the contract keeps in storage. The allowlist mint is closed at the block; the owner can reopen it by raising the tier. If the signer's account takes real code its signatures are refused; an EIP-7702 delegation keeps working.

## Evidence

- [The allowance check](https://etherscan.io/address/0x4c1af8f4edebbd73302bfbdb4227ae92a6a64fde#code) recovers each allowance signature with ECDSA and accepts only the stored signer; the code never asks that account.
- [setAllowancesSigner](https://etherscan.io/address/0x4c1af8f4edebbd73302bfbdb4227ae92a6a64fde#code) replaces the stored signer; only the owner can call it.
- The signer at the block is [0xF6d5…ED5](https://etherscan.io/address/0xf6d5c938644455005a00f5fb96a8863bc70afed5), an account without code.

## Reviewer notes

### Mechanism

mintWithAllowlist (contracts/EtherealStates/EtherealStatesMinter.sol, lines 118-124) takes (quantity, nonce, signature) and calls validateSignature(msg.sender, nonce, signature); _validateSignature (@0xdievardump/signed-allowances/contracts/SignedAllowance.sol, lines 79-92) recovers the signature with ECDSA on line 86 over keccak256(account, nonce, address(this)) as an EIP-191 message and requires it to equal the stored _allowancesSigner, then marks the message used. allowancesSigner() is 0xf6d5c938644455005a00f5fb96a8863bc70afed5 at the block: an account without code that has never sent a transaction (a key that never sent one is presumed live). setAllowancesSigner (EtherealStatesMinter.sol, lines 179-181) is owner-only; owner() is 0xec680ed069bb44b2f8e81ec288f9fd2bc2c33c1d, an account without code that has sent 72 transactions. The mint is dormant at the block: currentTier() is 0 while the allowlist entry requires tier 2 (onlyMinimumTier, lines 61-66), but setTier (lines 173-175), owner-only, can raise it, the reveal has not started (requestId() is 0; the before-reveal guard on all minting is EtherealStatesMeta.sol lines 57-62), and 1,021 of the 7,000 cap are minted. Under EIP-8151 a recovery returns nothing once the signer's account takes real code, so every allowance signature reverts until the owner sets another signer; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer whose account has code: neither isValidSignature selector is in the code, and the one recovery in the verified source has no such branch.
- Ruled out: the path closed for good: the tier is 0 at the block, but setTier is owner-only and the owner is an account without code that has sent transactions; the reveal has not started (the request id is 0) and 1,021 of the 7,000 cap are minted, so a live owner can reopen the allowlist mint.
- Ruled out: the old row's key functions: addOperator, addOperators, removeOperator and removeOperators set operator flags for operator-gated functions (updateTokenDNA, teamMint) and never compare a recovered address; the key that signatures are compared with is the allowances signer, and setAllowancesSigner replaces it.
- Ruled out: the signed path unused: it ran in January 2023. Transaction 0xef9d3873 (the minted check) called mintWithAllowlist with a 65-byte allowance signature and 0.16 ether and minted two tokens (read by hand beside the tx check); the study's tables hold 202 recoveries that month, all of the stored signer, and none in the latest transactions traced.
- Ruled out: other signed paths: a search of the verified source finds one recovery, the allowance check; the one-mint-per-block guard for contract minters compares tx.origin, not a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: operator (#2027).
