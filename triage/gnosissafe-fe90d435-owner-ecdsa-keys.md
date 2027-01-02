---
id: gnosissafe-fe90d435-owner-ecdsa-keys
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
  address: "0xfe90d43567a1bae1a6d780856d523230eddaf232"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfe90d43567a1bae1a6d780856d523230eddaf232#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1886983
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
  call: "0xfe90d43567a1bae1a6d780856d523230eddaf232"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xfe90d43567a1bae1a6d780856d523230eddaf232"
  fn: "getOwners()(address[])"
  is: ["0x175fc685b9adc465195c144492693d808fd6a10d", "0x0b98b719e90fd27a6ac61a80a3005dc61411039f", "0x8c02ec654e17151aa6c3969638ff8796dab65fb8", "0x48a63097e1ac123b1f5a8bbffafa4afa8192fab0", "0xc92d76e01bd4e7ce25819c94fc6c3aea7b2cd155"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x175fc685b9adc465195c144492693d808fd6a10d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x0b98b719e90fd27a6ac61a80a3005dc61411039f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x8c02ec654e17151aa6c3969638ff8796dab65fb8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x48a63097e1ac123b1f5a8bbffafa4afa8192fab0"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xc92d76e01bd4e7ce25819c94fc6c3aea7b2cd155"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xfe90d43567a1bae1a6d780856d523230eddaf232"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xfe90d43567a1bae1a6d780856d523230eddaf232"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xfe90d43567a1bae1a6d780856d523230eddaf232"
  fn: "nonce()(uint256)"
  is: 187
  says: "the Safe has run 187 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xfe90d43567a1bae1a6d780856d523230eddaf232"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xfe90d43567a1bae1a6d780856d523230eddaf232"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xfe90d43567a1bae1a6d780856d523230eddaf232"]
  is: 1634986362143
  says: "the Safe holds 1,634,986 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0xfe90d43567a1bae1a6d780856d523230eddaf232"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000017cacc8051f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c31899041313522e2c1cd70ff7504f7a26e69c374e5b690d962a5330e07ff6dfab11db0b2da1e0a00f99860b15c5c76408c0939c1faef15a4ec7398dabebe09d531b8f6ce8261f35cfcac4191229c277d57313ccedfce8fe4e3d533d0f57592cfe1371b81bba4c69a283da8f852b6014458994ba3d0f4a4dae82549f5757d138e79f1b0533bc117003668513e27559902dac912b05afe081d24349b4e8fd1ef2e5b97a259292b64a68c0800c14eb510dbacf6e1a976d47299f90391f52d686eac83c681b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xfe90d43567a1bae1a6d780856d523230eddaf232":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xfe90d43567a1bae1a6d780856d523230eddaf232"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000017cacc8051f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c31899041313522e2c1cd70ff7504f7a26e69c374e5b690d962a5330e07ff6dfab11db0b2da1e0a00f99860b15c5c76408c0939c1faef15a4ec7398dabebe09d531b8f6ce8261f35cfcac4191229c277d57313ccedfce8fe4e3d533d0f57592cfe1371b81bba4c69a283da8f852b6014458994ba3d0f4a4dae82549f5757d138e79f1b0533bc117003668513e27559902dac912b05afe081d24349b4e8fd1ef2e5b97a259292b64a68c0800c14eb510dbacf6e1a976d47299f90391f52d686eac83c681b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xfe90d43567a1bae1a6d780856d523230eddaf232"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000017cacc8051f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c31899041313522e2c1cd70ff7504f7a26e69c374e5b690d962a5330e07ff6dfab11db0b2da1e0a00f99860b15c5c76408c0939c1faef15a4ec7398dabebe09d531b8f6ce8261f35cfcac4191229c277d57313ccedfce8fe4e3d533d0f57592cfe1371b81bba4c69a283da8f852b6014458994ba3d0f4a4dae82549f5757d138e79f1b0533bc117003668513e27559902dac912b05afe081d24349b4e8fd1ef2e5b97a259292b64a68c0800c14eb510dbacf6e1a976d47299f90391f52d686eac83c681b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xfe90d43567a1bae1a6d780856d523230eddaf232":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xfe90d43567a1bae1a6d780856d523230eddaf232"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000175fc685b9adc465195c144492693d808fd6a10d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xfe90d43567a1bae1a6d780856d523230eddaf232"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xfe90d43567a1bae1a6d780856d523230eddaf232"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000175fc685b9adc465195c144492693d808fd6a10d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/051de587b0ab9f9f1426e62d636b087b163929cf/safe-cards/whose/group-b1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: shared-1
  call: "0x55d5c8ace3186a14d181f0e3d564ff78992541ab"
  fn: "getOwners()(address[])"
  is: ["0xc92d76e01bd4e7ce25819c94fc6c3aea7b2cd155", "0x8c02ec654e17151aa6c3969638ff8796dab65fb8", "0xf890b7c0bc6fcb7f2a8f19f04197e63b9de024fb", "0x48a63097e1ac123b1f5a8bbffafa4afa8192fab0"]
  says: "Safe 0x55d5c8ac has three of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x55d5c8ace3186a14d181f0e3d564ff78992541ab"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [safe-55d5c8ac-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 1,634,986 USDC. Three of the same keys also open one more Safe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xfe90d43567a1bae1a6d780856d523230eddaf232#readProxyContract) needs three of its five owners; one of them carries an EIP-7702 delegation.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0xfe90d43567a1bae1a6d780856d523230eddaf232) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xfe90d43567a1bae1a6d780856d523230eddaf232: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.10 ETH + 4 priced tokens = $1,886,983
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: USDC $1.63M, USDT $250k, USD0 $3k. `value.usd` doesn't count ETHFI $49k, H $14k, USUALX $11k, USUAL $10k, BGB $6k. Those prices are DefiLlama's for the time of block 26,740,000 (2026-12-30 02:00 UTC); a vault share is its rate times that price.
- Shared keys: one forgery of three keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x55d5c8ac (safe-55d5c8ac-owner-ecdsa-keys), $1.7M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0x821904f8, a wallet contract tied to the owners, paid in $1.1M; where that came from isn't read, so it doesn't count as theirs. Three former owners count as owners. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0xebd266c6 ($1.5M), 0xae2d4617 ($1.4M), 0x821904f8 ($1.1M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
