---
id: pixelmonstaking-217b53f8-rotate-signer-before-migrating
format: 2
title: 'PixelmonStaking: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Staking is paused. If the owner unpauses it, a signer with real code breaks staking.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x217b53f8a059a5768aef26034b4a4ed2018d70f2'
  name: PixelmonStaking
  code: verified
  code_url: https://etherscan.io/address/0x217b53f8a059a5768aef26034b4a4ed2018d70f2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf0a72a215636930c369e220c9ff69861e721103a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use setSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x217b53f8a059a5768aef26034b4a4ed2018d70f2'
  file: contracts/PixelmonStaking.sol
  line: 225
  has: address signer = verifyStakingSignature(_tokenIds, msg.sender, _signature);
  says: stake recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x217b53f8a059a5768aef26034b4a4ed2018d70f2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x217b53f8a059a5768aef26034b4a4ed2018d70f2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x217b53f8a059a5768aef26034b4a4ed2018d70f2'
  file: contracts/PixelmonStaking.sol
  line: 228
  has: require(hasRole(SIGNER_ROLE, signer), "Signature invalid or unauthorized");
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x217b53f8a059a5768aef26034b4a4ed2018d70f2'
  file: 'contracts/PixelmonStaking.sol'
  lines:
  - 110
  - 111
  has: 'function setSigner(address _signer) external onlyOwner { _grantRole(SIGNER_ROLE, _signer);'
  says: setSigner, which only the owner can call, gives another key the signing role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xb38cd82a22db66c5de778481d9748623299333d7'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x217b53f8a059a5768aef26034b4a4ed2018d70f2'
  file: 'contracts/PixelmonStaking.sol'
  lines:
  - 215
  - 218
  has: 'function stake(uint256[] calldata _tokenIds, bytes calldata _signature) external nonReentrant whenNotPaused'
  says: 'stake, the signed entry, carries the whenNotPaused guard'
  for:
  - what
  - justification
  - notes
- id: guard-modifier
  source: '0x217b53f8a059a5768aef26034b4a4ed2018d70f2'
  file: 'contracts/PixelmonStaking.sol'
  lines:
  - 87
  - 89
  has: 'modifier whenNotPaused() { if (paused) { revert Paused();'
  says: 'whenNotPaused reverts while paused is true'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x217b53f8a059a5768aef26034b4a4ed2018d70f2'
  fn: 'paused()(bool)'
  is: true
  says: 'At the block paused() is true, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x217b53f8a059a5768aef26034b4a4ed2018d70f2'
  file: 'contracts/PixelmonStaking.sol'
  line: 122
  has: 'function unpause() external onlyOwner {'
  says: 'The owner can turn staking back on with unpause'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x217b53f8a059a5768aef26034b4a4ed2018d70f2'
  fn: 'owner()(address)'
  is: '0xf0a72a215636930c369e220c9ff69861e721103a'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0xf0a72a215636930c369e220c9ff69861e721103a'
  is: empty
  says: 'The owner has no code'
  for:
  - notes
- id: reward-token
  call: '0x8a3749936e723325c6b645a0901470cd9e790b94'
  fn: 'ownerOf(uint256)(address)'
  args:
  - 6100
  is: '0xf6b513b779289f960ed55e08303de5865ca7c633'
  says: 'The next reward token, number 6100 of the trainer contract, is held by another address, not by the staking contract'
  for:
  - notes
- id: reward-next
  call: '0x217b53f8a059a5768aef26034b4a4ed2018d70f2'
  fn: 'rangeOneCurrentTokenId()(uint32)'
  is: 6100
  says: 'The next reward token stake would send is number 6100'
  for:
  - notes
- id: reward-contract
  call: '0x217b53f8a059a5768aef26034b4a4ed2018d70f2'
  fn: 'pixelmonTrainerContract()(address)'
  is: '0x8a3749936e723325c6b645a0901470cd9e790b94'
  says: 'The reward tokens come from this trainer contract'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stake needs a SIGNER_ROLE signature (PixelmonStaking.sol:225-228) and is paused at the block; the owner EOA can unpause (line 122) and add a signer with setSigner (lines 110-111, onlyOwner)"
  claims: "f486b72c263ab2c7030ff1653dcfbd299ab0152cf669583f14ea313e5bea4c5b"
related: []
---

## What happens

PixelmonStaking checks the ECDSA signature of a holder of its signing role for staking, but staking is paused. The owner can unpause it; then a signer that takes real code breaks staking. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [stake](https://etherscan.io/address/0x217b53f8a059a5768aef26034b4a4ed2018d70f2#code) recovers the signature with ECDSA and accepts only a holder of its signing role; the code never asks that account.
- [setSigner and unpause](https://etherscan.io/address/0x217b53f8a059a5768aef26034b4a4ed2018d70f2#code) add a signer and turn staking back on, which is paused; only the owner can call them.
- The address recovered in its latest signature check on record is [0xb38c…33d7](https://etherscan.io/address/0xb38cd82a22db66c5de778481d9748623299333d7), an account without code.

## Reviewer notes

### Mechanism

stake (contracts/PixelmonStaking.sol, line 215) recovers a signer on line 225 and tests it on line 228 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/PixelmonStaking.sol, line 110), which only the owner can call, gives another key the signing role. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so stake, the signed entry, reverts through whenNotPaused (line 218, the modifier at line 88). The owner, an account without code, can turn staking back on with unpause (line 122); the path is not closed for good. Staking also sends reward token 6100 of the trainer contract, which another address holds at the block, so a stake succeeds only once such tokens are in the contract again.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
