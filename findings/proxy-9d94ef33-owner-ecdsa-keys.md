---
id: proxy-9d94ef33-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x9d94ef33e7f8087117f85b3ff7b1d8f27e4053d5"
  name: "Proxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9d94ef33e7f8087117f85b3ff7b1d8f27e4053d5#code
  proxy_of: "0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 45894003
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
  source: "0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a"
  file: GnosisSafe.sol
  line: 629
  has: "checkSignatures(keccak256(txHashData), txHashData, signatures, true);"
  says: "execTransaction checks the owners' signatures before executing the call"
  for: [what, justification]
- id: ecdsa
  source: "0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a"
  file: GnosisSafe.sol
  line: 727
  has: "currentOwner = ecrecover(dataHash, v, r, s);"
  says: "an owner's approval is recovered with ECDSA"
  for: [what, evidence-1, justification]
- id: owner-match
  source: "0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a"
  file: GnosisSafe.sol
  line: 729
  has: "currentOwner > lastOwner && owners[currentOwner] != address(0)"
  says: "each recovered address must be a distinct owner"
  for: [what, evidence-1, justification]
- id: approve
  source: "0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a"
  file: GnosisSafe.sol
  line: 720
  has: "require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0"
  says: "an owner can also approve from its own account"
  for: [notes]
- id: erc1271
  source: "0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a"
  file: GnosisSafe.sol
  line: 714
  has: "ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE"
  says: "a contract owner's approval is asked through ERC-1271"
  for: [action, justification, notes]
- id: legacy-magic
  source: "0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a"
  file: GnosisSafe.sol
  line: 524
  has: "EIP1271_MAGIC_VALUE = 0x20c13b0b;"
  says: "a contract owner must answer the legacy ERC-1271 magic value 0x20c13b0b"
  for: [action, notes]
- id: no-final
  selector: "0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a"
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: "the singleton's code never uses the final ERC-1271 selector 0x1626ba7e"
  for: [action, notes]
- id: swap
  source: "0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a"
  file: GnosisSafe.sol
  lines: [291, 304]
  has: "owners[prevOwner] = newOwner;"
  says: "swapOwner replaces an owner with a new address"
  for: [action, justification]
- id: self-only
  source: "0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a"
  file: GnosisSafe.sol
  lines: [291, 293]
  has: "authorized"
  says: "swapOwner carries the authorized modifier"
  for: [action, justification]
- id: authorized
  source: "0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a"
  file: GnosisSafe.sol
  line: 102
  has: "require(msg.sender == address(this)"
  says: "that modifier admits only the Safe itself, so a transaction the owners approve"
  for: [action, justification]
- id: threshold
  call: "0x9d94ef33e7f8087117f85b3ff7b1d8f27e4053d5"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x9d94ef33e7f8087117f85b3ff7b1d8f27e4053d5"
  fn: "getOwners()(address[])"
  is: ["0x6b2efb0abba668bc13dafe19b2f030b486d3581a", "0x691b27d41bbf0fbb0475b80f1c3d1251263a0cf4", "0xfcec052fc19758612850b9eb12d29d7009f60c9f"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x6b2efb0abba668bc13dafe19b2f030b486d3581a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x691b27d41bbf0fbb0475b80f1c3d1251263a0cf4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xfcec052fc19758612850b9eb12d29d7009f60c9f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x9d94ef33e7f8087117f85b3ff7b1d8f27e4053d5"
  fn: "VERSION()(string)"
  is: "1.0.0"
  says: "the Safe runs version 1.0.0"
  for: [notes]
- id: singleton
  storage: "0x9d94ef33e7f8087117f85b3ff7b1d8f27e4053d5"
  slot: "0x0"
  is: "0x000000000000000000000000b6029ea3b2c51d09a50b53ca8012feeb05bda35a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x9d94ef33e7f8087117f85b3ff7b1d8f27e4053d5"
  fn: "nonce()(uint256)"
  is: 80
  says: "the Safe has run 80 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x9d94ef33e7f8087117f85b3ff7b1d8f27e4053d5"
  fn: "getModules()(address[])"
  is: []
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x9d94ef33e7f8087117f85b3ff7b1d8f27e4053d5"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "the slot newer versions use for a guard is empty; version 1.0.0 has no guards"
  for: [what, notes]
- id: holds
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9d94ef33e7f8087117f85b3ff7b1d8f27e4053d5"]
  is: 20314821707579464104897
  says: "the Safe holds 20,315 wstETH"
  for: [what, evidence-3]
- id: taken
  call: "0x9d94ef33e7f8087117f85b3ff7b1d8f27e4053d5"
  data: "0x6a7612020000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000044d44c8f681545c3bc1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082a4feee5f2c5d5eae5b5426d630438fe2b348d0cfe5ed2c13d3e610db7169119e7786eee39a07a7ef1019b1d60fb0916eee1dede751c1dd2f35c4dc20eb4b3f211b3598bc325284371f55766f6dfcbcdc0b3b35f9b563e9b1f81f2d2363016579045be2b1f924062ad099c80c9ca3d4b020b3ab64a6e061c8cadd06ff8cba753c2c1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9d94ef33e7f8087117f85b3ff7b1d8f27e4053d5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the wstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x9d94ef33e7f8087117f85b3ff7b1d8f27e4053d5"
  data: "0x6a7612020000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000044d44c8f681545c3bc1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082a4feee5f2c5d5eae5b5426d630438fe2b348d0cfe5ed2c13d3e610db7169119e7786eee39a07a7ef1019b1d60fb0916eee1dede751c1dd2f35c4dc20eb4b3f211b3598bc325284371f55766f6dfcbcdc0b3b35f9b563e9b1f81f2d2363016579045be2b1f924062ad099c80c9ca3d4b020b3ab64a6e061c8cadd06ff8cba753c2c1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x9d94ef33e7f8087117f85b3ff7b1d8f27e4053d5"
  data: "0x6a7612020000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000044d44c8f681545c3bc1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082a4feee5f2c5d5eae5b5426d630438fe2b348d0cfe5ed2c13d3e610db7169119e7786eee39a07a7ef1019b1d60fb0916eee1dede751c1dd2f35c4dc20eb4b3f211b3598bc325284371f55766f6dfcbcdc0b3b35f9b563e9b1f81f2d2363016579045be2b1f924062ad099c80c9ca3d4b020b3ab64a6e061c8cadd06ff8cba753c2c1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9d94ef33e7f8087117f85b3ff7b1d8f27e4053d5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x9d94ef33e7f8087117f85b3ff7b1d8f27e4053d5"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006b2efb0abba668bc13dafe19b2f030b486d3581a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9d94ef33e7f8087117f85b3ff7b1d8f27e4053d5"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x9d94ef33e7f8087117f85b3ff7b1d8f27e4053d5"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006b2efb0abba668bc13dafe19b2f030b486d3581a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x6810e776880c02933d47db1b9fc05908e5386b96"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9d94ef33e7f8087117f85b3ff7b1d8f27e4053d5"]
  is: 171744419347098304348150
  says: "the Safe holds 171,744 GNO"
  for: [what, notes]
- id: taken-2
  call: "0x9d94ef33e7f8087117f85b3ff7b1d8f27e4053d5"
  data: "0x6a7612020000000000000000000000006810e776880c02933d47db1b9fc05908e5386b960000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c00000000000000000000000000000000000000000000245e489bdf40ff857ff60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000829f518cc83ed3aa8007059a2ba726a527496cf10ab6e8393ddc7d625ce14e530060d6c50a3152479a175a3aa986d1ae223a83973ce78f5906f4068b49f08828f31c9c5fb615a1f4be0f858dae20340c299cb7c13d09e87883d4238a086394fb10a030e47be811ddfa50b928748aa65fd145b3b33e6eee55710858d2cf4c281c81a11c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9d94ef33e7f8087117f85b3ff7b1d8f27e4053d5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 171,744 GNO to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0x9d39a5de30e57443bff2a8307a4256c8797a3497"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9d94ef33e7f8087117f85b3ff7b1d8f27e4053d5"]
  is: 4931306329914180514922479
  says: "the Safe holds 4,931,306 sUSDe"
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,738,500. The Safe's 1.0.0 code recovers each approval with ecrecover and only asks whether the address is an owner (lines 727, 729); two of its three owners are enough, none has code, and no module, guard or fallback handler acts without them. With test keys as owners the runs send out all the wstETH and all the GNO; with the real owners, or one test key fewer, they are refused. Two of the three owner keys have sent transactions (nonces 81 and 4), so their public keys are on chain. swapOwner is open only to the Safe itself, so two owners can put a contract in each key's place, and this code asks such an owner through isValidSignature(bytes,bytes) for 0x20c13b0b, the form the action names. No other card covers this address."
  claims: "feb7b80ad1ac017c993dd75f82ff5b459c8c1277f83deeda9877bff0cd619eb1"
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 20,315 wstETH, 171,744 GNO and 4,931,306 sUSDe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x9d94ef33e7f8087117f85b3ff7b1d8f27e4053d5#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [wstETH](https://etherscan.io/address/0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0?a=0x9d94ef33e7f8087117f85b3ff7b1d8f27e4053d5) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 110 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x9d94ef33e7f8087117f85b3ff7b1d8f27e4053d5: verified, name Proxy
- value at block 26,738,500: 0.00 ETH + 5 priced tokens = $45,894,003
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 20,315 wstETH ($38.9M), 171,744 GNO ($11.2M), 4,931,306 sUSDe ($6.2M), 38,049,729 COW ($4.2M), 2,290 SPYx ($1.7M), 3,196,540 LDO ($0.7M). `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. No owner paid in. 0x39d787fd left $35.1M and 0x6d9aba40 left $1.0M, and each had sent ETH to an owner who then ran the Safe. Other accounts left $7.4M, the largest 0xba122222 with $3.7M. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
