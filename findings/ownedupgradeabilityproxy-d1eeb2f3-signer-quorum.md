---
id: ownedupgradeabilityproxy-d1eeb2f3-signer-quorum
format: 2
title: "Sora's bridge mints VAL and pays out on three forgeable peer signatures"
status: confirmed
severity: MEDIUM
justification: "Forging the three peers' keys mints VAL without limit; the proxy owner can upgrade the contract."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xd1eeb2f30016fffd746233ee12c486e7ca8efef1"
  name: "OwnedUpgradeabilityProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd1eeb2f30016fffd746233ee12c486e7ca8efef1#code
  proxy_of: "0x9ae461e4039f23972bd3dfeb7a67ed58d0130795"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xe049aa816412d55100d28c5066bfebe536a8591e"
value:
  usd: 16
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum peer signatures."
evidence_level: source
checks:
- id: "recover"
  source: "0x9ae461e4039f23972bd3dfeb7a67ed58d0130795"
  file: "Master.sol"
  line: 292
  has: "address res = ecrecover(simple_hash, v, r, s);"
  says: "each signature is recovered with ecrecover"
  for: [what, evidence-1, justification, action]
- id: "peer"
  source: "0x9ae461e4039f23972bd3dfeb7a67ed58d0130795"
  file: "Master.sol"
  line: 266
  has: "if (isPeer[recoveredAddress] != true || uniqueAddresses[recoveredAddress] == true) {"
  says: "only a recovered address that is a stored peer counts"
  for: [what, evidence-1]
- id: "need"
  source: "0x9ae461e4039f23972bd3dfeb7a67ed58d0130795"
  file: "Master.sol"
  line: 252
  has: "uint needSigs = peersCount - (peersCount - 1) / 3;"
  says: "the number of peer signatures needed"
  for: [what, evidence-1]
- id: "peers"
  call: "0xd1eeb2f30016fffd746233ee12c486e7ca8efef1"
  fn: "peersCount()(uint256)"
  is: "3"
  says: "three peers at the block, so all three must sign"
  for: [what, evidence-1, justification]
- id: "withdraw-sig"
  source: "0x9ae461e4039f23972bd3dfeb7a67ed58d0130795"
  file: "Master.sol"
  line: 217
  has: "keccak256(abi.encodePacked(tokenAddress, amount, to, txHash, from)),"
  says: "withdraw checks the peers' signatures over the payout that any caller submits"
  for: [what]
- id: "withdraw-eth"
  source: "0x9ae461e4039f23972bd3dfeb7a67ed58d0130795"
  file: "Master.sol"
  line: 226
  has: "to.transfer(amount);"
  says: "withdraw pays the bridge's ETH to the recipient the peers signed"
  for: [what]
- id: "withdraw-token"
  source: "0x9ae461e4039f23972bd3dfeb7a67ed58d0130795"
  file: "Master.sol"
  line: 231
  has: "coin.transfer(to, amount);"
  says: "withdraw pays out whitelisted tokens"
  for: [what]
- id: "mint"
  source: "0x9ae461e4039f23972bd3dfeb7a67ed58d0130795"
  file: "Master.sol"
  line: 328
  has: "tokenInstance.mintTokens(beneficiary, amount);"
  says: "mintTokensByPeers mints the bridge's token on the peers' signatures"
  for: [what, evidence-2, justification]
- id: "addpeer"
  source: "0x9ae461e4039f23972bd3dfeb7a67ed58d0130795"
  file: "Master.sol"
  lines: [129, 147]
  has: "require(checkSignatures(keccak256(abi.encodePacked(newPeerAddress, txHash)),"
  says: "a peer is added only with the peers' signatures"
  for: [notes]
- id: "removepeer"
  source: "0x9ae461e4039f23972bd3dfeb7a67ed58d0130795"
  file: "Master.sol"
  lines: [150, 168]
  has: "keccak256(abi.encodePacked(peerAddress, txHash)),"
  says: "a peer is removed only with the peers' signatures"
  for: [notes]
- id: "powner"
  call: "0xd1eeb2f30016fffd746233ee12c486e7ca8efef1"
  fn: "proxyOwner()(address)"
  is: "0xe049aa816412d55100d28c5066bfebe536a8591e"
  says: "the proxy owner at the block"
  for: [evidence-3]
- id: "token"
  call: "0xd1eeb2f30016fffd746233ee12c486e7ca8efef1"
  fn: "tokenInstance()(address)"
  is: "0xe88f8313e61a97cec1871ee37fbbe2a8bf3ed1e4"
  says: "the token this bridge created and mints"
  for: [evidence-2]
- id: "tokenname"
  call: "0xe88f8313e61a97cec1871ee37fbbe2a8bf3ed1e4"
  fn: "name()(string)"
  is: "Sora Validator Token"
  says: "the token is Sora's VAL"
  for: [evidence-2, what]
- id: "eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xd1eeb2f30016fffd746233ee12c486e7ca8efef1"]
  is: "10000000000000000"
  says: "the bridge holds 0.01 ETH"
  for: [what]
- id: "val"
  call: "0xe88f8313e61a97cec1871ee37fbbe2a8bf3ed1e4"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd1eeb2f30016fffd746233ee12c486e7ca8efef1"]
  is: "377618802956361240227"
  says: "the bridge holds about 377.6 VAL"
  for: [what]
- id: "upgrade"
  call: "0xd1eeb2f30016fffd746233ee12c486e7ca8efef1"
  data: "0x3659cfe6000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0xe049aa816412d55100d28c5066bfebe536a8591e"
  is: "0x"
  says: "an upgrade passes when the proxy owner calls it"
  for: [evidence-3, justification, action]
- id: "upgrade-other"
  call: "0xd1eeb2f30016fffd746233ee12c486e7ca8efef1"
  data: "0x3659cfe6000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [evidence-3, justification, action]
- id: "impl"
  call: "0xd1eeb2f30016fffd746233ee12c486e7ca8efef1"
  fn: "implementation()(address)"
  is: "0x9ae461e4039f23972bd3dfeb7a67ed58d0130795"
  says: "the proxy runs Master at this implementation"
  for: [proxy_of, upgradeable]
- id: "powner-code"
  code: "0xe049aa816412d55100d28c5066bfebe536a8591e"
  is: "empty"
  says: "the proxy owner is an account without code"
  for: [admin, upgradeable]
- id: "signed-pay"
  call: "0xd1eeb2f30016fffd746233ee12c486e7ca8efef1"
  data: "0xeea29e3e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002386f26fc10000000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000001092000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000cafe0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000037cbf9754471d969c72331d294bca6676e049bbfe9fde3417425efb35d42ef055c55d7863ab77035a87a2400dbbfabbee51406eec50ada3d83ad5a1644a10ccfd1e9dfb19fd74f0a51be5c4204c9384b8f8c350f3738a8b22d42ffe21bbf12b06000000000000000000000000000000000000000000000000000000000000000354696448097997b42e2c46c84df60d780cd1233af11b55742a8e15a2229321082862d3e4625858692a91fc23028dd6ef764817ed445cbbd11ad8c7830ea1a5c95b7f8e1f676f9ad220f4c4b6153d952cabdce4cac60c0ace4f177ee2f4fcbfb5"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0xd1eeb2f30016fffd746233ee12c486e7ca8efef1":{"stateDiff":{"0x857a9ffa131c3bbf1af8afe9175c7e091c7ecd82a4b75421765e202650f72b9f":"0x0000000000000000000000000000000000000000000000000000000000000001","0xa3314c857c3edb6e98d7a4415cf8bd39cec0a75f06418d3de821da592cb80985":"0x0000000000000000000000000000000000000000000000000000000000000001","0x0632ca580444dfc07cb9ed3b27760bd52a917af0c434bec58632da1987635750":"0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  is: "0x"
  says: "a withdraw of the bridge's 0.01 ETH to 0x...beef, signed by three test keys set as peers, passes when another account sends it"
  for: [what, evidence-1, justification]
- id: "signed-pay-refused"
  call: "0xd1eeb2f30016fffd746233ee12c486e7ca8efef1"
  data: "0xeea29e3e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002386f26fc10000000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000001092000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000cafe0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000037cbf9754471d969c72331d294bca6676e049bbfe9fde3417425efb35d42ef055c55d7863ab77035a87a2400dbbfabbee51406eec50ada3d83ad5a1644a10ccfd1e9dfb19fd74f0a51be5c4204c9384b8f8c350f3738a8b22d42ffe21bbf12b06000000000000000000000000000000000000000000000000000000000000000354696448097997b42e2c46c84df60d780cd1233af11b55742a8e15a2229321082862d3e4625858692a91fc23028dd6ef764817ed445cbbd11ad8c7830ea1a5c95b7f8e1f676f9ad220f4c4b6153d952cabdce4cac60c0ace4f177ee2f4fcbfb5"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same withdraw reverts while the test keys are not peers"
  for: [what, evidence-1]
- id: "enabled"
  storage: "0xd1eeb2f30016fffd746233ee12c486e7ca8efef1"
  slot: 0
  is: "0x0000000000000000000000000000000000000000000000000000000000000101"
  says: "the bridge is initialized and enabled, so withdraw can run"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa28-c532-748a-bf58-95125984e053, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed-pay pays the ETH on three test keys set as peers and signed-pay-refused reverts otherwise; need and peers read three of three; upgrade shows the proxy owner can replace the code"
  claims: "e9197b9c40bc843272b9f398262e6f7b7e29a637d3eeefcc8d4312f326fefa82"
related:
- ownedupgradeabilityproxy-d1eeb2f3-rotate-signer-before-migrating
---

## What happens

This bridge mints Sora's VAL token and pays out ETH and tokens when all three of its peers sign with ECDSA. Whoever holds the signatures can submit them. A quantum attacker who derives the three keys can mint any amount of VAL and take what the bridge holds.

## Evidence

- [checkSignatures](https://etherscan.io/address/0x9ae461e4039f23972bd3dfeb7a67ed58d0130795#code) recovers each signature with ecrecover and counts only stored peers.
- [mintTokensByPeers](https://etherscan.io/address/0xe88f8313e61a97cec1871ee37fbbe2a8bf3ed1e4) mints the VAL token on those signatures.
- The [proxy owner](https://etherscan.io/address/0xe049aa816412d55100d28c5066bfebe536a8591e) can upgrade the code.

## Reviewer notes

### Mechanism

withdraw (Master 201-234) and mintTokensByPeers (306-331) call checkSignatures (244-280): peersCount - (peersCount - 1) / 3 signatures, three of three here, each recovered by ecrecover (292) and required to be isPeer (266). Nothing caps a mint. The bridge is enabled, and a withdraw of its ETH signed by three test keys set as peers pays out. addPeerByPeer and removePeerByPeer need the same signatures. The proxy owner replaces the implementation with upgradeTo. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 1,276 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xd1eeb2f30016fffd746233ee12c486e7ca8efef1: verified, name OwnedUpgradeabilityProxy
- value at block 26,700,000: 0.01 ETH + 0 priced tokens = $16
- Ruled out: a cap on a signed mint: mintTokensByPeers mints the signed amount.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: checked by a second reader with a withdrawal signed by test keys; MEDIUM kept.
