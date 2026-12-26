---
id: miningtoken-bac2dc4f-stipend-locked-payout
format: 2
title: 'One holder''s code locks the mining payouts of all token holders'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the owner pays holders, all in one call by transfer; one coded holder makes the payout revert for everyone.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xbac2dc4fe58f1f3382f036b1cb8d92591e0c135f"
  name: "MiningToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbac2dc4fe58f1f3382f036b1cb8d92591e0c135f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe53408a5edee1bdee473114871d03b7c11fb501c"
value:
  usd: 300
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Have the owner pay out before a holder''s account takes code that refuses 2,300 gas, or move the tokens to a plain account.'
evidence_level: source
checks:
- id: record
  source: '0xbac2dc4fe58f1f3382f036b1cb8d92591e0c135f'
  file: MiningToken.sol
  line: 162
  has: 'holders[num_holders++]=_to;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xbac2dc4fe58f1f3382f036b1cb8d92591e0c135f'
  file: MiningToken.sol
  line: 190
  has: 'holders[i].transfer((bal * perToken)-powercost);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0xe53408a5edee1bdee473114871d03b7c11fb501c'
  data: '0x00000000'
  from: '0xe53408a5edee1bdee473114871d03b7c11fb501c'
  override:
    '0xe53408a5edee1bdee473114871d03b7c11fb501c':
      code: '0x36600557005b73b9c69110b890966eb7561c4ec012e096a8c16cf231611fe0527f3e56f9f900000000000000000000000000000000000000000000000000000000610000527f0000012c00000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073bac2dc4fe58f1f3382f036b1cb8d92591e0c135f5af161200052611fe05173b9c69110b890966eb7561c4ec012e096a8c16cf23103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000016346a11dd9468f'
  says: 'the owner''s getPayout pays a stored holder 0.1 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xe53408a5edee1bdee473114871d03b7c11fb501c'
  data: '0x00000000'
  from: '0xe53408a5edee1bdee473114871d03b7c11fb501c'
  override:
    '0xe53408a5edee1bdee473114871d03b7c11fb501c':
      code: '0x36600557005b73b9c69110b890966eb7561c4ec012e096a8c16cf231611fe0527f3e56f9f900000000000000000000000000000000000000000000000000000000610000527f0000012c00000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073bac2dc4fe58f1f3382f036b1cb8d92591e0c135f5af161200052611fe05173b9c69110b890966eb7561c4ec012e096a8c16cf23103612020526040612000f3'
    '0xb9c69110b890966eb7561c4ec012e096a8c16cf2':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: owner
  storage: '0xbac2dc4fe58f1f3382f036b1cb8d92591e0c135f'
  slot: '0x0'
  is: '0x000000000000000000000000e53408a5edee1bdee473114871d03b7c11fb501c'
  says: 'the owner is 0xe53408a5'
  for: [justification, evidence-1, notes]
- id: payee-code
  code: '0xb9c69110b890966eb7561c4ec012e096a8c16cf2'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xbac2dc4fe58f1f3382f036b1cb8d92591e0c135f']
  is: 200002549073480994
  says: 'the contract holds 0.2 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a631-5b89-72d1-9867-e512c78ced02, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getPayout (line 190) pays every holder by transfer in one loop; push-coded reverts; a holder with no tokens is skipped, as the notes say"
  claims: "1c92526ceeb425d22329e4b25943da67badb2aad9a4d52490ce07be6e81d5179"
related: []
---

## What happens

MiningToken shares the income of a set of graphics cards among its token holders. Only its owner can pay it out, to all holders in one call, with transfer. If one holder's account has code that can't take the 2,300-gas stipend, the payout reverts and no holder is paid.

## Evidence

- [getPayout](https://etherscan.io/address/0xbac2dc4fe58f1f3382f036b1cb8d92591e0c135f#code) is for the owner alone; it pays every stored holder with transfer in one loop, so one refusal reverts all.
- [The contract](https://etherscan.io/address/0xbac2dc4fe58f1f3382f036b1cb8d92591e0c135f#code) holds 0.2 ETH that the owner can pay out now: 0.1000 ETH of it to the holder 0xb9c69110.

## Reviewer notes

### Mechanism

_transfer and mintTo store each new holder in `holders` (line 162). getPayout(etherPrice), onlyOwner, pays every holder its share less a power cost with transfer (line 190); selfDestruct does the same with a fixed share. A refusal reverts the call. A holder has no claim of its own. A coded holder can still move its tokens to a plain account, which takes its entry out of the next payout; if it can't or doesn't, everyone waits.

At the block: balance 0.2 ETH, owner 0xe53408a5. The last payout was in block 8,812,632 (October 2019), and ETH has arrived since. The simulated payee is 0xb9c69110 (no code).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim by a holder: none.
- Ruled out: an owner function that removes a holder: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5021: confirmed by a second reader: the payout path, its sender and what a refusal leaves read again; every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
