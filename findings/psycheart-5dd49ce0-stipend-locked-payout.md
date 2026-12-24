---
id: psycheart-5dd49ce0-stipend-locked-payout
format: 2
title: 'PsycheArt pays its breeding bonus only by a transfer its owner sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the owner shares out the last bonus, by transfer; one coded breeder makes it revert for all ten.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x5dd49ce0417db66cd3ed10a350752f508101889b"
  name: "PsycheArt"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5dd49ce0417db66cd3ed10a350752f508101889b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xfdcece98151bad94001788e0b023201d0a33edd7"
value:
  usd: 1268
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay with call, or let breeders claim; until then a breeder should keep its account free of code that can''t take 2,300 gas.'
evidence_level: source
checks:
- id: record
  source: '0x5dd49ce0417db66cd3ed10a350752f508101889b'
  file: PsycheArt.sol
  line: 1474
  has: '_lastBreedAddress[9] = sender;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x5dd49ce0417db66cd3ed10a350752f508101889b'
  file: PsycheArt.sol
  line: 1557
  has: 'payable(_lastBreedAddress[i]).transfer(eachBonus);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: last
  call: '0x5dd49ce0417db66cd3ed10a350752f508101889b'
  fn: lastBreedTime()(uint256)
  is: 0
  says: 'nobody has bred yet'
  for: [evidence-2, notes]
- id: bonus
  call: '0x5dd49ce0417db66cd3ed10a350752f508101889b'
  fn: currentBonus()(uint256)
  is: 423000000000000000
  says: 'the bonus set aside'
  for: [evidence-2, whose, notes]
- id: next
  call: '0x5dd49ce0417db66cd3ed10a350752f508101889b'
  fn: nextTokenId()(uint256)
  is: 48
  says: '47 tokens have been minted'
  for: [evidence-2, notes]
- id: owner
  call: '0x5dd49ce0417db66cd3ed10a350752f508101889b'
  fn: owner()(address)
  is: '0xfdcece98151bad94001788e0b023201d0a33edd7'
  says: 'the owner is 0xfdcece98'
  for: [justification, evidence-1, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x5dd49ce0417db66cd3ed10a350752f508101889b']
  is: 846000000000000000
  says: 'the contract holds 0.846 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a299e5-5ddf-7389-8c30-19216bdda03e, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: distributeBonus is onlyOwner and pays the last ten breeders by transfer (1557); breeding hasn't started, so dormant as the card says"
  claims: "3ae9bfeb57b99d3d38c72f9c95e74226b56cd3140a524ad7c081fc26cae6b6f6"
related: []
---

## What happens

PsycheArt sets part of its sales aside as a bonus for holders who breed tokens. When breeding ends, only its owner can share the last bonus among the last ten breeders, with transfer. If one of their accounts has code that can't take the 2,300-gas stipend, the call reverts for all ten.

## Evidence

- [distributeBonus](https://etherscan.io/address/0x5dd49ce0417db66cd3ed10a350752f508101889b#code) is for the owner alone; it pays ten stored breeders with transfer, so one refusal reverts the call.
- [The contract](https://etherscan.io/address/0x5dd49ce0417db66cd3ed10a350752f508101889b#code) holds 0.846 ETH, set aside for the bonus. Breeding hasn't started: 47 tokens have been minted.

## Reviewer notes

### Mechanism

breed stores msg.sender among the last ten breeders (line 1474). Once nobody has bred for a set time, distributeBonus, only for the owner, sends each stored breeder an equal share (line 1557) and then the rest of the balance to the team's wallet. A refusal reverts everything. No other function pays the bonus out or withdraws the ETH.

At the block: balance 0.846 ETH, currentBonus 0.423 ETH, lastBreedTime 0, next token number 48. Dormant: the first generation has to sell out and be bred before anyone is owed the bonus.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Not executed: the payout was read in the source, not run.
- Ruled out: a claim only a breeder can make: none for this bonus.
- Ruled out: an owner rescue: distributeBonus is the only way out.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4469: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
