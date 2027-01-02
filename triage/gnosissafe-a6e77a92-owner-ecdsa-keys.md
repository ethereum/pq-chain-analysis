---
id: gnosissafe-a6e77a92-owner-ecdsa-keys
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
  address: "0xa6e77a924493d1380992cc96a56df6f5856ccd7c"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa6e77a924493d1380992cc96a56df6f5856ccd7c#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1219816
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
  call: "0xa6e77a924493d1380992cc96a56df6f5856ccd7c"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xa6e77a924493d1380992cc96a56df6f5856ccd7c"
  fn: "getOwners()(address[])"
  is: ["0xa465900f5eb9aacdbac1b956fd7045d02b4370d4"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xa465900f5eb9aacdbac1b956fd7045d02b4370d4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xa6e77a924493d1380992cc96a56df6f5856ccd7c"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xa6e77a924493d1380992cc96a56df6f5856ccd7c"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xa6e77a924493d1380992cc96a56df6f5856ccd7c"
  fn: "nonce()(uint256)"
  is: 19
  says: "the Safe has run 19 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xa6e77a924493d1380992cc96a56df6f5856ccd7c"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xa6e77a924493d1380992cc96a56df6f5856ccd7c"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x5ee5bf7ae06d1be5997a1a72006fe6c607ec6de8"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa6e77a924493d1380992cc96a56df6f5856ccd7c"]
  is: 2982623098
  says: "the Safe holds 29.83 aEthWBTC"
  for: [what, evidence-3]
- id: taken
  call: "0xa6e77a924493d1380992cc96a56df6f5856ccd7c"
  data: "0x6a7612020000000000000000000000005ee5bf7ae06d1be5997a1a72006fe6c607ec6de80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000058e39bbd000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cdbb35f213b5b49db8bd8a6486b296977197f4d48b78b0607c8da05d8ce553f0212c815d844208f03257d45df8dd9011f8dcd815538590c2b8cc9d2cdafd47021b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa6e77a924493d1380992cc96a56df6f5856ccd7c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 14.91 of the aEthWBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xa6e77a924493d1380992cc96a56df6f5856ccd7c"
  data: "0x6a7612020000000000000000000000005ee5bf7ae06d1be5997a1a72006fe6c607ec6de80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000058e39bbd000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cdbb35f213b5b49db8bd8a6486b296977197f4d48b78b0607c8da05d8ce553f0212c815d844208f03257d45df8dd9011f8dcd815538590c2b8cc9d2cdafd47021b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xa6e77a924493d1380992cc96a56df6f5856ccd7c"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a465900f5eb9aacdbac1b956fd7045d02b4370d4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xa6e77a924493d1380992cc96a56df6f5856ccd7c"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xa6e77a924493d1380992cc96a56df6f5856ccd7c"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a465900f5eb9aacdbac1b956fd7045d02b4370d4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xa6e77a924493d1380992cc96a56df6f5856ccd7c"]
  is: [142750521989492, 20980126839978, 94647795971510, 8500, 8100, 5783470453565448336]
  says: "Aave counts $1.4M of this Safe's deposits and $0.2M of its debt"
  for: [what, justification, notes]
- id: bridge-senders
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b5384d05d3e6ac89e169eeed7aaef2f1ce9d591e/safe-owner-payments/bridge-senders/README.md"
  says: "the payers behind the owner's money that aren't known, and the owner's share without them"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that its one owner signs, and that owner is an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 29.83 aEthWBTC, less the $0.2M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xa6e77a924493d1380992cc96a56df6f5856ccd7c#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send 14.91 [aEthWBTC](https://etherscan.io/address/0x5ee5bf7ae06d1be5997a1a72006fe6c607ec6de8?a=0xa6e77a924493d1380992cc96a56df6f5856ccd7c) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xa6e77a924493d1380992cc96a56df6f5856ccd7c: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $1,219,816, all of it on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the Safe's deposits in Aave, Spark and large vaults, net of debt.
- Aave counts $1.4M of deposits against $0.2M of debt, so $1.2M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: open. Read from an index of the chain up to block 26,738,500, by full address, not re-run here. The owner paid in $7.5M and took out $6.2M, and no other account paid in. But of what still counts, $2.2M had just reached him from Relay, whose sender isn't known, and 402.8 ETH from the plain account 0xe930f0a5 (bridge-senders). Without those, the owner's share of what the Safe holds is 5%, 0% and 5% by three counts.

### Questions

- Whose money is it? Who sent the $2.2M that Relay paid out to the owner, and whose is 0xe930f0a5? If both are the owner, the money is the owner's own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` changed from mixed to operator: payers read again by full address, equal payments each counted (#6709).
- 2027-01-02: `whose` open again and the card back to a candidate: the senders behind the owners' payments were read on the other chains (#6677). `value.usd` now counts deposits.
