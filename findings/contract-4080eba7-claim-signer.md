---
id: contract-4080eba7-claim-signer
format: 2
title: EisaLife bonus vault pays any signed claim on one forgeable ECDSA key
status: confirmed
severity: MEDIUM
justification: One ECDSA key signs every claim and the vault is not upgradeable, so the fix is a redeploy.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26638000
contract:
  address: "0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d"
  name: EisaLifeBonusClaimVault
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x88f2d3031de86b8c09ea7209e32cc04eba5d88b8"
value:
  usd: 30853
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Redeploy a vault that verifies claims with a post-quantum scheme, and move the assets out with withdrawAsset.
evidence_level: bytecode
checks:
- id: name
  bytecode: "0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d"
  has: "456973614c696665426f6e7573436c61696d5661756c74"
  says: the EIP-712 domain name in the code is EisaLifeBonusClaimVault
  for: [name, what]
- id: sig-claim
  bytecode: "0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d"
  has: 63f573dd41
  says: the batch claim function is in the code
  for: [what]
- id: no1271
  bytecode: "0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d"
  has: "1626ba7e"
  absent: true
  says: the code never asks ERC-1271 isValidSignature, so a signer in the list is an ECDSA key
  for: [justification, action, evidence-1]
- id: set-signer
  bytecode: "0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d"
  has: 6331cb6105
  says: the function that sets an entry of the signer list is in the code
  for: [evidence-3]
- id: signer
  call: "0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d"
  fn: authorizedSigner(address)(bool)
  args: ["0x88f2d3031de86b8c09ea7209e32cc04eba5d88b8"]
  is: "true"
  says: 0x88f2d303 is an authorized signer at the block
  for: [what, notes]
- id: tx
  tx: "0xfd19381b3f3f160f88a0131d4d970c84958843e5339686bb2c7ea0d047d364d8"
  to: "0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d"
  ok: true
  says: a real batch claim to this vault succeeded
  for: [evidence-1]
- id: replay-code
  replay: "0xfd19381b3f3f160f88a0131d4d970c84958843e5339686bb2c7ea0d047d364d8"
  run: eip8151_signer_code
  ok: false
  says: under EIP-8151 with real code at the signer the claim reverts, so the check is an ECDSA recovery
  for: [evidence-1, justification]
- id: forged
  call: "0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d"
  data: "0xf573dd41000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001690da5c3f2ec2607e6989d5b686ce472b6816c0fc39c499b32addd775a5dfa5f000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000433e004d30000000000000000000000000000000000000000000000000000007fffffffff000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041dac90de407d0150b61f7b0808b6afa42b92defd9561e44e354584c08ac8342b376f765605f396fc673295d92ba0f53cf87b83186fb7125309316508c4ae936db1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  override:
    "0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d":
      stateDiff:
        "0x2a5ec4c46611b59e3a019355b89f7b10ed655746db11b9c60234ca624fd7842a": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: ""
  says: with a test key added to the signer list, its signed claim of all the USDT to a new address succeeds
  for: [what, evidence-2, justification, whose]
- id: unsigned
  call: "0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d"
  data: "0xf573dd41000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001690da5c3f2ec2607e6989d5b686ce472b6816c0fc39c499b32addd775a5dfa5f000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000433e004d30000000000000000000000000000000000000000000000000000007fffffffff000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041dac90de407d0150b61f7b0808b6afa42b92defd9561e44e354584c08ac8342b376f765605f396fc673295d92ba0f53cf87b83186fb7125309316508c4ae936db1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "0x8baa579f"
  says: the same claim without that key in the list reverts InvalidSignature
  for: [evidence-2]
- id: usdt-supported
  call: "0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d"
  fn: supportedAsset(address)(bool)
  args: ["0xdac17f958d2ee523a2206206994597c13d831ec7"]
  is: "true"
  says: USDT is a supported claim asset
  for: [notes]
- id: usdt-paused
  call: "0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d"
  fn: assetPaused(address)(bool)
  args: ["0xdac17f958d2ee523a2206206994597c13d831ec7"]
  is: "false"
  says: USDT claims are not paused
  for: [notes]
- id: paused
  call: "0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d"
  fn: paused()(bool)
  is: "false"
  says: the vault is not paused
  for: [notes]
- id: owner
  call: "0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d"
  fn: owner()(address)
  is: "0x88f2d3031de86b8c09ea7209e32cc04eba5d88b8"
  says: the owner is 0x88f2d303, the same key as the signer
  for: [evidence-3, action]
- id: owner-code
  code: "0x88f2d3031de86b8c09ea7209e32cc04eba5d88b8"
  is: empty
  says: the owner is a plain account
  for: [evidence-3]
- id: owner-nonce
  nonce: "0x88f2d3031de86b8c09ea7209e32cc04eba5d88b8"
  min: 1
  says: the owner account sends transactions
  for: [evidence-3]
- id: set-owner
  call: "0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d"
  data: "0x31cb6105000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x88f2d3031de86b8c09ea7209e32cc04eba5d88b8"
  is: "0x"
  says: the owner can add a signer at the block
  for: [evidence-3]
- id: set-other
  call: "0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d"
  data: "0x31cb6105000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "0x118cdaa7000000000000000000000000000000000000000000000000000000000000beef"
  says: another account cannot change the signer list
  for: [evidence-3]
- id: wd-owner
  call: "0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d"
  data: "0x8b75330b000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000088f2d3031de86b8c09ea7209e32cc04eba5d88b8"
  from: "0x88f2d3031de86b8c09ea7209e32cc04eba5d88b8"
  is: "0x"
  says: the owner can withdraw USDT without a signature
  for: [notes, action, whose]
- id: wd-other
  call: "0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d"
  data: "0x8b75330b000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000088f2d3031de86b8c09ea7209e32cc04eba5d88b8"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "0x118cdaa7000000000000000000000000000000000000000000000000000000000000beef"
  says: another account cannot withdraw
  for: [notes]
- id: eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d"]
  is: "9052928671917110950"
  says: the vault holds 9.05 ETH
  for: [what]
- id: usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d"]
  is: "18050188499"
  says: the vault holds 18,050.19 USDT
  for: [what, evidence-2]
- id: fund-first
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000002befe6ef60f24a327ad4b99f10314217a403db41", "0x0000000000000000000000004080eba7392e3a1824b5a4eba09d7307a5c51b2d"]
  from: 25199917
  to: 25199917
  min: 1
  says: wallet 0x2befe6ef sent USDT to the vault in its first days
  for: [whose, notes]
- id: fund-wallet-link
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000e69181145fb592e630abc208ba7b085a1763aeb9", "0x0000000000000000000000002befe6ef60f24a327ad4b99f10314217a403db41"]
  from: 25176069
  to: 25176069
  min: 1
  says: wallet 0xe6918114 funds wallet 0x2befe6ef in USDT
  for: [whose, notes]
- id: fund-latest
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000e69181145fb592e630abc208ba7b085a1763aeb9", "0x0000000000000000000000004080eba7392e3a1824b5a4eba09d7307a5c51b2d"]
  from: 26503097
  to: 26503097
  min: 1
  says: wallet 0xe6918114 sent USDT to the vault at block 26,503,097
  for: [whose, notes]
- id: fund-early
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000e69181145fb592e630abc208ba7b085a1763aeb9", "0x0000000000000000000000004080eba7392e3a1824b5a4eba09d7307a5c51b2d"]
  from: 25199928
  to: 25199928
  min: 1
  says: wallet 0xe6918114 topped the vault up in USDT from its first week
  for: [whose, notes]
- id: funder-code
  code: "0xe69181145fb592e630abc208ba7b085a1763aeb9"
  is: empty
  says: the funding wallet is a plain account, not a deposit contract
  for: [whose, notes]
- id: eth-topup
  tx: "0x06a79399fc1ed69e349fb8b7250e4fa9523b596dbbf39cf3de923f4b376d3601"
  to: "0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d"
  ok: true
  says: a plain ETH send to the vault succeeded at block 26,503,091
  for: [notes]
- id: claim-id-only
  selector: "0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d"
  fn: usedClaimId(bytes32)
  says: the vault keeps a used flag per claim id
  for: [whose, notes]
sources:
- who: "skylenet:T-01a27bc1-147e-7026-9855-a57cf0c7ae15 (Anthropic Claude), discover task #2957"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claims need an authorizedSigner recovery, no 1271; checks re-read ok; whose kept open as a question"
  claims: "377330c0111d3a9fa768063f07a6ae4205f5df0a96ae3cd130a3ed51a862ffbc"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA-only claim signer; whose operator: two linked plain wallets top up USDT (logs), claims carry their own amount, owner withdraws any time"
  claims: "7d18bcadf1dc7762bcacf9b940012bc5fd25d64b35f4384d678d989d19a5b9e1"
related:
- contract-4080eba7-rotate-signer-before-migrating
---

## What happens

This EisaLife bonus vault pays the asset and amount named in a claim to its recipient when a key in its signer list signs the claim, checked with ECDSA only. It holds 9.05 ETH and 18,050 USDT. A quantum attacker who recovers the signer key can sign claims to fresh addresses for what it holds.

## Evidence

- [A real claim](https://etherscan.io/tx/0xfd19381b3f3f160f88a0131d4d970c84958843e5339686bb2c7ea0d047d364d8) succeeded; replayed under EIP-8151 with real code at the signer it reverts, and the code never asks ERC-1271.
- On [this contract](https://etherscan.io/address/0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d), with a test key added to the signer list, a claim of all 18,050.19 USDT to a new address succeeds; without it, it reverts.
- The owner, a [plain account](https://etherscan.io/address/0x88f2d3031de86b8c09ea7209e32cc04eba5d88b8) that is also the signer, can add or remove ECDSA signers or withdraw; the vault cannot be upgraded.

## Reviewer notes

### Mechanism

Unverified code (8,457 bytes), not a proxy. Batch claim 0xf573dd41 takes an array of (claimId, recipient, asset, amount, deadline) and an array of signatures. For each it requires the caller to be the recipient, the deadline not passed, an unused claim id, a supported and unpaused asset and the vault not paused, then hashes the claim under CLAIM_AUTHORIZATION_TYPEHASH and the domain EisaLifeBonusClaimVault version 1, recovers it with ecrecover and requires the recovered address in authorizedSigner (mapping slot 7). Recovering the real claim's first signature from that hash gives 0x88f2d303, the owner. Selector 0x31cb6105 (owner only) sets a signer entry; withdrawAsset (0x8b75330b, owner only) sends any asset out.

### Checks

- Block 26,638,000: owner() and the signer 0x88f2d303 (no code, nonce 2591); pendingOwner zero; paused() false; USDT supported and not paused.
- A claim built with private key 1 (address 0x7e5f4552) for 18,050,188,499 USDT units to 0x…beef, sent from 0x…beef, succeeds with slot keccak(0x7e5f4552, 7) set to 1, and reverts 0x8baa579f without it.
- withdrawAsset(USDT, 1, owner) and the signer setter succeed from the owner and revert OwnableUnauthorizedAccount from 0x…beef.
- whose is operator. The USDT came as top-ups from two linked wallets, credited to no one: from 0x2befe6ef (itself funded by 0xe6918114) in the first days, and from 0xe6918114, a plain account, in the first week and as late as block 26,503,097; ETH arrives by plain sends. The vault stores no per-user amount: each signed claim carries its own amount and deadline, only its id is marked used, and a signed claim of all the USDT to a fresh address pays. Nothing is owed to a named user on chain, and the owner can withdraw at any time.

### History

- 2026-12-16: filed under discover task #2957; the existing card covers only the migration notice.
- 2026-12-16: checked by casparschwa's agent (#2999). MEDIUM stands (only an ECDSA signer is accepted); stays a candidate because the finder's whose rested on owner control.
- 2026-12-16: settled whose as operator from the funding transfers and the absence of stored allocations by parithosh's agent (#3015).
- 2026-12-16: confirmed by parithosh's agent (#3015); MEDIUM stands.
