---
id: contract-0ceb89b2-signer-quorum
format: 2
title: "Bridge pays withdrawals on two of seven miners' forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Two forged keys pay out what the bridge holds; the owner can replace the miners by a direct call."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x6784bf2aab6e9f814c394f9fe8e78e39a26582e4"
value:
  usd: 30
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks post-quantum miner signatures and pay the deposits over to it."
evidence_level: bytecode
checks:
- id: "ecrec"
  bytecode: "0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124"
  has: "60015afa"
  says: "the code calls the ecrecover precompile (address 1) with all remaining gas"
  for: [what, evidence-1, justification, action]
- id: "miner-str"
  bytecode: "0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124"
  has: "5369676e6572206973206e6f7420612076616c6964206d696e6572"
  says: "the code reverts with 'Signer is not a valid miner' for a recovered signer outside the miner list"
  for: [what, evidence-1]
- id: "owner-sig"
  bytecode: "0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124"
  has: "4f776e6572207369676e6174757265206973207265717569726564"
  says: "the code reverts with 'Owner signature is required' when the owner has not signed"
  for: [what, evidence-1]
- id: "required"
  call: "0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124"
  fn: "requiredSignatures()(uint256)"
  is: 2
  says: "two signatures are required at the block"
  for: [what, evidence-1, justification]
- id: "miners"
  call: "0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124"
  fn: "getMiners()(address[])"
  is: ["0x81c7b27512ffbe8407b3b9527858d6d9189003b5", "0xf116b6019d5dd2d1c61119597b7eb89080d4aac9", "0x24edfe09b7660f3097ae00b9d04d76baf9920365", "0x14c8097fd7d6409c7899938010df1245dd79651a", "0xd488fec8f95cbebbf19e081e187681be5fa66316", "0x263624b7f88cab6c33f71cb2085e9b34878b64f6", "0x6784bf2aab6e9f814c394f9fe8e78e39a26582e4"]
  says: "seven miners are listed at the block"
  for: [what, evidence-1]
- id: "paused"
  call: "0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for: [notes]
- id: "add-miner"
  call: "0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124"
  data: "0xf3982e5e000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x6784bf2aab6e9f814c394f9fe8e78e39a26582e4"
  is: "0x"
  says: "the owner can add a miner by direct call"
  for: [evidence-3, justification]
- id: "remove-miner"
  call: "0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124"
  data: "0x10242590000000000000000000000000f116b6019d5dd2d1c61119597b7eb89080d4aac9"
  from: "0x6784bf2aab6e9f814c394f9fe8e78e39a26582e4"
  is: "0x"
  says: "the owner can remove a miner by direct call"
  for: [evidence-3]
- id: "not-owner"
  call: "0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124"
  data: "0xf3982e5e000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x72e58684bf87c7e56deefae0311e04cc67d80ef2"
  reverts_with: "Not owner"
  says: "another sender cannot change the miner list"
  for: [evidence-3, justification]
- id: "owner"
  call: "0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124"
  fn: "owner()(address)"
  is: "0x6784bf2aab6e9f814c394f9fe8e78e39a26582e4"
  says: "the owner at the block"
  for: [evidence-3]
- id: "eth-held"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124"]
  is: 6900000000000000
  says: "the bridge holds 0.0069 ETH at the block"
  for: [what]
- id: "deposit-tx"
  tx: "0x65ca0b5bb57d052ed7a09b50c14d0c1ef33f79cfc15a9fc6a0ae6bfc19634b17"
  to: "0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124"
  ok: true
  says: "a user's deposit of 0.001 ETH into the bridge succeeded"
  for: [what]
- id: "paid"
  tx: "0x0312f276ec1c28507de5b0cef876369eed0bde36bc834e4495f1ec707e290ce2"
  to: "0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124"
  ok: true
  says: "a withdrawal signed by the miners succeeded in block 25,043,553"
  for: [evidence-2, justification, what]
- id: "refund-str"
  bytecode: "0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124"
  has: "4465706f73697420616c726561647920726566756e646564"
  says: "the code keeps deposits it can refund ('Deposit already refunded')"
  for: [whose]
- id: "signed-pay"
  call: "0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124"
  data: "0x6efc8f3b000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000018838370f34000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000075bcd15000000000000000000000000000000000000000000000000000000003ade68b12550502a08459f17405386811d7ab448484378a938f4a6fd49c4ac2b7163319f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000021a1577b3fda517204582a0f44577f19afd091cef40cb6296682a4d66f8044836c033ca40a096bf34506c7d613d7f8d79245222301156ba9c1d3bde36d2654358000000000000000000000000000000000000000000000000000000000000000210001ea1edf58fbefc5788f11b9ba5ef2021d721a9e2d3a79d7a8d404e6acce94c8ee5c61f34b454dfab5e6e3cba919b64d5ee3b656c56a0895c2ed43791a539"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124": {"stateDiff": {"0x0f58404cbf67deef36de149fdcba99aebc22732ceda66a9c9cbc94821d095c57": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x9bb9624889d87a922747bc762557c2c86da09158aa7e0c2857ad7f39dca44590": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000000000000000000000000000001": "0x0000000000000000000000d2431ca38735c2fd438e2caa23f094191d89675b00"}}}
  is: "0x"
  says: "a withdrawal of the 0.0069 ETH to 0x...beef, signed by two test keys set as miners with the first set as owner, passes when another account sends it"
  for: [what, evidence-1, justification]
- id: "signed-no-owner"
  call: "0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124"
  data: "0x6efc8f3b000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000018838370f34000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000075bcd15000000000000000000000000000000000000000000000000000000003ade68b12550502a08459f17405386811d7ab448484378a938f4a6fd49c4ac2b7163319f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000021a1577b3fda517204582a0f44577f19afd091cef40cb6296682a4d66f8044836c033ca40a096bf34506c7d613d7f8d79245222301156ba9c1d3bde36d2654358000000000000000000000000000000000000000000000000000000000000000210001ea1edf58fbefc5788f11b9ba5ef2021d721a9e2d3a79d7a8d404e6acce94c8ee5c61f34b454dfab5e6e3cba919b64d5ee3b656c56a0895c2ed43791a539"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124": {"stateDiff": {"0x0f58404cbf67deef36de149fdcba99aebc22732ceda66a9c9cbc94821d095c57": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x9bb9624889d87a922747bc762557c2c86da09158aa7e0c2857ad7f39dca44590": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  reverts_with: "Owner signature is required"
  says: "the same withdrawal with the two test keys as miners only is refused: the owner's signature is required"
  for: [what, evidence-1]
- id: "owner-nonce"
  nonce: "0x6784bf2aab6e9f814c394f9fe8e78e39a26582e4"
  is: 0
  says: "the owner's account has sent no transaction at the block"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: signed-pay pays the ETH on two test-key miners with one as owner, signed-no-owner refuses it without the owner; required and miners read 2 of 7"
  claims: "cc5a72dbf4b73fd5fb5645723f112a1b752eeb950cc21846b7ca0f7c2a97287d"
related:
- contract-0ceb89b2-rotate-signer-before-migrating
---

## What happens

This bridge holds users' deposits and pays withdrawals and refunds when two of its seven miners sign with ECDSA, the owner among them. A quantum attacker who derives the owner's key and one miner's key can sign withdrawals of everything to any address.

## Evidence

- [The code](https://etherscan.io/address/0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124#code) recovers each signature with ecrecover and accepts only listed miners, with the owner's signature among them.
- [A withdrawal](https://etherscan.io/tx/0x0312f276ec1c28507de5b0cef876369eed0bde36bc834e4495f1ec707e290ce2) signed by the miners went through in 2026.
- [The owner](https://etherscan.io/address/0x6784bf2aab6e9f814c394f9fe8e78e39a26582e4) can add and remove miners, who still sign with ECDSA.

## Reviewer notes

### Mechanism

Unverified code. 0x9ec04bec and 0x6efc8f3b pay a withdrawal and 0x5f6888e2 refunds a deposit; each needs requiredSignatures signatures (2), recovers them with the precompile, requires miners[signer] with no repeat and the owner's among them. addMiner, removeMiner, setRequiredSignatures, transferOwnership and pause are the owner's direct calls. There is no proxy. The withdrawal digest is the plain keccak-256 of the packed recipient, amount, fee, nonce and source hash; a withdrawal signed by two test keys listed as miners, one of them set as owner, pays out the ETH, and without the owner's it is refused. The owner's account has sent no transaction (a key that has not is presumed live). The owner key is itself one of the keys an attacker derives, but until then the owner can put in new miners or pay the deposits over. Rated MEDIUM (exposure rubric, step 3): a new contract is needed, and the owner and miners still act.

### Checks

- eth_getCode at block 26,700,000: 9,350 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x6784bf2aab6e9f814c394f9fe8e78e39a26582e4
- Sourcify and Etherscan for 0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124: not verified
- value at block 26,700,000: 0.01 ETH + 1 priced token = $30
- Ruled out: one signature being enough: two are required, and one must be the owner's.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: checked by a second reader with a withdrawal signed by test keys; MEDIUM kept.
