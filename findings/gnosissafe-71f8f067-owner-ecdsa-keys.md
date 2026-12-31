---
id: gnosissafe-71f8f067-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x71f8f067348d47cced223ea24d2d77235bea722b"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x71f8f067348d47cced223ea24d2d77235bea722b#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 22846901
  whose: mixed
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
  call: "0x71f8f067348d47cced223ea24d2d77235bea722b"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x71f8f067348d47cced223ea24d2d77235bea722b"
  fn: "getOwners()(address[])"
  is: ["0xd3dd02ef3e32baf7b69eddec34f0444f08fedb65", "0x6615ab142a2847730195a2fa94cceee018671c4b", "0xa4fddcfa01159d984ae031e46a68856842b58fa4", "0xb6f2234643763604cc8028c759d16973cd1ec4bf", "0xa031d3affc1392c556c33fcb9b91cc5d082de8ec"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xd3dd02ef3e32baf7b69eddec34f0444f08fedb65"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x6615ab142a2847730195a2fa94cceee018671c4b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xa4fddcfa01159d984ae031e46a68856842b58fa4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xb6f2234643763604cc8028c759d16973cd1ec4bf"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xa031d3affc1392c556c33fcb9b91cc5d082de8ec"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x71f8f067348d47cced223ea24d2d77235bea722b"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x71f8f067348d47cced223ea24d2d77235bea722b"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x71f8f067348d47cced223ea24d2d77235bea722b"
  fn: "nonce()(uint256)"
  is: 24
  says: "the Safe has run 24 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x71f8f067348d47cced223ea24d2d77235bea722b"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x71f8f067348d47cced223ea24d2d77235bea722b"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x71f8f067348d47cced223ea24d2d77235bea722b"]
  is: 14358842048697
  says: "the Safe holds 14,358,842 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x71f8f067348d47cced223ea24d2d77235bea722b"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000d0f2dae00b90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3151b2a5547ce39c8fb8cea4a793a8ad145ae88b049115a5f1a993d5fac7ac73b364fd0d9561c6b74cc88ffffb02cecbbdd1beece897d5fd800eaec417ee2572d1c1ac72692fd153b0ce1b8dc5e1f800a8c14d6bc5888313d652d5ba625fb6c70ac3078abd8ea10c3bccbfeae0c7190672aa2c94658bbd5042165f523520e905a141ce7daadc640f860293e95ec8b77fd39ea685a6f68f45e14b4c686e7a507d3b68e6988e9b45c6000aa9cf60128d62ff05388e45f4fee3a5f7cb88368210008e75a1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x71f8f067348d47cced223ea24d2d77235bea722b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x71f8f067348d47cced223ea24d2d77235bea722b"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000d0f2dae00b90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3151b2a5547ce39c8fb8cea4a793a8ad145ae88b049115a5f1a993d5fac7ac73b364fd0d9561c6b74cc88ffffb02cecbbdd1beece897d5fd800eaec417ee2572d1c1ac72692fd153b0ce1b8dc5e1f800a8c14d6bc5888313d652d5ba625fb6c70ac3078abd8ea10c3bccbfeae0c7190672aa2c94658bbd5042165f523520e905a141ce7daadc640f860293e95ec8b77fd39ea685a6f68f45e14b4c686e7a507d3b68e6988e9b45c6000aa9cf60128d62ff05388e45f4fee3a5f7cb88368210008e75a1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x71f8f067348d47cced223ea24d2d77235bea722b"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000d0f2dae00b90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3151b2a5547ce39c8fb8cea4a793a8ad145ae88b049115a5f1a993d5fac7ac73b364fd0d9561c6b74cc88ffffb02cecbbdd1beece897d5fd800eaec417ee2572d1c1ac72692fd153b0ce1b8dc5e1f800a8c14d6bc5888313d652d5ba625fb6c70ac3078abd8ea10c3bccbfeae0c7190672aa2c94658bbd5042165f523520e905a141ce7daadc640f860293e95ec8b77fd39ea685a6f68f45e14b4c686e7a507d3b68e6988e9b45c6000aa9cf60128d62ff05388e45f4fee3a5f7cb88368210008e75a1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x71f8f067348d47cced223ea24d2d77235bea722b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x71f8f067348d47cced223ea24d2d77235bea722b"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d3dd02ef3e32baf7b69eddec34f0444f08fedb65000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x71f8f067348d47cced223ea24d2d77235bea722b"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x71f8f067348d47cced223ea24d2d77235bea722b"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d3dd02ef3e32baf7b69eddec34f0444f08fedb65000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: compound
  call: "0xc3d688b66703497daa19211eedff47f25384cdc3"
  fn: "balanceOf(address)(uint256)"
  args: ["0x71f8f067348d47cced223ea24d2d77235bea722b"]
  is: 34468240
  says: "Compound holds 34 USDC for this Safe"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Three test owner keys send all 14,358,842 USDC at the block; two are refused, and so are the real owners. No module or guard is set."
  claims: "e753524256f24a87ddce1c76fa5b6de8139f7f8949e3ef262958e715d0a4407a"
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 14,358,842 USDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x71f8f067348d47cced223ea24d2d77235bea722b#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x71f8f067348d47cced223ea24d2d77235bea722b) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x71f8f067348d47cced223ea24d2d77235bea722b: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 5 priced tokens = $22,846,901
- No module and no guard at the block, so no other key set moves the money.
- What it holds, by our price list: USDC worth $14,355,122, USDT worth $5,218,339, stETH worth $3,270,707, COMP worth $2,733.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. The owners' accounts paid in $33.5M and took out nothing. Other accounts left $23.6M, the largest 0xc2072cd1 with $6.1M. So part is the owners' own and part isn't shown to be.
- Left out of `value.usd`: 34 USDC in Compound (check `compound`), with no debt. No position in the other lenders and exchanges I read.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
- 2026-12-31: read for #6855: whose money it is read again from every payment; a small Compound deposit added.
