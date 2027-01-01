---
id: gnosissafe-26aaf749-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-4 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x26aaf7491588d4ff1146523917fb196b307603c8"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x26aaf7491588d4ff1146523917fb196b307603c8#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 11956552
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
  call: "0x26aaf7491588d4ff1146523917fb196b307603c8"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x26aaf7491588d4ff1146523917fb196b307603c8"
  fn: "getOwners()(address[])"
  is: ["0x5d56dd03d95687240fe4ff490dc5a1ff3fdf2a6e", "0xaf7c97c43d1bf0cacb6d94c045e17948e85f2189", "0x0a1705ffeb46367130a7ac92fda4418ebc019644", "0x9e23be63ae0a1667c21caf7072683aacd5c6a60d"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x5d56dd03d95687240fe4ff490dc5a1ff3fdf2a6e"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xaf7c97c43d1bf0cacb6d94c045e17948e85f2189"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x0a1705ffeb46367130a7ac92fda4418ebc019644"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x9e23be63ae0a1667c21caf7072683aacd5c6a60d"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x26aaf7491588d4ff1146523917fb196b307603c8"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x26aaf7491588d4ff1146523917fb196b307603c8"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x26aaf7491588d4ff1146523917fb196b307603c8"
  fn: "nonce()(uint256)"
  is: 152
  says: "the Safe has run 152 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x26aaf7491588d4ff1146523917fb196b307603c8"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x26aaf7491588d4ff1146523917fb196b307603c8"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x26aaf7491588d4ff1146523917fb196b307603c8"]
  is: 7871909922410
  says: "the Safe holds 7,871,910 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0x26aaf7491588d4ff1146523917fb196b307603c8"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000728d265066a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c361457ca874329761635ce3016e294c4ace813914d6aa7e9c4e06fb050f3bfec23dba47032834b7507c0b6f1bf340c6b0c20a8d49be7a474b5d29ae7d5785e4391b7f023d4ec65c20203c1b787ce45824d9a34b5dbdb42555abfab0abb05275d5961655c222363eeb9e9f53f6a22a7e4068b3f1ad325a1d1d4812bcdbeb8602ec261b87dd758657594576870d26b662440202eae51a13c80ac0b81d1cc5fab1324f9c28721e367d9f64ef820a85f107535e1295cde288b431c8f71c70e8fc0b44bd441c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x26aaf7491588d4ff1146523917fb196b307603c8":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x26aaf7491588d4ff1146523917fb196b307603c8"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000728d265066a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c361457ca874329761635ce3016e294c4ace813914d6aa7e9c4e06fb050f3bfec23dba47032834b7507c0b6f1bf340c6b0c20a8d49be7a474b5d29ae7d5785e4391b7f023d4ec65c20203c1b787ce45824d9a34b5dbdb42555abfab0abb05275d5961655c222363eeb9e9f53f6a22a7e4068b3f1ad325a1d1d4812bcdbeb8602ec261b87dd758657594576870d26b662440202eae51a13c80ac0b81d1cc5fab1324f9c28721e367d9f64ef820a85f107535e1295cde288b431c8f71c70e8fc0b44bd441c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x26aaf7491588d4ff1146523917fb196b307603c8"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000728d265066a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c361457ca874329761635ce3016e294c4ace813914d6aa7e9c4e06fb050f3bfec23dba47032834b7507c0b6f1bf340c6b0c20a8d49be7a474b5d29ae7d5785e4391b7f023d4ec65c20203c1b787ce45824d9a34b5dbdb42555abfab0abb05275d5961655c222363eeb9e9f53f6a22a7e4068b3f1ad325a1d1d4812bcdbeb8602ec261b87dd758657594576870d26b662440202eae51a13c80ac0b81d1cc5fab1324f9c28721e367d9f64ef820a85f107535e1295cde288b431c8f71c70e8fc0b44bd441c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x26aaf7491588d4ff1146523917fb196b307603c8":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x26aaf7491588d4ff1146523917fb196b307603c8"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005d56dd03d95687240fe4ff490dc5a1ff3fdf2a6e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x26aaf7491588d4ff1146523917fb196b307603c8"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x26aaf7491588d4ff1146523917fb196b307603c8"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005d56dd03d95687240fe4ff490dc5a1ff3fdf2a6e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: owner-funded
  tx: "0x810796eec9cf322d97bc55bc14a3c93a763f71cfdde01068e82e875ca5af3f62"
  to: "0x3c2b5589394e25548639bf87b60c867cd00dd4c5"
  ok: true
  says: "0x0738f702 gives an owner 3 ETH at block 14,030,966"
  for: [whose, notes]
- id: owner-ran
  tx: "0x419d2c850e393039d57375a426f22a846b3f57556f608afec6cb3e7bc1b15a30"
  to: "0x26aaf7491588d4ff1146523917fb196b307603c8"
  ok: true
  says: "that owner then runs the Safe"
  for: [whose, notes]
- id: paid-100
  tx: "0xd95530e834099542e2f8b7535f0b80550f6b13f780dd6370189a17bf8e837c6b"
  to: "0x26aaf7491588d4ff1146523917fb196b307603c8"
  ok: true
  says: "0x0738f702 pays the Safe 100 ETH at block 14,341,100"
  for: [whose, notes]
- id: paid-137
  tx: "0x933e15828886047c5ca747e72f1f123d3d6f899760dbb1c4cb9e4a156149e5a3"
  to: "0x26aaf7491588d4ff1146523917fb196b307603c8"
  ok: true
  says: "and 137 ETH at block 14,342,485"
  for: [whose, notes]
- id: later-owner
  call: "0x26aaf7491588d4ff1146523917fb196b307603c8"
  fn: "isOwner(address)(bool)"
  args: ["0x0738f702d1a7364d356729cb8845701885c487a1"]
  is: true
  at: 15263254
  says: "0x0738f702 became an owner itself later, and was one until block 25,079,625"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,738,500: the Safe runs any call three of its four owners sign (one plain ECDSA key and three EIP-7702 delegations whose ECDSA keys still sign), with no module and no guard; three test keys send all 7,871,910 USDT to a stranger while the real owners refuse the same call. whose mixed: payer 0x0738f702 paid in 250.26 ETH (and 10B ALI, since sold) after giving owner 0x3c2b5589 3 ETH, that owner ran the Safe, and the payer became an owner later; the owners' share is 4.7-4.8% under all three accountings."
  claims: "c8b12a0eac423ffddece46589191050373611486b86acf6e20ff0f29df2bbcc1"
related: []
---

## What happens

This Safe runs any transaction that three of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 7,871,910 USDT.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x26aaf7491588d4ff1146523917fb196b307603c8#readProxyContract) needs three of its four owners; three of them carry an EIP-7702 delegation.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x26aaf7491588d4ff1146523917fb196b307603c8) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x26aaf7491588d4ff1146523917fb196b307603c8: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 1.48 ETH + 5 priced tokens = $11,956,552
- No module and no guard at the block, so no other key set moves the money.
- What it holds, by our price list: USDT worth $7,864,117, USDC worth $1,940,596, WBTC worth $1,370,252, WETH worth $779,310, ETH worth $2,276.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. Partly the owners' own. 0x0738f702 paid in 250 ETH and took out $40k. It had given an owner ETH, who then ran the Safe (owner-funded, owner-ran), and it became an owner itself. About 49 ETH of it came from sales of NFTs in the hour before. Of what the Safe holds today that is 4.7% to 4.8%, in proportion, newest money first or owners' withdrawals first. Other accounts left $16.9M, the largest 0x116f4d31 with $14.5M. Nothing shows whose that is.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-01: `whose` set to mixed: a payer that later became an owner had been read as a stranger (#209).
