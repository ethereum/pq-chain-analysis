---
id: ownedupgradeabilityproxy-d1eeb2f3-signer-quorum
format: 2
title: "Sora's bridge mints VAL and pays out on three forgeable peer signatures"
status: candidate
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
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- ownedupgradeabilityproxy-d1eeb2f3-rotate-signer-before-migrating
---

## What happens

This bridge mints Sora's VAL token and pays out ETH and tokens when all three of its peers sign with ECDSA. Anyone can submit the signatures. A quantum attacker who derives the three keys can mint any amount of VAL and take what the bridge holds.

## Evidence

- [checkSignatures](https://etherscan.io/address/0x9ae461e4039f23972bd3dfeb7a67ed58d0130795#code) recovers each signature with ecrecover and counts only stored peers.
- [mintTokensByPeers](https://etherscan.io/address/0xe88f8313e61a97cec1871ee37fbbe2a8bf3ed1e4) mints the VAL token on those signatures.
- The [proxy owner](https://etherscan.io/address/0xe049aa816412d55100d28c5066bfebe536a8591e) can upgrade the code.

## Reviewer notes

### Mechanism

withdraw (Master 201-234) and mintTokensByPeers (306-331) call checkSignatures (244-280): peersCount - (peersCount - 1) / 3 signatures, three of three here, each recovered by ecrecover (292) and required to be isPeer (266). Nothing caps a mint. addPeerByPeer and removePeerByPeer need the same signatures. The proxy owner replaces the implementation with upgradeTo. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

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
