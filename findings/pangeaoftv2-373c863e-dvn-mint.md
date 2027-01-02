---
id: pangeaoftv2-373c863e-dvn-mint
format: 2
title: "Forged bridge messages mint ONECOIN through verifiers pinned at launch"
status: confirmed
severity: HIGH
justification: "Forged verifier keys mint ONECOIN at will and dilute holders; nobody can change the verifiers."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  name: "PangeaOFTV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x373c863e4c34db35b58c98dd15a018e1ab53f6ea#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xbc0070db1a6223f2cbc5b985598edb1d36e2d9aa"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move holders to a token whose verifiers check post-quantum signatures, since these routes cannot be changed."
evidence_level: executed
checks:
- id: "mint"
  source: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  file: "lib/layerzero/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  fn: "symbol()(string)"
  is: "ONECOIN"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  fn: "totalSupply()(uint256)"
  is: 1115355574642008613
  says: "the supply the token reports is 1,115,355,574 ONECOIN"
  for: [notes]
- id: "self-token"
  call: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  fn: "token()(address)"
  is: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: "local-supply"
  call: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  fn: "localSupply()(uint256)"
  is: 752555162307816000
  says: "the balances on Ethereum add up to 752,555,162 ONECOIN"
  for: [notes]
- id: "peer"
  call: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x0000000000000000000000006b6b3e166ec666ea16525265c533360b769e56ea"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x373c863e4c34db35b58c98dd15a018e1ab53f6ea", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000373c863e4c34db35b58c98dd15a018e1ab53f6ea0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from BNB Chain counts with 0 required verifiers, and two of 5 optional"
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
  args: ["0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"]
  is: "0x42cbf0f8a66b04e9537b58e9f5921abf610fbb8a"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000373c863e4c34db35b58c98dd15a018e1ab53f6ea000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0x42cbf0f8a66b04e9537b58e9f5921abf610fbb8a"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000373c863e4c34db35b58c98dd15a018e1ab53f6ea000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x42cbf0f8a66b04e9537b58e9f5921abf610fbb8a"
  is: "contract"
  says: "that account is a contract: the launch factory"
  for: [notes]
- id: "factory-pins"
  source: "0x42cbf0f8a66b04e9537b58e9f5921abf610fbb8a"
  file: "src/v2/LaunchFactoryBaseV2.sol"
  lines: [112, 113]
  has: "can never touch a route already set"
  says: "the factory's source says it sets a route's verifiers once, at launch or for a new chain, and never again"
  for: [what, justification, action, notes]
- id: "factory-joiner"
  source: "0x42cbf0f8a66b04e9537b58e9f5921abf610fbb8a"
  file: "src/v2/UniswapLaunchFactoryV2.sol"
  line: 25
  has: "address public immutable joiner;"
  says: "the only other code the factory runs is a companion fixed at deployment"
  for: [justification, notes]
- id: "owner-no-delegate"
  bytecode: "0xbc0070db1a6223f2cbc5b985598edb1d36e2d9aa"
  has: "ca5eb5e1"
  absent: true
  says: "the owner's code has no setDelegate selector, so it cannot name another delegate"
  for: [what, justification, action, notes]
- id: "owner-sealed"
  call: "0xbc0070db1a6223f2cbc5b985598edb1d36e2d9aa"
  fn: "sealed_()(bool)"
  is: true
  says: "its peers are sealed"
  for: [notes]
- id: "owner"
  call: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  fn: "owner()(address)"
  is: "0xbc0070db1a6223f2cbc5b985598edb1d36e2d9aa"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e4881eb8e35f4e3c0739cc15daee63f46e6275ef/message-minters-below-9/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e4881eb8e35f4e3c0739cc15daee63f46e6275ef/message-minters-below-9/MintersBelow6.t.sol"
  says: "the test that made it"
  for: [notes]
- id: "peer-30168"
  call: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0x29eabaa3a40690d7585d5fdef9988a58e5f2b1bcb0e3c302e0fa1da13797aded"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [what, notes]
- id: "peer-30184"
  call: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x000000000000000000000000456ac19c8a72aed16376d57c367640d69ff9e6ea"
  says: "a sender is set for Base, so its messages are accepted"
  for: [what, notes]
- id: "peer-30416"
  call: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  fn: "peers(uint32)(bytes32)"
  args: [30416]
  is: "0x000000000000000000000000f42b4e1a3fd374b1f849bf898edc64ab17df06ea"
  says: "a sender is set for Robinhood Chain, so its messages are accepted"
  for: [what, notes]
- id: "library-30168"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x373c863e4c34db35b58c98dd15a018e1ab53f6ea", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Solana counts"
  for: [notes]
- id: "verifiers-30168"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000373c863e4c34db35b58c98dd15a018e1ab53f6ea00000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Solana counts with 0 required verifiers, and two of 5 optional"
  for: [what, evidence-2, notes]
- id: "library-30184"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x373c863e4c34db35b58c98dd15a018e1ab53f6ea", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Base counts"
  for: [notes]
- id: "verifiers-30184"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000373c863e4c34db35b58c98dd15a018e1ab53f6ea00000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Base counts with 0 required verifiers, and two of 5 optional"
  for: [what, evidence-2, notes]
- id: "library-30416"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x373c863e4c34db35b58c98dd15a018e1ab53f6ea", 30416]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Robinhood Chain counts"
  for: [notes]
- id: "verifiers-30416"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000373c863e4c34db35b58c98dd15a018e1ab53f6ea00000000000000000000000000000000000000000000000000000000000076d0"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Robinhood Chain counts with 0 required verifiers, and two of 3 optional"
  for: [what, evidence-2, notes]
- id: "pool-key"
  call: "0xbebe68fbfb62e18fbfebf4365970d192c5f34dc1"
  fn: "poolKeyOf(address)((address,address,uint24,int24,address))"
  args: ["0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"]
  is: ["0x0000000000000000000000000000000000000000", "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea", 0, 60, "0x15e5e7206c661a1e881f5cd33a94eaf2328fa8cc"]
  says: "the token's locked pool is ETH/ONECOIN on Uniswap v4 with the Pangea fee hook"
  for: [what, evidence-3, notes]
- id: "pool-position"
  call: "0xbebe68fbfb62e18fbfebf4365970d192c5f34dc1"
  fn: "positions(bytes32)(address,int24,int24,bool)"
  args: ["0x8795f5763781a2842299c1e59225f32864114f561068f4943c9b3d1b105a1ff4"]
  is: ["0x41b04c1ba947e3072cab24ace28f42a8a1f1a24d", -887220, -2460, false]
  says: "the locked position spans ticks -887,220 to -2,460"
  for: [evidence-3, notes]
- id: "pool-liquidity"
  call: "0xbebe68fbfb62e18fbfebf4365970d192c5f34dc1"
  fn: "positionLiquidity(bytes32)(uint128)"
  args: ["0x8795f5763781a2842299c1e59225f32864114f561068f4943c9b3d1b105a1ff4"]
  is: 1130877466493311880
  says: "the liquidity locked in the pool"
  for: [evidence-3, notes]
- id: "pool-slot0"
  call: "0x000000000004444c5dc75cb358380d2e3de08a90"
  fn: "extsload(bytes32)(bytes32)"
  args: ["0x1b7a8bf9846b465931c35f3b9dcccb5d66188016e2b4c69600458eafc21610ad"]
  is: "0x000000000000000000ffcd40000000000000000085b3b52e4412a9b86e621192"
  says: "the pool's tick at the block is -12,992"
  for: [evidence-3, notes]
- id: "pool-liquidity-slot"
  call: "0x000000000004444c5dc75cb358380d2e3de08a90"
  fn: "extsload(bytes32)(bytes32)"
  args: ["0x1b7a8bf9846b465931c35f3b9dcccb5d66188016e2b4c69600458eafc21610b0"]
  is: "0x0000000000000000000000000000000000000000000000000fb1af106ad3db88"
  says: "the pool's active liquidity equals the locked position's"
  for: [evidence-3, notes]
- id: "hook-config"
  call: "0x15e5e7206c661a1e881f5cd33a94eaf2328fa8cc"
  fn: "configs(bytes32)(address,bool,uint16,bool,int24)"
  args: ["0x8795f5763781a2842299c1e59225f32864114f561068f4943c9b3d1b105a1ff4"]
  is: ["0x41b04c1ba947e3072cab24ace28f42a8a1f1a24d", true, 100, true, -2460]
  says: "the hook takes 1% in ETH and refuses a swap at or past tick -2,460"
  for: [evidence-3, notes]
- id: "pool-sell"
  call: "0x000000000000000000000000000000000000c0de"
  data: "0xc0406226"
  override: {"0x000000000000000000000000000000000000c0de": {"code": "0x60806040526004361061002b575f3560e01c806391dd734614610036578063c04062261461006b575f80fd5b3661003257005b5f80fd5b348015610041575f80fd5b50610055610050366004610573565b61008d565b60405161006291906105e1565b60405180910390f35b348015610076575f80fd5b5061007f6104b6565b604051908152602001610062565b6060336e04444c5dc75cb358380d2e3de08a90146100d75760405162461bcd60e51b8152602060048201526002602482015261706d60f01b60448201526064015b60405180910390fd5b6040805160a0810182525f80825273373c863e4c34db35b58c98dd15a018e1ab53f6ea602080840191909152828401829052603c6060808501919091527315e5e7206c661a1e881f5cd33a94eaf2328fa8cc6080850152845190810190945281845291929091810161015269d3c21bcecceda1000000610616565b81526be25c8ffa22ca7f3d50a88afc60209182015260408051633cf3645360e21b815285516001600160a01b03908116600483015286840151811660248301528683015162ffffff166044830152606087015160020b60648301526080870151811660848301528451151560a48301529284015160c48201529083015190911660e48201526101206101048201525f61012482018190529192506e04444c5dc75cb358380d2e3de08a909063f3cd914c90610144016020604051808303815f875af1158015610223573d5f803e3d5ffd5b505050506040513d601f19601f82011682018060405250810190610247919061063c565b9050608081901d600f82900b5f8112156103e557604051632961046560e21b815273373c863e4c34db35b58c98dd15a018e1ab53f6ea60048201526e04444c5dc75cb358380d2e3de08a909063a5841194906024015f604051808303815f87803b1580156102b3575f80fd5b505af11580156102c5573d5f803e3d5ffd5b5050505073373c863e4c34db35b58c98dd15a018e1ab53f6ea6001600160a01b031663a9059cbb6e04444c5dc75cb358380d2e3de08a908361030690610616565b6040516001600160e01b031960e085901b1681526001600160a01b03909216600483015260248201526044016020604051808303815f875af115801561034e573d5f803e3d5ffd5b505050506040513d601f19601f820116820180604052508101906103729190610653565b506e04444c5dc75cb358380d2e3de08a906001600160a01b03166311da60b46040518163ffffffff1660e01b81526004016020604051808303815f875af11580156103bf573d5f803e3d5ffd5b505050506040513d601f19601f820116820180604052508101906103e3919061063c565b505b5f821361041d5760405162461bcd60e51b81526020600482015260066024820152650dcde40cae8d60d31b60448201526064016100ce565b604051630b0d9c0960e01b81525f60048201523060248201526044810183905282906e04444c5dc75cb358380d2e3de08a9090630b0d9c09906064015f604051808303815f87803b158015610470575f80fd5b505af1158015610482573d5f803e3d5ffd5b505050508060405160200161049991815260200190565b604051602081830303815290604052965050505050505092915050565b5f806e04444c5dc75cb358380d2e3de08a906001600160a01b03166348c8949160016040516020016104ea91815260200190565b6040516020818303038152906040526040518263ffffffff1660e01b815260040161051591906105e1565b5f604051808303815f875af1158015610530573d5f803e3d5ffd5b505050506040513d5f823e601f3d908101601f19168201604052610557919081019061068d565b90508080602001905181019061056d919061063c565b91505090565b5f8060208385031215610584575f80fd5b823567ffffffffffffffff81111561059a575f80fd5b8301601f810185136105aa575f80fd5b803567ffffffffffffffff8111156105c0575f80fd5b8560208284010111156105d1575f80fd5b6020919091019590945092505050565b602081525f82518060208401528060208501604085015e5f604082850101526040601f19601f83011684010191505092915050565b5f600160ff1b820161063657634e487b7160e01b5f52601160045260245ffd5b505f0390565b5f6020828403121561064c575f80fd5b5051919050565b5f60208284031215610663575f80fd5b81518015158114610672575f80fd5b9392505050565b634e487b7160e01b5f52604160045260245ffd5b5f6020828403121561069d575f80fd5b815167ffffffffffffffff8111156106b3575f80fd5b8201601f810184136106c3575f80fd5b805167ffffffffffffffff8111156106dd576106dd610679565b604051601f8201601f19908116603f0116810167ffffffffffffffff8111828210171561070c5761070c610679565b604052818152828201602001861015610723575f80fd5b8160208401602083015e5f9181016020019190915294935050505056fea2646970667358221220b81ee0d563e3ef1f35b164881a4bd7483dace6c7e0331c3e3e723bac59ba9c7164736f6c634300081a0033"}, "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea": {"code": "0x60806040525f356001600160e01b031981166370a0823160e01b036026575f545f5260205ff35b6001600160e01b0319811663a9059cbb60e01b036052575f6024359050805f54015f5560015f5260205ff35b60015f5260205ff3fea2646970667358221220f584114ed45207cbf508c01c30eef3a61e1e78aeede711824f6004cf0f1ec66764736f6c634300081a0033"}}
  is: "0x0000000000000000000000000000000000000000000000000c2d7579dfafd746"
  says: "with ONECOIN's transfer mocked for a seller paying forged tokens, a sale up to the price edge returns 0.877 ETH"
  for: [what, evidence-3, notes]
- id: "factory-impl-slot"
  storage: "0x42cbf0f8a66b04e9537b58e9f5921abf610fbb8a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "the factory has no EIP-1967 implementation slot"
  for: [notes]
- id: "factory-admin-slot"
  storage: "0x42cbf0f8a66b04e9537b58e9f5921abf610fbb8a"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: "the factory has no EIP-1967 admin slot"
  for: [notes]
- id: "factory-beacon-slot"
  storage: "0x42cbf0f8a66b04e9537b58e9f5921abf610fbb8a"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: "the factory has no EIP-1967 beacon slot"
  for: [notes]
- id: "owner-impl-slot"
  storage: "0xbc0070db1a6223f2cbc5b985598edb1d36e2d9aa"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "the owner has no EIP-1967 implementation slot"
  for: [notes]
- id: "owner-admin-slot"
  storage: "0xbc0070db1a6223f2cbc5b985598edb1d36e2d9aa"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: "the owner has no EIP-1967 admin slot"
  for: [notes]
- id: "owner-beacon-slot"
  storage: "0xbc0070db1a6223f2cbc5b985598edb1d36e2d9aa"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: "the owner has no EIP-1967 beacon slot"
  for: [notes]
- id: "credit"
  source: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  file: "lib/layerzero/oft-evm/contracts/OFTCore.sol"
  line: 277
  has: "_credit(toAddress, _toLD(_message.amountSD()), _origin.srcEid);"
  says: "the receive path credits the amount the message states, in local decimals"
  for: [what, notes]
- id: "endpoint-only"
  source: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  file: "lib/layerzero/oapp-evm/contracts/oapp/OAppReceiver.sol"
  line: 103
  has: "if (address(endpoint) != msg.sender) revert OnlyEndpoint(msg.sender);"
  says: "only the endpoint can call lzReceive"
  for: [what, notes]
- id: "peer-only"
  source: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  file: "lib/layerzero/oapp-evm/contracts/oapp/OAppReceiver.sol"
  line: 106
  has: "if (_getPeerOrRevert(_origin.srcEid) != _origin.sender) revert OnlyPeer(_origin.srcEid, _origin.sender);"
  says: "only the peer on file for that chain can deliver a message"
  for: [what, notes]
- id: "no-pause"
  selector: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  fn: "pause()"
  absent: true
  says: "the token has no pause function"
  for: [notes]
- id: "supply-mode"
  call: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  fn: "supplyMode()(uint8)"
  is: 0
  says: "totalSupply() returns a mirrored reported figure, not a constant"
  for: [notes]
- id: "supply-reporter"
  call: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  fn: "supplyReporter()(address)"
  is: "0xd7af0c412911dce5f864d949aba14a3048dd87b2"
  says: "only this account can change the reported supply, which mints nothing"
  for: [notes]
- id: "report-supply"
  source: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  file: "src/v2/PangeaOFTV2.sol"
  line: 285
  has: "Moves no balance and mints nothing."
  says: "reportSupply changes only a reported figure"
  for: [notes]
- id: "endpoint-auth"
  source: "0x1a44076050125825900e736c501f859c50fe728c"
  file: "contracts/EndpointV2.sol"
  lines: [355, 356]
  has: "if (msg.sender != _oapp && msg.sender != delegates[_oapp]) revert Errors.LZ_Unauthorized();"
  says: "only the OApp or its delegate can change its libraries or config"
  for: [notes]
- id: "endpoint-config"
  source: "0x1a44076050125825900e736c501f859c50fe728c"
  file: "contracts/MessageLibManager.sol"
  lines: [307, 308]
  has: "_assertAuthorized(_oapp);"
  says: "the endpoint's owner cannot set an OApp's verifier config; only the OApp or its delegate can"
  for: [notes]
- id: "add-chain"
  source: "0x42cbf0f8a66b04e9537b58e9f5921abf610fbb8a"
  file: "src/v2/UniswapLaunchFactoryV2Joiner.sol"
  line: 108
  has: "if (msg.sender != admin) revert NotAdmin();"
  says: "only the factory admin can add a chain"
  for: [notes]
- id: "add-peer"
  source: "0xbc0070db1a6223f2cbc5b985598edb1d36e2d9aa"
  file: "src/v2/LaunchOwnerV2.sol"
  line: 178
  has: "if (had != bytes32(0)) revert PeerAlreadySet(eid, had);"
  says: "a peer already set is refused, so addChain cannot repoint an existing route"
  for: [notes]
- id: "factory-wire"
  source: "0x42cbf0f8a66b04e9537b58e9f5921abf610fbb8a"
  file: "src/v2/LaunchFactoryBaseV2.sol"
  line: 1044
  has: "endpoint.setConfig(token, r.receiveLib, receive_);"
  says: "the factory sets each route's verifier config from its fixed table"
  for: [notes]
- id: "pangeadvn-signers"
  call: "0x5fa03555f186e53a644405817e1beac894bd6562"
  fn: "signers()(address[])"
  is: ["0xe6a37e6537506a9ab0ab5e58d4e457227a68f035"]
  says: "the PangeaDVN's one signer"
  for: [notes]
- id: "a59ba433-signer-1"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "signers(address)(bool)"
  args: ["0x86f0f839417da25586832187967fb830b9bc1d75"]
  is: true
  says: "one of the two signers of the quorum-1 verifier 0xa59ba433"
  for: [notes]
- id: "a59ba433-signer-2"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "signers(address)(bool)"
  args: ["0x598ca3934788fdf2e8dc31a749a45609c54e64f7"]
  is: true
  says: "the other signer of 0xa59ba433"
  for: [notes]
- id: "a59ba433-signer-size"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "signerSize()(uint64)"
  is: 2
  says: "its signer set is exactly those two"
  for: [notes]
- id: "a4fe5a5b-signer"
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "signers(address)(bool)"
  args: ["0x6a2fd45c6d6070ed25e5cd7d7142b9a54afeba5a"]
  is: true
  says: "the one signer of the quorum-1 verifier 0xa4fe5a5b"
  for: [notes]
- id: "a4fe5a5b-signer-size"
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "signerSize()(uint64)"
  is: 1
  says: "its signer set is exactly that one"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d4d0-a0c3-7392-b78b-f5f1e237f4d7, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All four routes need two keys and nobody can change the verifiers; the locked pool held 0.886 ETH and a simulated sale pays the seller 0.877 ETH."
  claims: "af38f1b6dc171fffa266734acef69ae15c0a70a8f247df195c130e9d0bb8a4aa"
- who: "skylenet:T-01a2d4d0-a0c3-7392-b78b-f5f1e237f4d7, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All four routes need two keys and nobody can change the verifiers; the locked pool held 0.886 ETH but a market pool is not pooled value, so HIGH."
  claims: "894a9b5cff1c18beedf6669b1a863e94e28ff8546874e0eb3fdaf87ba4187b8c"
related: []
---

## What happens

ONECOIN is a LayerZero token: a message from any of its four peers mints the amount it states once two verifiers sign it with ECDSA keys. Nobody can change the verifiers. A quantum attacker who recovers two keys mints ONECOIN and sells it into the locked pool for its ETH.

## Evidence

- [Its code](https://etherscan.io/address/0x373c863e4c34db35b58c98dd15a018e1ab53f6ea#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) accepts a message from any of its four peers once two verifiers sign it; two keys suffice.
- The [locked pool](https://etherscan.io/address/0xbebe68fbfb62e18fbfebf4365970d192c5f34dc1#code) held 0.886 ETH, which forged ONECOIN can be sold for.

## Reviewer notes

### Mechanism

The endpoint delivers a message once the receive library has the approvals it asks for; the token checks the sender on file and mints at OFT.sol:85. Peers are set for BNB Chain, Solana, Base and Robinhood Chain: 0 required and 2 optional verifiers each (2 of 5, 2 of 5, 2 of 5, 2 of 3). The quorum-1 verifiers PangeaDVN 0x5fa03555 and 0xa59ba433 are on every route with disjoint signers: two keys suffice. The run forged two optional verifiers on BNB Chain (quorum 2 each). No pause, cap or rate limit on the mint path.

Who can change it: delegate launch factory 0x42cbf0f8 pins each route once from a fixed table; addChain only adds an eid with no peer. Owner LaunchOwnerV2 0xbc0070db has no setDelegate and is sealed; the endpoint owner cannot change an OApp's config. No account can change this route's verifiers.

Rating: HIGH. Nobody can change the verification; a forged message mints ONECOIN to one account, and holders' tokens stay forgeable in a contract that cannot change. The locked pool held 0.886 ETH and a sale up to its edge pays 0.877 ETH (1% fee), but a market pool is not pooled value under the census ruling (8285960463): CRITICAL needs a redemption or sale reserve. The token holds nothing; value.usd stays 0; totalSupply() is a reported figure reportSupply can set.

### Checks

- code: 13,095 bytes; proxy slots empty; not an EIP-1167 clone or proxy
- owner(): 0xbc0070db1a6223f2cbc5b985598edb1d36e2d9aa; Sourcify: verified, name PangeaOFTV2
- value: 0.00 ETH + 0 priced tokens = $0 (ONECOIN has no feed in tools/tokens.json)
- Run: minted 1,115,355,574 ONECOIN, moved localSupply from 752,555,162; one verifier short refused.
- Peers: 30102 BNB Chain, 30168 Solana, 30184 Base, 30416 Robinhood Chain; library 0xc02ab410; 2 of 5 optional on the first three (2,2,1,1,1), 2 of 3 on 30416 (2,1,1); weakest two keys (0x5fa03555 and 0xa59ba433, quorum 1, disjoint signers).
- Mint path: OFTCore._lzReceive credits the message amount; only the endpoint and the peer can deliver (OAppReceiver 103, 106); no pause, cap or rate limit.
- Who can change the verifiers: delegate factory 0x42cbf0f8 pins each route once from its fixed table (addChain only adds an eid with no peer); owner LaunchOwnerV2 0xbc0070db has no setDelegate and is sealed; endpoint owner can only change defaults.
- Locked pool: Uniswap v4 ETH/ONECOIN pool in LiquidityLocker 0xbebe68, position [-887,220, -2,460), liquidity 1,130,877,466,493,311,880, tick -12,992; holds 0.8864 ETH and 590,627,188 ONECOIN; hook fee 100 bps, edge -2,460; a sale up to the edge returns 0.877 ETH (simulated). Answer: a market pool, not pooled value (8285960463).
- Not run: the other routes on a fork; the pool sale is simulated.

### History

- 2027-01-01: scaffolded at block 26740000 for #209, #6611.
- 2027-01-02: all four routes read, two keys on every route; the locked pool held 0.886 ETH (0.877 ETH out at the edge); HIGH kept, step 3: a locked market pool is not a reserve the mint redeems (8301021040).
