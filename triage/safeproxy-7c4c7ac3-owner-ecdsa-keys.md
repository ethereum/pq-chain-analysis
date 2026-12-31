---
id: safeproxy-7c4c7ac3-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-7 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x7c4c7ac39f3db79b10400b17a2f67dd6a4e9fec3"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7c4c7ac39f3db79b10400b17a2f67dd6a4e9fec3#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 18490900
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes32,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 147
  has: checkSignatures(msg.sender, txHash, signatures);
  says: execTransaction checks the owners' signatures over the transaction hash
  for: [what, justification]
- id: exec-call
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 180
  has: success = execute(to, value, data, operation,
  says: then it executes whatever call or delegatecall the owners signed
  for: [what, justification]
- id: ecdsa
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 336
  has: currentOwner = ecrecover(dataHash, uint8(v), r, s);
  says: an owner's signature is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ethsign
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 332
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: an eth_sign signature is recovered with ECDSA too
  for: [evidence-1, notes]
- id: isowner
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 338
  has: owners[currentOwner] == address(0)
  says: each recovered or named address must be an owner
  for: [what, evidence-1, justification]
- id: approve
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 328
  has: if (executor != currentOwner && approvedHashes[currentOwner][dataHash] == 0)
  says: an owner also counts if it sends the transaction or approved the hash on-chain
  for: [notes]
- id: erc1271
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 270
  has: ISignatureValidator(owner).isValidSignature(dataHash, contractSignature) != EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes32,bytes) with the full signature
  for: [action, justification, notes]
- id: magic
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 7
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x1626ba7e;
  says: the answer it wants is the final ERC-1271 magic value
  for: [action, notes]
- id: magic-code
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 631626ba7e
  says: the singleton's code holds the final ERC-1271 selector
  for: [action, notes]
- id: legacy-absent
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 20c13b0b
  absent: true
  says: the singleton's code does not hold the legacy isValidSignature(bytes,bytes) value
  for: [action, notes]
- id: swap
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  lines:
  - 90
  - 102
  has: owners[newOwner] = owners[oldOwner]; owners[prevOwner] = newOwner; owners[oldOwner] = address(0);
  says: swapOwner puts a new owner in place of an old one
  for: [action, justification]
- id: swap-auth
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  line: 90
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public override authorized
  says: swapOwner is authorized only
  for: [action]
- id: self
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/common/SelfAuthorized.sol
  line: 12
  has: if (msg.sender != address(this)) revertWithError("GS031");
  says: authorized functions run only when the Safe calls itself, that is through an owner-approved transaction
  for: [action, justification]
- id: threshold
  call: "0x7c4c7ac39f3db79b10400b17a2f67dd6a4e9fec3"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x7c4c7ac39f3db79b10400b17a2f67dd6a4e9fec3"
  fn: "getOwners()(address[])"
  is: ["0x28e1d58d784ad40cbd59f8ae4c7ba3642363a1bf", "0x7b01696f12e093e4107f38a532f4c101528523b1", "0x448712539a04a2948b4196497d1d4072cad18863", "0xa91a95b7aa22bab8eeb88ade7ee14a33937714c3", "0x4ae9e66ad425e5c0bdeae97622808672f5bd3874", "0x528cc957043c97ad25e8ea406d231991cfa99e01", "0x32b887aa055e3c549e789046e1e1284cae933d85"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x28e1d58d784ad40cbd59f8ae4c7ba3642363a1bf"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x7b01696f12e093e4107f38a532f4c101528523b1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x448712539a04a2948b4196497d1d4072cad18863"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xa91a95b7aa22bab8eeb88ade7ee14a33937714c3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x4ae9e66ad425e5c0bdeae97622808672f5bd3874"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x528cc957043c97ad25e8ea406d231991cfa99e01"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x32b887aa055e3c549e789046e1e1284cae933d85"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x7c4c7ac39f3db79b10400b17a2f67dd6a4e9fec3"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x7c4c7ac39f3db79b10400b17a2f67dd6a4e9fec3"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x7c4c7ac39f3db79b10400b17a2f67dd6a4e9fec3"
  fn: "nonce()(uint256)"
  is: 64
  says: "the Safe has run 64 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x7c4c7ac39f3db79b10400b17a2f67dd6a4e9fec3"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x7c4c7ac39f3db79b10400b17a2f67dd6a4e9fec3"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7c4c7ac39f3db79b10400b17a2f67dd6a4e9fec3"]
  is: 3542644774419985025308
  says: "the Safe holds 3,543 WETH"
  for: [what, evidence-3]
- id: taken
  call: "0x7c4c7ac39f3db79b10400b17a2f67dd6a4e9fec3"
  data: "0x6a761202000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000c00c128c99390f491c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082ee7d05041ff7950a5395336aa5f9d04920bdedc655600ac5845adea4cbe3457d090787040d5d451cd427050eefa3b4a5c6668ba5cdebffa9c5b9ff3628446dac1b73f5cf347ba0fe042b035dc4bb1966c61f1d4cbd9716dcd4a27993f0fddb52b341289b25c10826bc82dc086a1d23adf3a1a7511a11c634d1cf1aee271636add31c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7c4c7ac39f3db79b10400b17a2f67dd6a4e9fec3":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the WETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x7c4c7ac39f3db79b10400b17a2f67dd6a4e9fec3"
  data: "0x6a761202000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000c00c128c99390f491c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082ee7d05041ff7950a5395336aa5f9d04920bdedc655600ac5845adea4cbe3457d090787040d5d451cd427050eefa3b4a5c6668ba5cdebffa9c5b9ff3628446dac1b73f5cf347ba0fe042b035dc4bb1966c61f1d4cbd9716dcd4a27993f0fddb52b341289b25c10826bc82dc086a1d23adf3a1a7511a11c634d1cf1aee271636add31c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x7c4c7ac39f3db79b10400b17a2f67dd6a4e9fec3"
  data: "0x6a761202000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000c00c128c99390f491c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082ee7d05041ff7950a5395336aa5f9d04920bdedc655600ac5845adea4cbe3457d090787040d5d451cd427050eefa3b4a5c6668ba5cdebffa9c5b9ff3628446dac1b73f5cf347ba0fe042b035dc4bb1966c61f1d4cbd9716dcd4a27993f0fddb52b341289b25c10826bc82dc086a1d23adf3a1a7511a11c634d1cf1aee271636add31c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7c4c7ac39f3db79b10400b17a2f67dd6a4e9fec3":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x7c4c7ac39f3db79b10400b17a2f67dd6a4e9fec3"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000028e1d58d784ad40cbd59f8ae4c7ba3642363a1bf000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x7c4c7ac39f3db79b10400b17a2f67dd6a4e9fec3"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x7c4c7ac39f3db79b10400b17a2f67dd6a4e9fec3"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000028e1d58d784ad40cbd59f8ae4c7ba3642363a1bf000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7c4c7ac39f3db79b10400b17a2f67dd6a4e9fec3"]
  is: 4475939587836
  says: "the Safe holds 4,475,940 USDC"
  for: [what, notes]
- id: taken-2
  call: "0x7c4c7ac39f3db79b10400b17a2f67dd6a4e9fec3"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c0000000000000000000000000000000000000000000000000000041222ca06fc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000828fa67a72b627eadc63d32ee7d63d5d371c1eda42d7a4857310b5f4838118dc876f6df0b655ff947f05eff5c19c8a5a00e472ea0ea7db9474c7d9f2a45c6707921c1feb94e18988d8e47e5b299a5bcf80cf6bc795938b661d76ff85cbd031c2ad1a7f62d58e9fec45a62da79543ae4d4cb5cfd927980b05c57f5db890e7c23e6cad1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7c4c7ac39f3db79b10400b17a2f67dd6a4e9fec3":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 4,475,940 USDC to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7c4c7ac39f3db79b10400b17a2f67dd6a4e9fec3"]
  is: 7766798900
  says: "the Safe holds 77.67 WBTC"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that two of its seven owners sign. All seven owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 3,543 WETH, 4,475,940 USDC and 77.67 WBTC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x7c4c7ac39f3db79b10400b17a2f67dd6a4e9fec3#readProxyContract) needs two of its seven owners; one of them carries an EIP-7702 delegation.
- In a simulation, two test keys in the owners' places make the Safe send all its [WETH](https://etherscan.io/address/0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2?a=0x7c4c7ac39f3db79b10400b17a2f67dd6a4e9fec3) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 123 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x7c4c7ac39f3db79b10400b17a2f67dd6a4e9fec3: verified, name SafeProxy
- value at block 26,738,500: 0.00 ETH + 16 priced tokens = $18,490,900
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 3,543 WETH ($5.4M), 4,475,940 USDC ($4.5M), 77.67 WBTC ($3.7M), 1,993,876 USDT ($2.0M), 28.81 cbBTC ($1.4M), 5,995,672 SKY ($0.3M). `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. The owners' accounts paid in $308k and took out $5.6M. Other accounts left $16.2M, the largest 0x70d54baf with $10.9M. The owners took out what they had paid in, so what is left came from others, and nothing shows whose it is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
