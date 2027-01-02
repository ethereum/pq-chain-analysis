---
id: pangeaoftv2-3dfb4056-dvn-mint
format: 2
title: "Forged bridge messages mint LENNY without backing"
status: confirmed
severity: HIGH
justification: "Forged verifier keys mint at will and dilute holders; the launch factory pinned the verifiers for good."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x3dfb4056882809fed2dbb79a568c0adac77796ea"
  name: "PangeaOFTV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3dfb4056882809fed2dbb79a568c0adac77796ea#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3b87a2152316520cae021eeb8adc1d59bcde3c99"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move holders to a token whose verifiers can switch to post-quantum ones; this token's routes are pinned for good."
evidence_level: executed
checks:
- id: "mint"
  source: "0x3dfb4056882809fed2dbb79a568c0adac77796ea"
  file: "lib/layerzero/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x3dfb4056882809fed2dbb79a568c0adac77796ea"
  fn: "symbol()(string)"
  is: "LENNY"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x3dfb4056882809fed2dbb79a568c0adac77796ea"
  fn: "totalSupply()(uint256)"
  is: 1017404678229062219
  says: "the supply here is 1,017,404,678 LENNY"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x3dfb4056882809fed2dbb79a568c0adac77796ea"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000c150cf8bb364500c43fd74d176e68f082ca6e6ea"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x3dfb4056882809fed2dbb79a568c0adac77796ea", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000003dfb4056882809fed2dbb79a568c0adac77796ea0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from BNB Chain counts with 0 required verifiers, and two of 5 optional"
  for: [what, evidence-2, justification]
- id: "peer-30168"
  call: "0x3dfb4056882809fed2dbb79a568c0adac77796ea"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0x449804234bd95d1cb24ca71086130d0614a5505517fdf969a64bc5bb87001f12"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [what, notes]
- id: "library-30168"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x3dfb4056882809fed2dbb79a568c0adac77796ea", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Solana counts"
  for: [evidence-2, notes]
- id: "verifiers-30168"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000003dfb4056882809fed2dbb79a568c0adac77796ea00000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Solana counts with 0 required verifiers, and two of 5 optional"
  for: [what, evidence-2, justification]
- id: "peer-30184"
  call: "0x3dfb4056882809fed2dbb79a568c0adac77796ea"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x000000000000000000000000a329cd3278b1e7aa1b138c5591beb313865446ea"
  says: "a sender is set for Base, so its messages are accepted"
  for: [what, notes]
- id: "library-30184"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x3dfb4056882809fed2dbb79a568c0adac77796ea", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Base counts"
  for: [evidence-2, notes]
- id: "verifiers-30184"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000003dfb4056882809fed2dbb79a568c0adac77796ea00000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Base counts with 0 required verifiers, and two of 5 optional"
  for: [what, evidence-2, justification]
- id: "peer-30416"
  call: "0x3dfb4056882809fed2dbb79a568c0adac77796ea"
  fn: "peers(uint32)(bytes32)"
  args: [30416]
  is: "0x000000000000000000000000ef61b7464cba3770a6d30c532540b9d8aaacc6ea"
  says: "a sender is set for Robinhood Chain, so its messages are accepted"
  for: [what, notes]
- id: "library-30416"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x3dfb4056882809fed2dbb79a568c0adac77796ea", 30416]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Robinhood Chain counts"
  for: [evidence-2, notes]
- id: "verifiers-30416"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000003dfb4056882809fed2dbb79a568c0adac77796ea00000000000000000000000000000000000000000000000000000000000076d0"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Robinhood Chain counts with 0 required verifiers, and two of 3 optional"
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
- id: "quorum-5fa03555"
  call: "0x5fa03555f186e53a644405817e1beac894bd6562"
  fn: "quorum()(uint64)"
  is: 1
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
  args: ["0x3dfb4056882809fed2dbb79a568c0adac77796ea"]
  is: "0xf7052a4e38e241bc66bfae6eb27d10b2a42cacb4"
  says: "the endpoint lets the launch factory, its delegate, set the verifiers"
  for: [justification, notes]
- id: "factory-pins"
  source: "0xf7052a4e38e241bc66bfae6eb27d10b2a42cacb4"
  file: "src/v2/LaunchFactoryBaseV2.sol"
  lines: [130, 136]
  has: "LaunchOwner has no way to change the delegate"
  says: "the factory's source says it pins each route at launch and the LaunchOwner cannot change the delegate"
  for: [justification, action, notes]
- id: "owner"
  call: "0x3dfb4056882809fed2dbb79a568c0adac77796ea"
  fn: "owner()(address)"
  is: "0x3b87a2152316520cae021eeb8adc1d59bcde3c99"
  says: "the token's owner is its LaunchOwner contract"
  for: [justification, notes]
- id: "owner-no-delegate"
  bytecode: "0x3b87a2152316520cae021eeb8adc1d59bcde3c99"
  has: "ca5eb5e1"
  absent: true
  says: "the LaunchOwner's code has no setDelegate selector, so it cannot name another delegate"
  for: [justification, notes]
- id: "owner-sealed"
  call: "0x3b87a2152316520cae021eeb8adc1d59bcde3c99"
  fn: "sealed_()(bool)"
  is: true
  says: "its peers are sealed"
  for: [notes]
- id: "local-supply"
  call: "0x3dfb4056882809fed2dbb79a568c0adac77796ea"
  fn: "localSupply()(uint256)"
  is: 999814510258643000
  says: "the balances on Ethereum add up to this; totalSupply() is the figure the platform reports"
  for: [evidence-3, notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/cdb327e684971056bc9667c5e86bcab8cf58ccc5/message-minters-below-32/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/cdb327e684971056bc9667c5e86bcab8cf58ccc5/message-minters-below-32/MintersBelow32.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: peers-read
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/cdb327e684971056bc9667c5e86bcab8cf58ccc5/message-minters-below-32/peers.md"
  says: "on every EVM peer token() is the peer itself with a balance of 0"
  for: [notes]
- id: "solana-peer"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/8ce38cdf131e684bac9e86db77b73a14d1c9008b/minter-routes-7542/peers.md"
  says: "the Solana peer is a Native OFT store that mints on receive and holds no originals"
  for: [what, justification, notes]
- id: "routes"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/8ce38cdf131e684bac9e86db77b73a14d1c9008b/minter-routes-7542/routes.txt"
  says: "every route at block 26,740,000: its peer, verifier set, quorum keys and minimum keys"
  for: [what, justification, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d635-567e-72b0-bff3-9537c2a832c6, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Four routes each need two keys (0 required, 2 optional: 2 of 5 with quorums 2, 2, 1, 1, 1; 2 of 3 on Robinhood Chain); the factory pins the routes, the LaunchOwner is sealed, the Solana peer mints."
  claims: "dd2a47313a0a6e6ba1c21664dbd750595ed1d4704c30beeab695c4329e85a3c8"
related: []
---

## What happens

LENNY is a LayerZero launch token: it mints LENNY when a message from BNB Chain, Base, Solana or Robinhood Chain says so. Two forged keys, one each from two single-signer verifiers on any route, mint LENNY at will; nobody can change the verifiers.

## Evidence

- [Its code](https://etherscan.io/address/0x3dfb4056882809fed2dbb79a568c0adac77796ea#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from any route through once two of its optional verifiers approve; the two cheapest need one signature each.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/cdb327e684971056bc9667c5e86bcab8cf58ccc5/message-minters-below-32/run-1.txt), test keys in the verifiers' place mint 1,017,404,678 LENNY; the balances on Ethereum add up to 999,814,510.

## Reviewer notes

### Mechanism

The endpoint delivers a message once the receive library has the approvals asked for; the token checks its sender and mints at OFT.sol:85.

Peers: BNB Chain, Base, Solana and Robinhood Chain. Each route takes 0 required, 2 optional: 2 of 5 on the first three, 2 of 3 on Robinhood Chain. Verifiers: 0x38027580 (2), 0x589dedbd (2), 0x5fa03555 (1), 0xa4fe5a5b (1), 0xa59ba433 (1). Two keys suffice: 0x5fa03555 with 0xa4fe5a5b or 0xa59ba433 (0xa59ba433 on Robinhood Chain). Who can change them: nobody. The delegate, launch factory 0xf7052a4e, pins each route at launch; its admin's addChain adds only from the same table; the owner, LaunchOwner 0x3b87a2152316520cae021eeb8adc1d59bcde3c99, has no setDelegate and is sealed.

Every peer burns and mints: the BNB, Base and Robinhood Chain peers are the OFT token, and the Solana peer is a Native OFT store that mints on receive ([record](https://github.com/skylenet/pq-chain-analysis/blob/8ce38cdf131e684bac9e86db77b73a14d1c9008b/minter-routes-7542/peers.md)). None locks originals, so a forged mint dilutes holders.

Rating: HIGH. Nobody can change the verifiers; a forged message mints LENNY to one account, and holders' tokens stay forgeable in a contract that cannot change. The token holds nothing; value.usd stays 0. The only fix is a new token holders move to. The verifiers' own admins are outside the token's administration, which is no fix.

### Checks

- eth_getCode at block 26,740,000: 13,095 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x3b87a2152316520cae021eeb8adc1d59bcde3c99
- Sourcify for 0x3dfb4056882809fed2dbb79a568c0adac77796ea: verified, name PangeaOFTV2
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0; `value.usd` is what the contract itself holds. The run minted the supply the platform reports; what the tokens would sell for was not measured.
- All four routes at block 26,740,000: 0 required, 2 optional (2, 2, 1, 1, 1 keys on the first three; 2, 1, 1 on Robinhood Chain); two keys each.
- Peers on other chains: the BNB, Base and Robinhood Chain peers burn and mint (token() is the peer itself, balance 0); the Solana peer is a Native OFT store that mints on receive.
- Refused in the run: the same message with one verifier missing. Not run: a pause by the team.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: front corrected for the census's front rule (#7194): two keys on every route, one each from two single-signer verifiers; nobody can change the verifiers.
- 2027-01-02: peers on other chains read for the home-lockbox rule (#7524): every peer burns and mints; none locks originals, so HIGH stands.
