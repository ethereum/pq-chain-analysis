---
id: safe-7446c1b5-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-6 Safe"
status: confirmed
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x7446c1b59bf2401ed5f9fc23cd51584a63e39907"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7446c1b59bf2401ed5f9fc23cd51584a63e39907#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1520652
  whose: mixed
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
  call: "0x7446c1b59bf2401ed5f9fc23cd51584a63e39907"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x7446c1b59bf2401ed5f9fc23cd51584a63e39907"
  fn: "getOwners()(address[])"
  is: ["0x7764494d46b71d5855486a47466cdf5ce76b71ab", "0x0c8830c00b5bec453986151bc0986b55278a6a49", "0x1bd9f7a87584a0b76e4b1d7f722215d8f8d1a8a9", "0xa8a070b9a6bbceaa3d6c9e001bbfd52b98923e00", "0x8676b683f59bd2fc65614bf4eaca9fd5a5eecd97", "0x4c37f824914c4cda367552ba9cb5010e819eb69a"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x7764494d46b71d5855486a47466cdf5ce76b71ab"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x0c8830c00b5bec453986151bc0986b55278a6a49"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x1bd9f7a87584a0b76e4b1d7f722215d8f8d1a8a9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xa8a070b9a6bbceaa3d6c9e001bbfd52b98923e00"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x8676b683f59bd2fc65614bf4eaca9fd5a5eecd97"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x4c37f824914c4cda367552ba9cb5010e819eb69a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x7446c1b59bf2401ed5f9fc23cd51584a63e39907"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x7446c1b59bf2401ed5f9fc23cd51584a63e39907"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x7446c1b59bf2401ed5f9fc23cd51584a63e39907"
  fn: "nonce()(uint256)"
  is: 4
  says: "the Safe has run 4 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x7446c1b59bf2401ed5f9fc23cd51584a63e39907"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x7446c1b59bf2401ed5f9fc23cd51584a63e39907"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7446c1b59bf2401ed5f9fc23cd51584a63e39907"]
  is: 1520953446805
  says: "the Safe holds 1,520,953 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x7446c1b59bf2401ed5f9fc23cd51584a63e39907"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001621fe3d19500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010447eb76167a53625f8db4264e9dc26de226577b08d6272294432ae0134b690ba46965cd28335f743ad4c1c0376a8de7c10c786cbfc48bc01191ce737f90df5d931c48bf2287891dc7cbe5f7f28924da212f48172a7a73cc1863ee970cc581d06c3d33ea85cf68a300055d22f0693a14bea9efc8d95d748f6f4bcbcf4b5dbecc02a11c547c8bd0cbd39cc55495b50651e24a7e09bab3471a9a16bda8621764c6c12e0c4dae57ce4e43ea252dd516a688257297b5b226a5b9b6b7edd1dd88f0e203b46b1c4ddc271098e5010d358922cfecc8e7fbfd81de8cd0d3ffa935c076ab3227790f4f68c24a351c388f6a2c184cbbc55fc45724745fe0e24b7ee745abba9fd254be1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7446c1b59bf2401ed5f9fc23cd51584a63e39907":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x7446c1b59bf2401ed5f9fc23cd51584a63e39907"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001621fe3d19500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010447eb76167a53625f8db4264e9dc26de226577b08d6272294432ae0134b690ba46965cd28335f743ad4c1c0376a8de7c10c786cbfc48bc01191ce737f90df5d931c48bf2287891dc7cbe5f7f28924da212f48172a7a73cc1863ee970cc581d06c3d33ea85cf68a300055d22f0693a14bea9efc8d95d748f6f4bcbcf4b5dbecc02a11c547c8bd0cbd39cc55495b50651e24a7e09bab3471a9a16bda8621764c6c12e0c4dae57ce4e43ea252dd516a688257297b5b226a5b9b6b7edd1dd88f0e203b46b1c4ddc271098e5010d358922cfecc8e7fbfd81de8cd0d3ffa935c076ab3227790f4f68c24a351c388f6a2c184cbbc55fc45724745fe0e24b7ee745abba9fd254be1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x7446c1b59bf2401ed5f9fc23cd51584a63e39907"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001621fe3d19500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010447eb76167a53625f8db4264e9dc26de226577b08d6272294432ae0134b690ba46965cd28335f743ad4c1c0376a8de7c10c786cbfc48bc01191ce737f90df5d931c48bf2287891dc7cbe5f7f28924da212f48172a7a73cc1863ee970cc581d06c3d33ea85cf68a300055d22f0693a14bea9efc8d95d748f6f4bcbcf4b5dbecc02a11c547c8bd0cbd39cc55495b50651e24a7e09bab3471a9a16bda8621764c6c12e0c4dae57ce4e43ea252dd516a688257297b5b226a5b9b6b7edd1dd88f0e203b46b1c4ddc271098e5010d358922cfecc8e7fbfd81de8cd0d3ffa935c076ab3227790f4f68c24a351c388f6a2c184cbbc55fc45724745fe0e24b7ee745abba9fd254be1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7446c1b59bf2401ed5f9fc23cd51584a63e39907":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x7446c1b59bf2401ed5f9fc23cd51584a63e39907"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007764494d46b71d5855486a47466cdf5ce76b71ab000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x7446c1b59bf2401ed5f9fc23cd51584a63e39907"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x7446c1b59bf2401ed5f9fc23cd51584a63e39907"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007764494d46b71d5855486a47466cdf5ce76b71ab000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/368c9a00388d6734fc673bd23859b54980a4a1e4/safe-cards/whose/group-b2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d5ac-5df6-745c-addc-55cae3f229e9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getThreshold 4 and six code-less owners, ecrecover in checkNSignatures and the override run sending all 1,520,953 USDC settle it; reading gives owners about 9%"
  claims: "3ad40b44d9a9ee3b6ed8929a542c45aa9de1fc9bf2216385ba837f348d4163f0"
related: []
---

## What happens

This Safe runs any transaction that four of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 1,520,953 USDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x7446c1b59bf2401ed5f9fc23cd51584a63e39907#readProxyContract) needs four of its six owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x7446c1b59bf2401ed5f9fc23cd51584a63e39907) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x7446c1b59bf2401ed5f9fc23cd51584a63e39907: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.06 ETH + 1 priced token = $1,520,652
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: USDC $1.52M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x7764494d paid in $141k; the owners took out $87k. No owner was ever removed. Of what it holds today, about 9% is the owners' by three ways of counting. The rest came from other accounts, the most from 0xaba08354 ($438k), USDC minted by Circle's bridge ($355k), 0xa3222357 ($171k); nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
