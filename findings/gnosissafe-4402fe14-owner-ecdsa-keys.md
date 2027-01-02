---
id: gnosissafe-4402fe14-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-2 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x4402fe14c4c3ad83e468b426966b49195257e470"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4402fe14c4c3ad83e468b426966b49195257e470#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3576746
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
  call: "0x4402fe14c4c3ad83e468b426966b49195257e470"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x4402fe14c4c3ad83e468b426966b49195257e470"
  fn: "getOwners()(address[])"
  is: ["0x5c8615615974b4ff237631508ddd9eb27379a5fd", "0x82b7ab2ef4e553a443c6cc05b1577f0b5267bf86"]
  says: "the two owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x5c8615615974b4ff237631508ddd9eb27379a5fd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x82b7ab2ef4e553a443c6cc05b1577f0b5267bf86"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x4402fe14c4c3ad83e468b426966b49195257e470"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x4402fe14c4c3ad83e468b426966b49195257e470"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x4402fe14c4c3ad83e468b426966b49195257e470"
  fn: "nonce()(uint256)"
  is: 16
  says: "the Safe has run 16 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x4402fe14c4c3ad83e468b426966b49195257e470"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x4402fe14c4c3ad83e468b426966b49195257e470"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xb576765fb15505433af24fee2c0325895c559fb2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4402fe14c4c3ad83e468b426966b49195257e470"]
  is: 1463292258959428595904576
  says: "the Safe holds 1,463,292 senPYUSDmain"
  for: [what, evidence-3]
- id: taken
  call: "0x4402fe14c4c3ad83e468b426966b49195257e470"
  data: "0x6a761202000000000000000000000000b576765fb15505433af24fee2c0325895c559fb20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000135dd3b787cf0a32270400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000821aff1839bc01dd460337411531f171a3f51becac83a8622cf9b70e456b928fb71d7fd5d097dc36298d2fb378999cdfad21ac8b8a9efb77e09092d4cb5c021ece1cb9f040649b4ddfa7e269a27f57542fcc9d7748de3db6e45a2d4d26b24135df5c4d57e740092b743a55b288fac86956513188a5a8b2d8e180816ee1052620ba001c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x4402fe14c4c3ad83e468b426966b49195257e470":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the senPYUSDmain to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x4402fe14c4c3ad83e468b426966b49195257e470"
  data: "0x6a761202000000000000000000000000b576765fb15505433af24fee2c0325895c559fb20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000135dd3b787cf0a32270400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000821aff1839bc01dd460337411531f171a3f51becac83a8622cf9b70e456b928fb71d7fd5d097dc36298d2fb378999cdfad21ac8b8a9efb77e09092d4cb5c021ece1cb9f040649b4ddfa7e269a27f57542fcc9d7748de3db6e45a2d4d26b24135df5c4d57e740092b743a55b288fac86956513188a5a8b2d8e180816ee1052620ba001c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x4402fe14c4c3ad83e468b426966b49195257e470"
  data: "0x6a761202000000000000000000000000b576765fb15505433af24fee2c0325895c559fb20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000135dd3b787cf0a32270400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000821aff1839bc01dd460337411531f171a3f51becac83a8622cf9b70e456b928fb71d7fd5d097dc36298d2fb378999cdfad21ac8b8a9efb77e09092d4cb5c021ece1cb9f040649b4ddfa7e269a27f57542fcc9d7748de3db6e45a2d4d26b24135df5c4d57e740092b743a55b288fac86956513188a5a8b2d8e180816ee1052620ba001c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x4402fe14c4c3ad83e468b426966b49195257e470":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x4402fe14c4c3ad83e468b426966b49195257e470"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005c8615615974b4ff237631508ddd9eb27379a5fd000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x4402fe14c4c3ad83e468b426966b49195257e470"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x4402fe14c4c3ad83e468b426966b49195257e470"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005c8615615974b4ff237631508ddd9eb27379a5fd000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4402fe14c4c3ad83e468b426966b49195257e470"]
  is: 589594129661467010219315
  says: "the Safe holds 589,594 senRLUSDv2"
  for: [what, notes]
- id: taken-2
  call: "0x4402fe14c4c3ad83e468b426966b49195257e470"
  data: "0x6a7612020000000000000000000000006dc58a0fdfc8d694e571dc59b9a52eeea780e6bf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000007cd9f63963866e5b3d33000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082b8d4b55f43542d080954eaf467f493ee351fefdc9521c4f18803a0c7b13e3cea36ddc38620537be1537ae1e626b861d8fb2d03e2034302546058dce0d0050ec11cba196fe84e097ed423f2fcb880c7fe4db1b59192843d0b7340fadc7aee7953ee7d419d55316128563ada80958957313025796ae958de771657dbb734c6805f4e1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x4402fe14c4c3ad83e468b426966b49195257e470":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 589,594 senRLUSDv2 to a stranger"
  for: [what, notes]
- id: funded-1
  tx: "0x63638a4809bacd0d9b1b95464da3436f01b63e3e9d1fdf94852cfad059dc0bce"
  to: "0x82b7ab2ef4e553a443c6cc05b1577f0b5267bf86"
  ok: true
  says: "0xf05ae39b sent owner 0x82b7ab2e 0.84 ETH with this transaction, at block 24,677,953"
  for: [whose, notes]
- id: ran-after
  tx: "0x521f62e6a8abd6db175fe16e4419c446157e38a53f7ec2caf74b5312bf2dbe8f"
  to: "0x4402fe14c4c3ad83e468b426966b49195257e470"
  ok: true
  says: "that owner ran a transaction of the Safe after that, at block 25,093,615"
  for: [whose, notes]
- id: paid-tied
  logs: "0x58d97b57bb95320f9a05dc918aef65434969c2b2"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000f05ae39ba4443d5af2d344c1208888dc5a25c971", "0x0000000000000000000000004402fe14c4c3ad83e468b426966b49195257e470"]
  from: 24677949
  to: 24677949
  has: "000000000000000000000000000000000000000000000e3b564caf4cf22c2e29"
  says: "0xf05ae39b paid in 67,208 MORPHO, the larger of its two MORPHO payments"
  for: [whose, notes]
- id: paid-other
  logs: "0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000617c34a9b6f080a0f25988db6c903a8348d41081", "0x0000000000000000000000004402fe14c4c3ad83e468b426966b49195257e470"]
  from: 26600460
  to: 26600460
  has: "0000000000000000000000000000000000000000000076860b1a78e426440ca2"
  says: "0x617c34a9, which isn't shown to be an owner's, paid in 559,712 senRLUSDv2"
  for: [whose, notes]
- id: paid-wsteth
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000040326059f14c9c23e3b9e76c37282b8798138e0f", "0x0000000000000000000000004402fe14c4c3ad83e468b426966b49195257e470"]
  from: 20461623
  to: 20461623
  has: "00000000000000000000000000000000000000000000000474dc3cec2f4bdd9c"
  says: "0x40326059 paid in 82.2 wstETH"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-2 Safe, two plain-key owners; two test keys send all 1,463,292 senPYUSDmain, refused with real owners and one key short; no module or guard; operator whose reading stated."
  claims: "0b10ed08e16013912265ed229c1d9d437a1525548d1b8df7a94a99a3340d03f8"
- who: "skylenet:T-01a2cae1-61fd-7188-b1af-3e74b5fad06c, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the new 589,594 senRLUSDv2 holding matches the balance and test-run checks; whose operator follows from the owners' payments."
  claims: "8eaf85deeda15e06f458bee493b0c160d473b82497144ed23f81d6940dda08fd"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The 82.2 wstETH is real: 0x40326059 sent it in block 20,461,623 and got nothing back (only later transfer to it is the stEUR swap); $157.6k at the protocol rate vs the card's ~$153k. $165k holds."
  claims: "4b20d4a1424e57756cd4e2bfc3c5bd589bf7bff806820502541a6c6b3bc85124"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $3,576,746 equals the value tool's figure at the block (was $0 without deposits); the on-deposit part matches; only value text and History changed."
  claims: "992219eaf9e9a9b3f866b3a376a3c0cf2879d2a52123542147e74593687dbbbf"
related: []
---

## What happens

This Safe runs any transaction that both its owners sign. Both are ECDSA keys. A quantum attacker who derives both can take all it holds, above all 1,463,292 senPYUSDmain and 589,594 senRLUSDv2.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x4402fe14c4c3ad83e468b426966b49195257e470#readProxyContract) needs both its owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [senPYUSDmain](https://etherscan.io/address/0xb576765fb15505433af24fee2c0325895c559fb2?a=0x4402fe14c4c3ad83e468b426966b49195257e470) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x4402fe14c4c3ad83e468b426966b49195257e470: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $3,576,746, of it $3,576,746 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 1,463,292 senPYUSDmain ($3.0M), 589,594 senRLUSDv2 ($0.6M), 97,472 MORPHO ($0.1M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, not re-run here. It covers ETH and every token with a DefiLlama price or a vault's own rate. Owner 0x82b7ab2e paid in $19.6M and took out $16.9M. 0xf05ae39b left $269k, and it had given that owner most of the ETH it then ran the Safe with. 0x617c34a9 left $570k and 0x40326059 $165k. The second is 82.2 wstETH it paid in (check paid-wsteth) and about $12k more than it got in a swap, 458,212 steakUSDC for 442,552 stEUR. Each had sent that owner ETH too, but only a small part of what it ran the Safe with, so nothing shows whose that money is. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: `whose` changed from open to operator: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2026-12-31: `whose` operator to mixed: two payers aren't tied to an owner by the census's ruling on #6753 (#6921).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
