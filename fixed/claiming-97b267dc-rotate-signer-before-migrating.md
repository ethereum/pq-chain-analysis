---
id: claiming-97b267dc-rotate-signer-before-migrating
format: 2
title: 'Claiming: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The claim contract has no THINK to pay out. Funding it can reopen the signed claim."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97b267dccef3d777518f3f36428df24428125075'
  name: Claiming
  code: verified
  code_url: https://etherscan.io/address/0x97b267dccef3d777518f3f36428df24428125075#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x97b267dccef3d777518f3f36428df24428125075'
  file: src/Cryptography.sol
  line: 22
  has: address signer_ = extractSigner(data, signature);
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x97b267dccef3d777518f3f36428df24428125075'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x97b267dccef3d777518f3f36428df24428125075'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x97b267dccef3d777518f3f36428df24428125075'
  file: src/Cryptography.sol
  line: 23
  has: return signer == signer_;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x97b267dccef3d777518f3f36428df24428125075'
  file: src/Claiming.sol
  line: 129
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x97b267dccef3d777518f3f36428df24428125075'
  fn: signer()(address)
  is: '0xafb3aa16e3e420f5c9e0cf1bf8db42fb81abf69d'
  says: The signer it keeps in storage is 0xafb3aa16e3e420f5c9e0cf1bf8db42fb81abf69d at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xafb3aa16e3e420f5c9e0cf1bf8db42fb81abf69d'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-1
  source: '0x97b267dccef3d777518f3f36428df24428125075'
  file: src/Claiming.sol
  line: 85
  has: ThinkToken.safeTransfer(receiver, amount)
  says: The direct claim pays from this contract
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  source: '0x97b267dccef3d777518f3f36428df24428125075'
  file: src/Claiming.sol
  line: 97
  has: ThinkToken.safeTransfer
  says: The staking path draws on the same balance
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  source: '0x97b267dccef3d777518f3f36428df24428125075'
  file: src/Claiming.sol
  line: 146
  has: onlyRole(MANAGER_ROLE)
  says: A manager can deposit
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-4
  source: '0x97b267dccef3d777518f3f36428df24428125075'
  file: src/Claiming.sol
  line: 147
  has: ThinkToken.safeTransferFrom
  says: Deposits fund this contract
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-5
  call: '0x97b267dccef3d777518f3f36428df24428125075'
  fn: ThinkToken()(address)
  is: '0xf9ff95468cb9a0cd57b8542bbc4c148e290ff465'
  says: The token both paths transfer
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-6
  call: '0xf9ff95468cb9a0cd57b8542bbc4c148e290ff465'
  fn: balanceOf(address)(uint256)
  args:
  - '0x97b267dccef3d777518f3f36428df24428125075'
  is: 0
  says: The contract holds none of the required token
  for:
  - what
  - justification
  - evidence-1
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySignature (src/Cryptography.sol:22-23) compares the ECDSA recovery with the stored signer 0xafb3\u2026f69d, which has no code; MULTISIG_ROLE can change it with setSigner (src/Claiming.sol:129)."
  claims: "61f08c7cd837bb1cfaeab257331b8b2fe373abe93908dba4b47e8168fddc835b"
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both payout paths draw from the same empty THINK balance; deposits replenish that balance."
  claims: "0b3bb38b6a741f822aa84f2343721a671a4eb1e156a0ae8d55b54325e7e35cf1"
related: []
---

## What happens

Neither a direct claim nor a claim to stake can transfer a positive amount because Claiming holds no THINK. Funding the contract restores the balance needed for a signed claim. If the signer then takes real code its ECDSA signatures fail; an EIP-7702 delegation still works.

## Evidence

- [claim and claimToStake](https://etherscan.io/address/0x97b267dccef3d777518f3f36428df24428125075#code) both transfer THINK from the claim contract, which has a zero balance.
- [setSigner](https://etherscan.io/address/0x97b267dccef3d777518f3f36428df24428125075#code) changes the signer; only a role holder can call it.
- The signer at the block is [0xafb3…f69d](https://etherscan.io/address/0xafb3aa16e3e420f5c9e0cf1bf8db42fb81abf69d), an account without code.

## Reviewer notes

### Mechanism

verifySignature (src/Cryptography.sol, line 17) recovers a signer on line 22 and tests it on line 23 against the signer it keeps in storage (signer() returns 0xafb3aa16e3e420f5c9e0cf1bf8db42fb81abf69d). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/Claiming.sol, line 129) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The ordinary claim avoids the staking vault but still transfers the same token. A manager can deposit THINK; direct token funding also supplies the balance.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: checked the signed path at the card block and recorded its reopening condition.
