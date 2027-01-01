---
id: emergencymultisig-2affadeb-signer-keys
format: 2
title: "Four forged keys can empty Taiko's bridge through its emergency vote"
status: confirmed
severity: MEDIUM
justification: "Four forged keys take the bridge and its token vault at once; the signers can vote in post-quantum contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x2affadeb2ef5e1f2a7f58964ee191f1e88317ecd"
  name: "EmergencyMultisig"
  project: taiko
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2affadeb2ef5e1f2a7f58964ee191f1e88317ecd#code
  proxy_of: "0x437e450452e8bc142bd5317199296ecb187c514b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1525977
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Vote in signer contracts that check a post-quantum signature, in place of the five signers, and let none appoint a plain key."
evidence_level: executed
checks:
- id: settings
  call: "0x2affadeb2ef5e1f2a7f58964ee191f1e88317ecd"
  fn: "multisigSettings()(bool,uint16,address,uint64)"
  is: [true, 4, "0x0f95e6968ec1b28c794cf1ad99609431de5179c2", 1209600]
  says: "four approvals pass an order; only listed signers count"
  for: [what, evidence-1, justification, notes]
- id: signer-count
  call: "0x0f95e6968ec1b28c794cf1ad99609431de5179c2"
  fn: "addresslistLength()(uint256)"
  is: 5
  says: "the list has five signers"
  for: [what, evidence-1, notes]
- id: registry
  call: "0x2efdb93a3b87b930e553d504db67ee41c69c42d1"
  fn: "getRegisteredAccounts()(address[])"
  is: ["0xb47fe76ac588101bfbda9e68f66433ba51e8029a", "0xb284810536c0dab6a8e48153b58588a9b9e0f701", "0xf1cf63589a1e012f9124182c9eaa36b5333e5f06", "0xf74f2bbaed41e3e4abacba24563a5ce5ab071c8a", "0xe63e61bbb3aa1b82d44471abcab490102c17c986"]
  says: "the five signers, as registered"
  for: [evidence-1, notes]
- id: signer-code-0
  code: "0xb47fe76ac588101bfbda9e68f66433ba51e8029a"
  is: contract
  says: "this signer is a contract"
  for: [what, evidence-1]
- id: agent-0
  call: "0x2efdb93a3b87b930e553d504db67ee41c69c42d1"
  fn: "getAppointedAgent(address)(address)"
  args: ["0xb47fe76ac588101bfbda9e68f66433ba51e8029a"]
  is: "0x736d9e59cdd406aeee09253ff18ba6cb7be67cbd"
  says: "this signer is a contract; the account it appointed approves for it"
  for: [what, evidence-1, notes]
- id: key-0
  code: "0x736d9e59cdd406aeee09253ff18ba6cb7be67cbd"
  is: empty
  says: "the account that approves has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: key-sent-0
  nonce: "0x736d9e59cdd406aeee09253ff18ba6cb7be67cbd"
  min: 1
  says: "this account has signed and sent transactions, so its public key is on chain"
  for: [justification, notes]
- id: key-seen-0
  tx: "0x86ab8205df7d50fd3569b86ac13a42135cd0724ed46efc5df5e13559a0794bb1"
  to: "0x2efdb93a3b87b930e553d504db67ee41c69c42d1"
  ok: true
  says: "a transaction sent by this account; its signature shows the public key"
  for: [justification, notes]
- id: signer-code-1
  code: "0xb284810536c0dab6a8e48153b58588a9b9e0f701"
  is: contract
  says: "this signer is a contract"
  for: [what, evidence-1]
- id: agent-1
  call: "0x2efdb93a3b87b930e553d504db67ee41c69c42d1"
  fn: "getAppointedAgent(address)(address)"
  args: ["0xb284810536c0dab6a8e48153b58588a9b9e0f701"]
  is: "0x824dce8d292a393dab5ffdeb788dc1086257f678"
  says: "this signer is a contract; the account it appointed approves for it"
  for: [what, evidence-1, notes]
- id: key-1
  code: "0x824dce8d292a393dab5ffdeb788dc1086257f678"
  is: empty
  says: "the account that approves has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: key-sent-1
  nonce: "0x824dce8d292a393dab5ffdeb788dc1086257f678"
  min: 1
  says: "this account has signed and sent transactions, so its public key is on chain"
  for: [justification, notes]
- id: key-seen-1
  tx: "0xbc3ca5ce64b81254cf16b9f4f15d2f018833622d7d86b49e00b6976e57fc3197"
  to: "0xb284810536c0dab6a8e48153b58588a9b9e0f701"
  ok: true
  says: "a transaction sent by this account; its signature shows the public key"
  for: [justification, notes]
- id: signer-code-2
  code: "0xf1cf63589a1e012f9124182c9eaa36b5333e5f06"
  is: contract
  says: "this signer is a contract"
  for: [what, evidence-1]
- id: agent-2
  call: "0x2efdb93a3b87b930e553d504db67ee41c69c42d1"
  fn: "getAppointedAgent(address)(address)"
  args: ["0xf1cf63589a1e012f9124182c9eaa36b5333e5f06"]
  is: "0x884c3e8235788ae52c2106e847e30bd84f2fbcb8"
  says: "this signer is a contract; the account it appointed approves for it"
  for: [what, evidence-1, notes]
- id: key-2
  code: "0x884c3e8235788ae52c2106e847e30bd84f2fbcb8"
  is: empty
  says: "the account that approves has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: key-sent-2
  nonce: "0x884c3e8235788ae52c2106e847e30bd84f2fbcb8"
  min: 1
  says: "this account has signed and sent transactions, so its public key is on chain"
  for: [justification, notes]
- id: key-seen-2
  tx: "0x972158ad5d92daa550e2f3f3cf7a5bd592280a6d4e20fa9000aa30fd2eb14f35"
  to: "0x2efdb93a3b87b930e553d504db67ee41c69c42d1"
  ok: true
  says: "a transaction sent by this account; its signature shows the public key"
  for: [justification, notes]
- id: listed-3
  call: "0x0f95e6968ec1b28c794cf1ad99609431de5179c2"
  fn: "isListed(address)(bool)"
  args: ["0xf74f2bbaed41e3e4abacba24563a5ce5ab071c8a"]
  is: true
  says: "this signer approves with its own account"
  for: [what, evidence-1, notes]
- id: key-3
  code: "0xf74f2bbaed41e3e4abacba24563a5ce5ab071c8a"
  is: empty
  says: "the account that approves has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: key-sent-3
  nonce: "0xf74f2bbaed41e3e4abacba24563a5ce5ab071c8a"
  min: 1
  says: "this account has signed and sent transactions, so its public key is on chain"
  for: [justification, notes]
- id: key-seen-3
  tx: "0x6c9001c6c32a4c0210461dd3ea9909e32bdaa9ee5b766b763964f562380ee927"
  to: "0x2efdb93a3b87b930e553d504db67ee41c69c42d1"
  ok: true
  says: "a transaction sent by this account; its signature shows the public key"
  for: [justification, notes]
- id: listed-4
  call: "0x0f95e6968ec1b28c794cf1ad99609431de5179c2"
  fn: "isListed(address)(bool)"
  args: ["0xe63e61bbb3aa1b82d44471abcab490102c17c986"]
  is: true
  says: "this signer approves with its own account"
  for: [what, evidence-1, notes]
- id: key-4
  code: "0xe63e61bbb3aa1b82d44471abcab490102c17c986"
  is: empty
  says: "the account that approves has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: key-sent-4
  nonce: "0xe63e61bbb3aa1b82d44471abcab490102c17c986"
  min: 1
  says: "this account has signed and sent transactions, so its public key is on chain"
  for: [justification, notes]
- id: key-seen-4
  tx: "0x444f9ae8d66d64defe500ffd84be919b1bd31d5998e895a994a464019b7722df"
  to: "0xa935cec3c5ef99d7f1016674defd455ef06776c5"
  ok: true
  says: "a transaction sent by this account; its signature shows the public key"
  for: [justification, notes]
- id: impl
  storage: "0x2affadeb2ef5e1f2a7f58964ee191f1e88317ecd"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000437e450452e8bc142bd5317199296ecb187c514b"
  says: "the multisig runs the code whose source is cited"
  for: [notes]
- id: approve
  source: "0x437e450452e8bc142bd5317199296ecb187c514b"
  file: "src/EmergencyMultisig.sol"
  line: 233
  has: "if (!_canApprove(_proposalId, _sender)) {"
  says: "an approval asks who calls, and nothing else"
  for: [what, notes]
- id: enough
  source: "0x437e450452e8bc142bd5317199296ecb187c514b"
  file: "src/EmergencyMultisig.sol"
  line: 394
  has: "return proposal_.approvals >= proposal_.parameters.minApprovals;"
  says: "enough approvals let anyone run the order"
  for: [what, notes]
- id: no-wait
  source: "0x437e450452e8bc142bd5317199296ecb187c514b"
  file: "src/EmergencyMultisig.sol"
  line: 347
  has: "0 // no duration, immediate"
  says: "the order goes to the vote contract with a wait of zero"
  for: [what, evidence-2, justification, notes]
- id: no-veto
  source: "0x5b0da2fb08754a5ddf32e28887d2f5437485f085"
  file: "src/OptimisticTokenVotingPlugin.sol"
  line: 416
  has: "if (_duration == 0) {"
  says: "with no wait the vote contract runs it in the same call, past the token holders' veto"
  for: [what, evidence-2, justification, notes]
- id: vote-impl
  storage: "0x989e348275b659d36f8751ea1c10d146211650be"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000005b0da2fb08754a5ddf32e28887d2f5437485f085"
  says: "the vote contract runs the code whose source is cited"
  for: [notes]
- id: controller-owner
  call: "0x75ba76403b13b26ad1bec70d6ee937314eeacd0a"
  fn: "owner()(address)"
  is: "0x9cdf589c941ee81d75f34d3755671d614f7cf261"
  says: "the DAO owns the controller"
  for: [what, evidence-2, notes]
- id: team
  source: "0x4347df63bdc82b8835fc9ff47bc5a71a12cc0f06"
  file: "contracts/layer1/mainnet/TaikoDAOController.sol"
  line: 10
  has: "security@taiko.xyz"
  says: "the controller's source names Taiko as its team"
  for: [project, what, notes]
- id: controller-impl
  storage: "0x75ba76403b13b26ad1bec70d6ee937314eeacd0a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000004347df63bdc82b8835fc9ff47bc5a71a12cc0f06"
  says: "the controller runs that source"
  for: [project, notes]
- id: bridge-owner
  call: "0xd60247c6848b7ca29eddf63aa924e53db6ddd8ec"
  fn: "owner()(address)"
  is: "0x75ba76403b13b26ad1bec70d6ee937314eeacd0a"
  says: "the controller owns the bridge"
  for: [what, evidence-2, notes]
- id: vault-owner
  call: "0x996282ca11e5deb6b5d122cc3b9a1fcaad4415ab"
  fn: "owner()(address)"
  is: "0x75ba76403b13b26ad1bec70d6ee937314eeacd0a"
  says: "the controller owns the token vault"
  for: [what, evidence-2, notes]
- id: second-multisig
  call: "0xd7da1c25e915438720692bc55eb3a7170ca90321"
  fn: "multisigSettings()(bool,uint16,uint64,address,uint64)"
  is: [true, 3, 864000, "0x0f95e6968ec1b28c794cf1ad99609431de5179c2", 1209600]
  says: "a second multisig with the same signers takes three approvals and waits ten days"
  for: [notes]
- id: order
  call: "0x989e348275b659d36f8751ea1c10d146211650be"
  data: "0xab0366e3000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000075ba76403b13b26ad1bec70d6ee937314eeacd0a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000024409c5eabe000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000d60247c6848b7ca29eddf63aa924e53db6ddd8ec0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000243659cfe600000000000000000000000056438dc221456de95fbfae0161aadf038469088200000000000000000000000000000000000000000000000000000000000000000000000000000000996282ca11e5deb6b5d122cc3b9a1fcaad4415ab0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000243659cfe6000000000000000000000000035d3ae28fe53e064775f1bbb46be716b8d09c8d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2affadeb2ef5e1f2a7f58964ee191f1e88317ecd"
  is: "0x0000000000000000000000006b3465b7000000006b3465b7000000000000002f"
  says: "one call from the multisig sets new code on the bridge and the vault (here the code they have)"
  for: [what, evidence-2, justification, notes]
- id: order-stranger
  call: "0x989e348275b659d36f8751ea1c10d146211650be"
  data: "0xab0366e3000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000075ba76403b13b26ad1bec70d6ee937314eeacd0a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000024409c5eabe000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000d60247c6848b7ca29eddf63aa924e53db6ddd8ec0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000243659cfe600000000000000000000000056438dc221456de95fbfae0161aadf038469088200000000000000000000000000000000000000000000000000000000000000000000000000000000996282ca11e5deb6b5d122cc3b9a1fcaad4415ab0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000243659cfe6000000000000000000000000035d3ae28fe53e064775f1bbb46be716b8d09c8d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000c0ffee77"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: order-paused
  call: "0x989e348275b659d36f8751ea1c10d146211650be"
  data: "0xab0366e3000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000075ba76403b13b26ad1bec70d6ee937314eeacd0a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000024409c5eabe000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000d60247c6848b7ca29eddf63aa924e53db6ddd8ec0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000243659cfe600000000000000000000000056438dc221456de95fbfae0161aadf038469088200000000000000000000000000000000000000000000000000000000000000000000000000000000996282ca11e5deb6b5d122cc3b9a1fcaad4415ab0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000243659cfe6000000000000000000000000035d3ae28fe53e064775f1bbb46be716b8d09c8d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2affadeb2ef5e1f2a7f58964ee191f1e88317ecd"
  override:
    "0xd60247c6848b7ca29eddf63aa924e53db6ddd8ec":
      stateDiff:
        "0x00000000000000000000000000000000000000000000000000000000000000c9": "0x000000000000000000000000000000000000000000000000000066546ecf0200"
    "0x996282ca11e5deb6b5d122cc3b9a1fcaad4415ab":
      stateDiff:
        "0x00000000000000000000000000000000000000000000000000000000000000c9": "0x0000000000000000000000000000000000000000000000000000000000000200"
  is: "0x0000000000000000000000006b3465b7000000006b3465b7000000000000002f"
  says: "with the bridge and the vault paused, the same order still sets their code: a pause does not stop it"
  for: [what, notes]
- id: bridge-pauser
  call: "0xd60247c6848b7ca29eddf63aa924e53db6ddd8ec"
  fn: "pauser()(address)"
  is: "0x9cbee534b5d8a6280e01a14844ee8af350399c7f"
  says: "the bridge names a second account that may pause it"
  for: [notes]
- id: pause-line
  source: "0x56438dc221456de95fbfae0161aadf0384690882"
  file: "contracts/shared/bridge/Bridge.sol"
  line: 561
  has: "internal view override onlyFromOwnerOr(pauser)"
  says: "the owner or the pauser may pause the bridge"
  for: [notes]
- id: min-wait
  call: "0x989e348275b659d36f8751ea1c10d146211650be"
  fn: "governanceSettings()(uint32,uint32,uint32,uint32,uint32,bool)"
  is: [100000, 0, 604800, 600, 172800, true]
  says: "the vote contract's minimum wait is zero, so it takes an order with no wait"
  for: [what, evidence-2, notes]
- id: min-wait-line
  source: "0x5b0da2fb08754a5ddf32e28887d2f5437485f085"
  file: "src/OptimisticTokenVotingPlugin.sol"
  line: 373
  has: "if (_duration < governanceSettings.minDuration) {"
  says: "an order with a shorter wait than the minimum is refused"
  for: [notes]
- id: min-wait-setter
  call: "0x9cdf589c941ee81d75f34d3755671d614f7cf261"
  data: "0xfdef9106000000000000000000000000989e348275b659d36f8751ea1c10d146211650be0000000000000000000000009cdf589c941ee81d75f34d3755671d614f7cf2613dc194e23158bc1a3f2c26e18c8c910b557388bad663356cd4fc49c11477a4a400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the DAO may change that minimum, by an order of its own"
  for: [notes]
- id: bridge-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xd60247c6848b7ca29eddf63aa924e53db6ddd8ec"]
  is: 817324188726874780959
  says: "the bridge holds 817 ETH"
  for: [evidence-3, notes]
- id: vault-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x996282ca11e5deb6b5d122cc3b9a1fcaad4415ab"]
  is: 196009619735
  says: "the token vault holds 196,010 USDC"
  for: [evidence-3, notes]
- id: vault-taiko
  call: "0x10dea67478c5f8c5e2d90e5e9b26dbe60c54d800"
  fn: "balanceOf(address)(uint256)"
  args: ["0x996282ca11e5deb6b5d122cc3b9a1fcaad4415ab"]
  is: 74879500396489855141562694
  says: "the token vault holds 74,879,500 TAIKO"
  for: [evidence-3, notes]
- id: agent-contract
  call: "0x2efdb93a3b87b930e553d504db67ee41c69c42d1"
  fn: "appointAgent(address)"
  args: ["0x75ba76403b13b26ad1bec70d6ee937314eeacd0a"]
  from: "0xb284810536c0dab6a8e48153b58588a9b9e0f701"
  reverts: true
  says: "a signer can't appoint a contract to approve for it"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d90f104b0288d293c1f8c1ddcce83502a1c87fd9/multisig-power/fork/other-escrows/taiko.txt"
  says: "the run on a fork: four approvals set new code, and the bridge and vault are emptied; three are refused"
  for: [what, evidence-3, justification, notes]
- id: run-fix
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/73ca71b2bb8b7e2ce4a2584a1f5e24c1b3d469e8/multisig-power/fork/other-escrows/taiko.txt"
  says: "on a fork the signers vote five contracts in and themselves out; then only the contracts can approve"
  for: [justification, action, notes]
- id: run-script
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/73ca71b2bb8b7e2ce4a2584a1f5e24c1b3d469e8/multisig-power/fork/other-escrows/Taiko.t.sol"
  says: "the script that made both"
  for: [notes]
- id: deposit
  source: "0x56438dc221456de95fbfae0161aadf0384690882"
  file: "contracts/shared/bridge/Bridge.sol"
  line: 241
  has: "if (_message.value + _message.fee != msg.value) revert B_INVALID_VALUE();"
  says: "the ETH the bridge holds is paid in by users with the messages they send to Taiko"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d0ba-645c-74e6-a755-6c2250f20522, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: four approvals from plain keys order the DAO at once: minDuration 0 (min-wait), no-veto line 416, the order passes from the multisig and with both paused; run d90f104b empties bridge and vault"
  claims: "0556ac80f1d71e0361a4607f5c1c10e7a9d2f5cbdbe4eea7b71c863d333d4b84"
related:
- bridge-d60247c6-snark-proof-release
---

## What happens

Four of this multisig's five signers pass an order that Taiko's DAO runs at once, with no veto. Each approves from a plain ECDSA account. A quantum attacker who derives four of those keys replaces the code of Taiko's bridge and token vault, and takes all they hold. Nobody else can stop it.

## Evidence

- [The multisig](https://etherscan.io/address/0x2affadeb2ef5e1f2a7f58964ee191f1e88317ecd#readProxyContract) needs four of five signers. Two sign with their own keys; three are contracts that each [appointed](https://etherscan.io/address/0x2efdb93a3b87b930e553d504db67ee41c69c42d1#readContract) a plain key.
- An order goes through [the vote contract](https://etherscan.io/address/0x989e348275b659d36f8751ea1c10d146211650be) with no wait, to [the controller](https://etherscan.io/address/0x75ba76403b13b26ad1bec70d6ee937314eeacd0a) that owns [the bridge](https://etherscan.io/address/0xd60247c6848b7ca29eddf63aa924e53db6ddd8ec) and [the vault](https://etherscan.io/address/0x996282ca11e5deb6b5d122cc3b9a1fcaad4415ab).
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/d90f104b0288d293c1f8c1ddcce83502a1c87fd9/multisig-power/fork/other-escrows/taiko.txt), four forged keys take the bridge's 817 ETH and the vault's tokens, 196,010 USDC and 74.9 million TAIKO among them. With three, the order is refused.

## Reviewer notes

### Mechanism

A signer, or the plain account that a signer contract appointed, calls approve. After four approvals anyone may call execute, which creates a proposal in the vote contract 0x989e3482 with a duration of zero. Its minimum duration is zero; the DAO may raise it by an order (min-wait). That branch skips the token holders' veto and the exit window and has the DAO 0x9cdf589c act at once. The DAO owns the controller 0x75ba7640, which owns the bridge and the token vault. In the run the new code sends everything to a test account.

No signature is checked in this contract: the sender of a transaction can be forged because its key can.

Rating: the signers fix it in place, by the same vote and without a protocol change. MEDIUM. A signer contract with no appointed account approves for itself (run-fix), so it can check a post-quantum signature. The registry refuses a contract as an appointed account, so the contract has to be the signer.

### Checks

- eth_getCode at block 26,740,000: 699 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x437e450452e8bc142bd5317199296ecb187c514b
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,740,000: no answer
- the verified source of 0x437e450452e8bc142bd5317199296ecb187c514b can upgrade: _authorizeUpgrade in PluginUUPSUpgradeable does not always revert
- Sourcify for 0x2affadeb2ef5e1f2a7f58964ee191f1e88317ecd: verified, name ERC1967Proxy
- Sourcify for 0x437e450452e8bc142bd5317199296ecb187c514b: verified, name EmergencyMultisig
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the run took in ETH and priced tokens, by the tool's feeds: Taiko's bridge $1,258,259 (also on bridge-d60247c6-snark-proof-release) and token vault $267,718. No other team's escrow is in the run, and this contract holds none of it. Not counted: TAIKO (no approved price), and the vault's $109 the run left.
- Whose money: the users'. They send ETH and tokens to the bridge to use them on Taiko. The pauser may also fund the bridge; no such payment is read.
- Each signer's account sends its own approval in the run, which stands for a transaction signed with a forged key.
- Who can stop it: nobody. Approvals are public on chain, but the source has no function to cancel an order, and the order runs in one call. A pause by the bridge's pauser, Safe 0x9cbee534, or the owner doesn't gate an upgrade: the order runs with both paused (order-paused).
- Another route takes three of the same five keys, through a second multisig, 0xd7da1c25; token holders then have ten days to veto.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: judgment written, from a search of who may order the owners of rollup escrows (#209).
- 2027-01-01: checked (#7217): the theft run's ref pinned to the commit that holds it; `value.usd` is what the run took, $34 less; pause and wait checks added.
