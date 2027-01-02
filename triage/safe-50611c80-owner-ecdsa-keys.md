---
id: safe-50611c80-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x50611c809b7e35bcee35ffec7f81bf2a763e191a"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x50611c809b7e35bcee35ffec7f81bf2a763e191a#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 5536235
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
  call: "0x50611c809b7e35bcee35ffec7f81bf2a763e191a"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x50611c809b7e35bcee35ffec7f81bf2a763e191a"
  fn: "getOwners()(address[])"
  is: ["0xed5ddb58f3131274597ee59c98a073ce3c5d1cb9", "0x964ae5ab627f1d536d5d5796734b7a44ad6531e3", "0x1b0c638616ed79db430edbf549ad9512ff4a8ed1", "0x4e288c2abc77a4d7c5583cdc9792731220a088cf", "0xbab04858c4ebbb226dd12b38639e59450820536f", "0x1781d4f0c167a68be78ce98c8a6a4ca96db4af0e"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xed5ddb58f3131274597ee59c98a073ce3c5d1cb9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x964ae5ab627f1d536d5d5796734b7a44ad6531e3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x1b0c638616ed79db430edbf549ad9512ff4a8ed1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x4e288c2abc77a4d7c5583cdc9792731220a088cf"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xbab04858c4ebbb226dd12b38639e59450820536f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x1781d4f0c167a68be78ce98c8a6a4ca96db4af0e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x50611c809b7e35bcee35ffec7f81bf2a763e191a"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x50611c809b7e35bcee35ffec7f81bf2a763e191a"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x50611c809b7e35bcee35ffec7f81bf2a763e191a"
  fn: "nonce()(uint256)"
  is: 35
  says: "the Safe has run 35 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x50611c809b7e35bcee35ffec7f81bf2a763e191a"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x50611c809b7e35bcee35ffec7f81bf2a763e191a"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x80ac24aa929eaf5013f6436cda2a7ba190f5cc0b"
  fn: "balanceOf(address)(uint256)"
  args: ["0x50611c809b7e35bcee35ffec7f81bf2a763e191a"]
  is: 4613071685768
  says: "the Safe holds 4,613,072 syrupUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0x50611c809b7e35bcee35ffec7f81bf2a763e191a"
  data: "0x6a76120200000000000000000000000080ac24aa929eaf5013f6436cda2a7ba190f5cc0b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000432107fc8880000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3e4d92ff391f3479934f07a06517acee10f9a07e3f8bd324fee8cd5c63c22e2c15c19561db439c30c673c4bed33b28200eb8c6e6cd0e59764cdc83598143174e21c9cc239854cec3fda32bec7d055689eeb30c9bb74d879aeed9481e8d0cf038a4b0fac78d42d2c4d63be5cf77e217abcc9b42b5920f760b65845b52c127b87e0181b802db76b458bafd0490010d358d07be710eec13a4588d11af4a88cc221c435757d1389b79edd6b8e2d1fa9c9aa16f37abb0d8a476cacc5821a67eb7c4f1d7b101b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x50611c809b7e35bcee35ffec7f81bf2a763e191a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the syrupUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x50611c809b7e35bcee35ffec7f81bf2a763e191a"
  data: "0x6a76120200000000000000000000000080ac24aa929eaf5013f6436cda2a7ba190f5cc0b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000432107fc8880000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3e4d92ff391f3479934f07a06517acee10f9a07e3f8bd324fee8cd5c63c22e2c15c19561db439c30c673c4bed33b28200eb8c6e6cd0e59764cdc83598143174e21c9cc239854cec3fda32bec7d055689eeb30c9bb74d879aeed9481e8d0cf038a4b0fac78d42d2c4d63be5cf77e217abcc9b42b5920f760b65845b52c127b87e0181b802db76b458bafd0490010d358d07be710eec13a4588d11af4a88cc221c435757d1389b79edd6b8e2d1fa9c9aa16f37abb0d8a476cacc5821a67eb7c4f1d7b101b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x50611c809b7e35bcee35ffec7f81bf2a763e191a"
  data: "0x6a76120200000000000000000000000080ac24aa929eaf5013f6436cda2a7ba190f5cc0b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000432107fc8880000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3e4d92ff391f3479934f07a06517acee10f9a07e3f8bd324fee8cd5c63c22e2c15c19561db439c30c673c4bed33b28200eb8c6e6cd0e59764cdc83598143174e21c9cc239854cec3fda32bec7d055689eeb30c9bb74d879aeed9481e8d0cf038a4b0fac78d42d2c4d63be5cf77e217abcc9b42b5920f760b65845b52c127b87e0181b802db76b458bafd0490010d358d07be710eec13a4588d11af4a88cc221c435757d1389b79edd6b8e2d1fa9c9aa16f37abb0d8a476cacc5821a67eb7c4f1d7b101b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x50611c809b7e35bcee35ffec7f81bf2a763e191a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x50611c809b7e35bcee35ffec7f81bf2a763e191a"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ed5ddb58f3131274597ee59c98a073ce3c5d1cb9000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x50611c809b7e35bcee35ffec7f81bf2a763e191a"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x50611c809b7e35bcee35ffec7f81bf2a763e191a"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ed5ddb58f3131274597ee59c98a073ce3c5d1cb9000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/3fc0226291193118c1c37c43da4e5b25d6fa5b66/safe-cards/whose/group-n2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: shared-1
  call: "0x1676d23711186076fa74aa53511dda750a1f0d9a"
  fn: "getOwners()(address[])"
  is: ["0xed5ddb58f3131274597ee59c98a073ce3c5d1cb9", "0x964ae5ab627f1d536d5d5796734b7a44ad6531e3", "0x1b0c638616ed79db430edbf549ad9512ff4a8ed1", "0x4e288c2abc77a4d7c5583cdc9792731220a088cf", "0xbab04858c4ebbb226dd12b38639e59450820536f", "0x1781d4f0c167a68be78ce98c8a6a4ca96db4af0e"]
  says: "Safe 0x1676d237 has six of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x1676d23711186076fa74aa53511dda750a1f0d9a"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [safe-1676d237-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that three of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 4,613,072 syrupUSDC. Three of the same keys also open one more Safe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x50611c809b7e35bcee35ffec7f81bf2a763e191a#readProxyContract) needs three of its six owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [syrupUSDC](https://etherscan.io/address/0x80ac24aa929eaf5013f6436cda2a7ba190f5cc0b?a=0x50611c809b7e35bcee35ffec7f81bf2a763e191a) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xff51a5898e281db6dfc7855790607438df2ca44b
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x50611c809b7e35bcee35ffec7f81bf2a763e191a: verified, name GnosisSafeProxy
- Sourcify for 0xff51a5898e281db6dfc7855790607438df2ca44b: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 2 priced tokens = $5,536,235
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: syrupUSDC $5.54M.
- Shared keys: one forgery of three keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x1676d237 (safe-1676d237-owner-ecdsa-keys).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0x1676d237, a wallet contract tied to the owners, paid in $27.5M; where that came from isn't read, so it doesn't count as theirs. One former owner counts as owner. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x1676d237 ($27.5M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
