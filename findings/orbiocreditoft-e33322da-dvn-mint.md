---
id: orbiocreditoft-e33322da-dvn-mint
format: 2
title: "Forged bridge messages mint CREDIT without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens; MEDIUM while the team account that switches verifiers controls the home release."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xe33322da1380e61e5ae5dfb21e7f62924c73004c"
  name: "OrbioCreditOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe33322da1380e61e5ae5dfb21e7f62924c73004c#code
  proxy_of: "0x1507e7f9fb51d3709795677c3d1ce7f9ca3d6434"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xcfc826911eda47cfd19d83751e4cab9d74975574"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0x1507e7f9fb51d3709795677c3d1ce7f9ca3d6434"
  file: "lib/layerzero/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xe33322da1380e61e5ae5dfb21e7f62924c73004c"
  fn: "symbol()(string)"
  is: "CREDIT"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xe33322da1380e61e5ae5dfb21e7f62924c73004c"
  fn: "totalSupply()(uint256)"
  is: 9221379097
  says: "the supply here is 9,221 CREDIT"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xe33322da1380e61e5ae5dfb21e7f62924c73004c"
  fn: "peers(uint32)(bytes32)"
  args: [30416]
  is: "0x00000000000000000000000008c5b6daf7363ee75789d68d7ee522de7d94b396"
  says: "a sender is set for Robinhood, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xe33322da1380e61e5ae5dfb21e7f62924c73004c", 30416]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Robinhood counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000e33322da1380e61e5ae5dfb21e7f62924c73004c00000000000000000000000000000000000000000000000000000000000076d0"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Robinhood counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xe33322da1380e61e5ae5dfb21e7f62924c73004c"]
  is: "0xcfc826911eda47cfd19d83751e4cab9d74975574"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000e33322da1380e61e5ae5dfb21e7f62924c73004c000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076d00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xcfc826911eda47cfd19d83751e4cab9d74975574"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000e33322da1380e61e5ae5dfb21e7f62924c73004c000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076d00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0xcfc826911eda47cfd19d83751e4cab9d74975574"
  is: "empty"
  says: "that account is a plain key"
  for: [what, evidence-2, justification, action, notes]
- id: "delegate-sent"
  nonce: "0xcfc826911eda47cfd19d83751e4cab9d74975574"
  min: 10
  says: "transactions it has sent"
  for: [what, evidence-2, justification, action, notes]
- id: "owner"
  call: "0xe33322da1380e61e5ae5dfb21e7f62924c73004c"
  fn: "owner()(address)"
  is: "0xcfc826911eda47cfd19d83751e4cab9d74975574"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/309d908d95d07b9f3ac728f577592f60364aed05/message-minters-below-27/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/309d908d95d07b9f3ac728f577592f60364aed05/message-minters-below-27/MintersBelow27.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "routes"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/97ee0a4326d75f45131579d18035b0177740de77/minter-routes-7531/routes.txt"
  says: "every chain with a peer set, the verifiers each needs and their keys, and who can switch them"
  for: [what, evidence-2, justification, notes]
- id: "routes-script"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/97ee0a4326d75f45131579d18035b0177740de77/minter-routes-7531/lz2routes.py"
  says: "the script that read them"
  for: [notes]
- id: "peers-held"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/97ee0a4326d75f45131579d18035b0177740de77/minter-routes-7531/peers.md"
  says: "what each peer on another EVM chain holds of its token"
  for: [notes]
- id: "home-reads"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/97ee0a4326d75f45131579d18035b0177740de77/minter-routes-7531/home-reads.txt"
  says: "the contract on Robinhood locks 9,491 CREDIT, is set back to this one, and is owned by 0xcfc82691"
  for: [what, notes]
- id: "home-script"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/97ee0a4326d75f45131579d18035b0177740de77/minter-routes-7531/homeread.py"
  says: "the script that read it, with its calls"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d5d4-447e-70b9-86b6-7ea9fe4868e6, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mint at OFT source line; 3 keys on Robinhood, or the delegate's one plain key (nonce check); switch passes from it, refused elsewhere; lock ~$4.9k"
  claims: "df8f20737c0d1f058757968e4f29a1f4c00875866df9081144a9c416fd185828"
related: ["orbiocreditoft-e33322da-signed-shortcut-lost"]
---

## What happens

This contract is the LayerZero bridge of CREDIT: it mints CREDIT when a message from Robinhood says so. Three forged verifier keys are enough, or one forged key of the delegate, which can switch the verifiers first. Sent home to Robinhood, the tokens release the 9,491 CREDIT locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x1507e7f9fb51d3709795677c3d1ce7f9ca3d6434#code) mints whatever amount a delivered message states.
- [One plain key](https://etherscan.io/address/0xcfc826911eda47cfd19d83751e4cab9d74975574) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Robinhood through once two verifiers sign it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/309d908d95d07b9f3ac728f577592f60364aed05/message-minters-below-27/run-1.txt), test keys in the verifiers' place mint 9,221 CREDIT, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94.

A sender is set for one chain, Robinhood; it asks for two verifiers, three keys (routes). Who can change it: 0xcfc82691, the delegate, owner and proxy admin, a plain key that has sent 10 transactions, sets the verifiers (switch; refused from another account). That is one key, fewer than the route's three.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 130 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x1507e7f9fb51d3709795677c3d1ce7f9ca3d6434
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,740,000: 0xcfc826911eda47cfd19d83751e4cab9d74975574
- the verified source of 0x1507e7f9fb51d3709795677c3d1ce7f9ca3d6434 can upgrade: _authorizeUpgrade in OrbioCreditOFT does not always revert
- Sourcify for 0xe33322da1380e61e5ae5dfb21e7f62924c73004c: verified, name ERC1967Proxy
- Sourcify for 0x1507e7f9fb51d3709795677c3d1ce7f9ca3d6434: verified, name OrbioCreditOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Every v2 chain id of LayerZero's metadata read for a peer (routes): 30416 only.
- Where forged CREDIT can go: the contract on Robinhood that this one sends to (peer) locks 9,491 CREDIT and pays them out on a genuine message from here (home-reads, read on that chain on 2 January 2027). Its owner there is 0xcfc82691, the same key that switches the verifiers here (delegate). What it is worth: about $4,900 at a market price that no feed here checks; under $1M, so `value.basis` stays held.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d5d4-447e-70b9-86b6-7ea9fe4868e6 (#7531): every open route read; the front names the delegate's one key (#7194).
- 2027-01-02: MEDIUM kept, step 2: the team's own account switches the verifiers and controls the home release (#7531, 8305243313; #7194, 8295541869).
