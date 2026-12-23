---
id: eb1presale-b34d2dbc-fixed-signer
format: 2
title: Presale buyers cannot deposit once the fixed allowlist signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only breaks if the fixed signer takes real code; buyers' allowlist signatures then revert and nothing
  replaces the key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  name: EB1Presale
  code: verified
  code_url: https://etherscan.io/address/0xb34d2dbc1a86fa1f407ba3375eaf74c044619084#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ae2c7b235007be88bd736e3c0125eb6a655ece1'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new presale with a replaceable signer, or keep the signer key free of real code, before it migrates.
evidence_level: source
checks:
- id: immutable
  source: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  file: EB1Presale.sol
  line: 4610
  has: address public immutable SIGNER;
  says: the allowlist signer key is immutable, fixed at deployment
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: ctor
  source: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  file: EB1Presale.sol
  line: 4636
  has: SIGNER = signer;
  says: the constructor sets the signer once; no function can write it
  for:
  - action
  - evidence-1
  - what
- id: recover
  source: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  file: EB1Presale.sol
  line: 5058
  has: address signer = ECDSA.recover(digest, signature);
  says: each deposit recovers its allowlist signature with ECDSA
  for:
  - evidence-1
  - justification
- id: compare
  source: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  file: EB1Presale.sol
  line: 5059
  has: 'require(signer == SIGNER, "Presale: invalid signature");'
  says: the recovered address must equal the fixed signer or the deposit reverts
  for:
  - evidence-1
  - justification
- id: precompile
  source: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  file: EB1Presale.sol
  line: 1402
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers the signer with the ecrecover precompile
  for:
  - what
- id: zero
  source: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  file: EB1Presale.sol
  lines:
  - 1402
  - 1405
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }
  says: a recovery that returns nothing is treated as an invalid signature
  for:
  - justification
  - what
- id: revert
  source: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  file: EB1Presale.sol
  lines:
  - 1423
  - 1427
  has: else if (error == RecoverError.InvalidSignature) { revert ECDSAInvalidSignature();
  says: an invalid recovery reverts the deposit with ECDSAInvalidSignature
  for:
  - justification
  - what
- id: verify-usdc
  source: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  file: EB1Presale.sol
  lines:
  - 4687
  - 4703
  has: _verifyAllowlist( msg.sender, amount, minTokensOut, referrer, nonces[msg.sender], deadline, 0, signature
    );
  says: the USDC deposit verifies the signer's allowlist signature for the caller first
  for:
  - evidence-1
  - what
  - whose
- id: verify-usdt
  source: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  file: EB1Presale.sol
  lines:
  - 4728
  - 4744
  has: _verifyAllowlist( msg.sender, amount, minTokensOut, referrer, nonces[msg.sender], deadline, 1, signature
    );
  says: the USDT deposit verifies the signer's allowlist signature for the caller first
  for:
  - evidence-1
  - what
- id: verify-coin
  source: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  file: EB1Presale.sol
  lines:
  - 4771
  - 4786
  has: _verifyAllowlist( msg.sender, msg.value, minTokensOut, referrer, nonces[msg.sender], deadline, 2, signature
    );
  says: the ETH deposit verifies the signer's allowlist signature for the caller first
  for:
  - evidence-1
  - what
- id: buyer-pays
  source: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  file: EB1Presale.sol
  line: 4853
  has: token.safeTransferFrom(msg.sender, address(this), amount);
  says: the buyer pays the deposit from its own account
  for:
  - whose
- id: coin-payable
  source: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  file: EB1Presale.sol
  line: 4776
  has: ) external payable nonReentrant whenNotPaused {
  says: the ETH deposit is payable by the caller
  for:
  - whose
- id: nonce
  source: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  file: EB1Presale.sol
  line: 5040
  has: 'require(nonce == nonces[buyer], "Presale: invalid nonce");'
  says: the signed nonce must equal the buyer's current nonce
  for:
  - notes
- id: deadline
  source: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  file: EB1Presale.sol
  line: 5037
  has: 'require(block.timestamp <= deadline, "Presale: signature expired");'
  says: the signed deadline must not have passed
  for:
  - notes
- id: stageguard
  source: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  file: EB1Presale.sol
  line: 4822
  has: 'require(stageIterator < stages.length, "Presale: is ended");'
  says: a deposit needs an open stage
  for:
  - notes
- id: owner-fns
  source: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  file: EB1Presale.sol
  lines:
  - 4661
  - 4667
  has: function unpause() external onlyOwner { _unpause(); }
  says: only the owner can pause or unpause the sale
  for:
  - notes
- id: addstage
  source: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  file: EB1Presale.sol
  line: 4653
  has: function addStage(uint160 amount, uint256 cost) external onlyOwner {
  says: only the owner can add stages
  for:
  - notes
- id: paused
  call: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  fn: paused()(bool)
  is: false
  says: the sale is not paused at the block
  for:
  - evidence-2
  - what
- id: stage
  call: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  fn: getCurrentStage()(uint256,uint256,uint256)
  is:
  - 0
  - 699970
  - 71400000
  says: stage 0 is open with 699,970 tokens left
  for:
  - evidence-2
  - what
- id: stages-total
  call: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  fn: getTotalStages()(uint256)
  is: 4
  says: four stages are configured at the block
  for:
  - notes
- id: ended
  call: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  fn: isPresaleEnded()(bool)
  is: false
  says: the presale has not ended at the block
  for:
  - evidence-2
  - what
- id: feed-eth
  call: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  fn: calculateExpectedTokens(bool,uint256,address)(uint256,uint256)
  args:
  - false
  - '1000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  is:
  - 2527
  - 180456000258
  says: the ETH price check passes at the block
  for:
  - evidence-2
  - what
- id: feed-usdc
  call: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  fn: calculateExpectedTokens(bool,uint256,address)(uint256,uint256)
  args:
  - true
  - '1000000'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is:
  - 1
  - 99974673
  says: the USDC price check passes at the block
  for:
  - evidence-2
  - what
- id: feed-usdt
  call: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  fn: calculateExpectedTokens(bool,uint256,address)(uint256,uint256)
  args:
  - true
  - '1000000'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is:
  - 1
  - 99900870
  says: the USDT price check passes at the block
  for:
  - evidence-2
  - what
- id: signer-value
  call: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  fn: SIGNER()(address)
  is: '0xb1170023799C4AdC7B6E6c6bB30CF84908ea8F44'
  says: the fixed signer is 0xb117...8f44 at the block
  for:
  - evidence-3
- id: signer-code
  code: '0xb1170023799c4adc7b6e6c6bb30cf84908ea8f44'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-3
- id: owner
  call: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  fn: owner()(address)
  is: '0x2ae2c7B235007BE88bD736E3C0125Eb6A655ecE1'
  says: the owner is 0x2ae2...ece1 at the block
  for:
  - notes
- id: owner-code
  code: '0x2ae2c7b235007be88bd736e3c0125eb6a655ece1'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: no-1271
  selector: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 signature check
  for:
  - evidence-3
- id: no-1271-legacy
  selector: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the contract has no legacy ERC-1271 signature check
  for:
  - evidence-3
- id: no-setter
  selector: '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  fn: setSigner(address)
  absent: true
  says: the contract has no setSigner function
  for:
  - evidence-3
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  is: '0'
  says: the contract's ETH balance is zero at the block
  for:
  - notes
- id: usdc-bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  is: '0'
  says: the contract's USDC balance is zero at the block
  for:
  - notes
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb34d2dbc1a86fa1f407ba3375eaf74c044619084'
  is: '0'
  says: the contract's USDT balance is zero at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b34d2dbc, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-198, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EB1Presale (verified, not a proxy): each deposit''s allowlist signature is recovered with ecrecover
    and must equal the immutable SIGNER set only in the constructor (no setter or upgrade, no ERC-1271). PQ-17 fixed-signer,
    INFORMATIONAL, impact liveness, unfixed: third-party, whose users: buyers send the transaction with the signer''s
    allowlist signature and cannot make that key vouch; if the signer''s account takes real code the empty recovery
    fails the check and deposits stop. The signed path is live at the block (paused() false, stage 0 has 699,970
    of 700,000 tokens left, the ETH and stablecoin price checks pass); the signer 0xb117...8f44 has no code at the
    block. Refuter agreed with no objection; no correction by the reader.'
- who: "reader-198"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Deposits need the immutable allowlist signer's ECDSA signature; if its account takes real code recovery reverts for buyers, who cannot make it vouch; the sale is live; checks pass."
  claims: "8e0481b9e9b8f7adef017962d1bb58862933dc1bdd2b07391269c1b79f571a94"
related: []
---

## What happens

EB1Presale sells tokens for ETH, USDC or USDT; deposits need its fixed signer's signature. If the signer's account takes real code, recovery reverts and buyers cannot deposit; warming does not help and they cannot make the signer vouch. Deposits are live: not paused, tokens left, price checks pass.

## Evidence

- The [verified source](https://etherscan.io/address/0xb34d2dbc1a86fa1f407ba3375eaf74c044619084#code) sets the signer in the constructor and checks each deposit's allowlist signature with ECDSA against it.
- The [sale](https://etherscan.io/address/0xb34d2dbc1a86fa1f407ba3375eaf74c044619084#readContract) is live: not paused, the current stage has tokens left, and the ETH, USDC and USDT price checks pass.
- The [signer account](https://etherscan.io/address/0xb1170023799C4AdC7B6E6c6bB30CF84908ea8F44) has no code at the block; the contract has no ERC-1271 path and no function that replaces the signer.

## Reviewer notes

### Mechanism

depositUSDC, depositUSDT and depositCoin (EB1Presale.sol 4687-4806) are public and call _verifyAllowlist (5026-5063) first, with the caller as buyer. _verifyAllowlist builds the EIP-712 digest of the Allow struct, calls ECDSA.recover(digest, signature) (5058) and requires the result to equal the immutable SIGNER (5059), else it reverts; it then increments the buyer's nonce. SIGNER is immutable (4610), assigned once in the constructor (4636); no function can write it, the contract is not a proxy, and the owner (0x2ae2...ece1, an EOA) can only pause, unpause, set or add stages and rescue funds. OpenZeppelin's ECDSA.recover calls ecrecover (1402), returns InvalidSignature when the recovered address is zero (1403-1405) and reverts with ECDSAInvalidSignature (1426-1427). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so every deposit reverts once the signer's account takes real code; an EIP-7702 delegation still recovers. The buyer sends the transaction, so the signer's code cannot run first to vouch and warming changes only the recovery gas (third-party). The path is live: paused() is false, stageIterator is 0 of 4, stage 0 holds 699,970 of 700,000 tokens, isPresaleEnded() is false, and calculateExpectedTokens succeeds for ETH, USDC and USDT at the block. The owner can pause or unpause and add stages, but no one can replace SIGNER.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the source recovers with ECDSA and compares with SIGNER, and neither isValidSignature selector is in the code.
- Ruled out: a way to replace the key: SIGNER is immutable and assigned only in the constructor, the contract is not a proxy, and setSigner is absent.
- Ruled out: a direct deposit without a signature: all three deposit functions call _verifyAllowlist first; no other function credits balances.
- Ruled out: a closed path: paused() is false, getCurrentStage() shows stage 0 with 699,970 tokens left, isPresaleEnded() is false, and the ETH, USDC and USDT price checks pass.
- Ruled out: a nonce, deadline or cap that closes the path: the signer chooses the nonce and deadline, a buyer's nonce starts at 0, and the stage has tokens left.
- Ruled out: a warm signer or a vouch: buyers send the transaction, so the signer's code cannot run first; warming changes only the recovery gas.
- Ruled out: a signer that is already a contract: SIGNER() is 0xb117...8f44 and the account has no code at the block.
- Ruled out: a pause nobody can lift: pause and unpause are onlyOwner and the owner 0x2ae2...ece1 is an EOA at the block.
- Ruled out: a signature another party already acted on: the allowlist signature authorizes the buyer's own deposit and is checked in that transaction.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
