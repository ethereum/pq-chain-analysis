---
id: multichaincciptellerwithmultiassetsupport-41ab5d83-ccip-share-mint
format: 2
title: "Forged CCIP messages mint PAXGy shares backed by other holders' gold tokens"
status: confirmed
severity: MEDIUM
justification: "Nine forged keys mint shares that pay out; the owner can stop messages, but no quantum-safe verifier exists yet."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x41ab5d8387e60e30aaccf11357c306f6d875a6f7"
  name: "MultiChainCCIPTellerWithMultiAssetSupport"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x41ab5d8387e60e30aaccf11357c306f6d875a6f7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0dcc87bc40e775a8207eb2e65b68cf51964cdf08"
value:
  usd: 1641947
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Lower the receive limits, and move minting to a teller that names a post-quantum verifier once one exists."
evidence_level: executed
checks:
- id: mint
  source: "0x41ab5d8387e60e30aaccf11357c306f6d875a6f7"
  file: "src/base/Roles/CrossChain/MultiChainCCIPTellerWithMultiAssetSupport.sol"
  line: 273
  has: "vault.enter(address(0), ERC20(address(0)), 0, receiver, shareAmount);"
  says: "a delivered message mints shares to the account it names, and no asset comes in"
  for: [what, evidence-1]
- id: router-only
  source: "0x41ab5d8387e60e30aaccf11357c306f6d875a6f7"
  file: "src/base/Roles/CrossChain/MultiChainCCIPTellerWithMultiAssetSupport.sol"
  lines: [249, 252]
  has: "if (msg.sender != address(router)) {"
  says: "only the CCIP router delivers a message here"
  for: [what, notes]
- id: names-no-verifier
  source: "0x41ab5d8387e60e30aaccf11357c306f6d875a6f7"
  file: "src/base/Roles/CrossChain/MultiChainCCIPTellerWithMultiAssetSupport.sol"
  line: 242
  has: "return (new address[](0), new address[](0), 0, allowedFinalityConfig);"
  says: "it names no verifier of its own, so the route's default one decides"
  for: [what, evidence-2, action]
- id: router-fixed
  source: "0x41ab5d8387e60e30aaccf11357c306f6d875a6f7"
  file: "src/base/Roles/CrossChain/MultiChainCCIPTellerWithMultiAssetSupport.sol"
  line: 33
  has: "IRouterClient public immutable router;"
  says: "its router can never change"
  for: [action, notes]
- id: vault
  call: "0x41ab5d8387e60e30aaccf11357c306f6d875a6f7"
  fn: "vault()(address)"
  is: "0x6c6494fd9962eb98b94ffa48f6679058f820700e"
  says: "the vault whose shares it mints"
  for: [what, evidence-1]
- id: open
  call: "0x41ab5d8387e60e30aaccf11357c306f6d875a6f7"
  fn: "isPaused()(bool)"
  is: false
  says: "the teller is not paused"
  for: [what]
- id: off-ramp
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["15971525489660198786", "0x408428bca0e24a25ac8baac1b70f64af257717c3"]
  is: true
  says: "the router lets this off-ramp deliver messages from Base"
  for: [what, notes]
- id: off-ramp-4663
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["6180753054346818345", "0x408428bca0e24a25ac8baac1b70f64af257717c3"]
  is: true
  says: "and those from chain id 4663"
  for: [notes]
- id: off-ramp-old
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["15971525489660198786", "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"]
  is: true
  says: "an older off-ramp may deliver from Base as well"
  for: [notes]
- id: default-base
  call: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  data: "0xe9d68a8e000000000000000000000000000000000000000000000000dda641cfe44aff82"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000f75bf16b03aae98677926f0987f195a2153996b900000000000000000000000000000000000000000000000000000000000000010000000000000000000000002caafd3b4cf606220580c885bd2b448fb93dc03b0000000000000000000000000000000000000000000000000000000000000000"
  says: "from Base: one default verifier, and none that is always required"
  for: [evidence-2, notes]
- id: signers-base
  call: "0x7bce1a3297604cafa601f05799b6ed98e8c01b7f"
  data: "0x3a3d72b5000000000000000000000000000000000000000000000000dda641cfe44aff82"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000009000000000000000000000000000000000000000000000000000000000000000f0000000000000000000000006722a9c4b8a0492114e21e8abdee19c0fa66fe830000000000000000000000001b60c7ce79210d8cccff9e5bd128cda33ce0b3a700000000000000000000000040774a7501e25b93e19d0022da355f25ced63f1a0000000000000000000000008a35c83918a4e7a51eac2b6a606a9ba2142e12dd000000000000000000000000f6dd5a06148804e4f9ca6c74093c47947f8af65500000000000000000000000006f0af205787aed73bf4ec85166d749251590b1e0000000000000000000000001337cdea9944c95e9ff0bd827fdc5c86bbfce72a0000000000000000000000005eecfc084cd6bd051e8491bd1f0893be683058de0000000000000000000000002b1b8318e0d70a022a0ea564e11df2c428744d46000000000000000000000000f4972d42e09b32856cff21e95031396a62cc55ec000000000000000000000000c9824e38e6407f45c5c0606413d11cf43f6986bd000000000000000000000000a2b7e6369a7a14c1b1d9d4e2e6039601ab6182d20000000000000000000000005cb8a9b6e94bb8124971bfadb6c9a3fddc1fa1eb000000000000000000000000ef486e0f86b6695e6bb5b497f042d5b2ed617b0000000000000000000000000022f8038f5c359417eedf55ade1acc9648fd8c7ac"
  says: "for Base: 15 signers, of whom 9 must sign"
  for: [what, evidence-2, justification]
- id: default-4663
  call: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  data: "0xe9d68a8e00000000000000000000000000000000000000000000000055c67227e8c0b329"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000200000000000000000000000002904219fc4e97a34462a4119da4a6838d7b093b30000000000000000000000000000000000000000000000000000000000000020000000000000000000000000e86cedddaefa1999aae234c056b51877bffbd73f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000002caafd3b4cf606220580c885bd2b448fb93dc03b0000000000000000000000000000000000000000000000000000000000000000"
  says: "from chain id 4663: one default verifier, and none that is always required"
  for: [evidence-2, notes]
- id: signers-4663
  call: "0x7bce1a3297604cafa601f05799b6ed98e8c01b7f"
  data: "0x3a3d72b500000000000000000000000000000000000000000000000055c67227e8c0b329"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000009000000000000000000000000000000000000000000000000000000000000000f0000000000000000000000005cb8a9b6e94bb8124971bfadb6c9a3fddc1fa1eb00000000000000000000000022f8038f5c359417eedf55ade1acc9648fd8c7ac000000000000000000000000f6dd5a06148804e4f9ca6c74093c47947f8af65500000000000000000000000006f0af205787aed73bf4ec85166d749251590b1e0000000000000000000000002b1b8318e0d70a022a0ea564e11df2c428744d46000000000000000000000000f4972d42e09b32856cff21e95031396a62cc55ec000000000000000000000000d17326925c24124f3343b9f37d223fcfa2603d2d000000000000000000000000a2b7e6369a7a14c1b1d9d4e2e6039601ab6182d2000000000000000000000000ef486e0f86b6695e6bb5b497f042d5b2ed617b000000000000000000000000006722a9c4b8a0492114e21e8abdee19c0fa66fe830000000000000000000000001b60c7ce79210d8cccff9e5bd128cda33ce0b3a70000000000000000000000008a35c83918a4e7a51eac2b6a606a9ba2142e12dd0000000000000000000000001337cdea9944c95e9ff0bd827fdc5c86bbfce72a00000000000000000000000097e88b72e5d2bbe9bcf72deefa24376953b40eed000000000000000000000000c9824e38e6407f45c5c0606413d11cf43f6986bd"
  says: "for chain id 4663: 15 signers, of whom 9 must sign"
  for: [evidence-2, notes]
- id: verifier
  call: "0x2caafd3b4cf606220580c885bd2b448fb93dc03b"
  fn: "getAllInboundImplementations()((bytes4,address)[])"
  is: [["0xe9a05a20", "0x7bce1a3297604cafa601f05799b6ed98e8c01b7f"]]
  says: "the default verifier hands each message to the committee verifier"
  for: [evidence-2, notes]
- id: recover
  source: "0x7bce1a3297604cafa601f05799b6ed98e8c01b7f"
  file: "contracts/ccvs/components/SignatureQuorumValidator.sol"
  line: 88
  has: "address signer = ecrecover("
  says: "the committee verifier recovers each signer with ecrecover"
  for: [what, evidence-2]
- id: limit-base
  call: "0x41ab5d8387e60e30aaccf11357c306f6d875a6f7"
  data: "0x59cbb0050000000000000000000000000000000000000000000000000000000000002105"
  is: "0x000000000000000000000000000000000000000000000172faf23e645d0f5bc0000000000000000000000000000000000000000000000000000000006b341ed70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000172faf23e645d0f5bc000000000000000000000000000000000000000000000000001196538b1ca6bc4000000000000000000000000000000000000000000000172faf23e645d0f5bc0000000000000000000000000000000000000000000000000000000006b341ed70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000172faf23e645d0f5bc000000000000000000000000000000000000000000000000001196538b1ca6bc4"
  says: "from Base it lets in 6,843.38 shares, and that fills up again in a day"
  for: [evidence-1, notes]
- id: limit-4663
  call: "0x41ab5d8387e60e30aaccf11357c306f6d875a6f7"
  data: "0x59cbb0050000000000000000000000000000000000000000000000000000000000001237"
  is: "0x000000000000000000000000000000000000000000000172faf23e645d0f5bc0000000000000000000000000000000000000000000000000000000006b341ed70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000172faf23e645d0f5bc000000000000000000000000000000000000000000000000001196538b1ca6bc4000000000000000000000000000000000000000000000172faf23e645d0f5bc0000000000000000000000000000000000000000000000000000000006b341ed70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000172faf23e645d0f5bc000000000000000000000000000000000000000000000000001196538b1ca6bc4"
  says: "from chain id 4663 it lets in 6,843.38 shares, and that fills up again in a day"
  for: [evidence-1, notes]
- id: held
  call: "0x45804880de22913dafe09f4980848ece6ecbaf78"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6c6494fd9962eb98b94ffa48f6679058f820700e"]
  is: 466718719793652651817
  says: "the vault holds 466.72 PAXG"
  for: [evidence-3, notes, whose]
- id: supply
  call: "0x6c6494fd9962eb98b94ffa48f6679058f820700e"
  fn: "totalSupply()(uint256)"
  is: 1788392879153198142145
  says: "1,788.39 shares exist"
  for: [evidence-1, notes, whose]
- id: price
  call: "0x9944d86ceb9160af5c5feb251fd671923323f8c3"
  fn: "latestAnswer()(int256)"
  is: 352688315472
  says: "Chainlink prices one PAXG at $3,526.88"
  for: [notes]
- id: order
  call: "0xc444da4df6af6a9a3891a720c1712a4188d899dd"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x8e87caf1fc5a0d4aebe0e0c976b24a3a9e3672c4", "0x69e0bf658be5600864a946b4e5b911736d248fb4", "0x13bd894c"]
  is: true
  says: "this account may order a withdrawal"
  for: [what, evidence-3]
- id: order-other
  call: "0xc444da4df6af6a9a3891a720c1712a4188d899dd"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x1111111111111111111111111111111111111111", "0x69e0bf658be5600864a946b4e5b911736d248fb4", "0x13bd894c"]
  is: false
  says: "an account not on the list may not"
  for: [notes]
- id: process
  call: "0xc444da4df6af6a9a3891a720c1712a4188d899dd"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0xaa0e7f8b3bf12e48b0ff4ab7d30b5f8ddf263372", "0x69e0bf658be5600864a946b4e5b911736d248fb4", "0xf1bfdc06"]
  is: true
  says: "this account processes the orders"
  for: [what, evidence-3]
- id: process-other
  call: "0xc444da4df6af6a9a3891a720c1712a4188d899dd"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x1111111111111111111111111111111111111111", "0x69e0bf658be5600864a946b4e5b911736d248fb4", "0xf1bfdc06"]
  is: false
  says: "another account may not"
  for: [notes]
- id: order-key
  code: "0x8e87caf1fc5a0d4aebe0e0c976b24a3a9e3672c4"
  is: empty
  says: "that account is a plain account, so its key can be recovered too"
  for: [what, evidence-3, notes]
- id: order-key-sent
  nonce: "0x8e87caf1fc5a0d4aebe0e0c976b24a3a9e3672c4"
  min: 1723
  says: "it has sent transactions, so its public key is known"
  for: [what, notes]
- id: keeper-key
  code: "0xaa0e7f8b3bf12e48b0ff4ab7d30b5f8ddf263372"
  is: empty
  says: "the keeper is a plain account, so its key can be recovered too"
  for: [what, evidence-3, notes]
- id: keeper-key-sent
  nonce: "0xaa0e7f8b3bf12e48b0ff4ab7d30b5f8ddf263372"
  min: 34
  says: "it has sent transactions, so its public key is known"
  for: [what, notes]
- id: owner
  call: "0x41ab5d8387e60e30aaccf11357c306f6d875a6f7"
  fn: "owner()(address)"
  is: "0x0dcc87bc40e775a8207eb2e65b68cf51964cdf08"
  says: "the owner is a timelock"
  for: [justification, action, notes]
- id: timelock-delay
  call: "0x0dcc87bc40e775a8207eb2e65b68cf51964cdf08"
  fn: "getMinDelay()(uint256)"
  is: 86400
  says: "which waits one day"
  for: [justification, notes]
- id: timelock-proposer
  call: "0x0dcc87bc40e775a8207eb2e65b68cf51964cdf08"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x0000000000417626ef34d62c4dc189b021603f2f"]
  is: true
  says: "a Safe may propose there"
  for: [justification, notes]
- id: timelock-executor
  call: "0x0dcc87bc40e775a8207eb2e65b68cf51964cdf08"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0x0000000000417626ef34d62c4dc189b021603f2f"]
  is: true
  says: "a Safe may execute there"
  for: [justification, notes]
- id: safe
  call: "0x0000000000417626ef34d62c4dc189b021603f2f"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that Safe needs three of its owners"
  for: [justification, notes]
- id: fix-limits
  source: "0x41ab5d8387e60e30aaccf11357c306f6d875a6f7"
  file: "src/base/Roles/CrossChain/MultiChainCCIPTellerWithMultiAssetSupport.sol"
  lines: [167, 173]
  has: "function setCcipRateLimiterConfig("
  says: "the owner can lower the limits"
  for: [action]
- id: fix-stop
  call: "0x41ab5d8387e60e30aaccf11357c306f6d875a6f7"
  data: "0xd555f3680000000000000000000000000000000000000000000000000000000000002105"
  from: "0x0dcc87bc40e775a8207eb2e65b68cf51964cdf08"
  is: "0x"
  says: "called by the timelock, messages from Base are stopped"
  for: [action, justification]
- id: ccip-owner
  call: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  fn: "owner()(address)"
  is: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  says: "CCIP's own timelock sets the default verifier"
  for: [justification, notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/248df9bf51e0432fb863c4785c0711a9fd85b8fd/share-minters/paxgy-run.txt"
  says: "the runs: minted, worth, held, paid out, and what was refused"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/248df9bf51e0432fb863c4785c0711a9fd85b8fd/share-minters/PaxgyTeller.t.sol"
  says: "the test that made them"
  for: [evidence-3, notes]
- id: safe-owners
  call: "0x0000000000417626ef34d62c4dc189b021603f2f"
  fn: "getOwners()(address[])"
  is: ["0x41431e315a84659012b5622627b8f9e9bf79652c", "0x6be51156c578414e7893b91fde1627e8741d526e", "0xfbf73c3622668cfe655faff8fcb9876015001a5e", "0x317eebf4b4a2cee0e9a73f276628986ab254a024", "0x1d607e4eb747f1294ae632d3490f121b00db9312"]
  says: "the owners of that Safe"
  for: [justification, notes]
- id: safe-used
  call: "0x0000000000417626ef34d62c4dc189b021603f2f"
  fn: "nonce()(uint256)"
  is: 1074
  says: "that Safe has sent 1074 transactions"
  for: [justification, notes]
- id: safe-owner-1
  nonce: "0x41431e315a84659012b5622627b8f9e9bf79652c"
  min: 191
  says: "this owner is live: it has sent 191 transactions"
  for: [justification, notes]
- id: safe-owner-2
  nonce: "0xfbf73c3622668cfe655faff8fcb9876015001a5e"
  min: 270
  says: "this owner is live: it has sent 270 transactions"
  for: [justification, notes]
- id: safe-owner-3
  nonce: "0x1d607e4eb747f1294ae632d3490f121b00db9312"
  min: 367
  says: "this owner is live: it has sent 367 transactions"
  for: [justification, notes]
- id: safe-owner-4
  nonce: "0x6be51156c578414e7893b91fde1627e8741d526e"
  min: 1
  says: "this owner has sent a transaction"
  for: [notes]
- id: safe-owner-5
  nonce: "0x317eebf4b4a2cee0e9a73f276628986ab254a024"
  min: 105
  says: "this owner is live: it has sent 105 transactions"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ccipReceive mints with no asset; no verifier named, so the default committee (9 of 15, ecrecover) decides; limits, plain-key order and keeper accounts, timelock and live 3-of-5 Safe read"
  claims: "725d7d58d7be0984b90e9aa600fabf9b8427179ddb2707e7fccadb581ac8dca1"
related:
- offramp-408428bc-ocr-don-ecdsa-signers
- offramp-26d3681d-commit-signer-quorum
---

## What happens

When Chainlink CCIP delivers a message from another chain, this contract mints PAXGy shares and takes nothing in. With 9 of 15 verifier keys a quantum attacker mints shares, then signs with two more recovered keys to withdraw the vault's PAXG.

## Evidence

- [ccipReceive](https://etherscan.io/address/0x41ab5d8387e60e30aaccf11357c306f6d875a6f7#code) mints shares of [the vault](https://etherscan.io/address/0x6c6494fd9962eb98b94ffa48f6679058f820700e): up to 6,843 on each of two routes, where 1,788 exist.
- It names no verifier, so CCIP's default decides: the [committee verifier](https://etherscan.io/address/0x7bce1a3297604cafa601f05799b6ed98e8c01b7f#code), which uses ecrecover and needs 9 of 15 signers.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/248df9bf51e0432fb863c4785c0711a9fd85b8fd/share-minters/paxgy-run.txt), test keys in the signers' place mint 6,843 shares, and the forger is paid 465.55 of the vault's 466.72 PAXG.

## Reviewer notes

### Mechanism

The router delivers a message once an off-ramp accepts it. The off-ramp 0x408428bc asks the receiver which verifiers it wants; this teller names none, so the route's one default applies: the resolver 0x2caafd3b, which hands the message to CommitteeVerifier 0x7bce1a32. Anyone may bring the message and its signatures. The teller then checks the source chain, the sender (the teller there) and the limit, and mints with vault.enter, which takes no asset.

Shares leave through the queue 0x69e0bf65. Only accounts on the vault's list may order a withdrawal, and only the keeper 0xaa0e7f8b may process it. The run uses 0x8e87caf1 from the list. Both are plain ECDSA accounts that have sent transactions, so a quantum attacker signs those two steps as well. That they could refuse is no protection. The order can name any account to be paid.

Three amounts:
- The vault holds 466.72 PAXG itself; 1,788.39 shares exist, and the rest of the money behind them is placed elsewhere.
- The most a forger can mint at once: 6,843.38 shares on the route from Base and as many on that from chain id 4663, 13,686.76 in all. A limit fills up again in a day.
- The run on the route from Base minted 6,843.38 shares, worth 6,895.27 PAXG, and paid out 465.55 PAXG in the same block.

An older off-ramp, 0x26d3681d, may deliver on these routes too. It has its own signers and its own card; the run did not use it.

Rating: the owner, a one-day timelock run by a Safe of 3 signatures, can stop the messages or lower the limits; CCIP's own timelock can replace the default verifier. No verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 19,569 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x0dcc87bc40e775a8207eb2e65b68cf51964cdf08
- Sourcify for 0x41ab5d8387e60e30aaccf11357c306f6d875a6f7: verified, name MultiChainCCIPTellerWithMultiAssetSupport
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- The Safe needs three of five owners. All five have sent transactions themselves, and the Safe has sent 1,074: it can act.
- `value.usd` is what the run paid out, 465.551923 PAXG at $3,526.88, by the escrow rule. The vault pays only from the PAXG it holds, so a forger could come back when it is refilled.
- Refused in the runs: eight signatures, another sender, one unit above the limit, an order from an account not on the list, and processing by any account.
- Not run: the older off-ramp, a sale of the shares on a market, and a pause or freeze by the team.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by following who may mint the shares of vaults (#209); judgment, checks and runs written.
- 2026-12-30: #6563: confirmed; two Safe owner checks added.
