---
id: aox-b3f2f559-rotate-signer-before-migrating
format: 2
title: "Users' money locks if two of this bridge's three signers take real code"
status: confirmed
severity: CRITICAL
justification: Payouts and new signers both need two of the three signers; no other account can pay, replace one or upgrade.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  name: Aox
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Have two signers replace each key (replaceOwner, through submit) before a second signer's account takes real code."
evidence_level: source
checks:
- id: submit-open
  source: "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  file: Aox.sol
  line: 204
  has: ) public whenNotPaused returns (bytes32, bool) {
  says: submit checks only that the contract is not paused, nothing about the sender
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: recover
  source: "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  file: Aox.sol
  line: 209
  has: address owner = ecAddress(id, sigs[i]);
  says: submit recovers each signer with ecrecover
  for:
  - what
  - evidence-1
  - notes
- id: count
  source: "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  file: Aox.sol
  line: 219
  has: if (!isConfirmed(id)) return (id, false);
  says: and pays only once enough signers have signed
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: self-only
  source: "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  file: Aox.sol
  line: 73
  has: require(msg.sender == address(this), "not_wallet");
  says: "onlyWallet: only the contract itself may call"
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: replace
  source: "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  file: Aox.sol
  line: 148
  has: function replaceOwner(address owner, address newOwner) public onlyWallet {
  says: a signer is replaced only in a call of the contract to itself
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: add
  source: "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  file: Aox.sol
  line: 120
  has: function addOwner(address owner) public onlyWallet {
  says: and a signer added the same way
  for:
  - justification
  - notes
- id: executes
  source: "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  file: Aox.sol
  line: 233
  has: payable public onlyWallet
  says: the other function that pays is for the contract itself too
  for:
  - justification
  - notes
- id: operator-only-pauses
  source: "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  file: Aox.sol
  line: 114
  has: function setPaused(bool _paused) public onlyOperator {
  says: the operator pauses
  for:
  - notes
- id: owners
  call: "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  fn: getOwners()(address[])
  is:
  - "0x5c3066ffc4de627a6b9ea5c3e61e1bf2c369a196"
  - "0x6dfe3866098805e6e9fa43d7993a71663324cbae"
  - "0xc5d71acadd3243f027b1bf47170d26d76376d24c"
  says: the three signers
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: required
  call: "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  fn: getRequire()(uint256)
  is: 2
  says: two of them must sign
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: open
  call: "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  fn: getPaused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: signer-1
  code: "0x5c3066ffc4de627a6b9ea5c3e61e1bf2c369a196"
  is: empty
  says: signer 1 is an account without code
  for:
  - notes
- id: signer-2
  code: "0x6dfe3866098805e6e9fa43d7993a71663324cbae"
  is: empty
  says: signer 2 is an account without code
  for:
  - notes
- id: signer-3
  code: "0xc5d71acadd3243f027b1bf47170d26d76376d24c"
  is: empty
  says: signer 3 is an account without code
  for:
  - notes
- id: pay-two
  call: "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  data: "0x87c784b100000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041d43286face9ea739322c0c303b1b58fe71405889827e2e79fc4f13c8e6708be34e34e0c0201538d32ff73cf02a882f6f838fadfe1959180f2cf1e874302f9e311c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041803231d4abcde259af4cb10a1c041370bb1b8d7e63aaefeb7b6e4729eb01a08245fad7ffca8480ac06c57f2fe8f0cb45961f1f12a7efc0aef9cee92a5b93324b1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae":
      stateDiff:
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b": "0x000000000000000000000000beee704176bb65f46b75e2a502bcbe9ea9321021"
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85c": "0x000000000000000000000000edd3a271800df80725e0c54a2bb0dcec56ed8ca3"
        "0x0b7bdd68eea6ba93deb220d21d65dbc2b7ce89697f1d2e1f431d6fb4e0df76e6": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x417c239dcaebd74cdcb60125c27c281663dddcfcfbd39e57fa325a3e167c0df7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xe4e26364f689cfea2f7f766984ea0db0e706d8f1ea506bbe650c002510c6b4840000000000000000000000000000000000000000000000000000000000000001"
  says: with two test keys as signers, a payout both signed goes through when a stranger sends it
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: pay-one
  call: "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  data: "0x87c784b100000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041d43286face9ea739322c0c303b1b58fe71405889827e2e79fc4f13c8e6708be34e34e0c0201538d32ff73cf02a882f6f838fadfe1959180f2cf1e874302f9e311c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae":
      stateDiff:
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b": "0x000000000000000000000000beee704176bb65f46b75e2a502bcbe9ea9321021"
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85c": "0x000000000000000000000000edd3a271800df80725e0c54a2bb0dcec56ed8ca3"
        "0x0b7bdd68eea6ba93deb220d21d65dbc2b7ce89697f1d2e1f431d6fb4e0df76e6": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x417c239dcaebd74cdcb60125c27c281663dddcfcfbd39e57fa325a3e167c0df7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xe4e26364f689cfea2f7f766984ea0db0e706d8f1ea506bbe650c002510c6b4840000000000000000000000000000000000000000000000000000000000000000"
  says: with one signature it does not
  for:
  - what
  - justification
  - notes
- id: pay-real
  call: "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  data: "0x87c784b100000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041d43286face9ea739322c0c303b1b58fe71405889827e2e79fc4f13c8e6708be34e34e0c0201538d32ff73cf02a882f6f838fadfe1959180f2cf1e874302f9e311c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041803231d4abcde259af4cb10a1c041370bb1b8d7e63aaefeb7b6e4729eb01a08245fad7ffca8480ac06c57f2fe8f0cb45961f1f12a7efc0aef9cee92a5b93324b1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  is: "0xe4e26364f689cfea2f7f766984ea0db0e706d8f1ea506bbe650c002510c6b4840000000000000000000000000000000000000000000000000000000000000000"
  says: with the real signers stored, the test signatures count for nothing
  for:
  - notes
- id: replace-two
  call: "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  data: "0x87c784b100000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111000000000000000000000000b3f2f559fe40c1f1ea1e941e982d9467208e17ae000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000044e20056e6000000000000000000000000c5d71acadd3243f027b1bf47170d26d76376d24c000000000000000000000000cccccccccccccccccccccccccccccccccccccccc000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041a84e8b2ef8a0e0f312b7e43030c58c803435d0a4f60eb12aa43b2543878b7ec37311c963624f3d8e2bcf3ea876b00c9fa7f6477f74e24a9765dc32cac03c04931c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b1bd02c58e916956d9972b0600769d4cdf105aea3c5a861395f2baee75725cec26a76d1938578092aba31adb695313a1667e8abbd38a556346e39ff4cb339b691b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae":
      stateDiff:
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b": "0x000000000000000000000000beee704176bb65f46b75e2a502bcbe9ea9321021"
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85c": "0x000000000000000000000000edd3a271800df80725e0c54a2bb0dcec56ed8ca3"
        "0x0b7bdd68eea6ba93deb220d21d65dbc2b7ce89697f1d2e1f431d6fb4e0df76e6": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x417c239dcaebd74cdcb60125c27c281663dddcfcfbd39e57fa325a3e167c0df7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x4ad23ecca17d5a51729affc528e5bb97864e58b3f3871cb775e2c910fc7581a80000000000000000000000000000000000000000000000000000000000000001"
  says: two signatures replace a signer through submit
  for:
  - action
  - evidence-2
  - justification
  - notes
- id: replace-one
  call: "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  data: "0x87c784b100000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111000000000000000000000000b3f2f559fe40c1f1ea1e941e982d9467208e17ae000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000044e20056e6000000000000000000000000c5d71acadd3243f027b1bf47170d26d76376d24c000000000000000000000000cccccccccccccccccccccccccccccccccccccccc00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041a84e8b2ef8a0e0f312b7e43030c58c803435d0a4f60eb12aa43b2543878b7ec37311c963624f3d8e2bcf3ea876b00c9fa7f6477f74e24a9765dc32cac03c04931c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae":
      stateDiff:
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b": "0x000000000000000000000000beee704176bb65f46b75e2a502bcbe9ea9321021"
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85c": "0x000000000000000000000000edd3a271800df80725e0c54a2bb0dcec56ed8ca3"
        "0x0b7bdd68eea6ba93deb220d21d65dbc2b7ce89697f1d2e1f431d6fb4e0df76e6": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x417c239dcaebd74cdcb60125c27c281663dddcfcfbd39e57fa325a3e167c0df7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x4ad23ecca17d5a51729affc528e5bb97864e58b3f3871cb775e2c910fc7581a80000000000000000000000000000000000000000000000000000000000000000"
  says: one does not
  for:
  - justification
  - notes
- id: replace-signer
  call: "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  data: "0xe20056e6000000000000000000000000c5d71acadd3243f027b1bf47170d26d76376d24c000000000000000000000000cccccccccccccccccccccccccccccccccccccccc"
  from: "0x5c3066ffc4de627a6b9ea5c3e61e1bf2c369a196"
  reverts_with: not_wallet
  says: nor can a signer by a direct call
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: operator
  call: "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  fn: getOperator()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: no operator is set, so nobody can pause
  for:
  - notes
- id: no-1271
  bytecode: "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  has: 1626ba7e
  absent: true
  says: "the code holds no ERC-1271 selector: it never asks a signer's account"
  for:
  - what
  - notes
- id: no-impl
  storage: "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 implementation slot is empty
  for:
  - what
  - evidence-2
  - justification
  - notes
  - upgradeable
- id: no-proxy-admin
  storage: "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 admin slot is empty
  for:
  - what
  - evidence-2
  - justification
  - notes
  - upgradeable
- id: no-beacon
  storage: "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 beacon slot is empty
  for:
  - what
  - evidence-2
  - justification
  - notes
  - upgradeable
- id: no-upgrade
  selector: "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgrade function
  for:
  - what
  - evidence-2
  - justification
  - notes
  - upgradeable
- id: holds-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: holds-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args:
  - "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  is: 0
  says: it holds no USDC
  for:
  - notes
- id: holds-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args:
  - "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  is: 0
  says: it holds no USDT
  for:
  - notes
- id: deposit-1
  tx: "0x045f0e7641a68bc84d4b4baca0f40526b9168452ef76b5cfec1265baddeb8bfe"
  ok: true
  says: a user pays in 7,920.99 USDC
  for:
  - what
  - evidence-3
  - whose
  - notes
- id: deposit-2
  tx: "0x92650ac092d0a428eec4d5eb2cc5ca44185d7c3b7a7c1680ff859d4b7b3f2acb"
  ok: true
  says: another user pays in USDC
  for:
  - what
  - evidence-3
  - whose
  - notes
- id: receive
  source: "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  file: Aox.sol
  line: 178
  has: emit Deposit(msg.sender, msg.value);
  says: ETH sent to the contract is logged as a deposit of its sender
  for:
  - what
  - whose
  - notes
- id: last-payout
  tx: "0xfd6174f8654cf05eb80a6865ce4fed158006a57a81abb7b8f1dea0d6f71a86da"
  to: "0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae"
  ok: true
  says: a submit in block 26,241,281
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouched earlier in the transaction"
  for:
  - what
  - justification
  - notes
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2c0bf-6cb5-72d2-9813-d2c02a0ae703, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm 3 signers/threshold 2, ecrecover submit, signature-only replaceOwner, no operator/upgrade, and zero ETH/USDC/USDT held."
  claims: "40a4828d858f8fcaabb17815717d31c9c92e4b35d59cc3c9e1257eeeefc31c14"
related:
- everpay-38741a69-rotate-signer-before-migrating
---

## What happens

This bridge takes what its users pay in and pays out through submit, which anyone can send, on ECDSA signatures of two of its three signers. Only the same signatures can replace a signer, and nothing upgrades the code. If two signers' accounts take real code, all it holds then is locked.

## Evidence

- [submit](https://etherscan.io/address/0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae#code) checks nothing about its sender. It recovers each signature with ecrecover and pays once two of the three stored signers have signed.
- [replaceOwner](https://etherscan.io/address/0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae#code) and the other signer changes run only when the contract calls itself, which takes a submit two signers signed. There is no upgrade.
- Users pay in by a plain transfer, as in this [deposit](https://etherscan.io/tx/0x045f0e7641a68bc84d4b4baca0f40526b9168452ef76b5cfec1265baddeb8bfe) of 7,920.99 USDC.

## Reviewer notes

### Mechanism

submit (Aox.sol, 197-230) builds an id from its arguments, recovers each signature through ecAddress (260-285, ecrecover) and stores a confirmation per signer; isConfirmed (243-251) counts the stored signers that confirmed and needs `required`, 2. It then calls the signed target. addOwner, removeOwner, replaceOwner, changeRequirement, setOperator and executes carry onlyWallet (72-75): msg.sender must be the contract, which only submit can bring about. No operator is set. The contract is no proxy and its source has no delegatecall.

Under EIP-8151 a signer with real code recovers to nothing, so with two such signers no payout and no signer change passes. Their code could vouch only in a transaction that runs it first, and a user who waits for a payout can't make it. submit has no gate that limits it to the signers, so the amended text doesn't cover it.

### Checks

- eth_getCode at block 26,732,540: 12,434 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,732,540: no answer
- Sourcify for 0xb3f2f559fe40c1f1ea1e941e982d9467208e17ae: verified, name Aox
- value at block 26,732,540: 0.00 ETH + 1 priced token = $0
- Rating: no live admin and no upgrade; the signers' own vote is no update path ("Signers who replace their own keys"; the census on #6053): CRITICAL. That it holds nothing at the block doesn't lower it.
- The source is EverPay's but for the contract's name, and the three signers are those of everpay-38741a69.
- Runs: `pay-two` and `replace-two` put two test keys in the first two signer slots and use real ECDSA signatures; one signature isn't enough.
- It was in use: `last-payout` is from block 26,241,281.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: filed for #6053, as a twin of everpay-38741a69.
