---
id: safeproxy-8b6b3846-owner-ecdsa-keys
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
  address: "0x8b6b3846d44e40d6733c582800c715ee1c93a571"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8b6b3846d44e40d6733c582800c715ee1c93a571#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 5832153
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
  call: "0x8b6b3846d44e40d6733c582800c715ee1c93a571"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x8b6b3846d44e40d6733c582800c715ee1c93a571"
  fn: "getOwners()(address[])"
  is: ["0x3516f43aa10281bebbafa67a19db21b0757c1ba4", "0x73a104748aec4e11d39c1de60786c4e2e9bdb6c8", "0xa3d187a1188e521d8702cb5fa39f596ca904f947"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x3516f43aa10281bebbafa67a19db21b0757c1ba4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x73a104748aec4e11d39c1de60786c4e2e9bdb6c8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xa3d187a1188e521d8702cb5fa39f596ca904f947"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x8b6b3846d44e40d6733c582800c715ee1c93a571"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x8b6b3846d44e40d6733c582800c715ee1c93a571"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x8b6b3846d44e40d6733c582800c715ee1c93a571"
  fn: "nonce()(uint256)"
  is: 3
  says: "the Safe has run 3 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x8b6b3846d44e40d6733c582800c715ee1c93a571"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x8b6b3846d44e40d6733c582800c715ee1c93a571"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8b6b3846d44e40d6733c582800c715ee1c93a571"]
  is: 4515931155813
  says: "the Safe holds 4,515,931 aEthUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0x8b6b3846d44e40d6733c582800c715ee1c93a571"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000041b7278ed65000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082385f8320e58ccfd07ef688d3f4a234b79396f672915ff54b4d0e68edd51402a938253531d3b7b5d45aa5d049e1722513811e29df95629be9068f6b90f538877b1b1a9c344f3179020f5cc158136db714a28b71d3c951fbe00428e3dd29e129b2b33d63807f2073db139291d0a9d456d8abcb0791f4fce49e4287244c6db059aa341b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8b6b3846d44e40d6733c582800c715ee1c93a571":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the aEthUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x8b6b3846d44e40d6733c582800c715ee1c93a571"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000041b7278ed65000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082385f8320e58ccfd07ef688d3f4a234b79396f672915ff54b4d0e68edd51402a938253531d3b7b5d45aa5d049e1722513811e29df95629be9068f6b90f538877b1b1a9c344f3179020f5cc158136db714a28b71d3c951fbe00428e3dd29e129b2b33d63807f2073db139291d0a9d456d8abcb0791f4fce49e4287244c6db059aa341b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x8b6b3846d44e40d6733c582800c715ee1c93a571"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000041b7278ed65000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082385f8320e58ccfd07ef688d3f4a234b79396f672915ff54b4d0e68edd51402a938253531d3b7b5d45aa5d049e1722513811e29df95629be9068f6b90f538877b1b1a9c344f3179020f5cc158136db714a28b71d3c951fbe00428e3dd29e129b2b33d63807f2073db139291d0a9d456d8abcb0791f4fce49e4287244c6db059aa341b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8b6b3846d44e40d6733c582800c715ee1c93a571":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x8b6b3846d44e40d6733c582800c715ee1c93a571"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000003516f43aa10281bebbafa67a19db21b0757c1ba4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x8b6b3846d44e40d6733c582800c715ee1c93a571"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x8b6b3846d44e40d6733c582800c715ee1c93a571"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000003516f43aa10281bebbafa67a19db21b0757c1ba4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: uniswap
  call: "0xc36442b4a4522e871399cd717abdd847ab11fe88"
  fn: "ownerOf(uint256)(address)"
  args: [1185895]
  is: "0x8b6b3846d44e40d6733c582800c715ee1c93a571"
  says: "the Safe holds the Uniswap position 1185895"
  for: [notes]
- id: uniswap-run
  call: "0xc36442b4a4522e871399cd717abdd847ab11fe88"
  data: "0x23b872dd0000000000000000000000008b6b3846d44e40d6733c582800c715ee1c93a57100000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000000000000000000000000000000000000000121867"
  from: "0x8b6b3846d44e40d6733c582800c715ee1c93a571"
  is: "0x"
  says: "and can send it to a stranger"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Two test owner keys send all 4,515,931 aEthUSDC at the block; the real Safe refuses it, and the Safe can also send its Uniswap position away."
  claims: "87023e8c6b25ff00742862a7bf131b9a1df28ee4f54645ad06048a5dcd841a20"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify.py --value gives $5,832,153 (was $57,756), equal to the file; only value, its words and a History line changed; selector fits the singleton."
  claims: "da39ebafef3867f843116e8aa59d001b40ea89a0209683406f71937aeb1405af"
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 4,515,931 aEthUSDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x8b6b3846d44e40d6733c582800c715ee1c93a571#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [aEthUSDC](https://etherscan.io/address/0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c?a=0x8b6b3846d44e40d6733c582800c715ee1c93a571) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 123 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x8b6b3846d44e40d6733c582800c715ee1c93a571: verified, name SafeProxy
- value at block 26,738,500: 1.60 ETH + 1 priced token = $5,832,153, of it $5,774,396 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- Left out of that sum: a Uniswap WBTC/USDT position worth about $0.3M, all in WBTC at the block, that 0xef1f360d sent (check `uniswap`).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read for #6709 from Etherscan's full lists of the Safe's transfers up to block 26,738,500, by full address and with every payment counted, not re-run here. It covers ETH, the tokens Aave's oracle prices and their Aave deposits, at that block's prices. The owners' accounts paid in $3.8M and took out nothing. One other account, 0xef1f360d, paid in $2.0M; it funded no owner, and nothing shows whose that is. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-30: read and confirmed for #6709; the amounts under Checks recounted.
- 2026-12-31: #6709: corrected by its confirmer, who had missed the Uniswap position.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
