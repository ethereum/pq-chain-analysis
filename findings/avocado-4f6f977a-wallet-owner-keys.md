---
id: avocado-4f6f977a-wallet-owner-keys
format: 2
title: "Six forged team keys empty the Instadapp Lite ETH vault after a day"
status: confirmed
severity: MEDIUM
justification: "Six forged keys take users' deposits after a one-day wait; the wallet's signers can add post-quantum ones."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"
  name: "Avocado"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xc7810aa3b0c6a2778eecc114b93d59b2e9da9e05"
value:
  usd: 99248211
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Add contract signers that check post-quantum signatures, and remove ECDSA keys until fewer than six are left."
evidence_level: executed
checks:
- id: impl
  call: "0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"
  fn: "_avoImpl()(address)"
  is: "0xea4ebf3ec9f3be577a04b02782d8683b2304b614"
  says: "the wallet runs the logic whose source is cited"
  for: [notes]
- id: recover
  source: "0xea4ebf3ec9f3be577a04b02782d8683b2304b614"
  file: "contracts/AvocadoMultisig/AvocadoMultisigCore.sol"
  line: 279
  has: 'recoveredSigners_[i] = ECDSA.recover(digest_, signaturesParams_[i].signature);'
  says: "a signer without code is recovered with ECDSA"
  for: [what, evidence-1]
- id: any-call
  source: "0xea4ebf3ec9f3be577a04b02782d8683b2304b614"
  file: "contracts/AvocadoMultisig/AvocadoMultisigCore.sol"
  line: 677
  has: '(success_, result_) = action_.target.call{ value: action_.value }(action_.data);'
  says: "a signed order calls any target with any data"
  for: [what, notes]
- id: open
  source: "0xea4ebf3ec9f3be577a04b02782d8683b2304b614"
  file: "contracts/AvocadoMultisig/AvocadoMultisig.sol"
  line: 457
  has: 'function castAuthorized('
  says: "anyone holding the signatures can submit them here"
  for: [notes]
- id: need
  call: "0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"
  fn: "requiredSigners()(uint8)"
  is: 6
  says: "six signatures are needed"
  for: [what, evidence-1, justification, action]
- id: signers
  call: "0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"
  fn: "signers()(address[])"
  is: ["0x1d895e5cf6e5288c9a56face942e016696fb0c90", "0x2f1584337426e699f449fe4e582816f610a3249f", "0x33581f263ddd51035ab61da3b9fbc9563d5f839a", "0x45769071b5832b09cd429d0c3fa6d976cf3ff55f", "0x4604e3bfbaccb317a6ffede8bf24105f476a7329", "0x5612c18e33ff219f29d463d39bb7e68731638fac", "0x88bb9b99084dcf809c4e423b90b2dd402f04c826", "0xa32e5237e32b17e6a374dbc4c062eeeb21d69506", "0xa7615cd307f323172331865181dc8b80a2834324", "0xc0c72156c4007b727d1ca4a583d06a2ff9e554f3", "0xc7810aa3b0c6a2778eecc114b93d59b2e9da9e05", "0xd33d3fce969f0470c723e45a3e5b34ce2ed78db7"]
  says: "its twelve signers: six of them order any call, a change of signers included"
  for: [what, evidence-1, justification, action, notes]
- id: signer-1
  code: "0x1d895e5cf6e5288c9a56face942e016696fb0c90"
  is: empty
  says: "this signer has no code: it signs with an ECDSA key"
  for: [what, justification, notes]
- id: signer-2
  code: "0x2f1584337426e699f449fe4e582816f610a3249f"
  is: empty
  says: "this signer has no code: it signs with an ECDSA key"
  for: [what, justification, notes]
- id: signer-3
  code: "0x33581f263ddd51035ab61da3b9fbc9563d5f839a"
  is: empty
  says: "this signer has no code: it signs with an ECDSA key"
  for: [what, justification, notes]
- id: signer-4
  code: "0x45769071b5832b09cd429d0c3fa6d976cf3ff55f"
  is: empty
  says: "this signer has no code: it signs with an ECDSA key"
  for: [what, justification, notes]
- id: signer-5
  code: "0x4604e3bfbaccb317a6ffede8bf24105f476a7329"
  is: empty
  says: "this signer has no code: it signs with an ECDSA key"
  for: [what, justification, notes]
- id: signer-6
  code: "0x5612c18e33ff219f29d463d39bb7e68731638fac"
  is: empty
  says: "this signer has no code: it signs with an ECDSA key"
  for: [what, justification, notes]
- id: signer-7
  code: "0x88bb9b99084dcf809c4e423b90b2dd402f04c826"
  is: empty
  says: "this signer has no code: it signs with an ECDSA key"
  for: [what, justification, notes]
- id: signer-8
  code: "0xa32e5237e32b17e6a374dbc4c062eeeb21d69506"
  is: empty
  says: "this signer has no code: it signs with an ECDSA key"
  for: [what, justification, notes]
- id: signer-9
  code: "0xa7615cd307f323172331865181dc8b80a2834324"
  is: empty
  says: "this signer has no code: it signs with an ECDSA key"
  for: [what, justification, notes]
- id: signer-10
  code: "0xc0c72156c4007b727d1ca4a583d06a2ff9e554f3"
  is: empty
  says: "this signer has no code: it signs with an ECDSA key"
  for: [what, justification, notes]
- id: signer-11
  code: "0xc7810aa3b0c6a2778eecc114b93d59b2e9da9e05"
  is: empty
  says: "this signer has no code: it signs with an ECDSA key"
  for: [what, justification, notes]
- id: signer-12
  code: "0xd33d3fce969f0470c723e45a3e5b34ce2ed78db7"
  is: empty
  says: "this signer has no code: it signs with an ECDSA key"
  for: [what, justification, notes]
- id: proposes
  call: "0x4d6ce4f4498d59eed397bcbc687805a07f9b2346"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"]
  is: true
  says: "this wallet may queue orders in the timelock"
  for: [what, evidence-2, notes]
- id: executes
  call: "0x4d6ce4f4498d59eed397bcbc687805a07f9b2346"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0x196ed45ec4aca949e7aa921cec81e219e682775e"]
  is: true
  says: "this Safe may execute them"
  for: [what, notes]
- id: delay
  call: "0x4d6ce4f4498d59eed397bcbc687805a07f9b2346"
  fn: "getMinDelay()(uint256)"
  is: 86400
  says: "an order waits one day"
  for: [what, evidence-2, notes]
- id: safe-need
  call: "0x196ed45ec4aca949e7aa921cec81e219e682775e"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the executing Safe needs three signatures"
  for: [notes]
- id: safe-owners
  call: "0x196ed45ec4aca949e7aa921cec81e219e682775e"
  fn: "getOwners()(address[])"
  is: ["0x599cc75cbc26d6eb20faf70b9e68a939171fa94d", "0x1d895e5cf6e5288c9a56face942e016696fb0c90", "0xa7615cd307f323172331865181dc8b80a2834324", "0xc0c72156c4007b727d1ca4a583d06a2ff9e554f3", "0xd33d3fce969f0470c723e45a3e5b34ce2ed78db7"]
  says: "four of its five owners are signers of this wallet"
  for: [what, notes]
- id: registry
  call: "0x97b0b3a8bdefe8cb9563a3c610019ad10db8ad11"
  fn: "chief(address)(bool)"
  args: ["0x4d6ce4f4498d59eed397bcbc687805a07f9b2346"]
  is: true
  says: "the timelock may replace the code in the registry that Instadapp accounts run"
  for: [what, evidence-2, notes]
- id: second-auth
  call: "0xa0d3707c569ff8c87fa923d3823ec5d81c98be78"
  fn: "secondaryAuth()(address)"
  is: "0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"
  says: "the Lite ETH vault lets this wallet name its rebalancers"
  for: [what, notes]
- id: no-loss-check
  source: "0x475035176043478c74df4aeab07146484e3c3530"
  file: "contracts/vault/modules/rebalancerModule/main.sol"
  line: 140
  has: '/// Note: No need for checking end ratio here since deposit will always make the ratio less.'
  says: "this rebalancer call makes no check after the account has run"
  for: [notes]
- id: vault-assets
  call: "0xa0d3707c569ff8c87fa923d3823ec5d81c98be78"
  fn: "totalAssets()(uint256)"
  is: 62205478916122283973522
  says: "the vault's net assets, in stETH: 62,205"
  for: [what, evidence-3]
- id: deposit
  source: "0xc1bddf4ca56358ed8899b50369c191adfb6ec75a"
  file: "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC4626Upgradeable.sol"
  line: 226
  has: 'SafeERC20Upgradeable.safeTransferFrom(_asset, caller, address(this), assets);'
  says: "a deposit pulls stETH from the depositor"
  for: [whose]
- id: eth-price
  call: "0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419"
  fn: "latestAnswer()(int256)"
  is: 153311432912
  says: "dollars for one ETH, 8 decimals: 58,404.50 ETH and 9,707,429 USDC make value.usd"
  for: [notes]
- id: strategy
  call: "0xf3c971c659b8651fd6721de759b4048aea3cd6a2"
  fn: "getNetAssets()(uint256,uint256)"
  is: [11524902259532928854786625, 1798577879]
  says: "the Lite USD strategy the same timelock can upgrade reports $11.5M"
  for: [notes]
- id: strategy-admin
  storage: "0xf3c971c659b8651fd6721de759b4048aea3cd6a2"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000004d6ce4f4498d59eed397bcbc687805a07f9b2346"
  says: "the admin of that strategy is the timelock"
  for: [notes]
- id: usd-owner
  call: "0x273da948aca9261043fbdb2a857bc255ecc29012"
  fn: "getOwner()(address)"
  is: "0x4d6ce4f4498d59eed397bcbc687805a07f9b2346"
  says: "the timelock owns the Lite USD vault"
  for: [evidence-3, notes]
- id: usd-upgrade
  source: "0xe16ccc91a8134d428e7b6240177f9e2b227b9743"
  file: "main.sol"
  lines: [682, 684]
  has: "internal override onlyOwner"
  says: "the owner can replace that vault's code"
  for: [evidence-3, notes]
- id: usd-idle
  call: "0x273da948aca9261043fbdb2a857bc255ecc29012"
  fn: "getIdleBalance()(uint256)"
  is: 9706197830793
  says: "the vault counts 9.7 million USDC as withdrawable at once"
  for: [evidence-3, notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/67735bf906163213a503354aec695f4d79ee5ddd/message-owners/fluid-run.txt"
  says: "the run on a fork: six test keys take 58,404 ETH and 9.7M USDC after a day; five keys, or a minute too early, nothing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/67735bf906163213a503354aec695f4d79ee5ddd/message-owners/Fluid.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: add-signer
  call: "0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"
  data: "0xeb2856e9000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ffffffffffffffffffffffffffffffffffffffff"
  from: "0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"
  is: "0x"
  says: "the wallet can add a signer to itself"
  for: [action, justification]
- id: safe-owner-5
  code: "0x599cc75cbc26d6eb20faf70b9e68a939171fa94d"
  is: empty
  says: "the executing Safe's fifth owner has no code either; the other four are signers above"
  for: [notes]
- id: wallet-live
  call: "0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"
  fn: "avoNonce()(uint88)"
  is: 248
  says: "how many signed orders the wallet has run"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim's check passes at the block; a contract signer is checked by ERC-1271 (core line 324), so the wallet's own signers can add a post-quantum signer."
  claims: "9e79cc9b0275dbdd8e2045df26d72190e8616007757a15ec0ddf2eed3aee57c5"
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim's check passes at the block, including the Safe's fifth owner and the wallet's nonce; six of twelve ECDSA signers order any call, and a contract signer is checked by ERC-1271, so the wallet's signers can add a post-quantum one: MEDIUM."
  claims: "c58ed681f32d6f3ab2284add8ec020fc17584d2f3d51c607a6492f919f7839e4"
related: [avocado-ec6ad77f-wallet-owner-keys]
---

## What happens

This wallet runs any call that six of its twelve signers sign with ECDSA. It can queue changes to the code that Instadapp's smart accounts run, one of which holds the Lite ETH vault's deposits. A quantum attacker with six keys queues such a change, waits a day and takes them.

## Evidence

- [Its code](https://etherscan.io/address/0xea4ebf3ec9f3be577a04b02782d8683b2304b614#code) recovers each signer with ECDSA. [Six of twelve signers](https://etherscan.io/address/0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e#readContract) are enough, and none of them is a contract.
- It may queue orders in [a timelock](https://etherscan.io/address/0x4d6ce4f4498d59eed397bcbc687805a07f9b2346#readContract) with a one-day wait, and that timelock may replace code in [Instadapp's registry](https://etherscan.io/address/0x97b0b3a8bdefe8cb9563a3c610019ad10db8ad11#code).
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/67735bf906163213a503354aec695f4d79ee5ddd/message-owners/fluid-run.txt), six test keys take 58,404 of the [vault](https://etherscan.io/address/0xa0d3707c569ff8c87fa923d3823ec5d81c98be78)'s 62,205 ETH, and 9.7 million USDC of [another](https://etherscan.io/address/0x273da948aca9261043fbdb2a857bc255ecc29012). With five keys, nothing.

## Reviewer notes

### Mechanism

1. Six signatures through castAuthorized, which anyone may submit, make the wallet queue updateConnectors on the registry 0x97b0b3a8 in the timelock 0x4d6ce4f4, and make the attacker a rebalancer of the vault.
2. A day later the Safe 0x196ed45e executes the order on three signatures. Four of its five owners are also signers of this wallet, so six keys, three of them shared, are enough for both steps.
3. The rebalancer calls vaultToProtocolDeposit. The vault's smart account runs the replaced code, and this function checks nothing afterwards.

Rating: one team adds post-quantum signers to its own wallet, without a protocol change: MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 327 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,738,500: 0xc7810aa3b0c6a2778eecc114b93d59b2e9da9e05
- Sourcify for 0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e: verified, name Avocado
- `value.usd` is what the run took: 9,707,429 USDC, and 58,404.50 ETH with all loans repaid, at Chainlink's price at the block. stETH is counted at one ETH. The wallet itself held $9,106.
- The run puts test keys in the places of the 12 signers and adds three of them to the executing Safe. Every other contract runs its real code. Without a loan, 14,097 stETH leave at once. The rest needs loans, and the run uses only those that exist: 24 times, a taker that starts with nothing borrows Morpho's 24,280 WETH for one transaction, pays off part of the vault's debt, gets the freed collateral and repays Morpho by borrowing on Aave or Spark against it (50.1M gas in all).
- The taker ends with positions on Aave and Spark worth 58,404 ETH net at the lenders' prices. Selling the collateral was not run.
- The Lite USD vault 0x273da948 is owned by the same timelock. The run replaces its code and takes the USDC it lends on Fluid. Not run: the $11.5M strategy on Ethereum, which the same timelock administers, its money on Arbitrum, and other Instadapp accounts that run code from this registry.
- Not read: Fluid's older timelock 0x2386dc45, which governs its lending contracts.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing the contracts that act as owner on a signature or another chain's message (#209); judgment, checks and the run written.
- 2026-12-30: the first run was handed its loan; it now uses only loans that exist, and takes the Lite USD vault's USDC too.
