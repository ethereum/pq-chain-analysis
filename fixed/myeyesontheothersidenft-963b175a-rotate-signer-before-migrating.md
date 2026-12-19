---
id: myeyesontheothersidenft-963b175a-rotate-signer-before-migrating
format: 2
title: 'MyEyesOnTheOthersideNFT: replace the signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: "Round 5's allocation (297) equals totalMintedInRound (297); no role or wallet can mint. The owner can raise it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x963b175a1b0d82ffdb4c4a30c9b6f296660c9cfe'
  name: MyEyesOnTheOthersideNFT
  code: verified
  code_url: https://etherscan.io/address/0x963b175a1b0d82ffdb4c4a30c9b6f296660c9cfe#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfa3aeaeaf8bd72fd0437111ed26daa4ae8880386'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x963b175a1b0d82ffdb4c4a30c9b6f296660c9cfe'
  file: contracts/MyEyesOnTheOthersideNFT.sol
  line: 295
  has: require(_recoverAddress(combined_nonce, v, r, s) == _signer, "Invalid signature");
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x963b175a1b0d82ffdb4c4a30c9b6f296660c9cfe'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x963b175a1b0d82ffdb4c4a30c9b6f296660c9cfe'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x963b175a1b0d82ffdb4c4a30c9b6f296660c9cfe'
  file: contracts/MyEyesOnTheOthersideNFT.sol
  line: 147
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x2cd251df10e585c8b683881bd656cfb90e43f7d9'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: round-gate
  source: '0x963b175a1b0d82ffdb4c4a30c9b6f296660c9cfe'
  file: contracts/MyEyesOnTheOthersideNFT.sol
  lines:
  - 427
  - 428
  has: if (totalMintedInRound[currentRound] >= roundAllocations[roundAllocationsSetId][currentRound]) return 0;
  says: maxMintableForRole, which gates mint for every role, returns 0 once the round's allocation is used up
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: round-value
  call: '0x963b175a1b0d82ffdb4c4a30c9b6f296660c9cfe'
  fn: totalMintedInRound(uint8)(uint256)
  args:
  - '5'
  is: '297'
  says: totalMintedInRound(5) is 297 at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: allocation-value
  call: '0x963b175a1b0d82ffdb4c4a30c9b6f296660c9cfe'
  fn: roundAllocations(uint16,uint8)(uint256)
  args:
  - '1'
  - '5'
  is: '297'
  says: roundAllocations(1,5) is also 297, equal to totalMintedInRound(5)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: round-setter
  source: '0x963b175a1b0d82ffdb4c4a30c9b6f296660c9cfe'
  file: contracts/MyEyesOnTheOthersideNFT.sol
  line: 235
  has: function addRoundAllocation(uint8 round, uint256 allocation, bool replace) public onlyOwner
  says: The owner can raise the round's allocation
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x963b175a1b0d82ffdb4c4a30c9b6f296660c9cfe'
  fn: owner()(address)
  is: '0xfa3Aeaeaf8bD72fd0437111Ed26daa4Ae8880386'
  says: The owner can reopen mint and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xfa3aeaeaf8bd72fd0437111ed26daa4ae8880386'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xfa3aeaeaf8bd72fd0437111ed26daa4ae8880386'
  min: 1
  says: The owner's transaction count at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: currentRound() is 5 on the node; totalMintedInRound(5)=297 meets roundAllocations(1,5)=297 (line 427); owner (codeless EOA) can raise it with addRoundAllocation"
  claims: "624fd5f7cb7b6083d24c11c46e68c47bd5ee19cfe1dcc01dc1d5d440c3187171"
related: []
---

## What happens

mint needs maxMintableForTxForRole(sender, role) >= quantity; that is 0 for every role once totalMintedInRound >= roundAllocations, both 297 for round 5. The owner can raise it with addRoundAllocation; then mint checks an ECDSA signature, failing if the signer takes real code.

## Evidence

- [mint](https://etherscan.io/address/0x963b175a1b0d82ffdb4c4a30c9b6f296660c9cfe#code) requires maxMintableForTxForRole(sender, role) >= quantity, 0 once the round's allocation is used.
- [addRoundAllocation](https://etherscan.io/address/0x963b175a1b0d82ffdb4c4a30c9b6f296660c9cfe#code) raises the round's allocation; only the owner can call it.
- totalMintedInRound(5) and roundAllocations(1,5) are both 297; the owner is [0xfa3A…0386](https://etherscan.io/address/0xfa3aeaeaf8bd72fd0437111ed26daa4ae8880386), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/MyEyesOnTheOthersideNFT.sol, line 287) recovers a signer on line 295 and tests it on line 295 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/MyEyesOnTheOthersideNFT.sol, line 147) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mint (line 287) needs maxMintableForTxForRole >= quantity, which returns 0 once totalMintedInRound >= roundAllocations (line 427); both are 297 for round 5. The owner, an account without code that has sent transactions, can reopen it with addRoundAllocation (line 235); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states round 5's used-up allocation and the owner's addRoundAllocation that reopens mint; migration notice and rating stand.
