---
id: safeproxy-b3c4f7d6-owner-ecdsa-keys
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
  address: "0xb3c4f7d668164e3bf28f6ac377005caeb6012e1f"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb3c4f7d668164e3bf28f6ac377005caeb6012e1f#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 88741
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace the ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes32,bytes)."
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
  call: "0xb3c4f7d668164e3bf28f6ac377005caeb6012e1f"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xb3c4f7d668164e3bf28f6ac377005caeb6012e1f"
  fn: "getOwners()(address[])"
  is: ["0xc98b5ef1ab3587e2c53013c822252578b9a056e2"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xc98b5ef1ab3587e2c53013c822252578b9a056e2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xb3c4f7d668164e3bf28f6ac377005caeb6012e1f"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0xb3c4f7d668164e3bf28f6ac377005caeb6012e1f"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xb3c4f7d668164e3bf28f6ac377005caeb6012e1f"
  fn: "nonce()(uint256)"
  is: 15
  says: "the Safe has run 15 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xb3c4f7d668164e3bf28f6ac377005caeb6012e1f"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xb3c4f7d668164e3bf28f6ac377005caeb6012e1f"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xbdfa7b7893081b35fb54027489e2bc7a38275129"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb3c4f7d668164e3bf28f6ac377005caeb6012e1f"]
  is: 1050717000100381249427
  says: "the Safe holds 1,051 aEthweETH"
  for: [what, evidence-3]
- id: taken
  call: "0xb3c4f7d668164e3bf28f6ac377005caeb6012e1f"
  data: "0x6a761202000000000000000000000000bdfa7b7893081b35fb54027489e2bc7a382751290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000074a72c5b739412000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004105bc8f4a52c3dc6d9bb754861f1d4ff8b7ed5aa0f6f5c5d56816b978c226db8728f568f1630aa1fbe1689fb713a6e873cebe76431a9dd0a08a8bbc598394e89b1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb3c4f7d668164e3bf28f6ac377005caeb6012e1f":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 0.53 of the aEthweETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xb3c4f7d668164e3bf28f6ac377005caeb6012e1f"
  data: "0x6a761202000000000000000000000000bdfa7b7893081b35fb54027489e2bc7a382751290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000074a72c5b739412000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004105bc8f4a52c3dc6d9bb754861f1d4ff8b7ed5aa0f6f5c5d56816b978c226db8728f568f1630aa1fbe1689fb713a6e873cebe76431a9dd0a08a8bbc598394e89b1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xb3c4f7d668164e3bf28f6ac377005caeb6012e1f"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c98b5ef1ab3587e2c53013c822252578b9a056e2000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xb3c4f7d668164e3bf28f6ac377005caeb6012e1f"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xb3c4f7d668164e3bf28f6ac377005caeb6012e1f"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c98b5ef1ab3587e2c53013c822252578b9a056e2000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xb3c4f7d668164e3bf28f6ac377005caeb6012e1f"]
  is: [179151498094739, 170024543061594, 0, 9500, 9300, 1000996209872751661]
  says: "Aave counts $1.8M of this Safe's deposits and $1.7M of its debt"
  for: [what, justification, notes]
- id: monad-traders
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/4337c5d20df9cc16eaf1babd0b2e75ecaceaa932/safe-owner-payments/monad-traders/README.md"
  says: "who sent the owner's money from Monad, and the owner's share without it"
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

This Safe runs any transaction that its one owner signs, and that owner is an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 1,051 aEthweETH, less the $1.7M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xb3c4f7d668164e3bf28f6ac377005caeb6012e1f#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send 0.53 [aEthweETH](https://etherscan.io/address/0xbdfa7b7893081b35fb54027489e2bc7a38275129?a=0xb3c4f7d668164e3bf28f6ac377005caeb6012e1f) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 123 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xb3c4f7d668164e3bf28f6ac377005caeb6012e1f: verified, name SafeProxy
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $88,741, all of it on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- Aave counts $1.8M of deposits against $1.7M of debt, so $0.1M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: open. Read from Etherscan's full lists up to block 26,738,500, not re-run here. The owner paid in $2.4M and took out $2.3M, and no other account paid in. But all he paid in had just come from two trading accounts on Monad, 0x713ab45c and 0x0fb06bdf (monad-traders). The second never got anything from him, and the first sent more than it had got. Without that, his share is 0% by each of three counts.

### Questions

- Whose money is it? Whose are 0x713ab45c and 0x0fb06bdf, which sent the owner the wstETH from Monad?

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` changed from mixed to operator: payers read again by full address, equal payments each counted (#6709).
- 2027-01-02: `whose` open again and the card back to a candidate: the senders of the owner's money were read on Monad (#6677). `value.usd` now counts deposits.
