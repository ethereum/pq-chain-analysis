---
id: gnosissafe-68a99f89-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x68a99f89e475a078645f4bac491360afe255dff1"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x68a99f89e475a078645f4bac491360afe255dff1#code
  proxy_of: "0x34cfac646f301356faa8b21e94227e3583fe3f5f"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1776719
  whose:
  basis: held
activity:
  txs_90d: 5
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 797
  - 800
  has: checkSignatures(txHash, txHashData, signatures, true);
  says: execTransaction checks the owners' signatures before executing the call
  for: [what, justification]
- id: ecdsa
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 911
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an owner's approval is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ecdsa-prefixed
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 908
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: an eth_sign approval is also recovered with ECDSA
  for: [evidence-1, notes]
- id: owner-match
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 913
  - 916
  has: currentOwner > lastOwner && owners[currentOwner] != address(0)
  says: each recovered address must be a distinct owner
  for: [what, evidence-1, justification]
- id: legacy-magic
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 583
  has: EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: a contract owner must answer the legacy ERC-1271 magic value 0x20c13b0b
  for: [action, notes]
- id: legacy-bytes
  bytecode: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  has: 20c13b0b
  says: the singleton's code holds the legacy isValidSignature(bytes,bytes) selector and magic value
  for: [action, notes]
- id: no-final
  selector: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the singleton's code never uses the final ERC-1271 selector 0x1626ba7e
  for: [action, notes]
- id: approve
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 950
  - 954
  has: approvedHashes[msg.sender][hashToApprove] = 1;
  says: an owner can approve a transaction hash by calling approveHash from its own account
  for: [notes]
- id: erc1271
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 895
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner's approval is asked through ERC-1271
  for: [action, justification, notes]
- id: swap
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 392
  - 408
  has: owners[prevOwner] = newOwner;
  says: swapOwner replaces an owner with a new address
  for: [action, justification]
- id: self-only
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 392
  - 394
  has: authorized
  says: swapOwner carries the authorized modifier
  for: [action, justification]
- id: authorized
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 7
  has: require(msg.sender == address(this)
  says: the authorized modifier admits only the Safe itself, so a transaction the owners approve
  for: [action, justification]
- id: threshold
  call: "0x68a99f89e475a078645f4bac491360afe255dff1"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x68a99f89e475a078645f4bac491360afe255dff1"
  fn: "getOwners()(address[])"
  is: ["0xb6cc72aef30880ed2029870eb0615bab40ce0586", "0xaf020b1b281f59141da21094386dabf5437412ea", "0x03f8009226ad399ce9193ed0b94e5ced0a33c79c", "0x8d365687a75dc7688864822869ae0551bb6fc105", "0x5c9e5571b17d91e6accd4f0c29bbe199af1f7b09", "0x087a7afb6975a2837453be685eb6272576c0bc06"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xb6cc72aef30880ed2029870eb0615bab40ce0586"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xaf020b1b281f59141da21094386dabf5437412ea"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x03f8009226ad399ce9193ed0b94e5ced0a33c79c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x8d365687a75dc7688864822869ae0551bb6fc105"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x5c9e5571b17d91e6accd4f0c29bbe199af1f7b09"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x087a7afb6975a2837453be685eb6272576c0bc06"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x68a99f89e475a078645f4bac491360afe255dff1"
  fn: "VERSION()(string)"
  is: "1.1.1"
  says: "the Safe runs version 1.1.1"
  for: [notes]
- id: singleton
  storage: "0x68a99f89e475a078645f4bac491360afe255dff1"
  slot: "0x0"
  is: "0x00000000000000000000000034cfac646f301356faa8b21e94227e3583fe3f5f"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x68a99f89e475a078645f4bac491360afe255dff1"
  fn: "nonce()(uint256)"
  is: 117
  says: "the Safe has run 117 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x68a99f89e475a078645f4bac491360afe255dff1"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x68a99f89e475a078645f4bac491360afe255dff1"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x68a99f89e475a078645f4bac491360afe255dff1"]
  is: 653068328477860428884
  says: "the Safe holds 653 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0x68a99f89e475a078645f4bac491360afe255dff1"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000236724c8a574fdfc5400000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001044480f573d4137d2f7ed1e3dd3feabc8b6ffda443305f1d7c3c1d98839619f8807a6d5b2369e1cdf661ae0092cde764d945df79e7bf5e3b7286677ff0dc4133901bb9ed18891569b136ed9031439d5bae3dbe5ff54b917f0e9100eb91e9c8fe6fed779fdef7e51261974fe1d437dfac0a6788a9de657982a7f6af06ca06a65fce571c8f7861c9b5f82c6d083183bf08d15007989cca2c3997a167bed52d49047e90d119343c7e32696e97e5be0c453165fcfc3b6ef6b61bcd56ce5d4049788e7f45ee1c20f334109a7b3198f2e9f9b2b1ad174f5b3827dc0fddd7d2d4abfeee4b0bba904cef1699ae32bc277669f4c02adbe6a5e4fc07d49285372bab0d90c1c3ef61a01b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x68a99f89e475a078645f4bac491360afe255dff1":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x68a99f89e475a078645f4bac491360afe255dff1"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000236724c8a574fdfc5400000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001044480f573d4137d2f7ed1e3dd3feabc8b6ffda443305f1d7c3c1d98839619f8807a6d5b2369e1cdf661ae0092cde764d945df79e7bf5e3b7286677ff0dc4133901bb9ed18891569b136ed9031439d5bae3dbe5ff54b917f0e9100eb91e9c8fe6fed779fdef7e51261974fe1d437dfac0a6788a9de657982a7f6af06ca06a65fce571c8f7861c9b5f82c6d083183bf08d15007989cca2c3997a167bed52d49047e90d119343c7e32696e97e5be0c453165fcfc3b6ef6b61bcd56ce5d4049788e7f45ee1c20f334109a7b3198f2e9f9b2b1ad174f5b3827dc0fddd7d2d4abfeee4b0bba904cef1699ae32bc277669f4c02adbe6a5e4fc07d49285372bab0d90c1c3ef61a01b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x68a99f89e475a078645f4bac491360afe255dff1"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000236724c8a574fdfc5400000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001044480f573d4137d2f7ed1e3dd3feabc8b6ffda443305f1d7c3c1d98839619f8807a6d5b2369e1cdf661ae0092cde764d945df79e7bf5e3b7286677ff0dc4133901bb9ed18891569b136ed9031439d5bae3dbe5ff54b917f0e9100eb91e9c8fe6fed779fdef7e51261974fe1d437dfac0a6788a9de657982a7f6af06ca06a65fce571c8f7861c9b5f82c6d083183bf08d15007989cca2c3997a167bed52d49047e90d119343c7e32696e97e5be0c453165fcfc3b6ef6b61bcd56ce5d4049788e7f45ee1c20f334109a7b3198f2e9f9b2b1ad174f5b3827dc0fddd7d2d4abfeee4b0bba904cef1699ae32bc277669f4c02adbe6a5e4fc07d49285372bab0d90c1c3ef61a01b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x68a99f89e475a078645f4bac491360afe255dff1":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x68a99f89e475a078645f4bac491360afe255dff1"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b6cc72aef30880ed2029870eb0615bab40ce0586000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x68a99f89e475a078645f4bac491360afe255dff1"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x68a99f89e475a078645f4bac491360afe255dff1"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b6cc72aef30880ed2029870eb0615bab40ce0586000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-1
  call: "0x6a9da2d710bb9b700acde7cb81f10f1ff8c89041"
  fn: "balanceOf(address)(uint256)"
  args: ["0x68a99f89e475a078645f4bac491360afe255dff1"]
  is: 113984571600000
  says: "the Safe holds 113,984,572 BUIDL-I"
  for: [what, notes]
- id: issuer-refuses
  call: "0x6a9da2d710bb9b700acde7cb81f10f1ff8c89041"
  fn: "transfer(address,uint256)(bool)"
  args: ["0x9999999999999999999999999999999999999999", 1000000]
  from: "0x68a99f89e475a078645f4bac491360afe255dff1"
  reverts_with: "Wallet not in registry service"
  says: "BUIDL-I refuses to move from the Safe to an account its issuer hasn't registered"
  for: [what, notes]
- id: holds-2
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x68a99f89e475a078645f4bac491360afe255dff1"]
  is: 653068328477860428884
  says: "the Safe holds 653 ETH"
  for: [what, notes]
- id: holds-3
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x68a99f89e475a078645f4bac491360afe255dff1"]
  is: 647834059438
  says: "the Safe holds 647,834 USDT"
  for: [what, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review04)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
- study: eip-8151-impact
  who: Claude (source of 1.3.0 read, two real transactions replayed four ways; not reviewed by a person)
  date: 2026-11-19
  by: ai-assisted
  verdict: confirmed
  rating: ''
  pattern: PQ-12
reviews:
- who: r-68a99f89, the row's refuter
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row (also its author)
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: Kev''s first-study finding, MEDIUM (PQ-12): Multisig moves all its funds on four forged ECDSA owner
    signatures. Forged owner keys move the funds; the owners can fix it by swapping in post-quantum contract signers.
    Fix: Swap each owner with swapOwner for a post-quantum signer contract that answers the legacy isValidSignature(bytes,bytes).
    One refuter agrees on the current card with no objection (D-029: a second refuter only for removals); Claude
    read the card and the answer.'
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: four owner approvals execute a transaction, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "6984ddae1948a56e3b08744a5b1f6efca8fb03081219cd9eecdb8d4026f9e53f"
related: []
---

## What happens

This Safe runs any transaction that four of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 653 ETH and 647,834 USDT. It also holds 113,984,572 BUIDL-I, which moves only to accounts the issuer allows.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x34cfac646f301356faa8b21e94227e3583fe3f5f#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x68a99f89e475a078645f4bac491360afe255dff1#readProxyContract) needs four of its six owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0x68a99f89e475a078645f4bac491360afe255dff1) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 170 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x34cfac646f301356faa8b21e94227e3583fe3f5f
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x68a99f89e475a078645f4bac491360afe255dff1: verified, name Proxy
- Sourcify for 0x34cfac646f301356faa8b21e94227e3583fe3f5f: verified, name GnosisSafe
- value at block 26,738,500: 653.07 ETH + 12 priced tokens = $1,776,719
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 113,984,572 BUIDL-I ($114.0M), 653 ETH ($1.0M), 647,834 USDT ($0.6M), 76.53 MKR ($75k), 34,513 USDC ($35k), 393 GNO ($26k). `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and every token with a DefiLlama price at the block. No owner paid in, and the owners took out $2k. Others left $590.2M: 0x55fe002a $419.6M and 0xdbf5e9c5 $76.2M the most. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or held for others? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-31: written again at block 26,738,500, with a check for each owner and a run with test keys (#6709).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2026-12-31: `whose` left open and the card back to a candidate: the old value rested on a count of signatures, not on who paid in (#6921).
- 2026-12-31: a check shows that BUIDL-I refuses an account its issuer hasn't registered (#6964).
