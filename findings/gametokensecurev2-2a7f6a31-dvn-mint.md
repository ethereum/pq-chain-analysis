---
id: gametokensecurev2-2a7f6a31-dvn-mint
format: 2
title: "Forged bridge messages mint BORNE without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x2a7f6a311cf835ebb16b7e954b8aacbb61ea149e"
  name: "GameTokenSecureV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2a7f6a311cf835ebb16b7e954b8aacbb61ea149e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa4b5162a8d7f16aec595a4a3c173b0f9f752565c"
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
  source: "0x2a7f6a311cf835ebb16b7e954b8aacbb61ea149e"
  file: "lib/LayerZero-v2/packages/layerzero-v2/evm/oapp/contracts/oft/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x2a7f6a311cf835ebb16b7e954b8aacbb61ea149e"
  fn: "symbol()(string)"
  is: "BORNE"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x2a7f6a311cf835ebb16b7e954b8aacbb61ea149e"
  fn: "totalSupply()(uint256)"
  is: 74957100000000000000000
  says: "the supply here is 74,957 BORNE"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x2a7f6a311cf835ebb16b7e954b8aacbb61ea149e"
  fn: "peers(uint32)(bytes32)"
  args: [30106]
  is: "0x000000000000000000000000133879524ddb38582cf0b93d10adb789601ff397"
  says: "a sender is set for Avalanche, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x2a7f6a311cf835ebb16b7e954b8aacbb61ea149e", 30106]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Avalanche counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000002a7f6a311cf835ebb16b7e954b8aacbb61ea149e000000000000000000000000000000000000000000000000000000000000759a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Avalanche counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "peer-abstract"
  call: "0x2a7f6a311cf835ebb16b7e954b8aacbb61ea149e"
  fn: "peers(uint32)(bytes32)"
  args: [30324]
  is: "0x000000000000000000000000cfd7cfeacc783a0d48ce076922b9d87aab2c4c1b"
  says: "a sender is set for Abstract, so its messages are accepted"
  for: [notes]
- id: "library-abstract"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x2a7f6a311cf835ebb16b7e954b8aacbb61ea149e", 30324]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Abstract counts"
  for: [notes]
- id: "verifiers-abstract"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000002a7f6a311cf835ebb16b7e954b8aacbb61ea149e0000000000000000000000000000000000000000000000000000000000007674"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Abstract counts with 2 required verifiers, no optional one"
  for: [notes]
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
  args: ["0x2a7f6a311cf835ebb16b7e954b8aacbb61ea149e"]
  is: "0xa4b5162a8d7f16aec595a4a3c173b0f9f752565c"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000002a7f6a311cf835ebb16b7e954b8aacbb61ea149e000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa4b5162a8d7f16aec595a4a3c173b0f9f752565c"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000002a7f6a311cf835ebb16b7e954b8aacbb61ea149e000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, evidence-2, notes]
- id: "delegate-key"
  code: "0xa4b5162a8d7f16aec595a4a3c173b0f9f752565c"
  is: "empty"
  says: "that account is a plain key"
  for: [what, evidence-2, notes]
- id: "delegate-sent"
  nonce: "0xa4b5162a8d7f16aec595a4a3c173b0f9f752565c"
  min: 17
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0x2a7f6a311cf835ebb16b7e954b8aacbb61ea149e"
  fn: "owner()(address)"
  is: "0xa4b5162a8d7f16aec595a4a3c173b0f9f752565c"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/MintersBelow11.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "cap-rule"
  source: "0x2a7f6a311cf835ebb16b7e954b8aacbb61ea149e"
  file: "src/GameTokenSecureV2.sol"
  line: 74
  has: "function mint(address to, uint256 amount) external onlyOwner whenNotPaused {"
  says: "its supply cap and pause gate its own mint, not the bridge credit"
  for: [notes]
- id: "pause-rule"
  source: "0x2a7f6a311cf835ebb16b7e954b8aacbb61ea149e"
  file: "src/GameTokenSecureV2.sol"
  line: 152
  has: "function pause() external onlyOwner {"
  says: "the owner can pause its own mint and claims"
  for: [notes]
- id: "paused"
  call: "0x2a7f6a311cf835ebb16b7e954b8aacbb61ea149e"
  fn: "paused()(bool)"
  is: false
  says: "the token is not paused at the block"
  for: [notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/d01a8ffd56b17bedf1bb54ef3d8485d392e35589/minter-homes-7411/README.md"
  says: "on Avalanche and Abstract the other end is the token itself and mints; nothing is locked"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d444-df43-7447-9ae5-19ef0bb62391, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Avalanche and Abstract need two verifier keys (three), or one forged key of the delegate 0xa4b5162a, a plain key, which can switch the verifiers first; its cap and pause gate only its own mints."
  claims: "ba01ad4ca1418f61682690b6402be515697604a4d1be2ff01cd2b2db531d5e45"
related: []
---

## What happens

This contract mints BORNE when a message from Avalanche says so. Two forged verifier keys on the route from Avalanche are enough, or one forged key of the delegate 0xa4b5162a, a plain key, which can switch the verifiers first. Either way a quantum attacker mints BORNE at will.

## Evidence

- [Its code](https://etherscan.io/address/0x2a7f6a311cf835ebb16b7e954b8aacbb61ea149e#code) mints whatever amount a delivered message states.
- [One plain key](https://etherscan.io/address/0xa4b5162a8d7f16aec595a4a3c173b0f9f752565c) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Avalanche through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt), test keys in the verifiers' place mint 74,957 BORNE, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 2 chains; the run uses Avalanche. Who can change it: 0xa4b5162a, a plain account that has sent 17 transactions, sets the verifiers and is also the owner.

A shorter way in: the account's own key can name other verifiers at once (switch), and is ECDSA too. That is fewer than the three keys the verifiers need.

The bridge mint is the library's `_credit` (OFT.sol line 85). Its immutable supply cap and its pause gate only its own `mint`, `mintToSelf` and `claim` (cap-rule, pause-rule), not the bridge mint. At the block it is not paused (paused).

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 15,517 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xa4b5162a8d7f16aec595a4a3c173b0f9f752565c
- Sourcify for 0x2a7f6a311cf835ebb16b7e954b8aacbb61ea149e: verified, name GameTokenSecureV2
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Routes read at block 26,740,000: Avalanche and Abstract each need two verifiers (three keys).
- Fewest keys: three, through Avalanche (verifiers, quorum-589dedbd, quorum-a59ba433); the delegate 0xa4b5162a needs one key, fewer than that (delegate, switch).
- Guards: no cap, pause or rate limit on the bridge mint; the token's own cap and pause gate its own mint and claims (cap-rule, pause-rule).
- Where forged BORNE can go: nowhere found that pays out something else. Avalanche and Abstract both mint (home).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the mint guards and where forged BORNE can go (#7428).
- 2027-01-02: every open route read; the named route needs the fewest keys (#7428).
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route, or switching the verifiers first (#7194).
