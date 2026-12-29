---
id: monkestake-ed6552d7-fixed-signer
format: 2
title: "Staked Cool Monkes stay locked if the contract's fixed key takes real code"
status: confirmed
severity: CRITICAL
justification: "Stakers' NFTs would be locked for good: unstake needs the fixed key, and nothing replaces it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed6552d7e16922982bf80cf43090d71bb4ec2179'
  name: Monkestake
  project: cool-monkes
  label: 'Cool Monkes: Staking'
  code: verified
  code_url: https://etherscan.io/address/0xed6552d7e16922982bf80cf43090d71bb4ec2179#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbbaef1cf314755f3182fb8388061da3cf8724fee'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: "Before the signing key's account takes real code, have the owner return staked NFTs with emergencyRescue."
evidence_level: source
checks:
- id: enforcer
  source: '0xed6552d7e16922982bf80cf43090d71bb4ec2179'
  file: Monkestake.sol
  line: 63
  has: address public constant enforcerAddress = 0xD8A7fd1887cf690119FFed888924056aF7f299CE;
  says: the signing key is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify
  source: '0xed6552d7e16922982bf80cf43090d71bb4ec2179'
  file: Monkestake.sol
  line: 106
  has: return recoverSigner(ethSignedMessageHash, signature) == _signer;
  says: verify compares the ecrecover result with the expected signer, with no other path
  for:
  - evidence-1
  - justification
  - what
- id: stake-sig
  source: '0xed6552d7e16922982bf80cf43090d71bb4ec2179'
  file: Monkestake.sol
  line: 128
  has: require(verify(enforcerAddress, _msgSender(), amount, nounce, signature) == true, "Staking must be done from
    our website!");
  says: a user's stake needs the enforcer's signature
  for:
  - what
- id: unstake-sig
  source: '0xed6552d7e16922982bf80cf43090d71bb4ec2179'
  file: Monkestake.sol
  line: 159
  has: require(verify(enforcerAddress, _msgSender(), amount, nounce, signature) == true, "Unstaking must be done
    from our website!");
  says: unstake needs the enforcer's signature
  for:
  - evidence-1
  - what
- id: stake-owner
  source: '0xed6552d7e16922982bf80cf43090d71bb4ec2179'
  file: Monkestake.sol
  line: 136
  has: 'owner: account,'
  says: each stake record names the staker as the NFT's owner
  for:
  - whose
- id: rescue
  source: '0xed6552d7e16922982bf80cf43090d71bb4ec2179'
  file: Monkestake.sol
  line: 176
  has: function emergencyRescue(address account, uint16[] calldata monkeTokenIds, uint16[] calldata boostTokenIds)
    public onlyOwner {
  says: the owner can send staked NFTs to any account without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xed6552d7e16922982bf80cf43090d71bb4ec2179'
  fn: owner()(address)
  is: '0xbbaef1cf314755f3182fb8388061da3cf8724fee'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xbbaef1cf314755f3182fb8388061da3cf8724fee'
  is: empty
  says: the owner is an account with no code
  for:
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0xbbaef1cf314755f3182fb8388061da3cf8724fee'
  min: 151
  says: the owner has sent transactions
  for:
  - evidence-2
- id: enforcer-code
  code: '0xd8a7fd1887cf690119ffed888924056af7f299ce'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - action
- id: enforcer-nonce
  nonce: '0xd8a7fd1887cf690119ffed888924056af7f299ce'
  is: 0
  says: the signing key has never sent a transaction; it signs off chain
  for:
  - action
- id: paused
  call: '0xed6552d7e16922982bf80cf43090d71bb4ec2179'
  fn: paused()(bool)
  is: false
  says: staking is not paused at the block
  for:
  - what
- id: monke
  call: '0xed6552d7e16922982bf80cf43090d71bb4ec2179'
  fn: monkeAddress()(address)
  is: '0x716039ab9ce2780e35450b86dc6420f22460c380'
  says: the Cool Monkes collection staked here
  for:
  - what
- id: boost
  call: '0xed6552d7e16922982bf80cf43090d71bb4ec2179'
  fn: boostAddress()(address)
  is: '0xd46550dc5cb0ff6e4d904926917fe31a73bb336f'
  says: the Cool Monkes Boosts collection staked here
  for:
  - what
- id: monke-bal
  call: '0x716039ab9ce2780e35450b86dc6420f22460c380'
  fn: balanceOf(address)(uint256)
  args:
  - '0xed6552d7e16922982bf80cf43090d71bb4ec2179'
  is: 7749
  says: the contract holds 7,749 Cool Monkes
  for:
  - what
  - whose
- id: boost-bal
  call: '0xd46550dc5cb0ff6e4d904926917fe31a73bb336f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xed6552d7e16922982bf80cf43090d71bb4ec2179'
  is: 8377
  says: the contract holds 8,377 Cool Monkes Boosts
  for:
  - what
  - whose
- id: author
  source: '0xed6552d7e16922982bf80cf43090d71bb4ec2179'
  file: Monkestake.sol
  line: 2
  has: '// @author: @CoolMonkes - Monkestake - Staking'
  says: the verified source names Cool Monkes as its author
  for:
  - project
- id: who-sends
  source: '0xed6552d7e16922982bf80cf43090d71bb4ec2179'
  file: 'Monkestake.sol'
  line: 159
  has: 'verify(enforcerAddress, _msgSender(), amount, nounce, signature)'
  says: 'the signature is checked against the caller, so the staker sends unstake'
  for:
  - what
  - justification
  - notes
- id: rescue-runs
  call: '0xed6552d7e16922982bf80cf43090d71bb4ec2179'
  data: '0x7018db120000000000000000000000003333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0xbbaef1cf314755f3182fb8388061da3cf8724fee'
  is: '0x'
  says: "the owner can send a staked Monke to any account"
  for: [action, evidence-2, justification, notes]
- id: rescue-refused
  call: '0xed6552d7e16922982bf80cf43090d71bb4ec2179'
  data: '0x7018db120000000000000000000000003333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: "Ownable: caller is not the owner"
  says: "nobody else can"
  for: [justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-ed6552d7, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Monkestake (verified): stake and unstake need a signature recovered by plain ecrecover to the
    constant enforcerAddress 0xD8A7...99CE (no code, nonce 0); holds 7,749 Cool Monkes and 8,377 Boosts, not paused;
    the owner''s emergencyRescue returns NFTs without a signature, so impact is liveness. Re-rated MEDIUM to INFORMATIONAL,
    PQ-17 (a migration notice). Refuter agreed (it notes the Boost contract''s own stake call needs no signature,
    which changes nothing for users); no correction by the reader.'
- who: "skylenet:T-01a2bffe-51b3-7155-9cbc-e7830a824901, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node and source checks confirm stake and unstake need the constant enforcer key by ecrecover, holdings are 7,749 Monkes and 8,377 Boosts, and only the owner's rescue moves NFTs."
  claims: "65b0c428166f4815ddd2b1949d4e6f0b2e655e39f8e5cebb9117f53354d7de5d"
related: []
---

## What happens

This contract holds 7,749 Cool Monkes and 8,377 Boosts. Stakers get theirs back only with a signature from one key fixed in the code. If that key's account takes real code, no staker can unstake, and nothing replaces the key. The owner can send the NFTs to anyone, but stakers can't make it do so.

## Evidence

- [unstake](https://etherscan.io/address/0xed6552d7e16922982bf80cf43090d71bb4ec2179#code) needs a signature recovered to the constant enforcerAddress, which no function can change.
- [emergencyRescue](https://etherscan.io/address/0xed6552d7e16922982bf80cf43090d71bb4ec2179#code) lets the owner, an account with no code, send staked NFTs anywhere without a signature.

## Reviewer notes

### Mechanism

stake (lines 123-155) and unstake (lines 157-173) call verify(enforcerAddress, msg.sender, amount, nounce, signature), which rebuilds an eth_sign hash of (sender, amount, nonce), recovers it with raw ecrecover and compares the result with enforcerAddress (line 106). enforcerAddress is a constant (line 63) with no setter, and the contract is not a proxy. Under EIP-8151 an enforcer account with real code recovers nothing, the comparison fails and both functions revert ('Staking must be done from our website!'). The revert strings show the team's website produces the signatures. emergencyRescue (lines 176-188) is onlyOwner and sends any staked Monke or Boost to any account without a signature; the owner at the block is an account with no code and 151 sent transactions. The contract is not paused at the block and holds 7,749 Cool Monkes and 8,377 Boosts; stake records name the staker as owner (line 136). The staker sends unstake and the contract never calls the key's account, so its code cannot run first and vouch: third-party. emergencyRescue moves the NFTs where the owner chooses. An owner's own choice to pay is no way out for users (the census on #6055). No update path: CRITICAL.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the enforcer: verify has none (lines 103-112).
- Ruled out: a setter for the key: enforcerAddress is declared constant (line 63); the contract has no proxy slots or DELEGATECALL.
- Ruled out: the key already having code: the enforcer has no code and has never sent a transaction at the block (nonce 0), so it is presumed live and signs off chain.
- Ruled out: a dormant path: paused() is false at the block, and the contract holds staked NFTs; recent use could not be read without logs.
- Ruled out: a direct path for users: the boostAddress contract can record Boost stakes without a signature (lines 124-126, 143-154), but unstake always needs the enforcer's signature; only the owner's emergencyRescue moves NFTs out without one.
- Ruled out: a fixed gas amount or other effect under EIP-8151 alone: the recovery is a plain ecrecover with all gas forwarded.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party: stakers lose and cannot make the key vouch, and no direct call replaces it.
- 2026-12-28: INFORMATIONAL to CRITICAL: only the owner's own choice returns the NFTs, and nothing replaces the key (the census's rule on #6055, #6070).
- 2026-12-29: the owner's rescue was run (#6034).
