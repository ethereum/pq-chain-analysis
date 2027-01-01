---
id: gnosissafel2-24c9ac9c-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x24c9ac9c2e000c1cfce6dc07090dd5190e8270b9"
  name: "GnosisSafeL2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x24c9ac9c2e000c1cfce6dc07090dd5190e8270b9#code
  proxy_of: "0x3e5c63644e683549055b9be8653de26e0b4cd36e"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4618458
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0x24c9ac9c2e000c1cfce6dc07090dd5190e8270b9"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x24c9ac9c2e000c1cfce6dc07090dd5190e8270b9"
  fn: "getOwners()(address[])"
  is: ["0xe7054a9b58fb409809479e5cc33e96c55bd96fa1", "0xbf75592c5004f5922411109adf3b313c4a120fe0", "0xd09c6d90be621ca54ec4a067c78b107d4f6dbc41", "0xdfa3c79505290e6717ae488d764a593505b0770a", "0xba5932c1aece79da0189092342f259e8ecacbd65"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xe7054a9b58fb409809479e5cc33e96c55bd96fa1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xbf75592c5004f5922411109adf3b313c4a120fe0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xd09c6d90be621ca54ec4a067c78b107d4f6dbc41"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xdfa3c79505290e6717ae488d764a593505b0770a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xba5932c1aece79da0189092342f259e8ecacbd65"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x24c9ac9c2e000c1cfce6dc07090dd5190e8270b9"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x24c9ac9c2e000c1cfce6dc07090dd5190e8270b9"
  slot: "0x0"
  is: "0x0000000000000000000000003e5c63644e683549055b9be8653de26e0b4cd36e"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x24c9ac9c2e000c1cfce6dc07090dd5190e8270b9"
  fn: "nonce()(uint256)"
  is: 0
  says: "the Safe has run 0 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x24c9ac9c2e000c1cfce6dc07090dd5190e8270b9"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x24c9ac9c2e000c1cfce6dc07090dd5190e8270b9"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x24c9ac9c2e000c1cfce6dc07090dd5190e8270b9"]
  is: 3000000000000000000000
  says: "the Safe holds 3,000 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0x24c9ac9c2e000c1cfce6dc07090dd5190e8270b9"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000a2a15d09519be0000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001049b5f34c2a9b78e75f614af88c6ba7f9088ffbdb41c74b77684dac3788f4063fd32e06a60637bbaa31a595b1b4215b4a09272792656d354a5f148167c9624f9d51c6cba6d8e6982b3d02e7b6ba3398fcdde84c022693059b00dfa4136fd3a6ccdae366c7c9b515feb1cea5c6dd6a1621b139759e8024977aa254e5ae981283c1fbf1c066b3f82c30f9834fceee038c9f6d047baa5085679ba45b3177a347cfffef9997f97f5e88d59ac7bb8747d6b623fa857fa55e8734a62021a9b29f667756d3dfd1b4df273a5bb441a423c19292cd6fb25d932e913a16bb1c32cc758a0239853297f0bd5757c46e8e29f53eb245a47a1f690f9767aae68718552c3049f00bc6a2b2a1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x24c9ac9c2e000c1cfce6dc07090dd5190e8270b9":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x24c9ac9c2e000c1cfce6dc07090dd5190e8270b9"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000a2a15d09519be0000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001049b5f34c2a9b78e75f614af88c6ba7f9088ffbdb41c74b77684dac3788f4063fd32e06a60637bbaa31a595b1b4215b4a09272792656d354a5f148167c9624f9d51c6cba6d8e6982b3d02e7b6ba3398fcdde84c022693059b00dfa4136fd3a6ccdae366c7c9b515feb1cea5c6dd6a1621b139759e8024977aa254e5ae981283c1fbf1c066b3f82c30f9834fceee038c9f6d047baa5085679ba45b3177a347cfffef9997f97f5e88d59ac7bb8747d6b623fa857fa55e8734a62021a9b29f667756d3dfd1b4df273a5bb441a423c19292cd6fb25d932e913a16bb1c32cc758a0239853297f0bd5757c46e8e29f53eb245a47a1f690f9767aae68718552c3049f00bc6a2b2a1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x24c9ac9c2e000c1cfce6dc07090dd5190e8270b9"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000a2a15d09519be0000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001049b5f34c2a9b78e75f614af88c6ba7f9088ffbdb41c74b77684dac3788f4063fd32e06a60637bbaa31a595b1b4215b4a09272792656d354a5f148167c9624f9d51c6cba6d8e6982b3d02e7b6ba3398fcdde84c022693059b00dfa4136fd3a6ccdae366c7c9b515feb1cea5c6dd6a1621b139759e8024977aa254e5ae981283c1fbf1c066b3f82c30f9834fceee038c9f6d047baa5085679ba45b3177a347cfffef9997f97f5e88d59ac7bb8747d6b623fa857fa55e8734a62021a9b29f667756d3dfd1b4df273a5bb441a423c19292cd6fb25d932e913a16bb1c32cc758a0239853297f0bd5757c46e8e29f53eb245a47a1f690f9767aae68718552c3049f00bc6a2b2a1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x24c9ac9c2e000c1cfce6dc07090dd5190e8270b9":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x24c9ac9c2e000c1cfce6dc07090dd5190e8270b9"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e7054a9b58fb409809479e5cc33e96c55bd96fa1000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x24c9ac9c2e000c1cfce6dc07090dd5190e8270b9"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x24c9ac9c2e000c1cfce6dc07090dd5190e8270b9"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e7054a9b58fb409809479e5cc33e96c55bd96fa1000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0x2ceb3e994a516c6ba8658211bc94d4c280486cb7"
  fn: "getOwners()(address[])"
  is: ["0xe7054a9b58fb409809479e5cc33e96c55bd96fa1", "0xbf75592c5004f5922411109adf3b313c4a120fe0", "0xd09c6d90be621ca54ec4a067c78b107d4f6dbc41", "0xdfa3c79505290e6717ae488d764a593505b0770a", "0xba5932c1aece79da0189092342f259e8ecacbd65"]
  says: "Safe 0x2ceb3e99 has 5 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x2ceb3e994a516c6ba8658211bc94d4c280486cb7"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "and needs 4 of them"
  for: [what, notes]
- id: shared-2
  call: "0xc5913a733c0e668cfa578898d832abc04180b91f"
  fn: "getOwners()(address[])"
  is: ["0xe7054a9b58fb409809479e5cc33e96c55bd96fa1", "0xbf75592c5004f5922411109adf3b313c4a120fe0", "0xd09c6d90be621ca54ec4a067c78b107d4f6dbc41", "0xdfa3c79505290e6717ae488d764a593505b0770a", "0xba5932c1aece79da0189092342f259e8ecacbd65"]
  says: "Safe 0xc5913a73 has 5 of the same owners"
  for: [what, notes]
- id: shared-2-need
  call: "0xc5913a733c0e668cfa578898d832abc04180b91f"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "and needs 4 of them"
  for: [what, notes]
- id: shared-3
  call: "0x948a3d81683dc4733bdac35395c60165eb380cf0"
  fn: "getOwners()(address[])"
  is: ["0xe7054a9b58fb409809479e5cc33e96c55bd96fa1", "0xbf75592c5004f5922411109adf3b313c4a120fe0", "0xd09c6d90be621ca54ec4a067c78b107d4f6dbc41", "0xdfa3c79505290e6717ae488d764a593505b0770a", "0xba5932c1aece79da0189092342f259e8ecacbd65"]
  says: "Safe 0x948a3d81 has 5 of the same owners"
  for: [what, notes]
- id: shared-3-need
  call: "0x948a3d81683dc4733bdac35395c60165eb380cf0"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "and needs 4 of them"
  for: [what, notes]
- id: shared-1-holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x2ceb3e994a516c6ba8658211bc94d4c280486cb7"]
  is: 4725004771146923155793
  says: "what 0x2ceb3e99 holds in ETH, the group's largest holding"
  for: [what, notes]
- id: shared-2-holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xc5913a733c0e668cfa578898d832abc04180b91f"]
  is: 3000000000000000000000
  says: "what 0xc5913a73 holds in ETH, the group's largest holding"
  for: [what, notes]
- id: shared-3-holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x948a3d81683dc4733bdac35395c60165eb380cf0"]
  is: 3000000000000000000000
  says: "what 0x948a3d81 holds in ETH, the group's largest holding"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/4084df16e294b7cd96ec68dd60a979610843375a/safe-cards/whose/group-46d3-3.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [gnosissafel2-2ceb3e99-signed-shortcut-lost, gnosissafel2-c5913a73-owner-ecdsa-keys, gnosissafel2-948a3d81-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that four of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 3,000 ETH. Four of the same keys also open three more Safes; the four hold about $22 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x3e5c63644e683549055b9be8653de26e0b4cd36e#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x24c9ac9c2e000c1cfce6dc07090dd5190e8270b9#readProxyContract) needs four of its five owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0x24c9ac9c2e000c1cfce6dc07090dd5190e8270b9) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x3e5c63644e683549055b9be8653de26e0b4cd36e
- Sourcify and Etherscan (a Similar Match only) for 0x24c9ac9c2e000c1cfce6dc07090dd5190e8270b9: not verified; Etherscan shows only a Similar Match of 0xdab5dc22350f9a6aff03cf3d9341aad0ba42d2a6, a lead
- Sourcify for 0x3e5c63644e683549055b9be8653de26e0b4cd36e: verified, name GnosisSafeL2
- value at block 26,740,000: 3,000.00 ETH + 0 priced tokens = $4,618,458
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: ETH $4.6M; $4.6M in all. `value.usd` counts only ETH and the tokens our tool prices.
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0x2ceb3e99 $8.1M, 0xc5913a73 $4.6M, 0x948a3d81 $4.6M. With this one's $4.6M, $21.9M in all.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. 0x2ceb3e99, a Safe under the same owners, paid in $4.6M; where that came from isn't read, so it doesn't count as theirs. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0x2ceb3e99 ($4.6M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
