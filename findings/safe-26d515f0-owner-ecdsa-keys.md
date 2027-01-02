---
id: safe-26d515f0-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x26d515f0b36d4443b1abf4a78425aefb1d7b73ed"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x26d515f0b36d4443b1abf4a78425aefb1d7b73ed#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 26
  whose: mixed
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
- id: sel-swap
  selector: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  fn: swapOwner(address,address,address)
  says: the singleton's code holds swapOwner's selector
  for: [action, notes]
- id: sel-1271
  selector: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  fn: isValidSignature(bytes32,bytes)
  says: the singleton's code holds the final ERC-1271 selector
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
  call: "0x26d515f0b36d4443b1abf4a78425aefb1d7b73ed"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x26d515f0b36d4443b1abf4a78425aefb1d7b73ed"
  fn: "getOwners()(address[])"
  is: ["0x3855b2113243d92ec316c4e27665f06bb73a1597", "0xb92baa42aca9dcca57ca3b9b86543dc1b614b351", "0xf02b7043efcea1fad03bb0fc8a7eb547e38935e7", "0x86abeeeea82eed72d7bbb7ae55b8b74f6ed6ad8b", "0xeae523397cb7e43a4e13b8aa930f6ea501f7bba9"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x3855b2113243d92ec316c4e27665f06bb73a1597"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xb92baa42aca9dcca57ca3b9b86543dc1b614b351"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xf02b7043efcea1fad03bb0fc8a7eb547e38935e7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x86abeeeea82eed72d7bbb7ae55b8b74f6ed6ad8b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xeae523397cb7e43a4e13b8aa930f6ea501f7bba9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x26d515f0b36d4443b1abf4a78425aefb1d7b73ed"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x26d515f0b36d4443b1abf4a78425aefb1d7b73ed"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x26d515f0b36d4443b1abf4a78425aefb1d7b73ed"
  fn: "nonce()(uint256)"
  is: 37
  says: "the Safe has run 37 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x26d515f0b36d4443b1abf4a78425aefb1d7b73ed"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x26d515f0b36d4443b1abf4a78425aefb1d7b73ed"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0d69e286b938e21cbf7e51d71f6a4c8918f482f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x26d515f0b36d4443b1abf4a78425aefb1d7b73ed"]
  is: 15991497689250511551066449
  says: "the Safe holds 15,991,498 eUSD"
  for: [what, evidence-3]
- id: taken
  call: "0x26d515f0b36d4443b1abf4a78425aefb1d7b73ed"
  data: "0x6a761202000000000000000000000000a0d69e286b938e21cbf7e51d71f6a4c8918f482f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000d3a54d3a91b5d73c5f1510000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c33b53e503f7fea1432b58df97b1b4ce4cb848458b5156877e41ecf8f5fcf62ad337cb71a34b91523bf98d6882ca57f0e3b068dc675ee5e2115abbeb408903fda81c53d0342ddc96dc6c5985cd378bed2b0326c7b11482d62b405e58c29b9ec2ca822f8523057de303acc272ec07c4948d9b326247ef613d790362d0dcc5c4d20a1a1bafb433bb333a49e826c530bc06beb91f9ae8e22de471d46ec9d13518445ca46155c2fbd7ae0236becfc86b31c9b49673d604f3074c606ff806aa093baaf574461c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x26d515f0b36d4443b1abf4a78425aefb1d7b73ed":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the eUSD to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x26d515f0b36d4443b1abf4a78425aefb1d7b73ed"
  data: "0x6a761202000000000000000000000000a0d69e286b938e21cbf7e51d71f6a4c8918f482f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000d3a54d3a91b5d73c5f1510000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c33b53e503f7fea1432b58df97b1b4ce4cb848458b5156877e41ecf8f5fcf62ad337cb71a34b91523bf98d6882ca57f0e3b068dc675ee5e2115abbeb408903fda81c53d0342ddc96dc6c5985cd378bed2b0326c7b11482d62b405e58c29b9ec2ca822f8523057de303acc272ec07c4948d9b326247ef613d790362d0dcc5c4d20a1a1bafb433bb333a49e826c530bc06beb91f9ae8e22de471d46ec9d13518445ca46155c2fbd7ae0236becfc86b31c9b49673d604f3074c606ff806aa093baaf574461c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x26d515f0b36d4443b1abf4a78425aefb1d7b73ed"
  data: "0x6a761202000000000000000000000000a0d69e286b938e21cbf7e51d71f6a4c8918f482f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000d3a54d3a91b5d73c5f1510000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c33b53e503f7fea1432b58df97b1b4ce4cb848458b5156877e41ecf8f5fcf62ad337cb71a34b91523bf98d6882ca57f0e3b068dc675ee5e2115abbeb408903fda81c53d0342ddc96dc6c5985cd378bed2b0326c7b11482d62b405e58c29b9ec2ca822f8523057de303acc272ec07c4948d9b326247ef613d790362d0dcc5c4d20a1a1bafb433bb333a49e826c530bc06beb91f9ae8e22de471d46ec9d13518445ca46155c2fbd7ae0236becfc86b31c9b49673d604f3074c606ff806aa093baaf574461c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x26d515f0b36d4443b1abf4a78425aefb1d7b73ed":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x26d515f0b36d4443b1abf4a78425aefb1d7b73ed"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000003855b2113243d92ec316c4e27665f06bb73a1597000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x26d515f0b36d4443b1abf4a78425aefb1d7b73ed"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x26d515f0b36d4443b1abf4a78425aefb1d7b73ed"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000003855b2113243d92ec316c4e27665f06bb73a1597000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/940c54087690da44de9ee0ed70a9f2d45b879faf/safe-cards/whose/group-n1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
- id: bridge
  source: "0x3154cf16ccdb4c6d922629664174b904d80f2c35"
  file: "lib/optimism/packages/contracts-bedrock/contracts/legacy/L1ChugSplashProxy.sol"
  line: 24
  has: "contract L1ChugSplashProxy {"
  says: "0x3154cf16, which paid in $12.8M, is Optimism's bridge proxy"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d3ae-27f5-75fa-bc09-a8f36c8324d3, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran at block 26,740,000: three of five ECDSA owners sign execTransaction, three test keys send all 15,991,498 eUSD while the real owners are refused, and swapOwner runs only through the Safe."
  claims: "c678db4aa508e6dfdb79762ee824e15493d07d528c1eab34c9e907e96e7299d0"
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 15,991,498 eUSD.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x26d515f0b36d4443b1abf4a78425aefb1d7b73ed#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [eUSD](https://etherscan.io/address/0xa0d69e286b938e21cbf7e51d71f6a4c8918f482f?a=0x26d515f0b36d4443b1abf4a78425aefb1d7b73ed) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xff51a5898e281db6dfc7855790607438df2ca44b
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x26d515f0b36d4443b1abf4a78425aefb1d7b73ed: verified, name SafeProxy
- Sourcify for 0xff51a5898e281db6dfc7855790607438df2ca44b: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 7 priced tokens = $26, of it $25 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: $25 in four vault shares (senPYUSDmain $12, gtusdcp $4, gtusdcf $1, saEthUSDT $8), 0.001 ETH and dust of USDT, USDC and USDS. `value.usd` doesn't count eUSD $15.98M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0xeae52339 paid in $2.4M; the owners took out nothing. 0x5918ebb3, a wallet contract tied to the owners, paid in $522k; where that came from isn't read, so it doesn't count as theirs. Four former owners count as owners. 0x3154cf16, Optimism's bridge, paid in $12.8M; a bridge payout is the source-chain sender's money, so it isn't the owners' (check bridge). Of what it holds today, 32 to 41% is the owners' by three ways of counting. The rest came from other accounts, the most from 0x1b138d82 ($2.3M), 0x5918ebb3 ($522k); nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
