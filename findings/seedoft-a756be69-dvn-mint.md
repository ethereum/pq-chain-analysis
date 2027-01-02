---
id: seedoft-a756be69-dvn-mint
format: 2
title: "Forged bridge messages mint BONSAI without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens; MEDIUM while the team account that switches verifiers controls the home release."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xa756be6948720a4f6f3bff82ac50eea1e68208b7"
  name: "SeedOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa756be6948720a4f6f3bff82ac50eea1e68208b7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x6423d9040e859cb15c3010105b35090f58e99432"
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
  source: "0xa756be6948720a4f6f3bff82ac50eea1e68208b7"
  file: "lib/devtools/packages/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xa756be6948720a4f6f3bff82ac50eea1e68208b7"
  fn: "symbol()(string)"
  is: "BONSAI"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xa756be6948720a4f6f3bff82ac50eea1e68208b7"
  fn: "totalSupply()(uint256)"
  is: 1629625814613000000000000
  says: "the supply here is 1,629,625 BONSAI"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xa756be6948720a4f6f3bff82ac50eea1e68208b7"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x0000000000000000000000003a4031e4f1eceb265c9b815a68e0e153f8644d5c"
  says: "a sender is set for Arbitrum, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xa756be6948720a4f6f3bff82ac50eea1e68208b7", 30110]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Arbitrum counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000a756be6948720a4f6f3bff82ac50eea1e68208b7000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Arbitrum counts with four required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a4fe5a5b"
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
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
  args: ["0xa756be6948720a4f6f3bff82ac50eea1e68208b7"]
  is: "0x6423d9040e859cb15c3010105b35090f58e99432"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000a756be6948720a4f6f3bff82ac50eea1e68208b7000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x6423d9040e859cb15c3010105b35090f58e99432"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000a756be6948720a4f6f3bff82ac50eea1e68208b7000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x6423d9040e859cb15c3010105b35090f58e99432"
  is: "contract"
  says: "that account is a contract"
  for: [what, evidence-2, justification, action, notes]
- id: "delegate-threshold"
  call: "0x6423d9040e859cb15c3010105b35090f58e99432"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 of its 7 owners"
  for: [what, evidence-2, justification, action, notes]
- id: "owner"
  call: "0xa756be6948720a4f6f3bff82ac50eea1e68208b7"
  fn: "owner()(address)"
  is: "0x6423d9040e859cb15c3010105b35090f58e99432"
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
  says: "the contract on Arbitrum locks 3,463,515 BONSAI, is set back to this one, and is owned by 0x6423d904"
  for: [what, notes]
- id: "home-script"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/97ee0a4326d75f45131579d18035b0177740de77/minter-routes-7531/homeread.py"
  says: "the script that read it, with its calls"
  for: [notes]
- id: "owners"
  call: "0x6423d9040e859cb15c3010105b35090f58e99432"
  fn: "getOwners()(address[])"
  is: ["0x5a59f257e1857725c2e8b878950a0c3cd529db0e", "0x1023f189c0ab7183d0ea6635e8c387a550586cde", "0xd5b87e1639615d41754410a47a562e99ba32ed5f", "0x490046fde9394b02b57d05b0abf6d720bf3c1049", "0x36bddcdeacf5df21f9b556695c587c17106325e1", "0x98033efb9125333f4f6353bcc5e2d0ae06b436a2", "0x1db240d64e4632acd3de3bd43c31168036e9b846"]
  says: "the Safe's seven owners"
  for: [what, evidence-2, notes]
- id: "owner-sent-1"
  nonce: "0x5a59f257e1857725c2e8b878950a0c3cd529db0e"
  min: 559
  says: "transactions it has sent"
  for: [what, notes]
- id: "owner-sent-2"
  nonce: "0x36bddcdeacf5df21f9b556695c587c17106325e1"
  min: 39
  says: "transactions it has sent"
  for: [what, notes]
- id: "owner-sent-3"
  nonce: "0x98033efb9125333f4f6353bcc5e2d0ae06b436a2"
  min: 15
  says: "transactions it has sent"
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Mint at OFT.sol:85; 6 keys per route, or 3 of the 3-of-7 Safe with 3 signed owners (nonce checks); switch passes from Safe, refused elsewhere; BONSAI unpriced"
  claims: "61143108926f48bd0fe5b8f416f846b97a5dc85ab8b10ff53a83500539c92edd"
related: []
---

## What happens

This contract is the LayerZero bridge of BONSAI: it mints BONSAI when a message from Arbitrum or Base says so. Six forged verifier keys are enough, or three owner keys of the Safe that can switch the verifiers first. Sent home to Arbitrum, the tokens release the 3.46 million BONSAI locked there.

## Evidence

- [Its code](https://etherscan.io/address/0xa756be6948720a4f6f3bff82ac50eea1e68208b7#code) mints whatever amount a delivered message states.
- [A Safe](https://etherscan.io/address/0x6423d9040e859cb15c3010105b35090f58e99432) of 3 of 7 owners may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Arbitrum through once four verifiers sign it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/309d908d95d07b9f3ac728f577592f60364aed05/message-minters-below-27/run-1.txt), test keys in the verifiers' place mint 1,629,625 BONSAI, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 2 chains, Arbitrum and Base (30184); each asks for four verifiers, six keys (routes). The run uses Arbitrum. Who can change it: 0x6423d904, a Safe that needs 3 of 7 owners, sets the verifiers (switch; refused from another account). Four of its owners have sent transactions (owners, owner-sent-1 to -3), so three forged owner keys are fewer than a route's six.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,241 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x6423d9040e859cb15c3010105b35090f58e99432
- Sourcify for 0xa756be6948720a4f6f3bff82ac50eea1e68208b7: verified, name SeedOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Every v2 chain id of LayerZero's metadata read for a peer (routes): 30110 and 30184. The Base peer burns and mints and holds none (peers-held).
- Where forged BONSAI can go: the contract on Arbitrum that this one sends to (peer) locks 3,463,515 BONSAI and pays them out on a genuine message from here (home-reads, read on that chain on 2 January 2027). Its owner there is 0x6423d904, the same Safe address that switches the verifiers here (delegate); there it needs 3 of 6 owners, all six owners here too. No market for that token was found, so its price is not checked, and it is not established that the lock holds more than $1M: `value.basis` stays held.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d5d4-447e-70b9-86b6-7ea9fe4868e6 (#7531): every open route read; the front names the Safe's three owner keys (#7194).
- 2027-01-02: MEDIUM kept, step 2: the team's own account switches the verifiers and controls the home release (#7531, 8305243313; #7194, 8295541869).
