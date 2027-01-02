---
id: safeproxy-bd590530-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty OnRe's Safe and mint its token"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xbd590530dc8ad7427a526bd071e4f3b6047b605e"
  name: "SafeProxy"
  project: onre
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbd590530dc8ad7427a526bd071e4f3b6047b605e#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 35918368
  whose:
  basis: escrow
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
  call: "0xbd590530dc8ad7427a526bd071e4f3b6047b605e"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xbd590530dc8ad7427a526bd071e4f3b6047b605e"
  fn: "getOwners()(address[])"
  is: ["0x14e23ee28e503d557c0f651f8bb6aaf8d647dc1b", "0x74c4b1e8e860498a272844a12333fa2f843c0a4e", "0xb713d7e78a53ec3a88e409e5eaffa37dfbe05c1c", "0x1c41d4faa2419a062eea24a2c663cd7ac82eee6f", "0xe245d474edd238d14a8b2fc0880af40cba581329"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x14e23ee28e503d557c0f651f8bb6aaf8d647dc1b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x74c4b1e8e860498a272844a12333fa2f843c0a4e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xb713d7e78a53ec3a88e409e5eaffa37dfbe05c1c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x1c41d4faa2419a062eea24a2c663cd7ac82eee6f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xe245d474edd238d14a8b2fc0880af40cba581329"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xbd590530dc8ad7427a526bd071e4f3b6047b605e"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0xbd590530dc8ad7427a526bd071e4f3b6047b605e"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xbd590530dc8ad7427a526bd071e4f3b6047b605e"
  fn: "nonce()(uint256)"
  is: 63
  says: "the Safe has run 63 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xbd590530dc8ad7427a526bd071e4f3b6047b605e"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xbd590530dc8ad7427a526bd071e4f3b6047b605e"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xe343167631d89b6ffc58b88d6b7fb0228795491d"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbd590530dc8ad7427a526bd071e4f3b6047b605e"]
  is: 27271707930430
  says: "the Safe holds 27,271,708 USDG"
  for: [what, evidence-3]
- id: taken
  call: "0xbd590530dc8ad7427a526bd071e4f3b6047b605e"
  data: "0x6a761202000000000000000000000000e343167631d89b6ffc58b88d6b7fb0228795491d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000018cdb076af3e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3a0f030e9fe50070a02d754fa158c58e1d9a9ea30af993c875350cb5d636c339d7f1a7add3dc47f7198db1a01d2359d1456c2f3d89ee378e22365de2e1aab66621bff1c6793d78fbe4e6f7832294f8eb6953afc64c05a3788adf5e6e87833c073db6294d4d9a75b4fa3ad7be34e11084b9893c5de95f7e5800193cc76b50a25fa5d1c7411bb2edf9317c29318e7488c05369c4e31a21718251cd4cfebd97f4d22e27740843800ab0ceac05b84b2cae3b25b5fae16798bdd4dc035ac3c6d6454ae57691b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xbd590530dc8ad7427a526bd071e4f3b6047b605e":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDG to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xbd590530dc8ad7427a526bd071e4f3b6047b605e"
  data: "0x6a761202000000000000000000000000e343167631d89b6ffc58b88d6b7fb0228795491d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000018cdb076af3e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3a0f030e9fe50070a02d754fa158c58e1d9a9ea30af993c875350cb5d636c339d7f1a7add3dc47f7198db1a01d2359d1456c2f3d89ee378e22365de2e1aab66621bff1c6793d78fbe4e6f7832294f8eb6953afc64c05a3788adf5e6e87833c073db6294d4d9a75b4fa3ad7be34e11084b9893c5de95f7e5800193cc76b50a25fa5d1c7411bb2edf9317c29318e7488c05369c4e31a21718251cd4cfebd97f4d22e27740843800ab0ceac05b84b2cae3b25b5fae16798bdd4dc035ac3c6d6454ae57691b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xbd590530dc8ad7427a526bd071e4f3b6047b605e"
  data: "0x6a761202000000000000000000000000e343167631d89b6ffc58b88d6b7fb0228795491d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000018cdb076af3e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3a0f030e9fe50070a02d754fa158c58e1d9a9ea30af993c875350cb5d636c339d7f1a7add3dc47f7198db1a01d2359d1456c2f3d89ee378e22365de2e1aab66621bff1c6793d78fbe4e6f7832294f8eb6953afc64c05a3788adf5e6e87833c073db6294d4d9a75b4fa3ad7be34e11084b9893c5de95f7e5800193cc76b50a25fa5d1c7411bb2edf9317c29318e7488c05369c4e31a21718251cd4cfebd97f4d22e27740843800ab0ceac05b84b2cae3b25b5fae16798bdd4dc035ac3c6d6454ae57691b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xbd590530dc8ad7427a526bd071e4f3b6047b605e":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xbd590530dc8ad7427a526bd071e4f3b6047b605e"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000014e23ee28e503d557c0f651f8bb6aaf8d647dc1b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xbd590530dc8ad7427a526bd071e4f3b6047b605e"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xbd590530dc8ad7427a526bd071e4f3b6047b605e"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000014e23ee28e503d557c0f651f8bb6aaf8d647dc1b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: named-by
  ref: "https://github.com/onre-finance/onre-evm/blob/7d877b50e90468c17f41c1a2071ab81f940f451b/script/config/ethereum-mainnet-live.json"
  says: "OnRe's own deployment file lists it as its Safe, where fees and sale proceeds go"
  for: [project, what, notes]
- id: onyc-admin
  call: "0xad6cbfc79da040713bffb939f16927c15badc837"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xbd590530dc8ad7427a526bd071e4f3b6047b605e"]
  is: true
  says: "the Safe holds the admin role of OnRe's token"
  for: [what, notes]
- id: onyc-symbol
  call: "0xad6cbfc79da040713bffb939f16927c15badc837"
  fn: "symbol()(string)"
  is: "ONyc"
  says: "that token is ONyc"
  for: [what, notes]
- id: onyc-grant
  call: "0xad6cbfc79da040713bffb939f16927c15badc837"
  data: "0xc2e3273d0000000000000000000000009999999999999999999999999999999999999999"
  from: "0xbd590530dc8ad7427a526bd071e4f3b6047b605e"
  is: "0x"
  says: "the Safe can give anyone the right to mint ONyc"
  for: [what, notes]
- id: onyc-grant-other
  call: "0xad6cbfc79da040713bffb939f16927c15badc837"
  data: "0xc2e3273d0000000000000000000000009999999999999999999999999999999999999999"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "a stranger cannot"
  for: [notes]
- id: diamond-admin
  call: "0xf199fc4f70a020745c41aa452a0dc43db9a2ca2d"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xbd590530dc8ad7427a526bd071e4f3b6047b605e"]
  is: true
  says: "the Safe is also the admin of OnRe's diamond, which sells ONyc"
  for: [what, notes]
- id: diamond-holds
  call: "0xe343167631d89b6ffc58b88d6b7fb0228795491d"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf199fc4f70a020745c41aa452a0dc43db9a2ca2d"]
  is: 7269991243572
  says: "the diamond held 7,269,991 USDG"
  for: [what, evidence-3, notes]
- id: admin-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/5e74bcb85d1251d5177998804a0f9ed8770ee463/onre/run.txt"
  says: "the run on a fork, sent as the Safe: a stranger mints ONyc, and the diamond's USDG leaves; a stranger alone is refused"
  for: [what, evidence-3, notes]
- id: admin-run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/5e74bcb85d1251d5177998804a0f9ed8770ee463/onre/OnRe.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe of OnRe obeys three of its five owners, all ECDSA keys. A quantum attacker who derives three of them takes all it holds, above all 27,271,708 USDG. The Safe also administers OnRe's token ONyc and the contract that sells it, so he mints ONyc at will and takes 7.27 million USDG there.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xbd590530dc8ad7427a526bd071e4f3b6047b605e#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places send all its [USDG](https://etherscan.io/address/0xe343167631d89b6ffc58b88d6b7fb0228795491d?a=0xbd590530dc8ad7427a526bd071e4f3b6047b605e) to a stranger. [As the Safe](https://github.com/ethereum/pq-chain-analysis/blob/5e74bcb85d1251d5177998804a0f9ed8770ee463/onre/run.txt), a fork also mints ONyc's whole supply again and empties the other contract's USDG.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 123 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xbd590530dc8ad7427a526bd071e4f3b6047b605e: verified, name SafeProxy
- value at block 26,740,000: 0.01 ETH + 2 priced tokens = $28,648,522
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: USDG $27.27M, USDC $1.38M.
- What else it reaches, run as the Safe (admin-run; its signatures aren't forged there): it holds the admin role of ONyc, 22.37 million of which exist here, and can give anyone the right to mint, with no limit set. It is also the admin of OnRe's diamond 0xf199fc4f, and takes the 7.27 million USDG of its liquidity vault.
- `value.usd` is $35,918,368: $28,648,522 that the Safe holds, and $7,269,846 in USDG that the run takes from the diamond, by the tool's price. The diamond has no card. The ONyc that the run mints isn't counted.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: OnRe's own, or what backs ONyc for its holders? OnRe's deployment file sends the fees and the proceeds of ONyc's sales to this Safe (named-by). Its documents speak of dollars that back ONyc. Most of today's USDG came from 0x264bd829, an account that pays many people USDC, PYUSD and USDG. The rating does not depend on it.

### History

- 2027-01-02: filed for #6610. Our first list had it at $1.4M, because it didn't read USDG. The value counts the diamond's USDG too, by the escrow rule.
