---
id: gnosissafe-2269ce27-owner-ecdsa-keys
format: 2
title: "One forged owner key can take the money of this 1-of-1 Safe"
status: candidate
severity: MEDIUM
justification: "One forged owner key moves what it holds; its owner can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x2269ce2753e2967dd5322a56188c3d24435b3588"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2269ce2753e2967dd5322a56188c3d24435b3588#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4270248
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace the ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  call: "0x2269ce2753e2967dd5322a56188c3d24435b3588"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x2269ce2753e2967dd5322a56188c3d24435b3588"
  fn: "getOwners()(address[])"
  is: ["0x02511de6ef4b96fa75f1150f3b257d96e57900f2"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x02511de6ef4b96fa75f1150f3b257d96e57900f2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x2269ce2753e2967dd5322a56188c3d24435b3588"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x2269ce2753e2967dd5322a56188c3d24435b3588"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x2269ce2753e2967dd5322a56188c3d24435b3588"
  fn: "nonce()(uint256)"
  is: 65
  says: "the Safe has run 65 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x2269ce2753e2967dd5322a56188c3d24435b3588"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x2269ce2753e2967dd5322a56188c3d24435b3588"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2269ce2753e2967dd5322a56188c3d24435b3588"]
  is: 13257274099826373279069
  says: "the Safe holds 13,257 aEthWETH"
  for: [what, evidence-3]
- id: taken
  call: "0x2269ce2753e2967dd5322a56188c3d24435b3588"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000017f4b8a275473fecb6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041eb21380154f465b939010854434fe6ddd9c7a4491de482d3abb3150fa62cbf844f3e29dd448a77c664bc89af535888140e5248ee09d737a0e01f7fad915000041c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x2269ce2753e2967dd5322a56188c3d24435b3588":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 442 of the aEthWETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x2269ce2753e2967dd5322a56188c3d24435b3588"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000017f4b8a275473fecb6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041eb21380154f465b939010854434fe6ddd9c7a4491de482d3abb3150fa62cbf844f3e29dd448a77c664bc89af535888140e5248ee09d737a0e01f7fad915000041c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x2269ce2753e2967dd5322a56188c3d24435b3588"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000002511de6ef4b96fa75f1150f3b257d96e57900f2000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x2269ce2753e2967dd5322a56188c3d24435b3588"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x2269ce2753e2967dd5322a56188c3d24435b3588"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000002511de6ef4b96fa75f1150f3b257d96e57900f2000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x2269ce2753e2967dd5322a56188c3d24435b3588"]
  is: [2033291579177608, 1605466928226194, 41499250907668, 8400, 8100, 1063843107871578524]
  says: "Aave counts $20.3M of this Safe's deposits and $16.1M of its debt"
  for: [what, justification, notes]
- id: paid-by-owner
  tx: "0xf5a1d9765b638d404b9c6037ac964dd8d53b7e2df9b8b6a110357d9a1ce03d84"
  to: "0x2269ce2753e2967dd5322a56188c3d24435b3588"
  ok: true
  says: "owner 0x02511de6 paid 11,720 ETH into the Safe with this transaction"
  for: [notes]
- id: money-came-from
  tx: "0x8ef1ae0ea8b80d8871a898a8eebc8179e15ab892b2edb12fc2ac58c3c9d7ab6b"
  to: "0x02511de6ef4b96fa75f1150f3b257d96e57900f2"
  ok: true
  says: "0x27094ef2 sent 11,628 ETH to owner 0x02511de6 with this transaction"
  for: [notes]
- id: money-came-from-2
  tx: "0xdb44ef266a2e538eb046280ef031675d5188e35860296acac96a2dd34b5b2e8c"
  to: "0x02511de6ef4b96fa75f1150f3b257d96e57900f2"
  ok: true
  says: "0x1a9b2f1b sent 3,000 ETH to owner 0x02511de6 with this transaction, after 2,000 ETH 91 blocks before"
  for: [notes]
- id: money-came-from-3
  tx: "0x0d8f4f4d52f380fe5dd98ffaf6d4ffc2a6b1a389e907fa928c0f2f45af498e30"
  to: "0x02511de6ef4b96fa75f1150f3b257d96e57900f2"
  ok: true
  says: "0x20f1f4d8 sent 4,885 ETH to owner 0x02511de6 with this transaction"
  for: [notes]
- id: ran-after
  tx: "0x9fd36b9250a1782aa59638615fabcfb50c7439adccbd4f57c3ddb616977ee891"
  to: "0x2269ce2753e2967dd5322a56188c3d24435b3588"
  ok: true
  says: "owner 0x02511de6 ran a transaction of the Safe after that"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 1-of-1 Safe, plain-key owner, no module, no guard (read); `swap-run` works, a stranger is refused: in-place fix, MEDIUM holds. Forged-key take run; Aave figures match."
  claims: "ab09ae14717bcf94dbe8575cf105d1c6ca989f002a553f016bdf33c5eb80a41a"
related: []
---

## What happens

This Safe runs any transaction that its one owner signs, and that owner is an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 13,257 aEthWETH, less the $16.1M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x2269ce2753e2967dd5322a56188c3d24435b3588#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send 442 [aEthWETH](https://etherscan.io/address/0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8?a=0x2269ce2753e2967dd5322a56188c3d24435b3588) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x2269ce2753e2967dd5322a56188c3d24435b3588: not verified; Etherscan shows only a Similar Match of 0xdab5dc22350f9a6aff03cf3d9341aad0ba42d2a6, a lead
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $4,270,248, of it $4,270,248 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- Aave counts $20.3M of deposits against $16.1M of debt, so $4.3M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: only owner 0x02511de6 paid in, 29,669 ETH, and it took out 10,564, so it left 19,105. That is what other accounts had sent it: 11,628 ETH from 0x27094ef2, 5,000 from 0x1a9b2f1b, and 4,885 from 0x20f1f4d8, less 2,400 it sent back (checks money-came-from; Etherscan's full lists up to block 26,738,500, not re-run here). So nothing shows whose the money is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
- 2026-12-30: `whose` counted again: money that left later is taken off, and where the owner's payment came from is checked (#6709).
- 2026-12-31: back to a candidate with whose empty (operator before): the owner only passed the money on, by the census's rulings on #6709 and #6921.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
