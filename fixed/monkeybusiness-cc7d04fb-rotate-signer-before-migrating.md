---
id: monkeybusiness-cc7d04fb-rotate-signer-before-migrating
format: 2
title: 'MonkeyBusiness: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is shut: no sale stage has started. The owner can start one; then a signer with real code breaks mints.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc7d04fb1e22319961adea67ddd18a3c99f888de'
  name: MonkeyBusiness
  code: verified
  code_url: https://etherscan.io/address/0xcc7d04fb1e22319961adea67ddd18a3c99f888de#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0f2a3fd782a8a1156231c39be4f5c99d70299607'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcc7d04fb1e22319961adea67ddd18a3c99f888de'
  file: MonkeyBusiness.sol
  line: 1722
  has: return signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcc7d04fb1e22319961adea67ddd18a3c99f888de'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcc7d04fb1e22319961adea67ddd18a3c99f888de'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xcc7d04fb1e22319961adea67ddd18a3c99f888de'
  file: MonkeyBusiness.sol
  line: 1675
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xcc7d04fb1e22319961adea67ddd18a3c99f888de'
  fn: signerAddress()(address)
  is: '0xccc6fb66b1a809ce3c7506ebb3c3ca02afa5d5f1'
  says: The signer it keeps in storage is 0xccc6fb66b1a809ce3c7506ebb3c3ca02afa5d5f1 at the block
  for:
  - action
  - notes
  - what
- id: signer-code
  code: '0xccc6fb66b1a809ce3c7506ebb3c3ca02afa5d5f1'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - notes
  - justification
  - what
- id: amount-condition
  source: '0xcc7d04fb1e22319961adea67ddd18a3c99f888de'
  file: MonkeyBusiness.sol
  line: 1790
  has: require(amount <= getMaxTokensAllowed(msg.sender, proof), "Not allowed to mint amount tokens");
  says: mint caps the amount at what the stage allows
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: stage-zero
  source: '0xcc7d04fb1e22319961adea67ddd18a3c99f888de'
  file: MonkeyBusiness.sol
  lines:
  - 1749
  - 1750
  has: if (!isWhitelistedForStage(target, proof)) { return 0;
  says: the allowance is 0 unless the caller is whitelisted for the stage
  for:
  - what
  - justification
  - notes
- id: stage-condition
  source: '0xcc7d04fb1e22319961adea67ddd18a3c99f888de'
  file: MonkeyBusiness.sol
  lines:
  - 1741
  - 1744
  has: '} else if (currentStage == PUBLIC_SALE) { return true; } else { return false;'
  says: no caller is whitelisted outside the VIP, pre-sale and public stages
  for:
  - what
  - justification
  - notes
- id: stage-now
  call: '0xcc7d04fb1e22319961adea67ddd18a3c99f888de'
  fn: currentStage()(uint8)
  is: 0
  says: the stage is 0 (NOT_STARTED_SALE) at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: stage-setter
  source: '0xcc7d04fb1e22319961adea67ddd18a3c99f888de'
  file: MonkeyBusiness.sol
  lines:
  - 1687
  - 1688
  has: function startPreSale() external onlyOwner { currentStage = PRE_SALE;
  says: the owner can start a sale stage
  for:
  - what
  - action
  - evidence-2
  - justification
  - notes
- id: sold
  call: '0xcc7d04fb1e22319961adea67ddd18a3c99f888de'
  fn: soldAmount()(uint256)
  is: 399
  says: 399 are sold, below the 4,344 for sale
  for:
  - notes
- id: owner
  call: '0xcc7d04fb1e22319961adea67ddd18a3c99f888de'
  fn: owner()(address)
  is: '0x0f2a3fd782a8a1156231c39be4f5c99d70299607'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x0f2a3fd782a8a1156231c39be4f5c99d70299607'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0x0f2a3fd782a8a1156231c39be4f5c99d70299607'
  min: 1
  says: the owner's account has sent transactions, so it can start a stage
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a25b90-a716-7080-a89e-66f95bdc85da, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Every claim settled: line 1722 recovers against stored signerAddress, node shows stage 0 with a live owner who can start a stage, and setSignerAddress rotates the key; PQ-17 fits."
  claims: "ddb441abae5e560a9e301e5cedc1c3a3eee844f95ffd0b8b0c8fd169088e95f0"
related: []
---

## What happens

MonkeyBusiness checks the stored signer's ECDSA signature for mints, but mint is shut at the block: no sale stage is set, so the allowed amount is zero. The owner can start a stage; then a signer that takes real code breaks mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0xcc7d04fb1e22319961adea67ddd18a3c99f888de#code) recovers the signature with ECDSA against the stored signer and caps the amount at what the current stage allows.
- [startPreSale, startVipSale and startPublicSale](https://etherscan.io/address/0xcc7d04fb1e22319961adea67ddd18a3c99f888de#code) start a stage; only the owner can call them.
- The stage is 0 (not started) at the block; the owner is [0x0f2a…9607](https://etherscan.io/address/0x0f2a3fd782a8a1156231c39be4f5c99d70299607), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (MonkeyBusiness.sol, line 1721) recovers a signer on line 1722 and tests it on line 1722 against the signer it keeps in storage (signerAddress() returns 0xccc6fb66b1a809ce3c7506ebb3c3ca02afa5d5f1). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (MonkeyBusiness.sol, line 1675) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mint requires amount <= getMaxTokensAllowed (line 1790), which returns 0 unless the caller is whitelisted for the stage (lines 1749-1750), and isWhitelistedForStage returns false outside the VIP, pre-sale and public stages (lines 1741-1744); currentStage() is 0 (not started) at the block, so no positive mint fits. The owner, an account without code that has sent transactions, can start a stage with startPreSale, startVipSale or startPublicSale (lines 1687-1697); 399 of 4,344 are sold. The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#508) states the unstarted sale stage and the owner's way to start one; migration notice and rating stand.
