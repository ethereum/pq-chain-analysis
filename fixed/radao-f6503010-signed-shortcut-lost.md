---
id: radao-f6503010-signed-shortcut-lost
format: 2
title: 'XRUNE Voting Token: signed votes fail for accounts with real code'
status: confirmed
severity: INFORMATIONAL
justification: Only the signed vote is lost for a voter whose account takes real code; the direct vote stays, and
  no vote is live.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf6503010ea86a27cfab075c6fbe97b12cdd68275'
  name: RaDAO
  code: verified
  code_url: https://etherscan.io/address/0xfb96ae0b583eecf04a0a5f5cf2e7b0f443ff4f46#code
  proxy_of: '0xfb96ae0b583eecf04a0a5f5cf2e7b0f443ff4f46'
  copies: 2
  family: 4de97c2b8f86f20d25d885787ea26925
  upgradeable: 'no'
value:
  usd: 4
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters to vote with a direct call to vote, not by signature, before their account takes real code.
evidence_level: source
checks:
- id: name
  call: '0xf6503010ea86a27cfab075c6fbe97b12cdd68275'
  fn: name()(string)
  is: XRUNE Voting Token
  says: the voting token is named XRUNE Voting Token
  for:
  - what
- id: src-direct
  source: '0xfb96ae0b583eecf04a0a5f5cf2e7b0f443ff4f46'
  file: contracts/RaDAO.sol
  lines:
  - 378
  - 379
  has: address voter = msg.sender; if (r != 0x00000000000000000000000000000000) {
  says: vote counts the caller when r is zero, and takes the signed path otherwise
  for:
  - action
  - what
- id: src-recover
  source: '0xfb96ae0b583eecf04a0a5f5cf2e7b0f443ff4f46'
  file: contracts/RaDAO.sol
  lines:
  - 385
  - 386
  has: voter = ecrecover(digest, v, r, s); require(voter != address(0), "invalid signature");
  says: the signed vote counts whatever ecrecover returns, and refuses only the zero address
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  selector: '0xfb96ae0b583eecf04a0a5f5cf2e7b0f443ff4f46'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the ERC-1271 selector is absent from the code that runs
  for:
  - evidence-1
  - justification
  - what
- id: no1271b
  selector: '0xfb96ae0b583eecf04a0a5f5cf2e7b0f443ff4f46'
  fn: isValidSignature(bytes,bytes)(bytes4)
  absent: true
  says: the legacy ERC-1271 selector is absent from the code that runs
  for:
  - evidence-1
  - justification
  - what
- id: ended0
  call: '0xf6503010ea86a27cfab075c6fbe97b12cdd68275'
  fn: proposal(uint256)(uint256,address,string,uint256,uint256,uint256,uint256)
  args:
  - 0
  is:
  - 0
  - '0x2b0A6d28CE1d149201323971a8BDC544795cf7eB'
  - First Proposal
  - 1625534039
  - 1625534639
  - 1625534699
  - 0
  says: proposal 0 ended at time 1625534639
  for:
  - evidence-2
  - what
- id: ended1
  call: '0xf6503010ea86a27cfab075c6fbe97b12cdd68275'
  fn: proposal(uint256)(uint256,address,string,uint256,uint256,uint256,uint256)
  args:
  - 1
  is:
  - 1
  - '0x2b0A6d28CE1d149201323971a8BDC544795cf7eB'
  - Deposit 50000.0 DAI into AAVE
  - 1625535619
  - 1625536219
  - 1625536279
  - 0
  says: proposal 1 ended at time 1625536219
  for:
  - evidence-2
  - what
- id: ended2
  call: '0xf6503010ea86a27cfab075c6fbe97b12cdd68275'
  fn: proposal(uint256)(uint256,address,string,uint256,uint256,uint256,uint256)
  args:
  - 2
  is:
  - 2
  - '0x2b0A6d28CE1d149201323971a8BDC544795cf7eB'
  - 'Poll: Flag Color'
  - 1625536350
  - 1625536950
  - 1625537010
  - 0
  says: proposal 2 ended at time 1625536950
  for:
  - evidence-2
  - justification
  - what
- id: stamp
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's time is 1794969479, after every end time
  for:
  - evidence-2
  - what
- id: supply
  call: '0xf6503010ea86a27cfab075c6fbe97b12cdd68275'
  fn: totalSupply()(uint256)
  is: 0
  says: no voting tokens exist
  for:
  - evidence-2
  - justification
  - what
- id: wrapped
  call: '0xf6503010ea86a27cfab075c6fbe97b12cdd68275'
  fn: totalWrapped()(uint256)
  is: 0
  says: no wrapped tokens are locked
  for:
  - what
- id: layout
  storage: '0xf6503010ea86a27cfab075c6fbe97b12cdd68275'
  slot: '0x8e1fee8c88a9e04123b21e90cae2727a7715bf522a1e46eb5934ccd05203a6ba'
  is: '0x0000000000000000000000000000000000000000000000000000000060e3b9b6'
  says: this slot holds proposal 2's end time, 1625536950
  for:
  - evidence-3
- id: sig-real
  call: '0xf6503010ea86a27cfab075c6fbe97b12cdd68275'
  fn: vote(uint256,uint256,uint8,bytes32,bytes32)
  args:
  - 2
  - 0
  - 28
  - '0x98255eef65299e97a5ad2a2b0906ac26feaeabe44fc5c1670e5c7aa039565aeb'
  - '0x3ceeee448a6b0d8eb621f4c9ab52fe6e08a9e79b4c7a5922ff3e8f17949b5511'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: voting ended or already voted
  says: a vote signed by a throwaway key is refused at the real state because proposal 2 has ended
  for:
  - evidence-3
- id: sig-live
  call: '0xf6503010ea86a27cfab075c6fbe97b12cdd68275'
  fn: vote(uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - 2
  - 0
  - 28
  - '0x98255eef65299e97a5ad2a2b0906ac26feaeabe44fc5c1670e5c7aa039565aeb'
  - '0x3ceeee448a6b0d8eb621f4c9ab52fe6e08a9e79b4c7a5922ff3e8f17949b5511'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xf6503010ea86a27cfab075c6fbe97b12cdd68275':
      stateDiff:
        '0x8e1fee8c88a9e04123b21e90cae2727a7715bf522a1e46eb5934ccd05203a6ba': '0x00000000000000000000000000000000000000000000000000000000ffffffff'
  is: []
  says: with proposal 2's end time moved forward, the same signed vote runs
  for:
  - evidence-3
  - what
- id: bad-sig
  call: '0xf6503010ea86a27cfab075c6fbe97b12cdd68275'
  fn: vote(uint256,uint256,uint8,bytes32,bytes32)
  args:
  - 2
  - 0
  - 0
  - '0x98255eef65299e97a5ad2a2b0906ac26feaeabe44fc5c1670e5c7aa039565aeb'
  - '0x3ceeee448a6b0d8eb621f4c9ab52fe6e08a9e79b4c7a5922ff3e8f17949b5511'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xf6503010ea86a27cfab075c6fbe97b12cdd68275':
      stateDiff:
        '0x8e1fee8c88a9e04123b21e90cae2727a7715bf522a1e46eb5934ccd05203a6ba': '0x00000000000000000000000000000000000000000000000000000000ffffffff'
  reverts_with: invalid signature
  says: with the end time moved forward, a malformed signature is refused
  for:
  - notes
- id: dir-real
  call: '0xf6503010ea86a27cfab075c6fbe97b12cdd68275'
  fn: vote(uint256,uint256,uint8,bytes32,bytes32)
  args:
  - 2
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: voting ended or already voted
  says: a direct vote is refused at the real state because proposal 2 has ended
  for:
  - evidence-3
- id: dir-live
  call: '0xf6503010ea86a27cfab075c6fbe97b12cdd68275'
  fn: vote(uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - 2
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xf6503010ea86a27cfab075c6fbe97b12cdd68275':
      stateDiff:
        '0x8e1fee8c88a9e04123b21e90cae2727a7715bf522a1e46eb5934ccd05203a6ba': '0x00000000000000000000000000000000000000000000000000000000ffffffff'
    '0x1111111111111111111111111111111111111111':
      code: '0x00'
  is: []
  says: with the end time moved forward, a direct vote from an account with real code runs
  for:
  - action
  - evidence-3
  - justification
  - what
- id: minprop
  call: '0xf6503010ea86a27cfab075c6fbe97b12cdd68275'
  fn: minBalanceToPropose()(uint256)
  is: 100000000000000000000
  says: a proposal needs voting power of 1e20
  for:
  - notes
- id: src-propose
  source: '0xfb96ae0b583eecf04a0a5f5cf2e7b0f443ff4f46'
  file: contracts/RaDAO.sol
  line: 336
  has: require(voters.votesAt(msg.sender, snapshotId) >= minBalanceToPropose, "<balance");
  says: a proposer needs enough voting power at the snapshot
  for:
  - notes
- id: src-lock
  source: '0xfb96ae0b583eecf04a0a5f5cf2e7b0f443ff4f46'
  file: contracts/RaDAO.sol
  lines:
  - 203
  - 205
  has: function lock(uint amount) external { require(address(wrappedToken) != address(0), "!wrapped"); safeTransferFrom(wrappedToken,
    msg.sender, address(this), amount);
  says: anyone can lock the wrapped token to be minted voting tokens
  for:
  - notes
- id: count
  call: '0xf6503010ea86a27cfab075c6fbe97b12cdd68275'
  fn: proposalsCount()(uint256)
  is: '3'
  says: the contract holds three proposals, ids 0 to 2
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f6503010, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-50, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Voting with ecrecover only and no ERC-1271 selector in the implementation, the direct vote with
    r = 0 still works; dormant at the block (proposalsCount is 3 and proposals 0 to 2 have ended, totalSupply 0),
    shown by a differential with a stateDiff override of proposal 2''s end-time slot (the storage layout is checked).
    The refuter notes the wrapped token is set so anyone can lock it, mint voting tokens and start a proposal: dormant,
    not closed for good, which the card says. PQ-19, INFORMATIONAL (was LOW). Reader correction after the reviewer''s
    rejection (unproven): added the proposalsCount check so ''all three proposals'' is read; the refuter agreed
    on the draft before that edit, with no objections.'
- who: "reader-50"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: proposalsCount() is 3 (count), ids 0-2 all ended before block time (ended0-2, stamp), supply 0; vote uses ecrecover with no ERC-1271 (RaDAO.sol:385-386, no1271a/b), direct path stays"
  claims: "f99110232893926844a0ab5a167bcf52800f0597362e2dca5cdcf9505ae3fef2"
related: []
---

## What happens

XRUNE Voting Token voters vote by signature or by a direct call. The signed vote uses the address ecrecover returns and never asks ERC-1271, so a voter whose account takes real code loses it; the direct call still works. All three proposals ended and no voting tokens exist: voting is dormant.

## Evidence

- [vote](https://etherscan.io/address/0xfb96ae0b583eecf04a0a5f5cf2e7b0f443ff4f46#code) takes the address ecrecover returns and rejects only the zero address.
- The [three proposals](https://etherscan.io/address/0xf6503010ea86a27cfab075c6fbe97b12cdd68275#readProxyContract) ended before the block read, and the voting token's total supply is zero.
- With a live proposal set by an override, [a direct vote](https://etherscan.io/address/0xfb96ae0b583eecf04a0a5f5cf2e7b0f443ff4f46#code) from an account with real code runs, and so does a signed vote.

## Reviewer notes

### Mechanism

src-direct and src-recover show vote taking msg.sender when r is zero, otherwise the ecrecover result, rejecting only the zero address. no1271a and no1271b show neither ERC-1271 selector in the implementation code. layout ties the override slot to proposal 2's end time. sig-live and dir-live run the signed and the direct vote with that end time moved forward; dir-real and sig-real show the same calls refused at the real state; bad-sig shows a malformed signature refused.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for voters with code: no1271a and no1271b find neither selector, and src-recover shows no branch.
- Ruled out: A path closed for good: src-lock and src-propose show new voting power and new proposals can still arise, so the card says dormant.
- Ruled out: No direct path: src-direct and dir-live show the direct call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
