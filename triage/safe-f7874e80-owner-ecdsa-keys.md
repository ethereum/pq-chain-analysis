---
id: safe-f7874e80-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xf7874e8076bf31519f54b72d2dd826ed3136cc12"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf7874e8076bf31519f54b72d2dd826ed3136cc12#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 277134
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: checked
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: exec
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 203
  has: success = execute(to, value, data, operation,
  says: execTransaction then executes any call with any value
  for: [what, justification]
- id: ecdsa
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ordinary signature slot is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: owner-match
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 331
  has: owners[currentOwner] != address(0)
  says: the recovered address only has to be a current owner; the owner's account is not asked
  for: [what, evidence-1, justification]
- id: legacy-1271
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 315
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: legacy-magic
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the answer expected is the legacy magic 0x20c13b0b
  for: [action, notes]
- id: legacy-bytecode
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 6320c13b0b
  says: the singleton pushes the legacy selector 0x20c13b0b
  for: [action, notes]
- id: no-final-1271
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton
  for: [action, notes]
- id: swap
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized
  says: swapOwner replaces an owner, through a call by the Safe itself
  for: [action, justification]
- id: swap-set
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  lines:
  - 107
  - 109
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for: [action]
- id: self-call
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0xf7874e8076bf31519f54b72d2dd826ed3136cc12"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xf7874e8076bf31519f54b72d2dd826ed3136cc12"
  fn: "getOwners()(address[])"
  is: ["0xcd38a2ace6a72c7c200cedd882b9792d69eda325", "0x68db95c20fb8ea026e214d4ac9d352e4acd45367", "0xbf51ff3eeb37116b9c509c76261807de31259383", "0xcf95165e3c90bfc9cc2cb0ab7d3301cb23f5e091", "0xbed4c1c8d266e9b5841f7f0409d936e2fe58ee68"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xcd38a2ace6a72c7c200cedd882b9792d69eda325"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x68db95c20fb8ea026e214d4ac9d352e4acd45367"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xbf51ff3eeb37116b9c509c76261807de31259383"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xcf95165e3c90bfc9cc2cb0ab7d3301cb23f5e091"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xbed4c1c8d266e9b5841f7f0409d936e2fe58ee68"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xf7874e8076bf31519f54b72d2dd826ed3136cc12"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xf7874e8076bf31519f54b72d2dd826ed3136cc12"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xf7874e8076bf31519f54b72d2dd826ed3136cc12"
  fn: "nonce()(uint256)"
  is: 88
  says: "the Safe has run 88 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xf7874e8076bf31519f54b72d2dd826ed3136cc12"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xf7874e8076bf31519f54b72d2dd826ed3136cc12"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x004e9c3ef86bc1ca1f0bb5c7662861ee93350568"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf7874e8076bf31519f54b72d2dd826ed3136cc12"]
  is: 7207606722
  says: "the Safe holds 72.08 uniBTC"
  for: [what, evidence-3]
- id: taken
  call: "0xf7874e8076bf31519f54b72d2dd826ed3136cc12"
  data: "0x6a761202000000000000000000000000004e9c3ef86bc1ca1f0bb5c7662861ee933505680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000001ad9b59c20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3b404b10536725fb280b7594de824174d945d045a97fbc0f0f22d339f9aecc14e646a4ebc14942cd26206d39b3624b9b9d100d65134de0bdf211947dd0dcbc3051ce0ee6a90980023b0231fec2365b4315efb248845daaaa4a7559cb0acba648f120ba1c6af85a873360d4c7f6547bfd226adb49447105933a1bcdde5e43575ac8f1cb910ad523c5a49cacd7e812922c6a8397b79c6b39ce7e63c3da2c4af0ffae15e18d4d8f7281f4a166a3474bf7399f7e9fa9f648456b24fcc2283c02776d86ccc1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf7874e8076bf31519f54b72d2dd826ed3136cc12":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the uniBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xf7874e8076bf31519f54b72d2dd826ed3136cc12"
  data: "0x6a761202000000000000000000000000004e9c3ef86bc1ca1f0bb5c7662861ee933505680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000001ad9b59c20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3b404b10536725fb280b7594de824174d945d045a97fbc0f0f22d339f9aecc14e646a4ebc14942cd26206d39b3624b9b9d100d65134de0bdf211947dd0dcbc3051ce0ee6a90980023b0231fec2365b4315efb248845daaaa4a7559cb0acba648f120ba1c6af85a873360d4c7f6547bfd226adb49447105933a1bcdde5e43575ac8f1cb910ad523c5a49cacd7e812922c6a8397b79c6b39ce7e63c3da2c4af0ffae15e18d4d8f7281f4a166a3474bf7399f7e9fa9f648456b24fcc2283c02776d86ccc1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xf7874e8076bf31519f54b72d2dd826ed3136cc12"
  data: "0x6a761202000000000000000000000000004e9c3ef86bc1ca1f0bb5c7662861ee933505680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000001ad9b59c20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3b404b10536725fb280b7594de824174d945d045a97fbc0f0f22d339f9aecc14e646a4ebc14942cd26206d39b3624b9b9d100d65134de0bdf211947dd0dcbc3051ce0ee6a90980023b0231fec2365b4315efb248845daaaa4a7559cb0acba648f120ba1c6af85a873360d4c7f6547bfd226adb49447105933a1bcdde5e43575ac8f1cb910ad523c5a49cacd7e812922c6a8397b79c6b39ce7e63c3da2c4af0ffae15e18d4d8f7281f4a166a3474bf7399f7e9fa9f648456b24fcc2283c02776d86ccc1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf7874e8076bf31519f54b72d2dd826ed3136cc12":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xf7874e8076bf31519f54b72d2dd826ed3136cc12"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cd38a2ace6a72c7c200cedd882b9792d69eda325000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xf7874e8076bf31519f54b72d2dd826ed3136cc12"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xf7874e8076bf31519f54b72d2dd826ed3136cc12"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cd38a2ace6a72c7c200cedd882b9792d69eda325000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/3fc0226291193118c1c37c43da4e5b25d6fa5b66/safe-cards/whose/group-n2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 72.08 uniBTC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xf7874e8076bf31519f54b72d2dd826ed3136cc12#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [uniBTC](https://etherscan.io/address/0x004e9c3ef86bc1ca1f0bb5c7662861ee93350568?a=0xf7874e8076bf31519f54b72d2dd826ed3136cc12) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xf7874e8076bf31519f54b72d2dd826ed3136cc12: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.01 ETH + 2 priced tokens = $277,134
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: WBTC $275k, CRV $2k. `value.usd` doesn't count uniBTC $3.45M, uniswap3 uniBTC $820k, uniswap3 WBTC $255k. DefiLlama prices the tokens that our list lacks, for the time of block 26,740,000 (2026-12-30 02:00 UTC).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. Six former owners count as owners. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x8445f79a ($6.9M), 0x011d1941 ($1.7M), 0x28c6c062 ($554k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: amounts outside our price list now use the block's time and name their source (#7395).
