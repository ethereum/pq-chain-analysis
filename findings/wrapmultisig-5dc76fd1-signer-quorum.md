---
id: wrapmultisig-5dc76fd1-signer-quorum
format: 2
title: "Three forged keys take the tokens locked in Wrap's Tezos bridge"
status: confirmed
severity: MEDIUM
justification: "Three forged keys take users' locked tokens; the administrator Safe can end it with a one-time signer per payout."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x5dc76fd132354be5567ad617fd1fe8fb79421d82"
  name: "WrapMultisig"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5dc76fd132354be5567ad617fd1fe8fb79421d82#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 364234
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Hand the administrator Safe to a contract with a post-quantum check that lists a fresh signer for each payout."
evidence_level: executed
checks:
- id: ecdsa
  source: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  file: contracts/WrapMultisig.sol
  line: 244
  has: currentOwner = dataHash.toEthSignedMessageHash().recover(v, r, s);
  says: each signature is recovered with ECDSA; there is no other branch
  for:
  - what
  - evidence-1
  - justification
- id: isowner
  source: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  file: contracts/WrapMultisig.sol
  lines:
  - 245
  - 250
  has: owners[currentOwner] != address(0) &&
  says: each recovered address must be a stored owner, in ascending order
  for:
  - evidence-1
- id: exec
  source: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  file: contracts/WrapMultisig.sol
  lines:
  - 151
  - 170
  has: _checkSignatures(txHash, signatures);
  says: execTransaction runs a call from the multisig only after the owner signatures pass
  for:
  - what
- id: wrap
  source: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  file: contracts/WrapMultisig.sol
  line: 88
  has: _erc20SafeTransferFrom(token, msg.sender, address(this), amount);
  says: wrapERC20 takes the caller's tokens into the multisig, to be wrapped on Tezos
  for:
  - whose
  - what
- id: swap
  source: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  file: contracts/base/WrapManager.sol
  lines:
  - 112
  - 138
  has: function swapOwner(
  says: swapOwner replaces an owner, behind the authorized modifier
  for:
  - evidence-3
  - justification
- id: auth
  source: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  file: contracts/base/WrapManager.sol
  lines:
  - 18
  - 24
  has: msg.sender == administrator,
  says: authorized lets only the administrator call the owner setters
  for:
  - evidence-3
- id: owners
  call: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  fn: getOwners()(address[])
  is:
  - '0xd601092432ab4611995e9163c7b2995bc15e28a3'
  - '0x33e466b17e81f4103d54db6a6f040c3fbfdf1400'
  - '0x969cb2ac17a6a0c16157df84ec727a8585e6da73'
  - '0x0c056e65795bf5851c3bf87dfeaa597f3c88af1a'
  - '0x09a048bb740f946c0da213bb976f803b35438409'
  says: the multisig has five owners
  for:
  - what
- id: threshold
  call: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  fn: getThreshold()(uint256)
  is: '3'
  says: three owner signatures are needed
  for:
  - what
  - evidence-1
  - justification
- id: admin
  call: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  fn: getAdministrator()(address)
  is: '0x5b64d8b8459b37e3d1e8ae59d4a6d4fd6d207698'
  says: the administrator is 0x5b64d8b8459b37e3d1e8ae59d4a6d4fd6d207698
  for:
  - evidence-3
- id: safethr
  call: '0x5b64d8b8459b37e3d1e8ae59d4a6d4fd6d207698'
  fn: getThreshold()(uint256)
  is: '4'
  says: the administrator Safe needs four of its six owners
  for:
  - notes
- id: adminswap
  call: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  data: '0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d601092432ab4611995e9163c7b2995bc15e28a300000000000000000000000000000000000000000000000000000000000000aa'
  from: '0x5b64d8b8459b37e3d1e8ae59d4a6d4fd6d207698'
  is: 0x
  says: swapOwner called by the administrator Safe succeeds at the block
  for:
  - evidence-3
- id: direct
  call: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  data: '0x45426b9b0000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c599000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b7265766965772d746573740000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xd601092432ab4611995e9163c7b2995bc15e28a3'
  reverts_with: 'WRAP: SIGNATURES_DATA_TOO_SHORT'
  says: an owner calling execTransaction without signatures is refused
  for:
  - justification
  - notes
- id: held
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: balanceOf(address)(uint256)
  args: ["0x5dc76fd132354be5567ad617fd1fe8fb79421d82"]
  is: 271969806
  says: "the contract's WBTC, 8 decimals"
  for: [evidence-2, action]
- id: taken
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x62000264620000715f395f5f620002645f5f735dc76fd132354be5567ad617fd1fe8fb79421d825af162000035573d5f5f3e3d5ffd5b62000024620002d55f3960205f620000245f5f732260fac5e5542a773aa44fbcfedf7c193bc2c5995af16200006c573d5f5f3e3d5ffd5b60205ff345426b9b0000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c599000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000000000000001035ee0e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e746573742d6f7065726174696f6e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3185b10389b71769d70adc7cbce1038fce623c29ca7d43c497e9098bfec5b758621e057645141da483fc060304fee0947374ec9f8c1ebbec3fe9a56935e7f35161bdabd79cc620445a868373bc88f47c62fd8e83718de926dc9f1b870f930096b221bca46824b997014179bc7c5a702f5aedf7e354f5124be2a2e88cdab00bf9e651cb2e40a2010e5e8689afc5cad773695e10116a68a9e038e101b0f81544d363bd01e5e43f1d01c4847e3e4d32f3349d2615f6c97a1a0dd5c5f38affbd5d7e62afa1c000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x5dc76fd132354be5567ad617fd1fe8fb79421d82":
      stateDiff:
        "0x5c1395f0f85875b3e5117ee181c5a9ac692a78d9c0aa6070747310c9a9c0a973": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x8a68744dcb6cc9f2244db5acdf7c8e4a785835636604c3261da83571534fbc37": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xc6d76f22f03a54637baacdb57dc0ab4afd8a921d9d699ba34f97669c9769548c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x000000000000000000000000000000000000000000000000000000001035ee0e"
  says: "with three test keys as owners, their signatures release the bridge's whole WBTC to the attacker"
  for: [what, evidence-2, justification]
- id: one-short
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x62000224620000715f395f5f620002245f5f735dc76fd132354be5567ad617fd1fe8fb79421d825af162000035573d5f5f3e3d5ffd5b62000024620002955f3960205f620000245f5f732260fac5e5542a773aa44fbcfedf7c193bc2c5995af16200006c573d5f5f3e3d5ffd5b60205ff345426b9b0000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c599000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000000000000001035ee0e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e746573742d6f7065726174696f6e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082185b10389b71769d70adc7cbce1038fce623c29ca7d43c497e9098bfec5b758621e057645141da483fc060304fee0947374ec9f8c1ebbec3fe9a56935e7f35161bdabd79cc620445a868373bc88f47c62fd8e83718de926dc9f1b870f930096b221bca46824b997014179bc7c5a702f5aedf7e354f5124be2a2e88cdab00bf9e651c00000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x5dc76fd132354be5567ad617fd1fe8fb79421d82":
      stateDiff:
        "0x5c1395f0f85875b3e5117ee181c5a9ac692a78d9c0aa6070747310c9a9c0a973": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x8a68744dcb6cc9f2244db5acdf7c8e4a785835636604c3261da83571534fbc37": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xc6d76f22f03a54637baacdb57dc0ab4afd8a921d9d699ba34f97669c9769548c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one signature fewer the release is refused"
  for: [evidence-2]
- id: same-twice
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x62000264620000715f395f5f620002645f5f735dc76fd132354be5567ad617fd1fe8fb79421d825af162000035573d5f5f3e3d5ffd5b62000024620002d55f3960205f620000245f5f732260fac5e5542a773aa44fbcfedf7c193bc2c5995af16200006c573d5f5f3e3d5ffd5b60205ff345426b9b0000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c599000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000000000000001035ee0e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e746573742d6f7065726174696f6e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3185b10389b71769d70adc7cbce1038fce623c29ca7d43c497e9098bfec5b758621e057645141da483fc060304fee0947374ec9f8c1ebbec3fe9a56935e7f35161bdabd79cc620445a868373bc88f47c62fd8e83718de926dc9f1b870f930096b221bca46824b997014179bc7c5a702f5aedf7e354f5124be2a2e88cdab00bf9e651cdabd79cc620445a868373bc88f47c62fd8e83718de926dc9f1b870f930096b221bca46824b997014179bc7c5a702f5aedf7e354f5124be2a2e88cdab00bf9e651c000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x5dc76fd132354be5567ad617fd1fe8fb79421d82":
      stateDiff:
        "0x5c1395f0f85875b3e5117ee181c5a9ac692a78d9c0aa6070747310c9a9c0a973": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x8a68744dcb6cc9f2244db5acdf7c8e4a785835636604c3261da83571534fbc37": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "one signature given twice does not count as two"
  for: [notes]
- id: not-listed
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x62000264620000715f395f5f620002645f5f735dc76fd132354be5567ad617fd1fe8fb79421d825af162000035573d5f5f3e3d5ffd5b62000024620002d55f3960205f620000245f5f732260fac5e5542a773aa44fbcfedf7c193bc2c5995af16200006c573d5f5f3e3d5ffd5b60205ff345426b9b0000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c599000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000000000000001035ee0e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e746573742d6f7065726174696f6e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3185b10389b71769d70adc7cbce1038fce623c29ca7d43c497e9098bfec5b758621e057645141da483fc060304fee0947374ec9f8c1ebbec3fe9a56935e7f35161bdabd79cc620445a868373bc88f47c62fd8e83718de926dc9f1b870f930096b221bca46824b997014179bc7c5a702f5aedf7e354f5124be2a2e88cdab00bf9e651cb2e40a2010e5e8689afc5cad773695e10116a68a9e038e101b0f81544d363bd01e5e43f1d01c4847e3e4d32f3349d2615f6c97a1a0dd5c5f38affbd5d7e62afa1c000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
  reverts: true
  says: "without the test key on the list, the same call is refused"
  for: [notes]
- id: not-a-proxy
  storage: "0x5dc76fd132354be5567ad617fd1fe8fb79421d82"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "no implementation is stored: it is not an EIP-1967 proxy"
  for: [justification, notes]
- id: no-upgrade-to
  selector: "0x5dc76fd132354be5567ad617fd1fe8fb79421d82"
  fn: "upgradeTo(address)"
  absent: true
  says: "it has no upgradeTo function"
  for: [justification, notes]
- id: no-upgrade-call
  selector: "0x5dc76fd132354be5567ad617fd1fe8fb79421d82"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "it has no upgradeToAndCall function"
  for: [justification, notes]
- id: no-owner
  selector: "0x5dc76fd132354be5567ad617fd1fe8fb79421d82"
  fn: "owner()"
  absent: true
  says: "it has no owner function"
  for: [justification, notes]
- id: no-delegatecall
  bytecode: "0x5dc76fd132354be5567ad617fd1fe8fb79421d82"
  has: "5af4"
  absent: true
  says: "its code never hands a call over to other code (no GAS, DELEGATECALL in it)"
  for: [justification, notes]
- id: route
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/675b0a2fb629fb79e29e095c9d053555f6997efd/owner-lists/README.md"
  says: "a run: under such a contract, one-time signers paid out all WBTC, and a forger got nothing"
  for: [justification, action, notes]
- id: safe-live
  call: "0x5b64d8b8459b37e3d1e8ae59d4a6d4fd6d207698"
  fn: nonce()(uint256)
  is: 39
  says: "the administrator Safe has carried out 39 transactions, so it is live"
  for: [justification, action, notes]
- id: safe-owners
  call: "0x5b64d8b8459b37e3d1e8ae59d4a6d4fd6d207698"
  fn: "getOwners()(address[])"
  is: ["0xfadaa204aaee4e4b99f371b968342ad1111f2512", "0x45be33bfd6fc8d4448b7fa603db753a5f69a29f3", "0x91d456f83f4a117b07866fdedc29306f7e974e15", "0xc49b4d9fdc787252a16d06256aea0eb765270a8a", "0x0c2845093bc80f919e504c7bfe6fce8489c33823", "0x30a8226706a6a8ab83c271d998c4d3f51e82ba51"]
  says: "the owners of the administrator Safe"
  for: [notes, action]
- id: safe-used
  call: "0x5b64d8b8459b37e3d1e8ae59d4a6d4fd6d207698"
  fn: "nonce()(uint256)"
  is: 39
  says: "that Safe has sent 39 transactions"
  for: [notes, action]
- id: safe-owner-1
  nonce: "0x45be33bfd6fc8d4448b7fa603db753a5f69a29f3"
  min: 283
  says: "this owner is live: it has sent 283 transactions"
  for: [notes, action]
- id: safe-owner-2
  nonce: "0xc49b4d9fdc787252a16d06256aea0eb765270a8a"
  min: 5
  says: "this owner is live: it has sent 5 transactions"
  for: [notes, action]
- id: safe-owner-3
  nonce: "0x0c2845093bc80f919e504c7bfe6fce8489c33823"
  min: 24
  says: "this owner is live: it has sent 24 transactions"
  for: [notes, action]
- id: safe-owner-4
  nonce: "0x30a8226706a6a8ab83c271d998c4d3f51e82ba51"
  min: 2
  says: "this owner is live: it has sent 2 transactions"
  for: [notes, action]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass: three of five forged owner keys release the whole WBTC; the live 4-of-6 admin Safe can only swap ECDSA owners, so the one-time-signer route makes it MEDIUM."
  claims: "129a04de5101ec1c8d9d7e2413aa0eeb16418df766028d0f1a97ae127b8118dc"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The administrator Safe (4 of 6, 39 txs, four owners live) can end the forgery by the one-time-signer route; `route` is a pinned record (not re-run), the code shows no other path. MEDIUM fits."
  claims: "a2d64749fbb10b0281aee189de01589b749a6f2197416ebe8f2e13a9d2c30e5e"
related: [wrapmultisig-5dc76fd1-rotate-signer-before-migrating]
---

## What happens

Wrap's bridge locks tokens that users wrapped on Tezos and releases them when three of its five owners sign with ECDSA; anyone may submit the signatures. A quantum attacker who recovers three owner keys releases everything to itself.

## Evidence

- [_checkSignatures](https://etherscan.io/address/0x5dc76fd132354be5567ad617fd1fe8fb79421d82#code) recovers each signature with ECDSA and requires three listed owners.
- In a simulation, three test keys release all 2.72 WBTC of [the bridge](https://etherscan.io/address/0x5dc76fd132354be5567ad617fd1fe8fb79421d82) to the attacker; with one signature fewer it fails.
- [swapOwner](https://etherscan.io/address/0x5dc76fd132354be5567ad617fd1fe8fb79421d82#code) lets the administrator Safe replace an owner, but a new owner signs with ECDSA too, and nothing upgrades the code.

## Reviewer notes

### Mechanism

execTransaction (WrapMultisig.sol 151) is open to any caller. It marks the named Tezos operation as used, checks the signatures and makes the call. It doesn't check the operation itself, so the attacker names one that never happened.

The administrator, a Safe with four of six owners, can change the owners, never the check. It can still end the forgery by the one-time-signer route (check route): the Safe's only owner becomes a contract with a post-quantum check, and one transaction lists a fresh signer, pays out on its signature and removes it. Between payouts the listed owner is an address nobody has a key for. That takes a new contract and the Safe's vote: MEDIUM. The bridge also holds USDC, USDT, WETH, DAI and LINK.

### Checks

- eth_getCode at block 26,732,540: 11,749 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,732,540: no answer
- Sourcify for 0x5dc76fd132354be5567ad617fd1fe8fb79421d82: verified, name WrapMultisig
- value at block 26,732,540: 0.00 ETH + 13 priced tokens = $364,234
- The administrator Safe needs four of six owners. Four have sent transactions themselves, and the Safe has sent 39: it can act.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
- 2026-12-29: checks added for the ways to change the code and for who can act (#6034).
- 2026-12-29: CRITICAL to MEDIUM: a run shows the one-time-signer route (step 2; the census on #6482, 2026-12-29 17:20).
- 2026-12-30: the owners of the Safe that makes the fix read, and that it can act (#6544).
