---
id: gnosissafe-075980f3-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-8 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x075980f3526845a9c5b58038ca9b4dab11982911"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x075980f3526845a9c5b58038ca9b4dab11982911#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2516728
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0x075980f3526845a9c5b58038ca9b4dab11982911"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x075980f3526845a9c5b58038ca9b4dab11982911"
  fn: "getOwners()(address[])"
  is: ["0x18c04b30c3bc7f49b9cb7483da349d757b50b54a", "0xa874d55e1cec437eeca7f63d66dd59493302175b", "0x3dc5fcb0ad5835c6059112e51a75b57dba668eb8", "0x915dc866e2e5e64f912a5ac1d40e3be4597f172a", "0x3000be80ad204d327990eb403654acd1eaa8eceb", "0x72e9e8de4cffa62fbec440a3aec60bb05792107f", "0x2f10e2358594fd72c7d9e2eea137ef1222c03bd5", "0xc05123074913a6d86a62ce377407103b1b4f43b0"]
  says: "the eight owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x18c04b30c3bc7f49b9cb7483da349d757b50b54a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xa874d55e1cec437eeca7f63d66dd59493302175b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x3dc5fcb0ad5835c6059112e51a75b57dba668eb8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x915dc866e2e5e64f912a5ac1d40e3be4597f172a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x3000be80ad204d327990eb403654acd1eaa8eceb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x72e9e8de4cffa62fbec440a3aec60bb05792107f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x2f10e2358594fd72c7d9e2eea137ef1222c03bd5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0xc05123074913a6d86a62ce377407103b1b4f43b0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x075980f3526845a9c5b58038ca9b4dab11982911"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x075980f3526845a9c5b58038ca9b4dab11982911"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x075980f3526845a9c5b58038ca9b4dab11982911"
  fn: "nonce()(uint256)"
  is: 6
  says: "the Safe has run 6 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x075980f3526845a9c5b58038ca9b4dab11982911"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x075980f3526845a9c5b58038ca9b4dab11982911"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x075980f3526845a9c5b58038ca9b4dab11982911"]
  is: 1340593160821
  says: "the Safe holds 1,340,593 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x075980f3526845a9c5b58038ca9b4dab11982911"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000138219442750000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3051ad2d0818611ab3c7d7b6f4027a4b0093539e71790fa687804f2a805d019450098c47f1c605f7f0e773a6d4b6b1e9cdec28a7eb5eecf5eec6fc456c08320431b466a6c1ff449b2b643d746055e18d71637c48dc93691caa5d23a715004d00b69202dd749bed115f389f242c50c4934c196e380369309eb06c01bab310dfc85161cd4f01afa4720f87f76166d141438d0d5725e51060a9a685456c507d860347b750d254a7f23b6bf07bd3e6f8940e81f642f39e5f42e0da5772c9a7a07a959c3411c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x075980f3526845a9c5b58038ca9b4dab11982911":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x075980f3526845a9c5b58038ca9b4dab11982911"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000138219442750000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3051ad2d0818611ab3c7d7b6f4027a4b0093539e71790fa687804f2a805d019450098c47f1c605f7f0e773a6d4b6b1e9cdec28a7eb5eecf5eec6fc456c08320431b466a6c1ff449b2b643d746055e18d71637c48dc93691caa5d23a715004d00b69202dd749bed115f389f242c50c4934c196e380369309eb06c01bab310dfc85161cd4f01afa4720f87f76166d141438d0d5725e51060a9a685456c507d860347b750d254a7f23b6bf07bd3e6f8940e81f642f39e5f42e0da5772c9a7a07a959c3411c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x075980f3526845a9c5b58038ca9b4dab11982911"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000138219442750000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3051ad2d0818611ab3c7d7b6f4027a4b0093539e71790fa687804f2a805d019450098c47f1c605f7f0e773a6d4b6b1e9cdec28a7eb5eecf5eec6fc456c08320431b466a6c1ff449b2b643d746055e18d71637c48dc93691caa5d23a715004d00b69202dd749bed115f389f242c50c4934c196e380369309eb06c01bab310dfc85161cd4f01afa4720f87f76166d141438d0d5725e51060a9a685456c507d860347b750d254a7f23b6bf07bd3e6f8940e81f642f39e5f42e0da5772c9a7a07a959c3411c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x075980f3526845a9c5b58038ca9b4dab11982911":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x075980f3526845a9c5b58038ca9b4dab11982911"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000018c04b30c3bc7f49b9cb7483da349d757b50b54a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x075980f3526845a9c5b58038ca9b4dab11982911"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x075980f3526845a9c5b58038ca9b4dab11982911"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000018c04b30c3bc7f49b9cb7483da349d757b50b54a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0x1b9cef6bdd029f378c511e5e6c20ee556b6781b9"
  fn: "getOwners()(address[])"
  is: ["0xb7e13876e18ea164f0cb3bcc25741d1ae18d1ef4", "0x721ab4894c6c869b35276c2be101e660d052c1f4", "0x3dc5fcb0ad5835c6059112e51a75b57dba668eb8", "0xf5b16239f88b54894e03e0293d3d7fddeb9f9070", "0xe75d7324d6bc4e70a200c5e268160332f43b2d2b", "0x3000be80ad204d327990eb403654acd1eaa8eceb", "0xc4143711aa5bd6d37f1b0a690120aa5859e32a93", "0x915dc866e2e5e64f912a5ac1d40e3be4597f172a", "0x61af7a48b0eea8481e5a055a35f829d0e8505fe3"]
  says: "Safe 0x1b9cef6b has 3 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x1b9cef6bdd029f378c511e5e6c20ee556b6781b9"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs 3 of them"
  for: [what, notes]
- id: shared-1-holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1b9cef6bdd029f378c511e5e6c20ee556b6781b9"]
  is: 9291829271750
  says: "what 0x1b9cef6b holds in USDC, the group's largest holding"
  for: [what, notes]
- id: holds-2
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x075980f3526845a9c5b58038ca9b4dab11982911"]
  is: 1177648205500
  says: "and 1,177,648 USDT"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/036c5b53486671f72f3f26f3d39234f403a451bc/safe-cards/whose/group-46d3-5.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [gnosissafe-1b9cef6b-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that three of its eight owners sign. All eight owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 1,340,593 USDC and 1,177,648 USDT. Three of the same keys also open one more Safe; the two hold about $15 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x075980f3526845a9c5b58038ca9b4dab11982911#readProxyContract) needs three of its eight owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x075980f3526845a9c5b58038ca9b4dab11982911) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0x075980f3526845a9c5b58038ca9b4dab11982911: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.00 ETH + 3 priced tokens = $2,516,728
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDC $1.3M, USDT $1.2M; $2.5M in all. `value.usd` counts only ETH and the tokens our tool prices.
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0x1b9cef6b $12.0M. With this one's $2.5M, $14.5M in all.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0x0729ff91 ($1.5M), 0x55fe002a ($647k), 0xf89d7b9c ($560k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
