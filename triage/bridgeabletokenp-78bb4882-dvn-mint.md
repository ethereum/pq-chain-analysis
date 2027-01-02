---
id: bridgeabletokenp-78bb4882-dvn-mint
format: 2
title: "Forged bridge messages mint USDp without backing"
status: candidate
severity: MEDIUM
justification: "Forged verifier keys mint 250,000 USDp a day; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  name: "BridgeableTokenP"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x78bb4882b77d74ad9b04ab71fe8e61f72595823c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x94ea8800444017695345156319e96bdb1e355f7a"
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
  source: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  file: "contracts/tokens/BridgeableTokenP/BridgeableTokenP.sol"
  line: 591
  has: "ITokenP(address(principalToken)).mint(_to, _amount);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "token"
  call: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  fn: "getPrincipalToken()(address)"
  is: "0x9b3a8f7cec208e247d97dee13313690977e24459"
  says: "the token this adapter mints"
  for: [what]
- id: "symbol"
  call: "0x9b3a8f7cec208e247d97dee13313690977e24459"
  fn: "symbol()(string)"
  is: "USDp"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x9b3a8f7cec208e247d97dee13313690977e24459"
  fn: "totalSupply()(uint256)"
  is: 53877694694612779687950
  says: "the supply here is 53,877 USDp"
  for: [notes]
- id: "limit-rule"
  source: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  file: "contracts/tokens/BridgeableTokenP/BridgeableTokenP.sol"
  line: 605
  has: "if (dailyUsage + principalTokenAmountToCredit > dailyCreditLimit) {"
  says: "USDp minted on messages is capped by a daily credit limit and a global one"
  for: [what, evidence-1, notes]
- id: "rest-minted"
  source: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  file: "contracts/tokens/BridgeableTokenP/BridgeableTokenP.sol"
  line: 552
  has: "_mint(_to, oftReceived);"
  says: "what the limits leave is minted as the bridge's own token"
  for: [what, evidence-1, notes]
- id: "swap-later"
  source: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  file: "contracts/tokens/BridgeableTokenP/BridgeableTokenP.sol"
  line: 207
  has: "function swapLzTokenToPrincipalToken(address _to, uint256 _amount) external nonReentrant whenNotPaused {"
  says: "the bridge's own token is swapped for USDp later, within the limits"
  for: [notes]
- id: "daily-limit"
  call: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  fn: "getDailyCreditLimit()(uint256)"
  is: 250000000000000000000000
  says: "at most 250,000 USDp a day"
  for: [what, notes]
- id: "creditable-now"
  call: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  fn: "getMaxCreditableAmount()(uint256)"
  is: 250000000000000000000000
  says: "all 250,000 can be minted today"
  for: [evidence-3, notes]
- id: "global-limit"
  call: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  fn: "getGlobalCreditLimit()(uint256)"
  is: 1500000000000000000000000
  says: "and at most 1,500,000 USDp net in total"
  for: [notes]
- id: "net-credited"
  call: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  fn: "getCreditDebitBalance()(int256)"
  is: 52826659328000000000000
  says: "52,826 USDp of that is used"
  for: [notes]
- id: "not-paused"
  call: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused"
  for: [notes]
- id: "peer"
  call: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x0000000000000000000000004dde0e308cfb60515218c6ad2df1134fc48531fc"
  says: "a sender is set for Arbitrum, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x78bb4882b77d74ad9b04ab71fe8e61f72595823c", 30110]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Arbitrum counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000078bb4882b77d74ad9b04ab71fe8e61f72595823c000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  says: "a message from Arbitrum counts with two required verifiers, and one of 2 optional"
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
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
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
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"]
  is: "0xc351c917a7f7b267e86a5f5368be40fd1788c32b"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000078bb4882b77d74ad9b04ab71fe8e61f72595823c000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  from: "0xc351c917a7f7b267e86a5f5368be40fd1788c32b"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000078bb4882b77d74ad9b04ab71fe8e61f72595823c000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xc351c917a7f7b267e86a5f5368be40fd1788c32b"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0xc351c917a7f7b267e86a5f5368be40fd1788c32b"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 3 owners"
  for: [notes]
- id: "owner"
  call: "0x78bb4882b77d74ad9b04ab71fe8e61f72595823c"
  fn: "owner()(address)"
  is: "0x94ea8800444017695345156319e96bdb1e355f7a"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/15e8e3ed367ad269ff403217cc213eed77340536/message-minters-below-16/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/15e8e3ed367ad269ff403217cc213eed77340536/message-minters-below-16/MintersBelow13.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract is the LayerZero bridge of USDp: it mints USDp when a message from Arbitrum says so, up to 250,000 a day, and its own token for the rest. The message counts once three verifiers have signed it with ECDSA keys. A quantum attacker who recovers four keys mints USDp every day.

## Evidence

- [Its code](https://etherscan.io/address/0x78bb4882b77d74ad9b04ab71fe8e61f72595823c#code) mints what a delivered message states: USDp up to a daily and a global limit, and its own token for the rest.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Arbitrum through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/15e8e3ed367ad269ff403217cc213eed77340536/message-minters-below-16/run-1.txt), test keys in the verifiers' place mint 250,000 USDp, the daily limit, and 750,000 of its own token; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain and mints USDp at BridgeableTokenP.sol line 591, as much as the daily limit (250,000, all of it free today) and the global net limit (1,500,000, with 52,826 used) allow. It mints the rest as its own token lz-USDp (line 552), which swaps for USDp later within the same limits (line 207). The message must carry a compose part the contract decodes as (bytes32, bool).

Peers are set for 23 chains; the run uses Arbitrum. Who can change it: 0xc351c917, a Safe that needs 2 of 3 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 18,539 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x94ea8800444017695345156319e96bdb1e355f7a
- Sourcify for 0x78bb4882b77d74ad9b04ab71fe8e61f72595823c: verified, name BridgeableTokenP
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 250,000 USDp, about four times the supply here; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
